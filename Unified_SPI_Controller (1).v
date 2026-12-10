`default_nettype none

module Unified_SPI_Controller #(
    parameter CLK_DIV = 2  // Base de tiempo para SCK: periodo SCK = 2 * CLK_DIV ciclos
)(
    input  wire        clk,
    input  wire        resetn,

    // Interfaz con FemtoRV32
    input  wire [31:0] mem_addr,
    input  wire [31:0] mem_wdata,
    input  wire [3:0]  mem_wmask,
    input  wire        mem_rstrb,
    output reg  [31:0] mem_rdata,
    output wire        mem_busy,

    // Pines externos del bus SPI unificado (5 pines)
    output reg         spi_cs_flash_n,
    output reg         spi_cs_ram_n,
    output reg         spi_sck,
    output wire        spi_mosi,
    input  wire        spi_miso
);

    // =========================================================================
    // 1. DECODIFICACIÓN DE DIRECCIONES (CHIP SELECT)
    // =========================================================================
    // 0x0000_0000 - 0x0000_FFFF: Flash SPI (Instrucciones)
    // 0x0001_0000 - 0x0001_FFFF: RAM SPI   (Datos)
    wire is_flash = (mem_addr[31:16] == 16'h0000);
    wire is_ram   = (mem_addr[31:16] == 16'h0001);

    wire chip_select_flash = is_flash & mem_rstrb;
    wire chip_select_ram   = is_ram & (mem_rstrb | (|mem_wmask));

    wire rd = mem_rstrb & (is_flash | is_ram);
    wire wr = (|mem_wmask) & is_ram;


    // Señales de control provenientes de la FSM
    reg        addr_sel;        // 0: RAM (8'h00), 1: Flash (mem_addr[23:16])
    reg [1:0]  sel_out;         // Selección de entrada para shift_out
    reg        ld_shift_out;    // Carga paralela de shift_out
    reg        sh_out;          // Desplazamiento hacia la izquierda de shift_out
    reg        shi_in;          // Desplazamiento y muestreo en shift_in
    reg        cnt_rst;         // Reset del contador de bits
    reg        cnt_inc;         // Incremento del contador de bits
    reg        sck_en;          // Habilitador de oscilación para spi_sck

    localparam SEL_WREN  = 2'd0; // Comando 0x06 (WREN)
    localparam SEL_READ  = 2'd1; // Comando 0x03 + Dirección
    localparam SEL_WRITE = 2'd2; // Comando 0x02 + Dirección (guardada en addr_reg)
    localparam SEL_WDATA = 2'd3; // Dato a escribir (wdata_reg)

    // --- Pág. 2: Multiplexor de Dirección ---
    // Ambos periféricos comparten mem_addr[15:2], 2'b00. Solo varía el byte superior.
    wire [7:0]  addr_hi  = addr_sel ? mem_addr[23:16] : 8'h00;
    wire [23:0] addr_spi = {addr_hi, mem_addr[15:2], 2'b00};

    // Registros auxiliares para congelar dirección y dato en escrituras
    reg [23:0] addr_reg;
    reg [31:0] wdata_reg;

    // --- Pág. 4: MUX selector de datos hacia shift_out ---
    reg [31:0] mux_shift_out;
    always @(*) begin
        case (sel_out)
            SEL_WREN:  mux_shift_out = 32'h06000000;
            SEL_READ:  mux_shift_out = {8'h03, addr_spi};
            SEL_WRITE: mux_shift_out = {8'h02, addr_reg};
            SEL_WDATA: mux_shift_out = wdata_reg;
            default:   mux_shift_out = 32'd0;
        endcase
    end

    // --- Pág. 4: Registro de desplazamiento de salida (32 shift_out) ---
    reg [31:0] shift_out;
    assign spi_mosi = shift_out[31]; // En Modo 0 (CPOL=0), MOSI presenta el MSB

    always @(posedge clk or negedge resetn) begin
        if (!resetn) begin
            shift_out <= 32'd0;
        end else if (ld_shift_out) begin
            shift_out <= mux_shift_out;
        end else if (sh_out) begin
            shift_out <= {shift_out[30:0], 1'b0};
        end
    end

    // --- Pág. 4: Registro de desplazamiento de entrada (32 shift_in) ---
    reg [31:0] shift_in;
    always @(posedge clk or negedge resetn) begin
        if (!resetn) begin
            shift_in <= 32'd0;
        end else if (shi_in) begin
            shift_in <= {shift_in[30:0], spi_miso};
        end
    end

    // =========================================================================
    // 3. CONTADOR DE BITS Y COMPARADORES (Diagrama Pág. 3)
    // =========================================================================
    reg [5:0] bit_cnt;

    always @(posedge clk or negedge resetn) begin
        if (!resetn) begin
            bit_cnt <= 6'd0;
        end else if (cnt_rst) begin
            bit_cnt <= 6'd0;
        end else if (cnt_inc) begin
            bit_cnt <= bit_cnt + 6'd1;
        end
    end

    // Comparadores (Pág. 3)
    wire bit_cnt_is_7   = (bit_cnt == 6'd7);
    wire bit_cnt_is_31  = (bit_cnt == 6'd31);
    wire bit_cnt_gte_3  = (bit_cnt >= 6'd3);

    // =========================================================================
    // 4. DIVISOR DE RELOJ PARA SCK
    // =========================================================================
    reg [3:0] clk_cnt;
    wire tick = (clk_cnt == CLK_DIV - 1);

    always @(posedge clk or negedge resetn) begin
        if (!resetn) begin
            clk_cnt <= 4'd0;
        end else if (sck_en) begin
            clk_cnt <= tick ? 4'd0 : clk_cnt + 4'd1;
        end else begin
            clk_cnt <= 4'd0;
        end
    end
    // =========================================================================
    // 5. CONTROL MACHINE (FSM) - ARQUITECTURA DE BLOQUES SEPARADOS
    // =========================================================================
    localparam ST_IDLE       = 3'd0;
    localparam ST_WREN       = 3'd1;
    localparam ST_WREN_GAP   = 3'd2;
    localparam ST_CMD_ADDR   = 3'd3;
    localparam ST_TRANSFER   = 3'd4;
    localparam ST_DESELECT   = 3'd5;

    reg [2:0] state, next_state;
    reg       is_write_op;

    always @(posedge clk or negedge resetn) begin
        if (!resetn)
            state <= ST_IDLE;
        else
            state <= next_state;
    end

    always @(*) begin
        next_state = state; 

        case (state)
            ST_IDLE: begin
                if (wr)
                    next_state = ST_WREN;
                else if (rd)
                    next_state = ST_CMD_ADDR;
            end

            ST_WREN: begin
                // Termina cuando se enviaron los 8 bits en flanco de bajada
                if (tick && spi_sck && bit_cnt_is_7)
                    next_state = ST_WREN_GAP;
            end

            ST_WREN_GAP: begin
                if (bit_cnt_gte_3)
                    next_state = ST_CMD_ADDR;
            end

            ST_CMD_ADDR: begin
                if (tick && spi_sck && bit_cnt_is_31)
                    next_state = ST_TRANSFER;
            end

            ST_TRANSFER: begin
                if (tick && spi_sck && bit_cnt_is_31)
                    next_state = ST_DESELECT;
            end

            ST_DESELECT: begin
                if (bit_cnt_gte_3)
                    next_state = ST_IDLE;
            end

            default: next_state = ST_IDLE;
        endcase
    end

    always @(*) begin
        // Valores por defecto (Bus inactivo, nada se mueve)
        spi_cs_flash_n = 1'b1;
        spi_cs_ram_n   = 1'b1;
        addr_sel       = is_flash ? 1'b1 : 1'b0; 
        sel_out        = SEL_READ;               
        ld_shift_out   = 1'b0;
        sh_out         = 1'b0;
        shi_in         = 1'b0;
        cnt_rst        = 1'b0;
        cnt_inc        = 1'b0;
        sck_en         = 1'b0;

        case (state)
            ST_IDLE: begin
                cnt_rst = 1'b1;
                if (wr) begin
                    spi_cs_ram_n = 1'b0;
                    sel_out      = SEL_WREN; // Carga comando 0x06
                    ld_shift_out = 1'b1;
                end else if (rd) begin
                    if (is_flash) spi_cs_flash_n = 1'b0;
                    else          spi_cs_ram_n   = 1'b0;
                    sel_out      = SEL_READ; // Carga comando 0x03 + Addr
                    ld_shift_out = 1'b1;
                end
            end

            ST_WREN: begin
                spi_cs_ram_n = 1'b0;
                sck_en       = 1'b1;
                if (tick && spi_sck) begin
                    if (bit_cnt_is_7) cnt_rst = 1'b1;
                    else begin
                        sh_out  = 1'b1;
                        cnt_inc = 1'b1;
                    end
                end
            end

            ST_WREN_GAP: begin
                spi_cs_ram_n = 1'b1; // CS alto para fijar WREN
                cnt_inc      = 1'b1;
                if (bit_cnt_gte_3) begin
                    cnt_rst      = 1'b1;
                    sel_out      = SEL_WRITE; // Carga comando 0x02 + Addr
                    ld_shift_out = 1'b1;
                end
            end

            ST_CMD_ADDR: begin
                if (is_flash) spi_cs_flash_n = 1'b0;
                else          spi_cs_ram_n   = 1'b0;
                sck_en       = 1'b1;
                if (tick && spi_sck) begin
                    if (bit_cnt_is_31) begin
                        cnt_rst = 1'b1;
                        if (is_write_op) begin
                            sel_out      = SEL_WDATA; // Carga dato a escribir
                            ld_shift_out = 1'b1;
                        end
                    end else begin
                        sh_out  = 1'b1;
                        cnt_inc = 1'b1;
                    end
                end
            end

            ST_TRANSFER: begin
                if (is_flash) spi_cs_flash_n = 1'b0;
                else          spi_cs_ram_n   = 1'b0;
                sck_en       = 1'b1;
                if (tick) begin
                    if (!spi_sck && !is_write_op) begin
                        shi_in = 1'b1; // Muestreo en flanco de subida
                    end else if (spi_sck) begin
                        if (bit_cnt_is_31) cnt_rst = 1'b1;
                        else begin
                            if (is_write_op) sh_out = 1'b1;
                            cnt_inc = 1'b1;
                        end
                    end
                end
            end

            ST_DESELECT: begin
                spi_cs_flash_n = 1'b1;
                spi_cs_ram_n   = 1'b1;
                cnt_inc        = 1'b1;
                if (bit_cnt_gte_3) cnt_rst = 1'b1;
            end
        endcase
    end
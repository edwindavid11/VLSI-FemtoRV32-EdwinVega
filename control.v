// ============================================================
// control.v
// FSM que implementa el diagrama de flujo:
//   INICIO: PP=0, I=0, A=MD, Load B     -> w_RESET
//   LSBB=0? SI -> saltar suma | NO -> PP=PP+A   -> w_ADD
//   A=A<<1, B=B>>1                       -> w_SH
//   B=0?  NO -> repetir | SI -> DONE
// ============================================================
module CONTROL (
    input  wire clk,
    input  wire rst,
    input  wire INIT,
    input  wire LSBB,   // bit menos significativo de B (desde COMP)
    input  wire W_Z,    // bandera B==0 (desde COMP)
    output reg  w_SH,
    output reg  w_RESET,
    output reg  w_ADD,
    output reg  DONE
);

    localparam S_IDLE  = 2'b00; // espera INIT
    localparam S_OP    = 2'b01; // suma condicional (LSBB=0? )
    localparam S_SHIFT = 2'b10; // A<<1 , B>>1
    localparam S_DONE  = 2'b11; // fin

    reg [1:0] state, next_state;

    // registro de estado
    always @(posedge clk or posedge rst) begin
        if (rst)
            state <= S_IDLE;
        else
            state <= next_state;
    end

    // logica de siguiente estado y salidas (tipo Mealy)
    always @(*) begin
        w_SH     = 1'b0;
        w_RESET  = 1'b0;
        w_ADD    = 1'b0;
        DONE     = 1'b0;
        next_state = state;

        case (state)
            S_IDLE: begin
                if (INIT) begin
                    w_RESET    = 1'b1;   // PP=0, carga A=MD y B
                    next_state = S_OP;
                end
            end

            S_OP: begin
                // LSBB=0? SI -> no sumar | NO(LSBB=1) -> PP=PP+A
                w_ADD      = LSBB;
                next_state = S_SHIFT;
            end

            S_SHIFT: begin
                w_SH       = 1'b1;       // A<<1 , B>>1
                next_state = W_Z ? S_DONE : S_OP;
            end

            S_DONE: begin
                DONE       = 1'b1;
                next_state = INIT ? S_IDLE : S_DONE;
            end

            default: next_state = S_IDLE;
        endcase
    end

endmodule

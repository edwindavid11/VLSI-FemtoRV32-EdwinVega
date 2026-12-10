// ============================================================
// rsr.v
// Registro de corrimiento a la derecha (guarda B).
// LOAD carga el valor paralelo B (w_RESET).
// SHIFT desplaza un bit a la derecha (w_SH).
// ============================================================
module RSR #(
    parameter N = 8
)(
    input  wire            clk,
    input  wire [N-1:0]    B,
    input  wire            SHIFT,
    input  wire            LOAD,
    output reg  [N-1:0]    w_B
);

    always @(posedge clk) begin
        if (LOAD)
            w_B <= B;
        else if (SHIFT)
            w_B <= w_B >> 1;
    end

endmodule

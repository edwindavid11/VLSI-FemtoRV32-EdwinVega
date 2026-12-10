// ============================================================
// lsr.v
// Registro de corrimiento a la izquierda (guarda A / MD).
// LOAD carga el valor paralelo A (w_RESET).
// SHIFT desplaza un bit a la izquierda (w_SH).
// ============================================================
module LSR #(
    parameter N = 8
)(
    input  wire            clk,
    input  wire [N-1:0]    A,
    input  wire            SHIFT,
    input  wire            LOAD,
    output reg  [N-1:0]    w_A
);

    always @(posedge clk) begin
        if (LOAD)
            w_A <= A;
        else if (SHIFT)
            w_A <= w_A << 1;
    end

endmodule

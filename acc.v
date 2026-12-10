// ============================================================
// acc.v
// Acumulador: PP = PP + A
// RESET pone PP en 0 (parte de la inicializacion, w_RESET).
// ADD suma w_A al producto parcial (w_ADD).
// PP tiene el doble de ancho de bits que A/B para no perder
// bits, ya que A ya viene pre-desplazado por LSR.
// ============================================================
module ACC #(
    parameter N = 8
)(
    input  wire                clk,
    input  wire [N-1:0]        w_A,
    input  wire                RESET,
    input  wire                ADD,
    output reg  [2*N-1:0]      PP
);

    always @(posedge clk) begin
        if (RESET)
            PP <= {2*N{1'b0}};
        else if (ADD)
            PP <= PP + {{N{1'b0}}, w_A};
    end

endmodule

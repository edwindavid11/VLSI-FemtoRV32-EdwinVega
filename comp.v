// ============================================================
// comp.v
// Comparador puramente combinacional sobre w_B (valor actual
// del registro RSR):
//   w_Z  = 1 cuando B == 0   (condicion de fin del algoritmo)
//   LSBB = bit menos significativo de B (para decidir si sumar)
// ============================================================
module COMP #(
    parameter N = 8
)(
    input  wire [N-1:0]    w_B,
    output wire            w_Z,
    output wire            LSBB
);

    assign w_Z  = (w_B == {N{1'b0}});
    assign LSBB = w_B[0];

endmodule

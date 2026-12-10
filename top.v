// ============================================================
// top.v
// Multiplicador serie por corrimiento y suma (shift-add)
// Instancia los 5 modulos: CONTROL, LSR, RSR, ACC, COMP
// ============================================================
module top #(
    parameter N = 8
)(
    input  wire            clk,
    input  wire            rst,
    input  wire            INIT,
    input  wire [N-1:0]    A,      // multiplicando (MD) a cargar en LSR
    input  wire [N-1:0]    B,      // multiplicador a cargar en RSR
    output wire            DONE,
    output wire [2*N-1:0]  PP      // producto final
);

    // señales internas (nombres iguales a los del diagrama RTL)
    wire            w_SH;
    wire            w_RESET;
    wire            w_ADD;
    wire            LSBB;
    wire            w_Z;
    wire [N-1:0]    w_A;
    wire [N-1:0]    w_B;

    CONTROL control_inst (
        .clk      (clk),
        .rst      (rst),
        .INIT     (INIT),
        .LSBB     (LSBB),
        .W_Z      (w_Z),
        .w_SH     (w_SH),
        .w_RESET  (w_RESET),
        .w_ADD    (w_ADD),
        .DONE     (DONE)
    );

    LSR #(.N(N)) lsr_inst (
        .clk    (clk),
        .A      (A),
        .SHIFT  (w_SH),
        .LOAD   (w_RESET),
        .w_A    (w_A)
    );

    RSR #(.N(N)) rsr_inst (
        .clk    (clk),
        .B      (B),
        .SHIFT  (w_SH),
        .LOAD   (w_RESET),
        .w_B    (w_B)
    );

    ACC #(.N(N)) acc_inst (
        .clk    (clk),
        .w_A    (w_A),
        .RESET  (w_RESET),
        .ADD    (w_ADD),
        .PP     (PP)
    );

    COMP #(.N(N)) comp_inst (
        .w_B    (w_B),
        .w_Z    (w_Z),
        .LSBB   (LSBB)
    );

endmodule

// XOR GATE ARRAY:
//  Bit Width   :       16bits
//  Complexity  :       Easy-Medium
//  Multi-Bit   :       Yes
//                      sel : b00 XOR mode
//                      sel : b01 XNOR mode
//                      sel : b10 NOT mode
//                      sel : b11 NOT mode
module XOR16 (
    input   wire    [15:0]  IN1x,
    input   wire    [15:0]  IN2x,
    output  wire    [15:0]  OUTx,
    input   wire    [1:0]   SEL
);

    // We need two settings. NOT and XNOR mode
    // for this to work, we will use 2 muxer thats daisy chained.

    // 1st is Direct and Complementary
    wire            [15:0]  Mux1    = SEL[0]    ? ~IN2x     : IN2x;
    // 2nd is Mux1 and constant 0xFFFF for not gate.
    wire            [15:0]  Mux2    = SEL[1]    ? 16'hFFFF  : Mux1;
    assign                  OUTx    = IN1x ^ Mux2;

endmodule
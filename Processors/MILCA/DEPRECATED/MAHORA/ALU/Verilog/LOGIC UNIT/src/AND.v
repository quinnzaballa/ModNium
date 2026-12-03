// AND GATE ARRAY:
//  Bit Width   :       16bits
//  Complexity  :       Basic
//  Multi-Bit   :       No

module AND16 (
    input   wire    [15:0]  IN1x,
    input   wire    [15:0]  IN2x,
    output  wire    [15:0]  OUTx
);
    
    assign                  OUTx = IN1x & IN2x;

endmodule
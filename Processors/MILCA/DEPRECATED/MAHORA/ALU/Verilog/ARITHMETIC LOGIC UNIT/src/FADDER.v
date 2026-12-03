// Full ADDER
// Please check the CFU documentation on gowin site.
module FADDER16 (
    input   wire    [15:0]      INA,
    input   wire    [15:0]      INB,
    input   wire                CIN,
    output  wire                COUT,
    output  wire    [15:0]      SUM
);

    wire            [16:0]      carry;
    assign                      carry[0] = CIN;

    genvar i;
    generate
        for (i = 0; i < 16; i = i + 1) begin : FADDER_MINI
            ALU # (
                .ALU_MODE(0)
            ) u_adder ( 
                .I0(INA[i]), 
                .I1(INB[i]), 
                .I3(1'b0), 
                .CIN(carry[i]), 
                .COUT(carry[i+1]), 
                .SUM(SUM[i]) 
            ); 
        end
    endgenerate

    assign                      COUT    = carry[16];
    
endmodule
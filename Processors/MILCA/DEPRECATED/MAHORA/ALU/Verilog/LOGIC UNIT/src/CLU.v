//  Control Logic Unit
//  Logic Select    :   MDSL : b001 = AND
//                  :   MDSL : b010 = NAND
//                  :   MDSL : b011 = OR
//                  :   MDSL : b100 = NOR
//                  :   MDSL : b101 = XOR
//                  :   MDSL : b110 = XNOR
//                  :   MDSL : b111 = NOT

module CLU (
    input       wire        [2:0]       MDSL,
    output      reg         [6:0]       CLU_o
);
    
    localparam  BUSO_EN     = 7'b000_0001;
    localparam  PMDE        = 7'b000_0010;
    localparam  PXOR        = 7'b000_0100;
    localparam  LGCSEL      = 7'b000_1000;
    localparam  SEL0        = 7'b001_0000;  // XOR MODE
    localparam  SEL1        = 7'b010_0000;  // NOT MODE
    localparam  PSEL        = 7'b100_0000;

    always @(*) begin
        CLU_o = 7'b0;

        case (MDSL)
            3'b000:     CLU_o = 7'b0;
            3'b001:     CLU_o = BUSO_EN;
            3'b010:     CLU_o = BUSO_EN + PXOR + PSEL + SEL1 + PMDE;
            3'b011:     CLU_o = BUSO_EN + LGCSEL;
            3'b100:     CLU_o = BUSO_EN + LGCSEL + PXOR + PSEL + SEL1 + PMDE;
            3'b101:     CLU_o = BUSO_EN + PMDE;
            3'b110:     CLU_o = BUSO_EN + PMDE + SEL0;
            3'b111:     CLU_o = BUSO_EN + PMDE + SEL1;
        endcase
    end

endmodule
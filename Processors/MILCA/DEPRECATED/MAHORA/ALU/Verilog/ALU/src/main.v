module ALU_top ();

    wire [15:0] INx1;
    wire [15:0] INx2;
    wire [15:0] OUTx;
    wire [2:0] MDSL;
    
    LUNIT LUNIT0(
        .BUSA   (INx1),
        .BUSB   (INx2),
        .BUSO   (OUTx),
        .MDSL   (MDSL)
    );
endmodule
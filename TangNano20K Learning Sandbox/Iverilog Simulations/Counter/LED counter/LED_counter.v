module LEDCNT (
    input wire clk,
    output reg [5:0] LED
);

    initial begin
        LED = 6'b0;
    end

    always @ (posedge clk) begin
        LED <= LED + 1'b1;
    end
endmodule
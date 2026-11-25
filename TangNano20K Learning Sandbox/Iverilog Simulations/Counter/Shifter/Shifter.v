module shifter_left (
    input wire shl_clk,
    input wire WE,
    input wire [7:0] d_in,
    output wire [7:0] d_out
);

    reg [7:0] rData = 8'b0;

    always @ (posedge shl_clk or posedge WE) begin
        rData <= !WE ? {rData[6:0], 1'b0} : d_in;
    end

    assign d_out = rData;

endmodule
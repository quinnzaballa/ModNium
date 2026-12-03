module wokwi (
  input   wire  BTN_IN,
  output  wire  OUT
  );

  reg [5:0] rCount = 6'b0;
  wire TRIG_RESET;

  always @ (negedge BTN_IN or posedge TRIG_RESET) begin
    if (TRIG_RESET) begin
      rCount <= 6'b0;
    end else rCount <= rCount + 1'b1;
  end

  assign OUT = |rCount;

endmodule
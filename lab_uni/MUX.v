module MUX(
input sel,
input [4:0] in1, in2,
output reg [4:0] mux_out
);

always@(*)begin
	if(sel) mux_out = in1;
	else mux_out = in2;
  end
endmodule
	



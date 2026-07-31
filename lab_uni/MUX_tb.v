module MUX_tb;
reg [4:0] in1_tb, in2_tb;
reg sel_tb;
wire [4:0]mux_out_tb;

MUX mux_tb(sel_tb,in1_tb,in2_tb,mux_out_tb);
initial
begin
sel_tb=0; in1_tb= 5'b00000; in2_tb= 5'b00000;
#10 sel_tb=0; in1_tb= 5'b00001; in2_tb= 5'b00000;
#10 sel_tb=0; in1_tb= 5'b00000; in2_tb= 5'b00001;
#10 sel_tb=1; in1_tb= 5'b00000; in2_tb= 5'b00001;
#10 sel_tb=1; in1_tb= 5'b00001; in2_tb= 5'b00000;
end
endmodule


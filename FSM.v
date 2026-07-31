module clock_divider(
    input clk_in,reset,
    output reg clk_out,
);
reg [24:0] counter;
always @(posedge clk_in or posedge reset) begin
    if(reset)
        clk_out <= 0;
        counter <= 0;
        else if (counter == 24999999)begin
            counter <= 0;
            clk_out <= ~clk_out;
            else begin
                 counter <= counter+1;
            end
        end
end
endmodule
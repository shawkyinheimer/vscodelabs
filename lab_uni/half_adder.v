module half_adder(
input a,b,
output c,s
);


assign {c,s} = a+b;

endmodule

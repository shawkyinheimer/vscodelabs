module ripple_adder(a,b,cin,s,cout);
input cin;
input[3:0]a,b;
output[3:0]s;
output cout;

wire c1,c2,c3;

// Swap the last two arguments so Carry goes to Carry and Sum goes to Sum
full_adder u1(a[0], b[0], cin, c1, s[0]);
full_adder u2(a[1], b[1], c1, c2, s[1]);
full_adder u3(a[2], b[2], c2, c3, s[2]);
full_adder u4(a[3], b[3], c3, cout, s[3]);

endmodule

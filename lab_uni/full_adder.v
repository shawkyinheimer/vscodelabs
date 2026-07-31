module full_adder(
    input x, y, cin,
    output cout, sum
);
    wire s1, c1, c2;

    // We explicitly tell Verilog which signal goes to which port
    half_adder u1 (.a(x), .b(y), .s(s1), .c(c1));
    half_adder u2 (.a(s1), .b(cin), .s(sum), .c(c2));

    assign cout = c2 | c1;
endmodule
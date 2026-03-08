module adder(input a, input b, input cin, output cout);
wire s;
assign s = a ^ b ^ cin;
assign cout = (a & b) | (a & cin) | (b & cin);
endmodule

module test1;
reg a, b, cin;
wire s, cout;
adder FA(a, b, cin, cout);
initial begin
$dumpfile("p12.vcd");
$dumpvars(0, test1);
a = 1; b = 1; cin = 0;
#5;
a = 1; b = 1; cin = 1;
#5;
a = 0; b = 1; cin = 0;
#5;
#10;
$finish;
end
endmodule
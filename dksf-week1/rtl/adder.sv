module adder #(parameter int W = 4) (
  input  logic [W-1:0] a,
  input  logic [W-1:0] b,
  input  logic         cin,
  output logic [W-1:0] sum,
  output logic         cout
);
  logic [W:0] full;
  assign full = a + b + cin;
  assign sum  = full[W-1:0];
  assign cout = full[W];
endmodule


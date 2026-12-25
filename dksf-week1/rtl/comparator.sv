module comparator #(parameter int W = 4) (
  input  logic [W-1:0] a,
  input  logic [W-1:0] b,
  input  logic         is_signed,
  output logic         lt,
  output logic         eq,
  output logic         gt
);
 // TODO
  assign lt = (is_signed) ? ($signed(a) < $signed(b)) : (a<b);
  assign eq = (a == b);
  assign gt = (is_signed) ? ($signed(a) > $signed(b)) : (a>b);
endmodule

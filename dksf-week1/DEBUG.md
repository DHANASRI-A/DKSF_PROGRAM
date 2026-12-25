BUG 1 : 

~/Desktop/Drkalam/DKSF_PROGRAM/dksf-week1 >> python dksf_check.py

Dr. Kalam Silicon Forge  -  Week 1 self-check
Unleash the Human in You. Bug-free silicon starts with you.

Simulator: iverilog    seed: 1

  FAIL adder       406/1518 checks  ->  0/10 pts
      FAIL W=4 a=0 b=7 cin=1: got cout=1 sum=8, expected cout=0 sum=8
      FAIL W=4 a=0 b=8 cin=0: got cout=1 sum=8, expected cout=0 sum=8
      FAIL W=4 a=0 b=8 cin=1: got cout=1 sum=9, expected cout=0 sum=9
      FAIL W=4 a=0 b=9 cin=0: got cout=1 sum=9, expected cout=0 sum=9
      FAIL W=4 a=0 b=9 cin=1: got cout=1 sum=10, expected cout=0 sum=10
  FAIL mux4        missing file(s): rtl/mux4.sv
  FAIL decoder     missing file(s): rtl/decoder.sv
  FAIL comparator  0/512 checks  ->  0/8 pts
      FAIL is_signed=0 a=0000 (0) b=0000 (0): got lt=0 eq=0 gt=0, expected lt=0 eq=1 gt=0
      FAIL is_signed=0 a=0000 (0) b=0001 (1): got lt=0 eq=0 gt=0, expected lt=1 eq=0 gt=0
      FAIL is_signed=0 a=0000 (0) b=0010 (2): got lt=0 eq=0 gt=0, expected lt=1 eq=0 gt=0
      FAIL is_signed=0 a=0000 (0) b=0011 (3): got lt=0 eq=0 gt=0, expected lt=1 eq=0 gt=0
      FAIL is_signed=0 a=0000 (0) b=0100 (4): got lt=0 eq=0 gt=0, expected lt=1 eq=0 gt=0
  FAIL gate_golf   missing file(s): lib/nand2.sv, rtl/xor_n.sv, rtl/mux2_n.sv, rtl/fa_n.sv
  FAIL tank_level  missing file(s): lib/tank_pkg.sv, rtl/tank_level.sv
  PASS lint        0 warning(s)  ->  15/15 pts
      spec spec/adder.md missing
      spec spec/mux4.md missing
      spec spec/decoder.md missing
      spec spec/comparator.md missing
      spec spec/tank_level.md missing
      code rtl/adder.sv: add a header comment
      code rtl/comparator.sv: TODO left in file
  FAIL specs+code  0/5 specs, 0/2 clean files  ->  0/10 pts
  FAIL debug log   0 complete bug entries (need 2)  ->  0/10 pts  (mentors also review it)
      reflect answer 1 needs at least 10 words
      reflect answer 2 needs at least 10 words
      reflect answer 3 needs at least 10 words
      reflect answer 4 needs at least 10 words
      reflect answer 5: fill in hours as numbers (live, lab, reading)
      forge sign the Forge Code in README.md with your name and date
  FAIL reflection  0/5 answers, Forge Code not signed  ->  0/10 pts

SCORE: 15 / 100
Fix the FAIL lines above, log every bug in DEBUG.md, and run again.
~/Desktop/Drkalam/DKSF_PROGRAM/dksf-week1 >> 



Changes made in adder.sv 

1) logic [W-1:0] full; --> was changed to --> logic [W:0] full;
2) assign cout = full[W-1]; --> was changed to --> assign cout = full[W];

Changes made in comparator.sv 

1)  assign lt = 1'b0; ---> assign lt = (is_signed) ? ($signed(a) < $signed(b)) : (a<b);
2)  assign eq = 1'b0; ---> assign eq = (a == b);
3)  assign gt = 1'b0; ---> assign gt = (is_signed) ? ($signed(a) > $signed(b)) : (a>b);


After the changes 

~/Desktop/Drkalam/DKSF_PROGRAM/dksf-week1 >> python dksf_check.py

Dr. Kalam Silicon Forge  -  Week 1 self-check
Unleash the Human in You. Bug-free silicon starts with you.

Simulator: iverilog    seed: 1

  PASS adder       1518/1518 checks  ->  10/10 pts
  FAIL mux4        missing file(s): rtl/mux4.sv
  FAIL decoder     missing file(s): rtl/decoder.sv
  PASS comparator  512/512 checks  ->  8/8 pts
  FAIL gate_golf   missing file(s): lib/nand2.sv, rtl/xor_n.sv, rtl/mux2_n.sv, rtl/fa_n.sv
  FAIL tank_level  missing file(s): lib/tank_pkg.sv, rtl/tank_level.sv
  PASS lint        0 warning(s)  ->  15/15 pts
      spec spec/adder.md missing
      spec spec/mux4.md missing
      spec spec/decoder.md missing
      spec spec/comparator.md missing
      spec spec/tank_level.md missing
      code rtl/adder.sv: add a header comment
      code rtl/comparator.sv: TODO left in file
  FAIL specs+code  0/5 specs, 0/2 clean files  ->  0/10 pts
  FAIL debug log   0 complete bug entries (need 2)  ->  0/10 pts  (mentors also review it)
      reflect answer 1 needs at least 10 words
      reflect answer 2 needs at least 10 words
      reflect answer 3 needs at least 10 words
      reflect answer 4 needs at least 10 words
      reflect answer 5: fill in hours as numbers (live, lab, reading)
      forge sign the Forge Code in README.md with your name and date
  FAIL reflection  0/5 answers, Forge Code not signed  ->  0/10 pts

SCORE: 33 / 100
Fix the FAIL lines above, log every bug in DEBUG.md, and run again.


## Verification Evidence

### Initial Bug Detection

The screenshot below shows the initial test failures for both the adder and comparator before applying the corrections.

![Initial failures](../Pictures/bug1.png)

### Results After Correction

The screenshot below shows the verification results after correcting both RTL implementations.

![Corrected results](../Pictures/result1.png)


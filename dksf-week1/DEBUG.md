# DKSF Week 1 – Debug Report

## Introduction

The `DEBUG.md` file documents the errors encountered during RTL verification, the changes made to correct them, and the results obtained after applying those changes.

## Initial Verification Errors

During the initial verification, errors were displayed for both the adder and comparator modules, as shown in the picture below.

> [!WARNING]
> Initial verification detected errors in both the adder and comparator modules.

![Initial errors](../Pictures/bug1.png)

## Changes Made

To fix the adder error, I increased the width of the intermediate variable `full` from `W` to `W+1` bits and corrected the carry-out assignment to select the additional bit.

```systemverilog
logic [W:0] full;
assign cout = full[W];
```

In the comparator, I replaced the constant zero assignments with comparison expressions. This implements signed and unsigned less-than and greater-than comparisons, along with equality checking.

```systemverilog
assign lt = (is_signed) ? ($signed(a) < $signed(b)) : (a < b);
assign eq = (a == b);
assign gt = (is_signed) ? ($signed(a) > $signed(b)) : (a > b);
```

## Results After the Changes

After making the above changes, I ran the verification again. Both modules passed all their checks, as shown in the result picture below.

![Results after corrections](../Pictures/result1.png)

> [!IMPORTANT]
> The adder passed 1518/1518 checks, achieving 10/10 points, and the comparator passed 512/512 checks, achieving 8/8 points.

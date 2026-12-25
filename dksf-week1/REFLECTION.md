# Week 1 Reflection

### 1. The hardest bug this week and how I found it

The hardest bug was in the adder carry-out logic. The sum was correct, but the carry-out was incorrect for certain inputs. By checking the intermediate signal width and analysing the failed test cases, I found that the extra carry bit was being lost.

### 2. One system-thinking moment (how my block affects others)

I understood that even a small error in an individual RTL block can affect the behaviour of the larger SoC. For example, an incorrect adder carry-out can affect arithmetic operations performed by the processor.

### 3. One Forge Code value I practised, with an example

I practised ownership by taking responsibility for identifying and correcting the bugs in the adder and comparator instead of relying only on the reported errors. I verified the changes to ensure both modules passed their tests.

### 4. One thing I'd do differently

I would spend more time understanding the expected behaviour and checking boundary cases before making changes. This would help me identify potential RTL issues earlier and reduce debugging time.

### 5. Hours spent

- Live: 4 hours
- Lab: 3 hours
- Reading: 30 minutes

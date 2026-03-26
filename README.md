# Sequential Circuits: Latches

In this lab, you learned about the basic building block of sequential circuits: the latch.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Names
Grace Singpraseuth and Ange Nduwimana

## Summary
In this lab, we learned about latches and how they are used to store data in sequential circuits. Unlike combinational logic, latches can remember a value and only update when enabled. We also implemented a D-latch and used multiple latches to build a small memory system.

## Lab Questions

###  Why can we not just use structural Verilog to implement latches?
Structural Verilog itself isn't good for latches because they need to remember previous values using feedback. You need behavioral code such as "always" blocks to show how the latch stores and updates its value.

### What is the meaning of always @(*) in a sensitivity block?
always @(*) means the block runs whenever any input used inside it changes. It automatically includes all signals which makes it easier and safer to describe combinational logic.

### What importance is memory to digital circuits?
Memory allows circuits to store values over time instead of only reacting to current inputs. This is important for building sequential systems. 

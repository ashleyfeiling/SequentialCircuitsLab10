# Sequential Circuits: Latches

In this lab, you learned about the basic building block of sequential circuits: the latch.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Lab Questions

###  Why can we not just use structural Verilog to implement latches?

You can't rely on structural Verilog to implement latches on a FPGA board because latches require a combinatorial loop (the outputs feeding back into the inputs). 
FPGA synthesis tools will generate an error if it detects an unblocked combinatorial loop because that structure can lead to oscillations or create unpredictable timing issues in the physical hardware. 
By using the behavioral verilog with the always block and the reg keyword you are telling the synthesis tool that you intend for the circuit to have memory. 
The tool will then synthesize this behavior into the dedicated safe memory elements available, such as a Look-Up Table configured as a latch or a Flip-Flop.

### What is the meaning of always @(*) in a sensitivity block?

It's a shorthand way of specifying the sensitivity list for a combinatorial block of logic. 
Ensures that the block behaves exactly like a combinatorial circuit (where the output changes when any input changes). 
Using always @(*) helps prevent the accidental creation of unintended latches, which would occur if you missed including an input signal in a manually specified sensitivity list.

### What importance is memory to digital circuits?

Memory is important to digital circuits because it allows for a system to have state and perform sequential operations. 
Memory elements (latches and flip-flops) allow a system to store values (like an address, a computed result, or an instruction) for later use, even after the original input signals are removed. 
Sequential logic enables synchronization through the use of a clock or an enable signal. 
This ensures that changes happen at specific, well-defined times. 
Memory also allows for control flow which is the system's subsequent actions that can depend on its current or past state.

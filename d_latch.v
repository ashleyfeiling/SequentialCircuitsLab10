module d_latch(
    input D, E,
    output reg Q,
    output NotQ
);

    // NotQ can be a wire if assigned outside the always block with 'assign'

    // Sensitivity List: Changes when D or E change.
    always @(D, E) begin 
        // D-Latch logic: Q follows D only when E is high (enabled).
        // When E is low, Q holds its current value (latch).
        if (E) begin
            Q <= D; // Non-blocking assignment is used for sequential logic
        end
        // If E is 0, Q retains its state (Q <= Q is implicit)
    end

    // The inverted output is a continuous assignment
    assign NotQ = ~Q;
endmodule

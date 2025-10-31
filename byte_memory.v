module byte_memory(
    input [7:0] data,   // 8-bit data input
    input store,        // Store/Enable line
    output [7:0] memory  // 8-bit stored data output (Q)
);
    // Intermediate wires for the Q and ~Q outputs of the individual latches
    wire [7:0] q_out;
    wire [7:0] not_q_out;

    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : bit_latch
            // Instantiate 8 single-bit D-Latches
            d_latch dl_inst (
                .D(data[i]),        // Connect to the i-th bit of the input data
                .E(store),          // All latches share the same Store/Enable line
                .Q(q_out[i]),       // Connect to the i-th bit of the Q output
                .NotQ(not_q_out[i]) // Not used, but required by d_latch module
            );
        end
    endgenerate

    // Connect the Q outputs to the main memory output
    assign memory = q_out;
endmodule
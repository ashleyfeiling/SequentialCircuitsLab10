module top(
    input [15:0] sw,
    input btnC,
    output [15:0] led
);
    // Wire for the 8-bit output of the memory system
    wire [7:0] part2_mem_out;

    // Part 1: Single Bit D-Latch
    // sw[0] -> D, btnC -> E, led[0] -> Q, led[1] -> ~Q
    d_latch part1(
        .D(sw[0]),
        .Q(led[0]),
        .NotQ(led[1]),
        .E(btnC)
    );
    
    // Part 2: Four Byte Memory System
    // sw[15:8] -> Data, sw[7:6] -> Address, btnC -> Store
    // led[15:8] <- Memory Output
    memory_system part2(
        .data(sw[15:8]),
        .addr(sw[7:6]),
        .store(btnC),
        .memory(part2_mem_out)
    );

    // Connect the 8-bit output of the memory system to led[15:8]
    assign led[15:8] = part2_mem_out;

    // The lower bits led[5:2] are unused in this lab and can be grounded (optional)
    assign led[5:2] = 4'b0000;

endmodule
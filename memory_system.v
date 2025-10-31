module memory_system(
    input [7:0] data,   // 8-bit data in
    input store,        // Store/Enable signal
    input [1:0] addr,   // 2-bit address select (0 to 3)
    output reg [7:0] memory  // 8-bit data out (from selected byte)
);

    // Wires for data demultiplexer outputs (data to each byte_memory)
    wire [7:0] data_to_byte[3:0]; 
    // Wires for store/enable demultiplexer outputs (E to each byte_memory)
    wire store_to_byte[3:0]; 
    // Wires for byte_memory outputs (Q from each byte_memory)
    wire [7:0] byte_output[3:0]; 

    // Instantiate 4 byte_memory blocks
    genvar i;
    generate
        for (i = 0; i < 4; i = i + 1) begin : byte_inst
            byte_memory bm_inst (
                .data(data_to_byte[i]), 
                .store(store_to_byte[i]),
                .memory(byte_output[i])
            );
        end
    endgenerate

    // Demultiplexing Data (8-bit wide)
    // Route the input 'data' to the byte selected by 'addr' (sw[7:6]).
    // All other bytes receive 0.
    reg [7:0] data_demux_out_reg[3:0];
    always @(*) begin
        // Default: All outputs are zero
        data_demux_out_reg[0] = 8'h00;
        data_demux_out_reg[1] = 8'h00;
        data_demux_out_reg[2] = 8'h00;
        data_demux_out_reg[3] = 8'h00;
        
        case(addr)
            2'b00: data_demux_out_reg[0] = data; // Byte 0 selected
            2'b01: data_demux_out_reg[1] = data; // Byte 1 selected
            2'b10: data_demux_out_reg[2] = data; // Byte 2 selected
            2'b11: data_demux_out_reg[3] = data; // Byte 3 selected
        endcase
    end
    assign data_to_byte[0] = data_demux_out_reg[0];
    assign data_to_byte[1] = data_demux_out_reg[1];
    assign data_to_byte[2] = data_demux_out_reg[2];
    assign data_to_byte[3] = data_demux_out_reg[3];
    

    // Demultiplexing Store/Enable (1-bit wide)
    // Route the 'store' signal to the Enable line of the selected byte.
    // All other enable lines remain low (0) to latch their state.
    reg store_demux_out_reg[3:0];
    always @(*) begin
        // Default: All outputs are 0 (latch state)
        store_demux_out_reg[0] = 1'b0;
        store_demux_out_reg[1] = 1'b0;
        store_demux_out_reg[2] = 1'b0;
        store_demux_out_reg[3] = 1'b0;

        case(addr)
            2'b00: store_demux_out_reg[0] = store;
            2'b01: store_demux_out_reg[1] = store;
            2'b10: store_demux_out_reg[2] = store;
            2'b11: store_demux_out_reg[3] = store;
        endcase
    end
    assign store_to_byte[0] = store_demux_out_reg[0];
    assign store_to_byte[1] = store_demux_out_reg[1];
    assign store_to_byte[2] = store_demux_out_reg[2];
    assign store_to_byte[3] = store_demux_out_reg[3];


    // Multiplexing Output (8-bit wide)
    // Route the output of the byte selected by 'addr' to the main memory output.
    always @(*) begin
        case(addr)
            2'b00: memory = byte_output[0];
            2'b01: memory = byte_output[1];
            2'b10: memory = byte_output[2];
            2'b11: memory = byte_output[3];
            default: memory = 8'b0; // Should not happen with 2-bit addr
        endcase
    end
    
endmodule

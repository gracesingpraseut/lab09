module memory_system(
    input [7:0] data,
    input store,
    input [1:0] addr,
    output reg [7:0] memory
);
    
    wire [7:0] data0, data1, data2, data3;
    wire store0, store1, store2, store3;
    
    wire [7:0] mem0, mem1, mem2, mem3;
    
    demultiplexer dmx(
        .data(data),
        .store(store),
        .addr(addr),
        .data0(data0),
        .data1(data1),
        .data2(data2),
        .data3(data3),
        .store0(store0),
        .store1(store1),
        .store2(store2),
        .store3(store3)
    );
     
    byte_memory byte0(.data(data0), .store(store0), .memory(mem0));
    byte_memory byte1(.data(data1), .store(store1), .memory(mem1));
    byte_memory byte2(.data(data2), .store(store2), .memory(mem2));
    byte_memory byte3(.data(data3), .store(store3), .memory(mem3));
     
    always @(*) begin
       case (addr)
           2'b00: memory = mem0;
           2'b01: memory = mem1;
           2'b10: memory = mem2;
           2'b11: memory = mem3;
       endcase
    end
    
endmodule

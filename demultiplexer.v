module demultiplexer(
    input [7:0] data,
    input store,
    input [1:0] addr,
    output reg [7:0] data0, data1, data2, data3,
    output reg store0, store1, store2, store3
);

    always @(*) begin   
        data0 = 8'b0;
        data1 = 8'b0;
        data2 = 8'b0;
        data3 = 8'b0;
        
        store0 = 1'b0;
        store1 = 1'b0;
        store2 = 1'b0;
        store3 = 1'b0;
        
        case (addr)
            2'b00: begin
                data0 = data;
                store0 = store;
            end 
            2'b01: begin
                data1 = data;
                store1 = store;
            end 
            2'b10: begin
                data2 = data;
                store2 = store;
            end 
            2'b11: begin
                data3 = data;
                store3 = store;
            end 
        endcase
     end

endmodule

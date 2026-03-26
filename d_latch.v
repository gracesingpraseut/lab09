module d_latch(
    input D,
    input E, 
    output reg Q,
    output NotQ
);
    initial begin
        Q = 1'b0;
    end

    always @(D, E) begin
        if (E)
            Q <= D;
    end
    
    assign NotQ = ~Q;
    
endmodule
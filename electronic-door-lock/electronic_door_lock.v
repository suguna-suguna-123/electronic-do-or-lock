module electronic_door_lock (
    input        clk,
    input        reset,
    input        enter,
    input  [3:0]  password,
    
    output reg   unlock,
    output reg   wrong
);

parameter CORRECT_PASSWORD = 4'b1011;

always @(posedge clk or posedge reset) begin
    if (reset) begin
        unlock <= 1'b0;
        wrong  <= 1'b0;
    end
    else begin
        // Clear status signals
        unlock <= 1'b0;
        wrong  <= 1'b0;

        if (enter) begin
            if (password == CORRECT_PASSWORD)
                unlock <= 1'b1;
            else
                wrong <= 1'b1;
        end
    end
end

endmodule
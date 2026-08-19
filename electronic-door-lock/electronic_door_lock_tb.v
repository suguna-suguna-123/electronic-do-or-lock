`timescale 1ns/1ps

module electronic_door_lock_tb;

reg clk;
reg reset;
reg enter;
reg [3:0] password;

wire unlock;
wire wrong;

electronic_door_lock uut (
    .clk(clk),
    .reset(reset),
    .enter(enter),
    .password(password),
    .unlock(unlock),
    .wrong(wrong)
);

// Clock generation
always #5 clk = ~clk;

initial begin

    $monitor(
        "Time=%0t | Enter=%b | Password=%b | Unlock=%b | Wrong=%b",
        $time,
        enter,
        password,
        unlock,
        wrong
    );

    clk      = 1'b0;
    reset    = 1'b1;
    enter    = 1'b0;
    password = 4'b0000;

    // Reset
    #10;
    reset = 1'b0;

    // Wrong password
    #10;
    password = 4'b0101;
    enter = 1'b1;

    #10;
    enter = 1'b0;

    // Correct password: 1011
    #10;
    password = 4'b1011;
    enter = 1'b1;

    #10;
    enter = 1'b0;

    // Another wrong password
    #10;
    password = 4'b1111;
    enter = 1'b1;

    #10;
    enter = 1'b0;

    #20;

    $finish;

end

endmodule
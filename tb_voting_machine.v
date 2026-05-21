`timescale 1ns/1ps

module tb_voting_machine;

reg clk;
reg reset;

reg mode;

reg [3:0] voter_id;

reg voteA;
reg voteB;
reg voteC;
reg voteD;


wire [7:0] countA;
wire [7:0] countB;
wire [7:0] countC;
wire [7:0] countD;



// Instantiate DUT (Device Under Test)

voting_machine uut(

    .clk(clk),
    .reset(reset),

    .mode(mode),

    .voter_id(voter_id),

    .voteA(voteA),
    .voteB(voteB),
    .voteC(voteC),
    .voteD(voteD),

    .countA(countA),
    .countB(countB),
    .countC(countC),
    .countD(countD)

);


// clock generation

always #5 clk = ~clk;



initial
begin

    // waveform generation

    $dumpfile("dump.vcd");
    $dumpvars(0,tb_voting_machine);

    clk = 0;
    reset = 1;

    mode = 0;

    voter_id = 0;

    voteA = 0;
    voteB = 0;
    voteC = 0;
    voteD = 0;


    // reset

    #15;
    reset = 0;


    // give FSM time:
    // IDLE -> WAIT_FOR_VOTER -> VOTING

    repeat(3) @(posedge clk);


    
    // voter 1 votes A
    

    voter_id = 1;

    voteA = 1;

    repeat(2) @(posedge clk);

    voteA = 0;


    // allow FSM:
    // VOTE_CAST -> LOCK -> WAIT

    repeat(3) @(posedge clk);


    
    // voter1 tries again
    // should reject
    

    voter_id = 1;

    voteB = 1;

    repeat(2) @(posedge clk);

    voteB = 0;

    repeat(3) @(posedge clk);


    
    // voter2 votes C
    

    voter_id = 2;

    voteC = 1;

    repeat(2) @(posedge clk);

    voteC = 0;

    repeat(3) @(posedge clk);


    // tally mode

    mode = 1;

    repeat(2) @(posedge clk);


    $display("Vote Results");
    $display("A=%d",countA);
    $display("B=%d",countB);
    $display("C=%d",countC);
    $display("D=%d",countD);

    #10;

    $finish;

end

endmodule
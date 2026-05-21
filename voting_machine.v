module voting_machine(

    input clk,
    input reset,
    
    input mode, // 0 for voting, 1 for Tally

    input [3:0] voter_id, // 4-bit input for votes (up to 15 candidates)

    input voteA,
    input voteB,
    input voteC,
    input voteD,

    output reg [7:0] countA,  // 8 BITS ALLOW 0 TO 255 VOTES
    output reg [7:0] countB,
    output reg [7:0] countC,
    output reg [7:0] countD
);


// FSM States

parameter IDLE            = 3'b000,
          WAIT_FOR_VOTER  = 3'b001,
          VOTING          = 3'b010,
          VOTE_CAST       = 3'b011,
          LOCK            = 3'b100,
          TALLY           = 3'b101;


reg [2:0] current_state;
reg [2:0] next_state;


reg voted [0:15]; // add memory to stop duplicate voting
                  // for ex: voted[1]=1 (voted); voted[7]=0 (still to vote)

integer i; // for loop variable



// next state logic

always @(*)
begin

    case(current_state)

        IDLE:
            next_state = WAIT_FOR_VOTER;


        WAIT_FOR_VOTER:
        begin
            if(mode == 1)
                next_state = TALLY;
            else
                next_state = VOTING;
        end


        VOTING:
        begin

            if(voted[voter_id]==1)
                next_state = LOCK;

            else if(voteA || voteB || voteC || voteD)
                next_state = VOTE_CAST;

            else
                next_state = VOTING;

        end


        VOTE_CAST:
            next_state = LOCK;


        LOCK:
            next_state = WAIT_FOR_VOTER;


        TALLY:
            next_state = TALLY;


        default:
            next_state = IDLE;

    endcase

end



always @(posedge clk or posedge reset)
begin

    if(reset)
    begin

        current_state <= IDLE;

        countA <= 0;
        countB <= 0;
        countC <= 0;
        countD <= 0;


        // clears all votesr history

        for(i=0;i<16;i=i+1)
            voted[i] <= 0;

    end

    else
    begin

        current_state <= next_state;


        // Vote processing logic

        if(next_state == VOTE_CAST)
        begin

            if(voted[voter_id]==0)
            begin

                if(voteA)
                    countA <= countA + 1;

                else if(voteB)
                    countB <= countB + 1;

                else if(voteC)
                    countC <= countC + 1;

                else if(voteD)
                    countD <= countD + 1;


                // lock this voter

                voted[voter_id] <= 1;

            end

        end

    end

end

endmodule
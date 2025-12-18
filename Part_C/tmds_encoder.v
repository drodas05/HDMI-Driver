`include "tm_choice.v"

module tmds_encoder (
input clk,
input rst,
input [7:0] data_in,
input [1:0] control_in,
input ve_in, // video data enable
output reg[9:0] q_out
);
    reg [4:0] tally;
    wire [8:0] q_m;
    wire [3:0]count;
    reg en1, en2;
    
    assign count = q_m[0] + q_m[1] + q_m[2] + q_m[3] + q_m[4] + q_m[5] + q_m[6] + q_m[7];

    tm_choice tm_choice_inst(.data_in(data_in), .q_m(q_m));

    always@(posedge clk, posedge rst)begin
        if(rst || !ve_in)
            tally <= 0;
        else begin
            if(en1) begin
                if(q_m[8]) 
                    tally <= tally + 8 - count - count; 
                else 
                    tally <= tally + count - 8 + count;
            end
            else begin
                if(en2) 
                    tally <= tally + 2*(q_m[8]) + (8 - count -count);
                else
                   tally <= tally - 2*(~q_m[8]) + (count -8 + count);
            end
        end
    end

    always@(count, tally, q_m, rst, ve_in, control_in)begin
        en1 = 0;
        en2 = 0;

        if(rst)
            q_out = 0;
        else begin
            if(!ve_in) begin
                case (control_in)
                    2'b00: q_out = 10'b1101010100;
                    2'b01: q_out = 10'b0010101011;
                    2'b10: q_out = 10'b0101010100;
                    2'b11: q_out = 10'b1010101011;
                    default: q_out = 0;
                endcase

            end
            else begin
                if(tally == 0 || count == 4)begin
                    q_out[9] = ~q_m[8];
                    q_out[8] = q_m[8];
                    q_out[7:0] =(q_m[8] ? q_m[7:0] : ~q_m[7:0]);
                    en1 = 1;
                end
                else if((!tally[4] && (count > 8 - count)) || (tally[4] && (count < 8 - count))) begin
                    q_out[9] = 1;
                    q_out[8] = q_m[8];
                    q_out[7:0] = ~q_m[7:0];
                    en1 = 0;
                    en2 = 1;
                end
                else begin
                    q_out[9] = 0;
                    q_out[8] = q_m[8];
                    q_out[7:0] = q_m[7:0];
                    en1 = 0;
                    en2 = 0;
                end
            end
        end
    end
endmodule
module tm_choice (
input [7:0] data_in,
output reg [8:0] q_m
);
    wire [3:0]count;
    
    assign count = data_in[0] + data_in[1] + data_in[2] + data_in[3] + data_in[4] + data_in[5] + data_in[6] + data_in[7];

    always@(data_in, count) begin
        q_m[0] = data_in[0];
        if(count > 4 || ((count == 4) && !data_in[0])) begin
            q_m[1] = ~(data_in[1] ^ q_m[0]);
            q_m[2] = ~(data_in[2] ^ q_m[1]);
            q_m[3] = ~(data_in[3] ^ q_m[2]);
            q_m[4] = ~(data_in[4] ^ q_m[3]);
            q_m[5] = ~(data_in[5] ^ q_m[4]);
            q_m[6] = ~(data_in[6] ^ q_m[5]);
            q_m[7] = ~(data_in[7] ^ q_m[6]);
            q_m[8] = 0;
        end
        else begin
            q_m[1] = data_in[1] ^ q_m[0];
            q_m[2] = data_in[2] ^ q_m[1];
            q_m[3] = data_in[3] ^ q_m[2];
            q_m[4] = data_in[4] ^ q_m[3];
            q_m[5] = data_in[5] ^ q_m[4];
            q_m[6] = data_in[6] ^ q_m[5];
            q_m[7] = data_in[7] ^ q_m[6];
            q_m[8] = 1;
        end
    end
endmodule
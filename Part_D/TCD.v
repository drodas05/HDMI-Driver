`include "vram.v"

module timing_and_color_driver(
    input clk,
    input rst,
    output reg activedraw,
    output reg hsync,
    output reg vsync,
    output [2:0] rgb
);
    parameter H_ACTIVE  = 640;
    parameter H_FP = 656;
    parameter H_SYNC = 752;   
    parameter H_BP = 800; 
    parameter V_ACTIVE  = 480;
    parameter V_FP = 490;
    parameter V_SYNC = 492;
    parameter V_BP = 525;

    localparam H_TOTAL = H_BP; //800
    localparam V_TOTAL = V_BP; //525

    //FSM states
    parameter AD = 3'b000;
    parameter H_P = 3'b001;
    parameter HS = 3'b010;
    parameter VS = 3'b011;
    parameter V_P = 3'b100;
    parameter HS_VS = 3'b101;

    reg [9:0]hcounter;
    reg [9:0]vcounter;
    reg [2:0]state, next_state, mem_count;
    reg [13:0]address_m, address_s;
    reg [2:0] h_scale;      
    reg [2:0] v_scale;      
    reg [13:0] row_start;

    vram vram(rgb[2], rgb[1], rgb[0], address_m, clk);

    //hcounter, vcounter
    always@(posedge clk, posedge rst)begin
        if(rst)begin
            hcounter <= 0;
            vcounter <= 0;
        end
        else begin
            if(vcounter == (V_TOTAL-1) && hcounter == (H_TOTAL-1))begin
                hcounter <= 0;
                vcounter <= 0;
            end
            else if(hcounter == (H_TOTAL-1))begin
                hcounter <= 0;
                vcounter <= vcounter + 1;
            end
            else 
                hcounter <= hcounter + 1;
        end
    end

    //FSM sequential
    always@(posedge clk, posedge rst)begin
        if(rst)begin
            state <= 0;
        end
        else 
            state <= next_state;
    end

    //FSM next state
    always@(state, vcounter, hcounter)begin
        next_state = state;
        case (state)

        AD: begin
            if(hcounter == (H_ACTIVE - 1))
                next_state = H_P;
        end

        H_P: begin
            if(hcounter == (H_FP - 1))
                next_state = HS;
            else if(hcounter == (H_TOTAL-1) && vcounter == (V_ACTIVE-1))
                next_state = V_P;
            else if(hcounter == (H_TOTAL-1))
                next_state = AD;
        end

        HS: begin
            if(hcounter == (H_SYNC-1) && vcounter > V_ACTIVE )
                next_state = V_P;
            else if(hcounter == (H_SYNC-1))
                next_state = H_P;
        end

        V_P: begin
            if(hcounter == (H_TOTAL-1) && vcounter == (V_TOTAL-1))
                next_state = AD;
            else if(hcounter == (H_FP-1))
                next_state = HS;
            else if(hcounter == (H_TOTAL-1) && vcounter == (V_FP-1))
                next_state = VS;
        end

        VS: begin
            if(hcounter == (H_FP-1))
                next_state = HS_VS;
            else if(hcounter == (H_TOTAL-1) && vcounter == (V_SYNC-1))
                next_state = V_P;
        end

        HS_VS: begin
            if(hcounter == (H_SYNC-1))
                next_state = VS;
        end
        endcase
    end

    //FSM outputs
    always@(state, vcounter, hcounter)begin
        case(state)

            AD: begin
                activedraw = 1'b1;
                vsync = 1'b0;
                hsync = 1'b0;
                address_s = {vcounter, hcounter};
            end
            
            H_P: begin
                activedraw = 1'b0;
                vsync = 1'b0;
                hsync = 1'b0;
                address_s = 1'b0;
            end

            HS: begin
                activedraw = 1'b0;
                vsync = 1'b0;
                hsync = 1'b1;
                address_s = 1'b0;
            end

            V_P: begin
                activedraw = 1'b0;
                vsync = 1'b0;
                hsync = 1'b0;
                address_s = 1'b0;
            end

            VS: begin
                activedraw = 1'b0;
                vsync = 1'b1;
                hsync = 1'b0;
                address_s = 1'b0;
            end

            HS_VS: begin
                activedraw = 1'b0;
                vsync = 1'b1;
                hsync = 1'b1;
                address_s = 1'b0;
            end
            default: begin
                activedraw = 1'b0;
                vsync = 1'b0;
                hsync = 1'b0;
                address_s = 1'b0;
            end
        endcase
    end

    always @(posedge clk, posedge rst) begin
        if(rst) begin
            address_m <= 0;
            h_scale   <= 0;
            v_scale   <= 0;
            row_start <= 0;
        end
        else begin
            // 1. Reset at the very top-left of the frame
            if(vcounter == 0 && hcounter == 0) begin
                address_m <= 0;
                row_start <= 0;
                h_scale   <= 0;
                v_scale   <= 0;
            end

            // 2. During Active Draw: Horizontal Scaling
            else if(activedraw) begin
                if(h_scale == 4) begin
                    h_scale   <= 0;
                    address_m <= address_m + 1; // Move to next pixel in memory
                end
                else begin
                    h_scale   <= h_scale + 1;
                    // address_m stays the same (Pixel Repetition)
                end
            end

            // 3. End of Active Line: Vertical Scaling
            // We check this right when active draw finishes (hcounter == H_ACTIVE)
            else if(hcounter == H_ACTIVE) begin
                h_scale <= 0; // Reset horizontal scale for next line

                if(v_scale == 4) begin
                    // We have drawn this line 5 times. 
                    // Move to the next logical row in VRAM.
                    v_scale   <= 0;
                    row_start <= address_m; // Update row_start to where we are now
                end
                else begin
                    // We need to draw this SAME line again.
                    v_scale   <= v_scale + 1;
                    address_m <= row_start; // REWIND address to start of current row
                end
            end
        end
    end
/*
    //Memory counter
    always@(posedge clk, posedge rst)begin
        if(rst) begin
            mem_count <= 0;
        end
        else begin
            if(mem_count == 4)begin
                mem_count <= 0;
                address_m <= address_m + 1;
            end
            else
                mem_count <= mem_count + 1;
        end
    end

*/
endmodule
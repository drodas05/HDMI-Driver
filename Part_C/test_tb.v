`timescale 1ns / 1ps

// Συμπερίληψη των modules (αν δεν τα κάνετε compile ξεχωριστά)
// `include "tm_choice.v"
`include "tmds_encoder.v"

module tb_specific_case;

    reg clk;
    reg rst;
    reg [7:0] data_in;
    reg [1:0] control_in;
    reg ve_in;
    wire [9:0] q_out;

    // Instance του Encoder
    tmds_encoder dut (
        .clk(clk),
        .rst(rst),
        .data_in(data_in),
        .control_in(control_in),
        .ve_in(ve_in),
        .q_out(q_out)
    );

    // Γεννήτρια Ρολογιού (100MHz)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        // 1. Αρχικοποίηση
        rst = 1;
        ve_in = 0;
        data_in = 0;
        control_in = 0;
        
        #20;
        rst = 0; // Απενεργοποίηση Reset
        
        // 2. Ρύθμιση Σεναρίου
        @(negedge clk); // Περιμένουμε την κάθοδο του ρολογιού
        
        // Ενεργοποίηση Video Enable
        ve_in = 1; 
        
        // Είσοδος δεδομένων: 8'h03 (δυαδικό 00000011)
        // Αυτό θα παράγει q_m = 1_0000_0101 (XOR επειδή bits < 4 και LSB=1)
        data_in = 8'h03; 

        // 3. Βίαιη ανάθεση του Tally στο -2
        // Χρησιμοποιούμε το όνομα του instance (dut) για να πειράξουμε το register
        // ΠΡΟΣΟΧΗ: Το tally πρέπει να έχει δηλωθεί ως signed στο module σας!
        dut.tally = -8'sd2; 

        // Εμφάνιση κατάστασης ΠΡΙΝ το ρολόι
        $display("--------------------------------------------------");
        $display("SCENARIO START:");
        $display("Input Data : %h (expects q_m = 1_0000_0101)", data_in);
        $display("Forced Tally: %d", dut.tally);
        
        // 4. Εκτέλεση Κύκλου
        @(posedge clk); // Το DUT επεξεργάζεται τα δεδομένα εδώ
        #1; // Μικρή καθυστέρηση για να ενημερωθούν τα signals

        // 5. Έλεγχος Αποτελεσμάτων
        $display("--------------------------------------------------");
        $display("RESULTS:");
        $display("Output (q_out): %b (Binary)", q_out);
        $display("New Tally     : %d", dut.tally);
        $display("--------------------------------------------------");

        // 6. Ανάλυση Σωστού/Λάθους
        // Αναμενόμενο: 
        // q_m = 1_0000_0101 (2 άσοι, 6 μηδενικά -> N1=2, N0=6)
        // Tally < 0 (-2) ΚΑΙ N0 > N1 (6 > 2) -> Χρειαζόμαστε Invert (Correction)
        // q_out[9] = 1 (inverted)
        // q_out[8] = 1 (qm[8])
        // q_out[7:0] = ~00000101 = 11111010
        // Αναμενόμενο Output: 11_1111_1010
        
        if (q_out == 10'b1111111010) 
            $display("TEST PASS: Output matches expected inversion.");
        else 
            $display("TEST FAIL: Output is wrong. Expected 11_1111_1010");

        // Αναμενόμενο Tally:
        // Tally_new = Tally_old + 2*qm[8] + (N0 - N1)
        // Tally_new = -2 + 2 + (6 - 2) = -2 + 2 + 4 = 4
        if (dut.tally == 4)
            $display("TALLY PASS: New tally is 4.");
        else
            $display("TALLY FAIL: Expected 4, got %d.", dut.tally);

        $finish;
    end

endmodule
// File: seq_detector_var.v
// Runtime-configurable Sequence Detector (Moore FSM with overlap)

module seq_detector_var #(
    parameter MAX_LEN = 16   // Maximum supported length
)(
    input  wire clk,
    input  wire rst_n,

    // Runtime programmable sequence
    input  wire [$clog2(MAX_LEN):0] seq_len,      // actual length (e.g., 4)
    input  wire [MAX_LEN-1:0]       seq_bits,     // sequence bits (e.g., 1011)

    input  wire din,          // serial input stream
    output reg  detected      // goes high when sequence is found
);

    reg [$clog2(MAX_LEN):0] state;  // FSM state index

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state    <= 0;
            detected <= 0;
        end else begin
            detected <= 0;

            if (din == seq_bits[state]) begin
                state <= state + 1;
                if (state == seq_len-1) begin
                    detected <= 1;   // Sequence found
                    state    <= 0;   // Restart (overlap supported)
                end
            end else begin
                // Mismatch: restart depending on first bit
                if (din == seq_bits[0])
                    state <= 1;
                else
                    state <= 0;
            end
        end
    end

endmodule

// ws2812 Controller, takes 27mhz base clock.

// Flaws: 
//  * Enable port might be hard to time if you arent careful.

// How to operate:
//  1. Load the data first into your 24bit shift register.
//  2.1 After you load the data, you must wait 10clocks before pulling the ena port to high.
//  2.2 Pull the ena pin low after 10clocks pass if you want to perform one shot 24bit bitstream;
//  2.3 Otherwise, pull it high if you want to stream multiple of 24bit for multiple ws2812 led.
//  3.1 The eos goes high if its sending its last bit, this is your chance to either load a new data or just let it go;
//  3.2 if you ever do plan to create a daisy chain, load the new data while eos is high, while ena is high indefinetly. eos is your signal to latch the new data.

// Tolerance check:
// (1 / 8e5)/(1 / 27e6) = 33.75 round it; thats 34 steps. ws2812 accepts ±600nS of tolerance on its transfer time
// 34 * (1 / 27e6) = 1.259uS or 794,281Hz; Check for tolerance.
// 1.259uS - 1.25uS = 9nS. within tolerance.

// Step need to complete T0H or T1H

// T0H = 0.35uS ±150nS
// 1. 0.35uS / (1 / 27e6) = 9.45 (steps), round to 9 (steps)
// 2. 9 * (1 / 27e6) = 0.333uS
// 3. 0.35uS - 0.333uS = 17nS. within tolerance
// F. T0H = 9(steps)

// T1H = 0.7uS ±150nS
// 1. 0.7uS / (1 / 27e6) = 18.9 (steps), round to 19 (steps)
// 2. 19 * (1 / 27e6) = 0.703uS
// 3. 0.703uS - 0.7uS = 3nS. within tolerance
// F. T1H = 19(steps)

module ws2812_ct #(
    parameter integer T_period = 34,
    parameter integer T_period_reg_bit = 6,
    parameter integer T0H = 9,
    parameter integer T1H = 19
) (
    input wire clk_27m,     // base frequency
    input wire d_in,        // d_in 1bit
    input wire ena,         // pull this port high to start bitstreaming; this is a latched signal, pulling this low mid bitsream will not terminate it. keep it high to keep streaming
    output reg d_out,       // Connect to ws2812 data pin.
    output reg shift,      // shift now signal.
    output reg eos         // end of stream, goes high if the bit 24 is being processed. this is high during T_high. goes low the moment T_low (note T_high/low is referenced to 800khz).
);

    // What it must do?
    // 1. It must snapshot the d_in every bit period, this is sampled when shift goes low
    // 2. It must track the base clock to turn it to 800khz, using counter register.
    // 3. It must track its bit count, which is 24bits.
    // 4. Pull eos high at 24th bit to indicate that its writing the last bit.

    // Inital data for simulator.
    initial begin
        d_out   = 1'b0;
        shift   = 1'b0;
        eos     = 1'b0;
    end
        

    // Locals
    reg     [T_period_reg_bit-1:0]      rCount      = {T_period_reg_bit{1'b0}};   // Count register
    reg     [4:0]                       bCount      = 0;                          // Bit counter
    wire    [T_period_reg_bit-1:0]      snapshot   = d_in ? T1H : T0H;
    reg                                 isRunning   = 0;

    always @(posedge clk_27m) begin
        if (ena) begin
            isRunning = 1;
        end

        // run if isRunning is set.
        if (isRunning) begin
            // check if bit count is 24
            if (bCount == 24) begin
                // reset rCount, bCount, isRunning, snapshot
                rCount <= {T_period_reg_bit{1'b0}};
                bCount <= {T_period_reg_bit{1'b0}};
                isRunning = 0;
                d_out = 0;
                eos = 1'b0;

            end else begin

                // check register clock count
                if (rCount == (T_period - 1)) begin
                    rCount <= {T_period_reg_bit{1'b0}};
                    bCount <= bCount + 1'b1;

                end else if (rCount < snapshot) begin
                    d_out = 1'b1;
                    rCount <= rCount + 1'b1;

                end else begin
                    d_out = 1'b0;
                    rCount <= rCount + 1'b1;

                    if (!eos) begin
                        if (rCount > (T_period - 10)) shift = 1'b1;
                        if (rCount > (T_period - 5)) shift = 1'b0;
                    end
                    
                end

                if (bCount == 23) begin
                    eos = 1'b1;
                end

            end

        end 

    end


endmodule
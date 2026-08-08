`timescale 1ns/1ps

module online_banking_tb;

    reg clk;
    reg reset;

    reg deposit_en;
    reg withdraw_en;
    reg balance_en;

    reg [15:0] amount;

    wire [31:0] balance;
    wire transaction_success;
    wire insufficient_balance;

    // Instantiate banking system
    online_banking uut (
        .clk(clk),
        .reset(reset),
        .deposit_en(deposit_en),
        .withdraw_en(withdraw_en),
        .balance_en(balance_en),
        .amount(amount),
        .balance(balance),
        .transaction_success(transaction_success),
        .insufficient_balance(insufficient_balance)
    );

    // Clock generation
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    // Waveform generation
    initial begin
        $dumpfile("online_banking.vcd");
        $dumpvars(0, online_banking_tb);
    end

    // Monitor
    initial begin
        $monitor(
            "Time=%0t | Deposit=%b | Withdraw=%b | Balance_Inquiry=%b | Amount=%d | Balance=%d | Success=%b | Insufficient=%b",
            $time,
            deposit_en,
            withdraw_en,
            balance_en,
            amount,
            balance,
            transaction_success,
            insufficient_balance
        );
    end

    initial begin

        // Initial values
        reset = 1'b1;
        deposit_en = 1'b0;
        withdraw_en = 1'b0;
        balance_en = 1'b0;
        amount = 16'd0;

        // Reset
        #12;
        reset = 1'b0;

        // --------------------------------
        // Test 1: Deposit 1000
        // --------------------------------
        #10;
        deposit_en = 1'b1;
        amount = 16'd1000;

        #10;
        deposit_en = 1'b0;
        amount = 16'd0;

        // --------------------------------
        // Test 2: Deposit 500
        // --------------------------------
        #10;
        deposit_en = 1'b1;
        amount = 16'd500;

        #10;
        deposit_en = 1'b0;
        amount = 16'd0;

        // --------------------------------
        // Test 3: Balance inquiry
        // --------------------------------
        #10;
        balance_en = 1'b1;

        #10;
        balance_en = 1'b0;

        // --------------------------------
        // Test 4: Withdraw 300
        // --------------------------------
        #10;
        withdraw_en = 1'b1;
        amount = 16'd300;

        #10;
        withdraw_en = 1'b0;
        amount = 16'd0;

        // --------------------------------
        // Test 5: Withdraw 2000
        // Should fail
        // --------------------------------
        #10;
        withdraw_en = 1'b1;
        amount = 16'd2000;

        #10;
        withdraw_en = 1'b0;
        amount = 16'd0;

        // --------------------------------
        // Test 6: Deposit 1000
        // --------------------------------
        #10;
        deposit_en = 1'b1;
        amount = 16'd1000;

        #10;
        deposit_en = 1'b0;
        amount = 16'd0;

        #20;

        $finish;

    end

endmodule
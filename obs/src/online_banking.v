module online_banking (
    input  wire        clk,
    input  wire        reset,

    input  wire        deposit_en,
    input  wire        withdraw_en,
    input  wire        balance_en,

    input  wire [15:0] amount,

    output reg  [31:0] balance,
    output reg         transaction_success,
    output reg         insufficient_balance
);

    always @(posedge clk or posedge reset) begin

        if (reset) begin
            balance              <= 32'd0;
            transaction_success  <= 1'b0;
            insufficient_balance <= 1'b0;
        end

        else begin

            // Default outputs
            transaction_success  <= 1'b0;
            insufficient_balance <= 1'b0;

            // Deposit operation
            if (deposit_en) begin
                balance <= balance + amount;
                transaction_success <= 1'b1;
            end

            // Withdrawal operation
            else if (withdraw_en) begin

                if (amount <= balance) begin
                    balance <= balance - amount;
                    transaction_success <= 1'b1;
                end

                else begin
                    balance <= balance;
                    insufficient_balance <= 1'b1;
                end

            end

            // Balance inquiry
            else if (balance_en) begin
                balance <= balance;
            end

        end

    end

endmodule
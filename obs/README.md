# Online Banking System Using Verilog

## 📌 Project Overview

This project implements a simple Online Banking System using Verilog HDL.

The system is an educational digital-design model that demonstrates basic banking operations such as depositing money, withdrawing money, and checking the account balance.

The project uses sequential logic and is verified using a Verilog testbench and waveform simulation.

> **Note:** This project is intended for educational and simulation purposes only. It is not a real banking application and does not implement real-world authentication, encryption, networking, or financial security.

## 🎯 Objective

The objectives of this project are:

* To design a simple banking controller using Verilog HDL.
* To implement deposit operations.
* To implement withdrawal operations.
* To maintain an account balance.
* To detect insufficient balance.
* To implement balance inquiry.
* To create a Verilog testbench.
* To verify the design using simulation.

## ⚙️ Features

The system supports:

* Deposit
* Withdrawal
* Balance inquiry
* Transaction success indication
* Insufficient balance detection
* Reset operation
* 32-bit account balance

## 🔌 Inputs

| Signal        |  Width | Description             |
| ------------- | -----: | ----------------------- |
| `clk`         |  1-bit | Clock signal            |
| `reset`       |  1-bit | Resets the account      |
| `deposit_en`  |  1-bit | Enables deposit         |
| `withdraw_en` |  1-bit | Enables withdrawal      |
| `balance_en`  |  1-bit | Enables balance inquiry |
| `amount`      | 16-bit | Transaction amount      |

## 📤 Outputs

| Signal                 |  Width | Description                      |
| ---------------------- | -----: | -------------------------------- |
| `balance`              | 32-bit | Current account balance          |
| `transaction_success`  |  1-bit | Indicates successful transaction |
| `insufficient_balance` |  1-bit | Indicates insufficient funds     |

## 🧠 Working Principle

### Deposit

When `deposit_en` is HIGH:

```text
New Balance = Old Balance + Amount
```

Example:

```text
Old Balance = ₹1000
Deposit     = ₹500

New Balance = ₹1500
```

The `transaction_success` signal becomes HIGH.

### Withdrawal

When `withdraw_en` is HIGH, the requested amount is compared with the current balance.

If sufficient funds are available:

```text
New Balance = Old Balance - Amount
```

Otherwise, the balance remains unchanged and:

```text
insufficient_balance = 1
```

### Balance Inquiry

When `balance_en` is HIGH, the current balance is maintained and can be observed during simulation.

## 📊 Transaction Examples

| Operation | Amount | Result               |
| --------- | -----: | -------------------- |
| Deposit   |  ₹1000 | Balance = ₹1000      |
| Deposit   |   ₹500 | Balance = ₹1500      |
| Withdraw  |   ₹300 | Balance = ₹1200      |
| Withdraw  |  ₹2000 | Transaction rejected |
| Deposit   |  ₹1000 | Balance = ₹2200      |

## 📁 Project Structure

```text
online-banking-system-verilog/
│
├── README.md
├── src/
│   └── online_banking.v
├── tb/
│   └── online_banking_tb.v
└── simulation/
    └── waveform.png
```

## 🧪 Testbench

The testbench verifies:

1. Reset operation.
2. Deposit of ₹1000.
3. Deposit of ₹500.
4. Balance inquiry.
5. Withdrawal of ₹300.
6. Withdrawal of ₹2000 with insufficient balance.
7. Deposit of ₹1000.

### Expected Balance

```text
Reset       → ₹0
Deposit 1000 → ₹1000
Deposit 500  → ₹1500
Withdraw 300 → ₹1200
Withdraw 2000 → Rejected
Deposit 1000 → ₹2200
```

## 💻 Simulation

The project can be simulated using:

* Icarus Verilog
* GTKWave
* ModelSim
* Vivado

### Compile

```bash
iverilog -o banking_sim src/online_banking.v tb/online_banking_tb.v
```

### Run

```bash
vvp banking_sim
```

The testbench generates:

```text
online_banking.vcd
```

### Open Waveform

```bash
gtkwave online_banking.vcd
```

## 📈 Simulation Waveform

Capture the waveform from GTKWave and save it as:

```text
simulation/waveform.png
```

The waveform should contain:

```text
clk
reset
deposit_en
withdraw_en
balance_en
amount
balance
transaction_success
insufficient_balance
```

The waveform should show the balance increasing during successful deposits and decreasing during successful withdrawals.

## 📚 Concepts Used

* Verilog HDL
* Sequential logic
* Registers
* Arithmetic operations
* Conditional statements
* Clock and reset
* Transaction control
* Testbench
* Functional verification
* Waveform simulation

## 🚀 Future Improvements

For an academic extension, the project could add:

* Multiple user accounts
* Account-number selection
* PIN verification
* Transaction history
* Transfer between simulated accounts
* Daily withdrawal limits
* ATM interface
* FSM-based transaction controller
* FPGA implementation

Real banking systems require substantially more security, authentication, error handling, and protected data management than this educational RTL model.

## 👩‍💻 Author

Dharani

## 📜 License

This project is created for educational and academic purposes.

# 8:1 Multiplexer Using Verilog HDL

## 📌 Project Description

An **8:1 Multiplexer (MUX)** is a combinational logic circuit that selects one of eight input signals and transfers the selected input to a single output.

This project implements an **8:1 Multiplexer using Verilog HDL**. It has eight data inputs, three select inputs, and one output.

The three select inputs provide eight possible combinations, allowing one of the eight data inputs to be selected.

## 🔌 Inputs and Output

### Data Inputs

* `I0` – First data input
* `I1` – Second data input
* `I2` – Third data input
* `I3` – Fourth data input
* `I4` – Fifth data input
* `I5` – Sixth data input
* `I6` – Seventh data input
* `I7` – Eighth data input

### Select Inputs

* `S2` – Most significant select bit
* `S1` – Select bit
* `S0` – Least significant select bit

### Output

* `Y` – Multiplexer output

## ⚙️ Working Principle

The three select inputs determine which data input is connected to the output.

| S2 | S1 | S0 | Selected Input | Output |
| -- | -- | -- | -------------- | ------ |
| 0  | 0  | 0  | I0             | Y = I0 |
| 0  | 0  | 1  | I1             | Y = I1 |
| 0  | 1  | 0  | I2             | Y = I2 |
| 0  | 1  | 1  | I3             | Y = I3 |
| 1  | 0  | 0  | I4             | Y = I4 |
| 1  | 0  | 1  | I5             | Y = I5 |
| 1  | 1  | 0  | I6             | Y = I6 |
| 1  | 1  | 1  | I7             | Y = I7 |

### Selection

```text
S2 S1 S0 = 000 → Y = I0
S2 S1 S0 = 001 → Y = I1
S2 S1 S0 = 010 → Y = I2
S2 S1 S0 = 011 → Y = I3
S2 S1 S0 = 100 → Y = I4
S2 S1 S0 = 101 → Y = I5
S2 S1 S0 = 110 → Y = I6
S2 S1 S0 = 111 → Y = I7
```

## 🧮 Logic Equation

```text
Y = S2'S1'S0'I0 + S2'S1'S0I1
  + S2'S1S0'I2 + S2'S1S0I3
  + S2S1'S0'I4 + S2S1'S0I5
  + S2S1S0'I6 + S2S1S0I7
```

## 💻 Verilog Design

File: `src/mux_8to1.v`

```verilog
module mux_8to1 (
    input I0,
    input I1,
    input I2,
    input I3,
    input I4,
    input I5,
    input I6,
    input I7,
    input S2,
    input S1,
    input S0,
    output Y
);

    assign Y = (~S2 & ~S1 & ~S0 & I0) |
               (~S2 & ~S1 &  S0 & I1) |
               (~S2 &  S1 & ~S0 & I2) |
               (~S2 &  S1 &  S0 & I3) |
               ( S2 & ~S1 & ~S0 & I4) |
               ( S2 & ~S1 &  S0 & I5) |
               ( S2 &  S1 & ~S0 & I6) |
               ( S2 &  S1 &  S0 & I7);

endmodule
```

## 🧪 Testbench

File: `testbench/mux_8to1_tb.v`

The testbench verifies all eight select combinations. Two different sets of input data are applied to confirm that the output correctly follows the selected input.

```verilog
`timescale 1ns/1ps

module mux_8to1_tb;

    reg I0;
    reg I1;
    reg I2;
    reg I3;
    reg I4;
    reg I5;
    reg I6;
    reg I7;

    reg S2;
    reg S1;
    reg S0;

    wire Y;

    // Instantiate 8:1 Multiplexer
    mux_8to1 uut (
        .I0(I0),
        .I1(I1),
        .I2(I2),
        .I3(I3),
        .I4(I4),
        .I5(I5),
        .I6(I6),
        .I7(I7),
        .S2(S2),
        .S1(S1),
        .S0(S0),
        .Y(Y)
    );

    initial begin

        // Generate waveform
        $dumpfile("simulation/waveform.vcd");
        $dumpvars(0, mux_8to1_tb);

        // First input pattern
        I0 = 0;
        I1 = 1;
        I2 = 0;
        I3 = 1;
        I4 = 0;
        I5 = 1;
        I6 = 0;
        I7 = 1;

        // Select I0
        S2 = 0; S1 = 0; S0 = 0;
        #10;

        // Select I1
        S2 = 0; S1 = 0; S0 = 1;
        #10;

        // Select I2
        S2 = 0; S1 = 1; S0 = 0;
        #10;

        // Select I3
        S2 = 0; S1 = 1; S0 = 1;
        #10;

        // Select I4
        S2 = 1; S1 = 0; S0 = 0;
        #10;

        // Select I5
        S2 = 1; S1 = 0; S0 = 1;
        #10;

        // Select I6
        S2 = 1; S1 = 1; S0 = 0;
        #10;

        // Select I7
        S2 = 1; S1 = 1; S0 = 1;
        #10;

        // Second input pattern
        I0 = 1;
        I1 = 0;
        I2 = 1;
        I3 = 0;
        I4 = 1;
        I5 = 0;
        I6 = 1;
        I7 = 0;

        // Select I0
        S2 = 0; S1 = 0; S0 = 0;
        #10;

        // Select I1
        S2 = 0; S1 = 0; S0 = 1;
        #10;

        // Select I2
        S2 = 0; S1 = 1; S0 = 0;
        #10;

        // Select I3
        S2 = 0; S1 = 1; S0 = 1;
        #10;

        // Select I4
        S2 = 1; S1 = 0; S0 = 0;
        #10;

        // Select I5
        S2 = 1; S1 = 0; S0 = 1;
        #10;

        // Select I6
        S2 = 1; S1 = 1; S0 = 0;
        #10;

        // Select I7
        S2 = 1; S1 = 1; S0 = 1;
        #10;

        $finish;

    end

    // Display simulation values
    initial begin
        $monitor("Time=%0t | S2=%b S1=%b S0=%b | I0=%b I1=%b I2=%b I3=%b I4=%b I5=%b I6=%b I7=%b | Y=%b",
                 $time, S2, S1, S0,
                 I0, I1, I2, I3, I4, I5, I6, I7, Y);
    end

endmodule
```

## ▶️ Simulation

This project can be simulated using **Icarus Verilog** and **GTKWave**.

### Step 1: Compile

From the project directory:

```bash
iverilog -o mux_8to1_sim src/mux_8to1.v testbench/mux_8to1_tb.v
```

### Step 2: Run Simulation

```bash
vvp mux_8to1_sim
```

The simulation generates:

```text
simulation/waveform.vcd
```

### Step 3: View Waveform

Open the waveform using GTKWave:

```bash
gtkwave simulation/waveform.vcd
```

Add these signals:

```text
I0
I1
I2
I3
I4
I5
I6
I7
S2
S1
S0
Y
```

## 📈 Expected Simulation

For the first input pattern:

```text
I0 = 0
I1 = 1
I2 = 0
I3 = 1
I4 = 0
I5 = 1
I6 = 0
I7 = 1
```

The output should be:

```text
S2 S1 S0 = 000 → Y = 0
S2 S1 S0 = 001 → Y = 1
S2 S1 S0 = 010 → Y = 0
S2 S1 S0 = 011 → Y = 1
S2 S1 S0 = 100 → Y = 0
S2 S1 S0 = 101 → Y = 1
S2 S1 S0 = 110 → Y = 0
S2 S1 S0 = 111 → Y = 1
```

For the second input pattern:

```text
I0 = 1
I1 = 0
I2 = 1
I3 = 0
I4 = 1
I5 = 0
I6 = 1
I7 = 0
```

The output should be:

```text
S2 S1 S0 = 000 → Y = 1
S2 S1 S0 = 001 → Y = 0
S2 S1 S0 = 010 → Y = 1
S2 S1 S0 = 011 → Y = 0
S2 S1 S0 = 100 → Y = 1
S2 S1 S0 = 101 → Y = 0
S2 S1 S0 = 110 → Y = 1
S2 S1 S0 = 111 → Y = 0
```

## 📋 Expected Output

```text
S2 S1 S0 | I0 I1 I2 I3 I4 I5 I6 I7 | Y
----------------------------------------
 0  0  0 |  0  1  0  1  0  1  0  1 | 0
 0  0  1 |  0  1  0  1  0  1  0  1 | 1
 0  1  0 |  0  1  0  1  0  1  0  1 | 0
 0  1  1 |  0  1  0  1  0  1  0  1 | 1
 1  0  0 |  0  1  0  1  0  1  0  1 | 0
 1  0  1 |  0  1  0  1  0  1  0  1 | 1
 1  1  0 |  0  1  0  1  0  1  0  1 | 0
 1  1  1 |  0  1  0  1  0  1  0  1 | 1
```

## 🛠️ Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* Git
* GitHub

## 🎯 Applications

8:1 Multiplexers are commonly used in:

* Data selection
* Data routing
* Processor datapaths
* Digital switching systems
* Communication systems
* Control circuits
* Arithmetic and logic circuits
* Digital system design

## ✅ Conclusion

The **8:1 Multiplexer** was successfully designed and verified using Verilog HDL. The testbench checks all eight possible select combinations and confirms that the output `Y` correctly follows the selected input from `I0` to `I7`.

The simulation waveform provides a visual representation of the relationship between the eight data inputs, three select inputs, and the output.

## 👨‍💻 Author

**Your Name**

GitHub: **Your GitHub Username**

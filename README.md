# 🔷 Write Verilog: Simulated Digital Controller (Task 02)

> VLSI Design Internship | SWYNEX | Verilog HDL | Digital Logic Design

This project implements a simulated digital controller using Verilog HDL and supplied synthetic practice data. It demonstrates Verilog coding, digital logic implementation, testbench development and functional verification.

---

## 🟦 1. INTRODUCTION

The main objective of this project is to design and implement a simple digital controller using Verilog Hardware Description Language (HDL).

The controller uses four 1-bit inputs: Reset, Enable, Input A and Input B. Based on these inputs, it generates a single output Y. The design is tested using a Verilog testbench to verify its functionality.

---

## 🟦 2. OBJECTIVE

- To understand basic Verilog HDL programming.
- To implement a digital controller using Boolean logic.
- To develop a synthesizable Verilog module.
- To verify the design using a testbench.
- To compare expected and observed outputs.

---

## 🟦 3. INPUT AND OUTPUT SPECIFICATION

**Input Signals:**

| Input | Description | Bits |
|---|---|---|
| reset | Reset control | 1 |
| enable | Enable control | 1 |
| input_a | Input signal A | 1 |
| input_b | Input signal B | 1 |

**Output Signal:**

| Output | Description | Bits |
|---|---|---|
| y | Controller output | 1 |

---

## 🟦 4. BOOLEAN LOGIC EQUATION

The Boolean equation used in this project is:

```text
y = (~reset) & enable & input_a & input_b
```

The output becomes HIGH only when Reset = 0, Enable = 1, Input A = 1 and Input B = 1.

---

## 🟦 5. VERILOG DESIGN IMPLEMENTATION

The digital controller is implemented using Verilog HDL.

**Design file:** `digital_controller.v`

```verilog
module digital_controller (
    input wire reset,
    input wire enable,
    input wire input_a,
    input wire input_b,
    output wire y
);

assign y = (~reset) & enable & input_a & input_b;

endmodule
```

---

## 🟦 6. TESTBENCH IMPLEMENTATION

A Verilog testbench is created to apply input combinations and check the controller output.

**Testbench file:** `tb_digital_controller.v`

The testbench verifies all 16 binary input combinations and additional simulation cases for unknown and high-impedance inputs.

---

## 🟦 7. SIMULATION PROCEDURE

1. Create the Verilog design module.
2. Create the testbench file.
3. Compile both files using a Verilog simulator.
4. Run the simulation.
5. Observe the output values.
6. Compare the expected and observed results.
7. Save the simulation log and screenshot.

---

## 🟦 8. VALIDATION AND VERIFICATION

The design is checked using the supplied 16 practice records.

| Test Case | Expected Output |
|---|---:|
| T01 | 0 |
| T08 | 1 |
| T16 | 0 |

The remaining input combinations are also checked to confirm the Boolean logic.

Validation results are recorded in `validation-results.csv`.

---

## 🟦 9. TOOLS USED

- Verilog HDL
- Icarus Verilog
- GitHub
- CSV files for practice data and validation

---

## 🟦 10. PROJECT FILES

- `README.md` – Project explanation and instructions.
- `digital_controller.v` – Verilog design source code.
- `tb_digital_controller.v` – Verilog testbench.
- `practice_data.csv` – 16 practice input records.
- `data_dictionary.csv` – Input field descriptions.
- `validation-template.csv` – Validation test template.
- `validation-results.csv` – Expected and observed results.
- `test-log.txt` – Simulation execution log.
- `simulation-screenshot.png` – Simulation evidence.

---

## 🟦 11. EXPECTED OUTPUT

The controller output Y should be HIGH only when:

- Reset = 0
- Enable = 1
- Input A = 1
- Input B = 1

For all other binary input combinations, the output should be LOW.

---

## 🟦 12. CONCLUSION

The simulated digital controller was designed using Verilog HDL. The project demonstrates basic digital logic implementation, testbench development and functional verification. It provides practical experience in Verilog-based digital design as part of the SWYNEX VLSI Design Internship.

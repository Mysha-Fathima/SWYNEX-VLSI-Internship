<h1 align="center">🔌 Task 2: Write Verilog</h1>

<p align="center">
  <img src="https://img.shields.io/badge/Task-2%20Write%20Verilog-blue?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Tool-Icarus%20Verilog-orange?style=for-the-badge" />
</p>

## 📌 What I did
I turned my Task 1 truth table into a small synthesizable Verilog module and checked it with a testbench. This is a practice project with synthetic data.

## 🔁 Workflow
```mermaid
flowchart LR
    A["Truth table (Task 1)"] --> B["controller.v"]
    B --> C["tb.v"]
    C --> D["results.txt"]
```

## ⚙️ Design choices
- The output updates on the rising clock edge.
- Reset is synchronous and active-high.
- The output is 1 only when reset = 0 and enable, input_a and input_b are all 1.

## ▶️ How to run
```bash
iverilog -o sim controller.v tb.v
vvp sim | tee results.txt
```

## 🧪 Results
All 16 input combinations from the practice data gave 0 errors.

| Test | Expected | Observed | Result |
|---|---|---|---|
| Normal input | 1 | 1 | PASS |
| Missing input (x) | x | x | PASS |
| input_b = 2 | 0 | 0 | PASS |

<img width="871" height="903" alt="image" src="https://github.com/user-attachments/assets/12962598-19f0-4580-9740-d2173c9341bd" />

<img width="1028" height="763" alt="image" src="https://github.com/user-attachments/assets/89ac4e51-8f2d-403c-9534-55f9b320999a" />


## ⚠️ Limitations
- A 1-bit input cannot hold 2. Verilog cut it to 0, so the wrong value is not reported. In Task 1 my Excel check marked it INVALID.
- A missing input shows as x only in simulation.
- The expected rule is written inside the testbench. It does not read the CSV file.
- Synthesis and timing are not checked yet.

## 📂 Files
| File | Purpose |
|---|---|
| controller.v | Design |
| tb.v | Testbench |
| results.txt | Simulation log |
| validation.csv | 3 test cases |
| practice-data.csv | Supplied input, unchanged |

## 💡 What I learned
The truth table became just a few lines of code. I also learned that Verilog can silently cut a wrong value, so passing a test does not mean every mistake is caught.

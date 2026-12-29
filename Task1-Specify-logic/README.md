<h1 align="center">🔌 SWYNEX VLSI Internship: Task 1, Specify Logic</h1>

<p align="center">
  <img src="https://img.shields.io/badge/Task-1%20Specify%20Logic-blue?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Project-Digital%20Controller-purple?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Tool-Excel-orange?style=for-the-badge" />
</p>

---

## 📌 What this task is about

Before writing Verilog, I wrote down how my controller should behave.
It has 4 inputs and 1 output. This is a practice case with synthetic data, not a real client project.

**In one line:** the output is 1 only when `reset = 0`, `enable = 1`, `input_a = 1` and `input_b = 1`.

`output = (NOT reset) AND enable AND input_a AND input_b`

---

## 🔁 My workflow

```mermaid
flowchart LR
    A["practice-data.csv<br/>(original)"] --> B["Copy in Excel"]
    B --> C["My own formula"]
    C --> D["Compare with expected"]
    D --> E["truth_table.csv"]
```

---

## 📋 Signals

| Signal | Type | Meaning |
|---|---|---|
| reset | input | 1 forces the output to 0 |
| enable | input | must be 1 for the output to turn on |
| input_a | input | condition 1 |
| input_b | input | condition 2 |
| output | output | result |

---

## ✅ Truth table

| Case | reset | enable | input_a | input_b | output |
|---|---|---|---|---|---|
| T01 | 0 | 0 | 0 | 0 | 0 |
| T02 | 0 | 0 | 0 | 1 | 0 |
| T03 | 0 | 0 | 1 | 0 | 0 |
| T04 | 0 | 0 | 1 | 1 | 0 |
| T05 | 0 | 1 | 0 | 0 | 0 |
| T06 | 0 | 1 | 0 | 1 | 0 |
| T07 | 0 | 1 | 1 | 0 | 0 |
| **T08** | **0** | **1** | **1** | **1** | **1** |
| T09 | 1 | 0 | 0 | 0 | 0 |
| T10 | 1 | 0 | 0 | 1 | 0 |
| T11 | 1 | 0 | 1 | 0 | 0 |
| T12 | 1 | 0 | 1 | 1 | 0 |
| T13 | 1 | 1 | 0 | 0 | 0 |
| T14 | 1 | 1 | 0 | 1 | 0 |
| T15 | 1 | 1 | 1 | 0 | 0 |
| T16 | 1 | 1 | 1 | 1 | 0 |

All 16 cases matched the expected output.

---

## ⏱️ Clock and reset assumptions

The practice data has no clock column, so these are my own assumptions for the next task:

- The output changes on the rising edge of the clock.
- Reset is active-high and synchronous (it acts on the clock edge).
- When enable is 0, the output goes to 0. It does not hold the old value.
- Inputs are 0 or 1 only. Empty or other values are marked INVALID.

---

## 🧪 Validation

| Test | What I gave | Expected | Observed | Result |
|---|---|---|---|---|
| Normal input | 0, 1, 1, 1 | 1 | 1 | PASS |
| Missing input | input_a empty | INVALID | INVALID | PASS |
| Broken rule | input_b = 2 | INVALID | INVALID | PASS |

**Evidence**

<img width="673" height="512" alt="image" src="https://github.com/user-attachments/assets/f3818245-fd3c-45c9-ba4b-acb871cba359" />


---

## 🔂 How to repeat this

1. Open `practice-data.csv` in Excel and save a copy.
2. In G2, use:
   `=IF(COUNTIF(B2:E2,0)+COUNTIF(B2:E2,1)<4,"INVALID",IF(AND(B2=0,C2=1,D2=1,E2=1),1,0))`
3. In H2, use `=IF(G2=F2,"PASS","FAIL")`
4. Fill both down and add the two bad-input rows.

---

## 📂 Files

| File | What it is |
|---|---|
| practice-data.csv | Original supplied data, unchanged |
| truth_table.csv | My working copy with results |
| validation.csv | 3 test cases |

---

## ⚠️ Limitations

- This checks the logic only. No Verilog or simulation yet.
- Clock and reset timing are assumptions and not tested.
- INVALID is a spreadsheet check. Real hardware would not show it.

---

## 💡 What I learned

I learned that before writing any code, I should first write down what the circuit must do. My controller has 16 input combinations, and only one of them turns the output ON. I also learned to test wrong inputs, like an empty box or the number 2, and mark them INVALID instead of guessing. Out of 16 combinations, only one turns the output on. Writing the table first makes it clear what the code has to do. I also saw that a blank value should be reported, not quietly treated as 0.

---

<p align="center"><b>Mysha Fathima</b></p>

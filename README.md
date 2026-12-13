# SWYNEX Task 04: Document Timing and Results

## 1. Overview & Original-to-Output Workflow
This repository contains the simulation report, behavioral timing documentation, RTL source, testbench, simulation log, GTKWave waveform, validation records, and untouched practice inputs for **Task 04 (*Document timing and results*)**.

**Workflow:**
1. **Inputs (`practice-data.csv`, `data-dictionary.csv`):** Loaded the 16 supplied practice records (`T01`–`T16`) with fields `case_id`, `reset`, `enable`, `input_a`, `input_b`, and `expected_output` without silently altering missing values.
2. **Design & Stimulus (`controller_logic.v`, `controller_logic_tb.v`):** Built directly upon Task 03's synchronous digital controller RTL and self-checking testbench, adding synthetic cases (`T17` for unknown/missing input and `T18_SYN` for domain constraint violation).
3. **Simulation & Waveforms (`third.txt`, `wave.vcd`):** Compiled and simulated with Icarus Verilog (`iverilog`, `vvp`) on Zorin OS and inspected signal transitions in `gtkwave`.
4. **Validation & Reporting (`validation_results_task4.csv` / `.xlsx`, `README.md`):** Recorded expected vs. observed outcomes and documented behavioral RTL timing assumptions without physical signoff.

---

## 2. Tools & Reproduction Steps
* **Operating System:** Zorin OS (Linux)
* **Tools:** Icarus Verilog (`iverilog`, `vvp`) and GTKWave (`gtkwave`)
* **Commands to Reproduce:**
  ```bash
  iverilog -o third.out controller_logic.v controller_logic_tb.v
  vvp third.out | tee third.txt
  gtkwave wave.vcd
  ```

---

## 3. Behavioral Timing & Waveform Assumptions (No Physical Signoff)
* **Scope (RTL Behavioral Only):** All timing observations come strictly from event-driven RTL simulation in Icarus Verilog and waveform inspection in GTKWave (`wave.vcd`). **No gate-level synthesis, static timing analysis (STA), or physical signoff has been performed.**
* **Clock Generation:** `clk` is initialized to `1'b0` and toggled every `#3` simulation time units (`always #3 clk = ~clk;`), producing a **6-unit clock period** (`3` units low, `3` units high, 50% duty cycle).
* **Input Drive & Sampling Alignment:**
  * Inputs (`r`, `e`, `a`, `b`) are updated on `@(negedge clk)` (falling edge) so signals settle cleanly half a clock cycle (`3` time units) before the active rising clock edge, avoiding simulation race conditions.
  * Output sampling (`$display`) occurs `#1` time unit after `@(posedge clk)` to ensure non-blocking assignments (`<=`) have settled.
* **Synchronous Logic Latency (`controller_logic`):**
  * Triggered exclusively on `posedge clk` (1 rising clock-edge latency from stable input to output update).
  * **Active-high reset (`r == 1'b1`):** Synchronously forces `out <= 1'b0` regardless of `e`, `a`, or `b` (`T09`–`T16`).
  * **Normal operation (`r == 1'b0`):** Evaluates `out <= (~r) & e & a & b`. Only `T08` (`r=0, e=1, a=1, b=1`) asserts `out = 1`; all other normal cases (`T01`–`T07`) hold `out = 0`.
  * **Unknown propagation (`r` or inputs = `x`):** Unknown/missing bits propagate explicitly (`out = x`) rather than being silently coerced to `0` (`T17`).

---

## 4. Summary of Validation & Synthetic Cases
| Case ID | Scenario | Inputs (`r, e, a, b`) | Expected `out` | Observed `out` | Status | Evidence |
| :--- | :--- | :--- | :---: | :---: | :---: | :--- |
| **T01–T07** | Practice normal inactive / low | `r=0`, not all `(e,a,b)=1` | `0` | `0` | PASS | `third.txt` (lines 2–8), `wave.vcd` |
| **T08** | Practice normal active high | `r=0, e=1, a=1, b=1` | `1` | `1` | PASS | `third.txt` (line 9), `wave.vcd` |
| **T09–T16** | Practice synchronous reset override | `r=1`, various `e,a,b` | `0` | `0` | PASS | `third.txt` (lines 10–17), `wave.vcd` |
| **T17 (Synthetic)** | Missing / unknown input propagation | `r=0, e=1, a=1, b=1'bx` | `x` | `x` | PASS | `third.txt` (line 18), `wave.vcd` |
| **T18_SYN (Synthetic)** | Constraint violation (out-of-domain) | `r=0, e=1, a=2, b=1` | `ERR / VIOLATION` | Flagged out of `{0,1}` | PASS | `third.txt` (line 19) |

---

## 5. Limitations
* **No Physical Timing Signoff:** Behavioral simulation uses ideal zero-delay logic gates and unit `#` delays; real cell propagation delays, wire parasitics, setup/hold slack, clock skew, and PVT corners are not modeled.
* **Single-Bit Scope:** Verified only for the single-bit `controller_logic` block in a local sandbox environment.

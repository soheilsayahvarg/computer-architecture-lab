# Computer Architecture Lab — Sharif CE

Reports, pre-reports, Proteus schematics, and assembly programs for all nine sessions of
the Computer Architecture Lab (آزمایشگاه معماری کامپیوتر), Sharif University of
Technology, Fall 2025.

Published so the next people taking this lab have something to compare against. Reports
are in Persian; schematics open in Proteus.

**Use this to check your own work, not to replace it.** The reports are graded on your
own measurements and your own answers, and the lab staff have seen these files. Copying
them is plagiarism and easy to catch.

Work by **Soheil Sayah Varg** and **Mahdi Shirinbayan**.

---

## The sessions

The lab builds bottom-up: individual arithmetic circuits first, then an ALU, then
instruction memory, and finally a working CPU you write assembly for.

| # | Topic | What is in the folder |
| ---: | --- | --- |
| 1 | Lab equipment and IC datasheets | report |
| 2 | Carry-select adder | pre-report, report, Proteus schematic, result screenshots |
| 3 | Shift-add multiplier (product register, control signals) | pre-report, Proteus schematic |
| 4 | IEEE 754 floating point — special values, `inf` and `NaN` | pre-report, report, Proteus schematic, result screenshots |
| 5 | Shift register and timing | pre-report, report, Proteus schematic |
| 6 | Add/subtract unit and ALU | pre-report, report, Proteus schematic, result screenshots |
| 7 | EPROM as instruction memory — instruction codes and addressing | pre-report, Proteus schematic, EPROM hex |
| 8 | **Full CPU datapath** — program counter, control unit, register file, RAM read/write | pre-report, Proteus schematic, two assembly programs, EPROM hex |
| 9 | **Extended CPU** — logic operations, dual program-counter load paths | pre-report, Proteus schematic |

## Sessions 8 and 9 — the CPU

Sessions 8 and 9 are where the whole term comes together, and they are the ones worth
looking at first.

Session 8 wires a complete single-cycle datapath in Proteus: program counter with
`ResetPC` and `LoadPC`, a control unit driving `RegWrite`, `RamRead`, `RamWrite`, and
`OE2`, source multiplexers, and an add/subtract unit. `eprom_data.hex` and
`eprom_data2.hex` are the assembled instruction memories.

`program1.asm` and `program2.asm` are programs written for that CPU. They are worth
reading before you build anything, because they tell you exactly which instructions the
datapath has to support — the instruction set is small enough that constants get built
by repeated addition:

```asm
sub r0, r0      ; zero r0

; move 8 to r0
add r0, 1
add r0, r0
add r0, r0
add r0, r0
```

`program1.xlsx` and `program2.xlsx` are the hand-assembly worksheets mapping each
instruction to its machine encoding.

Session 9 extends the datapath with logic operations (`not`, `and`, `xor`) and splits
the program-counter load into `LoadPCNew` and `LoadPCLegacy`.

## Files you will need

- **Proteus** for every `.pdsprj` schematic. The version matters — older Proteus
  installs will refuse projects saved by a newer one.
- **Word** or any `.docx` reader for the editable reports; every report also has a PDF.

`Arch Lab.pdf` is the official lab manual.

## Layout

```text
<session>/
├── Pre Report.docx / .pdf     answered before the session
├── Report.docx / .pdf         written after, with measurements
├── Schematic.pdsprj           Proteus project
├── Screenshots/               simulation results
└── (session 8) *.asm, *.hex, *.xlsx
```

Proteus autosaves and backup copies were left out; only the final schematics are here.
Where two versions of a document existed, the more complete one was kept — for session 7
that means the full write-up rather than the short first draft.

# 8086 Microprocessor — Functional Capabilities Lab

A set of 9 short 8086 assembly programs exploring the core functional
capabilities of the Intel 8086 microprocessor: arithmetic, logic,
and shift/rotate operations. Written and verified using the
**emu8086** emulator as part of a Microprocessors and Embedded
Systems Laboratory course.

## Objectives

- Perform 8-bit and 16-bit arithmetic: addition, subtraction,
  multiplication, division
- Perform multi-word (32-bit) arithmetic using carry/borrow
  propagation (`ADC`, `SBB`)
- Execute logical operations: `AND`, `OR`, `XOR`, `NOT`, `NEG`
- Perform shift and rotate operations: `SHR`, `ROL`
- Observe how 8086 registers (`AX`, `BX`, `CX`, `DX`, `IP`, `SP`)
  update during step-by-step execution

## Tools

- **emu8086** — 8086 microprocessor emulator (assembling, running,
  and step-by-step register inspection)
- Intel 8086 Assembly Language (16-bit x86)

## Files

| File | What it demonstrates |
|---|---|
| `exp1_8bit_arithmetic.asm` | 8-bit `ADD` / `SUB` |
| `exp2_16bit_addition_with_carry.asm` | 32-bit addition via `ADD` + `ADC` across register pairs |
| `exp3_16bit_subtraction_with_borrow.asm` | 32-bit subtraction via `SUB` + `SBB` |
| `exp4_8bit_multiplication.asm` | `MUL` — 8-bit × 8-bit → 16-bit result in `AX` |
| `exp5_16bit_division.asm` | `DIV` — quotient in `AL`, remainder in `AH` |
| `exp6_mixed_arithmetic.asm` | A chained arithmetic expression, verified step-by-step |
| `exp7_logical_operations.asm` | `AND`, `OR`, `XOR` for bit masking/setting/toggling |
| `exp8_shift_and_rotate.asm` | `SHR` (divide by power of 2) and `ROL` (bit rotation) |
| `exp9_not_and_neg.asm` | Bitwise complement (`NOT`) vs. two's complement (`NEG`) |

## Running it

1. Install [emu8086](http://www.emu8086.com/) (or any 8086 emulator/assembler that supports this syntax).
2. Open any `.asm` file in the emulator's editor.
3. Compile, then step through execution to watch the register
   values (`AX`, `BX`, `CX`, `DX`, flags) update in real time.

## Example results (from `screenshots/`)

**Experiments 3–4 (Subtraction with borrow, Multiplication):**
Confirms `MOV BX,5678H` → `SUB BX,DX` → `SBB AX,CX`, and
`MOV AL,0F0H` → `MUL BL` → `AX = 0FF0H`, matching hand-calculated
expectations exactly.

![Experiments 3 and 4](screenshots/exp3_and_exp4.jpg)

**Experiment 5 (Division):**
Confirms `AX = 00F0H`, `BL = 10H` → `DIV BL` → quotient `AL = 0Fh`
in the register window.

![Experiment 5](screenshots/exp5_division.jpg)

## Key takeaways

- Splitting `AX` into `AH`/`AL` enables compact 8-bit operand
  handling alongside full 16-bit operations.
- `ADC` and `SBB` are essential for multi-precision (32-bit+)
  arithmetic on a 16-bit processor, correctly propagating carry
  and borrow between register pairs.
- `MUL` and `DIV` place implicit constraints on register usage —
  `MUL` always uses `AL`/`AX` as the implicit operand, with results
  in `AX` or `DX:AX`.
- Logical operations are the basis of bit masking, flag setting, and
  toggling — used constantly in embedded systems for port and
  status-register manipulation.
- Shift/rotate instructions are efficient alternatives to multiply
  or divide by powers of two, important in bit-serial communication
  and data packing.

## References

- Intel Corporation, *Intel 8086 Family User's Manual*, Intel, 1979.
- [emu8086 Microprocessor Emulator Documentation](http://www.emu8086.com)
- Triebel, W. A. and Singh, A., *The 8088 and 8086 Microprocessors*,
  4th ed., Pearson Prentice Hall, 2003.

# assignment1-numeric-inspector

A. Project Overview
This project demonstrates fundamental concepts of x86-64 assembly programming using NASM syntax and the SASM IDE.

The purpose of the Numeric Data Inspector is to demonstrate how different integer data types are represented in memory, how values are transferred between memory and CPU registers, and how arithmetic operations are performed using assembly instructions.

Declaration of byte, word, doubleword, and quadword variables.
Loading values from memory into 64-bit registers.
Zero-extension using MOVZX.
Transferring values between registers and memory.
Addition, subtraction, multiplication, and unsigned division.
Signed arithmetic using two's complement representation.
Verification of results through the SASM debugger.

B. Environment and Program Structure

OC - Windows 10
IDE - SASM
Assembler - NASM
Architecture - x86-64
Assembly Syntax - Intel syntax

.data
Contains initialized variables and constants. These values are defined before program execution.
.bss
Contains uninitialized memory reservations. It is used to store copied values and arithmetic results.
.text
Contains executable instructions.

The program entry point is declared using:
global main
main:
The global main directive makes the main symbol available to the linker, while main: identifies the beginning of the program's main routine.

Registers are small, fast storage locations inside the CPU. They are used to hold values while instructions operate on them.
Memory stores variables and results that need to remain available outside individual register operations.

C. Data Representation

| Variable | NASM directive | Initial value | Size |
|:---|:---:|---:|---:|
| `byte_value` | `db` | `0x2A` | 1 byte |
| `word_value` | `dw` | `0x1234` | 2 bytes |
| `dword_value` | `dd` | `0x12345678` | 4 bytes |
| `qword_value` | `dq` | `0x1122334455667788` | 8 bytes |
| `first_number` | `dq` | `125` | 8 bytes |
| `second_number` | `dq` | `8` | 8 bytes |
| `signed_number` | `dq` | `-37` | 8 bytes |

The constant MULTIPLIER is declared using:

MULTIPLIER equ 3


These NASM directives reserve memory for initialized data:

- `db`: Defines a byte (8 bits).
- `dw`: Defines a word (16 bits).
- `dd`: Defines a doubleword (32 bits).
- `dq`: Defines a quadword (64 bits).

Binary uses base 2 and contains only the digits 0 and 1.

Decimal uses base 10 and contains digits from 0 to 9.

Hexadecimal uses base 16 and contains digits from 0 to 9 and letters A to F.

For example, decimal 42 can be represented as:

| Number system | Representation |
|---|---|
| Decimal | 42 |
| Binary | `00101010` |
| Hexadecimal | `0x2A` |

### Signed and Unsigned Integers

Unsigned integers represent non-negative values.

Signed integers can represent both positive and negative values.

For a 64-bit integer:

- Unsigned range: 0 to 2⁶⁴ − 1.
- Signed range: −2⁶³ to 2⁶³ − 1.

### Two's Complement

Negative integers are represented using two's complement.

To obtain the two's complement representation:

1. Write the positive number in binary.
2. Invert all bits.
3. Add 1.

For example, the 64-bit representation of -29 is:

```text
0xFFFFFFFFFFFFFFE3
```

### Little-Endian Byte Ordering

x86-64 uses little-endian byte ordering, meaning the least significant byte is stored at the lowest memory address.

For `qword_value`:

```asm
qword_value dq 0x1122334455667788
```

The bytes appear in memory in this order:

| Memory order | Byte |
|---|---|
| Lowest address | `88` |
| +1 byte | `77` |
| +2 bytes | `66` |
| +3 bytes | `55` |
| +4 bytes | `44` |
| +5 bytes | `33` |
| +6 bytes | `22` |
| Highest address | `11` |

### MOV and MOVZX

`MOV` copies data from a source operand to a destination operand without extending the value.

`MOVZX` means Move with Zero-Extend. It copies a smaller unsigned value into a larger register and fills the unused upper bits with zeros.

Example:

```asm
movzx rax, byte [byte_value]
```

This loads one byte into a 64-bit register while setting all remaining upper bits to zero.

### Instruction Pointer and General-Purpose Registers

The instruction pointer (RIP) holds the address of the next instruction to be executed.

General-purpose registers, such as RAX, RBX, RCX, and RDX, temporarily store values used by instructions and calculations.

---

## D. Implementation and Results

### Data Transfer Instructions

The program uses `MOV` to transfer values between memory and registers.

`MOVZX` is used when loading smaller values into larger registers without preserving unwanted upper bits.

The `.bss` section contains separate destinations for the copied values.

### Arithmetic Operations

The following instructions are used:

- `ADD`: Performs addition.
- `SUB`: Performs subtraction.
- `IMUL`: Performs signed multiplication.
- `DIV`: Performs unsigned division.
- `XOR`: Used to clear RDX before division.

### Arithmetic Results

| Operation | Calculation | Expected result |
|---|---|---:|
| Addition | 125 + 8 | 133 |
| Subtraction | 125 - 8 | 117 |
| Multiplication | 125 × 8 | 1000 |
| Division quotient | 125 ÷ 8 | 15 |
| Division remainder | 125 ÷ 8 | 5 |
| Signed addition | -37 + 8 | -29 |

### Division Register Usage

For 64-bit unsigned division, the dividend is stored in the combined RDX:RAX register pair.

Before division, RDX is cleared using:

```asm
xor rdx, rdx
```

The divisor is stored in RBX.

After executing:

```asm
div rbx
```

RAX contains the quotient, while RDX contains the remainder.

### Debugger Verification

The program was tested using the SASM debugger.

The register and memory inspection tools were used to verify that:

- Values were loaded into the correct registers.
- Values were stored in the correct `.bss` variables.
- Arithmetic results matched the expected values.
- Division produced the correct quotient and remainder.
- The negative result was represented correctly using two's complement.

**Screenshot:**

![Screenshot](docs/screenshots/Screenshot.jpg)

## E. Instructions to Assemble and Run

### Requirements

- Windows operating system.
- SASM IDE.
- NASM assembler.
- x86-64 execution configuration.

### Running the Program

1. Open SASM.
2. Open `numeric_inspector.asm`.
3. Select NASM as the assembler.
4. Configure the program for x86-64.
5. Build the program.
6. Run or debug the program.
7. Use the debugger to inspect registers and memory.
8. Compare the actual values with the expected results documented in this report.

The program does not require keyboard input or formatted console output. Its correctness is demonstrated through register and memory inspection.

---

## F. Reflection

During this assignment, I learned the basics of x86-64 assembly programming and how data is represented and manipulated at a low level. I learned how different NASM directives reserve memory, how values are transferred between memory and registers, and how instructions such as MOV, MOVZX, ADD, SUB, IMUL, and DIV work.

One of the challenges was understanding register sizes and how instructions affect different parts of a register. I also learned that division requires specific register preparation and that negative integers use two's complement representation. Compared with high-level programming languages, assembly requires more attention to individual operations, memory locations, and register usage because the programmer has more direct control over the processor's instructions.

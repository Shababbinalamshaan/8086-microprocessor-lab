; Experiment 6: Mixed Arithmetic Expression
; A multi-step calculation combining MOV, ADD, SUB, and MUL,
; verified at each intermediate step using the emulator's
; register window.

MOV AX, 0E107H
ADD AX, 15H
ADD AX, 56H
SUB AX, 02H
MOV BX, 0F1H
MUL BX          ; final AX = (0xE107 + 0x15 + 0x56 - 0x02) * 0xF1

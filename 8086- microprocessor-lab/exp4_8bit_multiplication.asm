; Experiment 4: 8-bit Multiplication (MUL)
; MUL BL multiplies AL by BL. The 16-bit result is stored in AX.
; AL = 0xF0, BL = 0x11  ->  AX = 0x0FF0

MOV AL, 0F0H
MOV BL, 011H
MUL BL          ; AX = AL * BL

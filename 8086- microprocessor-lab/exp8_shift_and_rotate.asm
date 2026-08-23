; Experiment 8: Shift and Rotate (SHR, ROL)
; SHR BX, 2 shifts BX right by 2 bits (equivalent to dividing by 4).
; ROL BX, 3 rotates BX left by 3 bit positions.
; The carry flag is updated by both operations.

MOV BX, 0F107H
OR  BX, 0180H
AND BX, 0F3FFH
XOR BX, 3000H
MOV DX, BX
NEG DX

SHR BX, 2       ; shift right by 2 (divide by 4)
ROL BX, 3       ; rotate left by 3 positions

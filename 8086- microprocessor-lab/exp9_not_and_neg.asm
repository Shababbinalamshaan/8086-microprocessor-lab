; Experiment 9: NOT and NEG Operations
; NOT performs a bitwise complement (flips every bit).
; NEG computes the two's complement (arithmetic sign change).
; AX = 0x7788 -> NOT -> 0x8877 -> NEG -> 0x7789

MOV AX, 7788H
NOT AX          ; AX = 0x8877 (bitwise complement)
NEG AX          ; AX = 0x7789 (two's complement of 0x8877)

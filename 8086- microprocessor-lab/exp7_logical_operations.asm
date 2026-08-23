; Experiment 7: Logical Operations (AND, OR, XOR)
; AND masks specific bits, OR sets bits, XOR toggles bits.
; Each block below is independent -- run separately or in sequence.

; --- AND: masks out bits ---
MOV BX, 0BBH
AND BX, 3CH     ; result: 0x38

; --- OR: sets bits ---
MOV BX, 0FF0EH
OR  BX, 0FF0FH  ; result: 0xFF0F

; --- XOR: toggles bits ---
MOV BX, 0FF0EH
XOR BX, 0FC00H  ; result: 0x030E

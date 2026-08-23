; Experiment 5: 8-bit Division (DIV)
; DIV BL divides AX by BL. The quotient goes to AL, the
; remainder goes to AH.
; AX = 0x00F0, BL = 0x10  ->  AL (quotient) = 0x0F, AH (remainder) = 0x00

MOV AX, 00F0H
MOV BL, 010H
DIV BL          ; AL = AX / BL (quotient), AH = AX % BL (remainder)

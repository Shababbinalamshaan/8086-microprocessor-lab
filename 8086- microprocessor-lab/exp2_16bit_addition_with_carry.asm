; Experiment 2: 16-bit Addition with Carry (ADC)
; Uses register pairs CX:AX and DX:BX as 32-bit accumulators.
; ADD handles the lower word; ADC propagates the carry into the
; upper word, giving correct 32-bit addition using 16-bit registers.

MOV CX, 0BA98H
MOV AX, 4567H
ADD CX, AX      ; add lower words

MOV DX, 0FEDCH
MOV BX, 0123H
ADC DX, BX      ; add upper words, including carry from the line above

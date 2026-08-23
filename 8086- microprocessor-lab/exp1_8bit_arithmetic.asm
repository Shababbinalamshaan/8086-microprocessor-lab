; Experiment 1: 8-bit Arithmetic (Addition and Subtraction)
; Loads AL with a value, adds a value, then subtracts the same
; value back off, returning AL to its original value.

MOV AL, 55H     ; AL = 0x55
ADD AL, 11H     ; AL = 0x55 + 0x11 = 0x66
SUB AL, 11H     ; AL = 0x66 - 0x11 = 0x55 (back to original)

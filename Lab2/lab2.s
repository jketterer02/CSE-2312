.global binToString
.text

binToString:
	MOV	R2, #0x80000000
loop:
	CMP	R2, #0
	BEQ	exit
	TST	R1, R2
	MOVNE	R3, #'1'
	MOVEQ	R3, #'0'
	STRB    R3, [R0], #1
	MOV	R2, R2, LSR #1
	B	loop
exit:
	BX LR

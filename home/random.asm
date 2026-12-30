_random:
	LDX #$AF
	TXS

@mainloop:
	LDX #$00
	LDY #$04
	LDA z:zrandom_1, X
	AND #%00000010
	STA z:z00
	LDA z:zrandom_2, X
	AND #%00000010
	EOR z:z00
	CLC
	BEQ @z
	SEC

@z:
@loop:
	ROR z:zrandom_1, X
	INX
	DEY
	BNE @loop
	JSR _anim_palette
	JSR _thread_wait
	JMP @mainloop

_anim_palette:
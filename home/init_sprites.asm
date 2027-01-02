_init_sprites:
	LDX #$00
	LDA #$F8

@loop:
	STA aoam_y, X
	INX
	INX
	INX
	INX
	BNE @loop
	RTS

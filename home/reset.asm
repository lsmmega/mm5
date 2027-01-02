reset:
	SEI
	CLD
	LDA #sprite_table_right
	STA PPU_CTRL
	LDA #$40
	STA APU_FRAME_COUNTER
	LDX #$00
	STX PPU_MASK
	STX DMC_FREQ
	STX APU_STATUS
	DEX
	TXS
	LDX #$04

@loop_1:
	LDA PPU_STATUS
	BPL @loop_1

@loop_2:
	LDA PPU_STATUS
	BMI @loop_2
	DEX
	BNE @loop_1
	LDA PPU_STATUS
	LDA #$10
	TAY

@loop_3:
	STA PPU_ADDRESS
	STA PPU_ADDRESS
	EOR #%00010000
	DEY
	BNE @loop_3
	TYA

@loop_4:
	STA $00, Y
	STA $100, Y
	STA $200, Y
	STA $300, Y
	STA $400, Y
	STA $500, Y
	STA $600, Y
	STA $700, Y
	DEY
	BNE @loop_4
	LDX #$07
	LDA #$88

@loop_5:
	STA z:zsfx_queue, X
	DEX
	BPL @loop_5
	LDA #background_enable | sprite_enable
	STA z:zppu_mask
	LDA #nametable_top_right
	JSR _nametable_arrangement
	LDX #$05
	LDA #$00

@loop_6:
	STX bank_select
	STA bank_data
	DEX
	BPL @loop_6
	JSR _init_sprites
	LDA #$20
	LDX #$00
	LDY #$00
	JSR _init_ppu
	LDA #$28
	LDX #$00
	LDY #$00
	JSR _init_ppu
	LDA #>_boot
	STA z:zthread_jump_pointer + 1
	LDA #<_boot
	STA z:zthread_jump_pointer
	LDA #$02
	JSR _thread_jumpset
	LDA #$88
	STA z:zrandom_1
	STA z:zscanline_undo
	STA z:zppu_ctrl
	STA PPU_CTRL
	LDA #$02
	STA z:z1up
	LDA #$9C
	STA z:zmegaman_hp
	STA z:zmegaman_hp + $0A ;rush coil

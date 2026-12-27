/* _ZNK9Character25getTargetLastKnowPositionEv
 * Character::getTargetLastKnowPosition() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23558
 * Address: 0x00593dc4  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 23558
 * Status: analysis listing
 */

00593dc4 <_ZNK9Character25getTargetLastKnowPositionEv>:
  593dc4:	e5d13688 	ldrb	r3, [r1, #1672]
  593dc8:	e3530000 	cmp	r3, #0	; 0x0
  593dcc:	0a00000b 	beq	593e00 <_ZNK9Character25getTargetLastKnowPositionEv+0x3c>
  593dd0:	e2813d1a 	add	r3, r1, #1664	; 0x680
  593dd4:	e283300c 	add	r3, r3, #12	; 0xc
  593dd8:	edd37a00 	flds	s15, [r3]
  593ddc:	e2813e69 	add	r3, r1, #1680	; 0x690
  593de0:	e2811e69 	add	r1, r1, #1680	; 0x690
  593de4:	edc07a00 	fsts	s15, [r0]
  593de8:	e2811004 	add	r1, r1, #4	; 0x4
  593dec:	edd37a00 	flds	s15, [r3]
  593df0:	edc07a01 	fsts	s15, [r0, #4]
  593df4:	edd17a00 	flds	s15, [r1]
  593df8:	edc07a02 	fsts	s15, [r0, #8]
  593dfc:	e12fff1e 	bx	lr
  593e00:	e5912050 	ldr	r2, [r1, #80]
  593e04:	e59f3064 	ldr	r3, [pc, #100]	; 593e70 <_ZNK9Character25getTargetLastKnowPositionEv+0xac>
  593e08:	e79f3003 	ldr	r3, [pc, r3]
  593e0c:	e1a0c302 	lsl	ip, r2, #6
  593e10:	e5933010 	ldr	r3, [r3, #16]
  593e14:	e04c2182 	sub	r2, ip, r2, lsl #3
  593e18:	e0833002 	add	r3, r3, r2
  593e1c:	e5932028 	ldr	r2, [r3, #40]
  593e20:	e5933024 	ldr	r3, [r3, #36]
  593e24:	e1530002 	cmp	r3, r2
  593e28:	0affffe8 	beq	593dd0 <_ZNK9Character25getTargetLastKnowPositionEv+0xc>
  593e2c:	e5933000 	ldr	r3, [r3]
  593e30:	e3530000 	cmp	r3, #0	; 0x0
  593e34:	baffffe5 	blt	593dd0 <_ZNK9Character25getTargetLastKnowPositionEv+0xc>
  593e38:	e59f3034 	ldr	r3, [pc, #52]	; 593e74 <_ZNK9Character25getTargetLastKnowPositionEv+0xb0>
  593e3c:	e79f3003 	ldr	r3, [pc, r3]
  593e40:	e5d33000 	ldrb	r3, [r3]
  593e44:	e3530000 	cmp	r3, #0	; 0x0
  593e48:	0affffe0 	beq	593dd0 <_ZNK9Character25getTargetLastKnowPositionEv+0xc>
  593e4c:	e59f3024 	ldr	r3, [pc, #36]	; 593e78 <_ZNK9Character25getTargetLastKnowPositionEv+0xb4>
  593e50:	e79f3003 	ldr	r3, [pc, r3]
  593e54:	edd37a00 	flds	s15, [r3]
  593e58:	edc07a00 	fsts	s15, [r0]
  593e5c:	edd37a01 	flds	s15, [r3, #4]
  593e60:	edc07a01 	fsts	s15, [r0, #4]
  593e64:	edd37a02 	flds	s15, [r3, #8]
  593e68:	edc07a02 	fsts	s15, [r0, #8]
  593e6c:	e12fff1e 	bx	lr
  593e70:	008f4c9c 	.word	0x008f4c9c
  593e74:	008f33a0 	.word	0x008f33a0
  593e78:	008f3564 	.word	0x008f3564

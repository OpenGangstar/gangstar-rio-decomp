/* _ZN3Car10GetBrakingEv
 * Car::GetBraking()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 254
 * Address: 0x004ddf18  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car; source candidate from embedded path
 * Source file candidate: Car.cpp
 * Section: .text
 * Alias symbol indices: 254
 * Status: analysis listing
 */

004ddf18 <_ZN3Car10GetBrakingEv>:
  4ddf18:	e59f3064 	ldr	r3, [pc, #100]	; 4ddf84 <_ZN3Car10GetBrakingEv+0x6c>
  4ddf1c:	e92d4010 	push	{r4, lr}
  4ddf20:	e79f3003 	ldr	r3, [pc, r3]
  4ddf24:	e1a04000 	mov	r4, r0
  4ddf28:	e5d33000 	ldrb	r3, [r3]
  4ddf2c:	e3530000 	cmp	r3, #0	; 0x0
  4ddf30:	0a000010 	beq	4ddf78 <_ZN3Car10GetBrakingEv+0x60>
  4ddf34:	e59037d0 	ldr	r3, [r0, #2000]
  4ddf38:	e3530000 	cmp	r3, #0	; 0x0
  4ddf3c:	da00000d 	ble	4ddf78 <_ZN3Car10GetBrakingEv+0x60>
  4ddf40:	e59037dc 	ldr	r3, [r0, #2012]
  4ddf44:	e5930000 	ldr	r0, [r3]
  4ddf48:	e3500000 	cmp	r0, #0	; 0x0
  4ddf4c:	0a000009 	beq	4ddf78 <_ZN3Car10GetBrakingEv+0x60>
  4ddf50:	eb02336b 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4ddf54:	e3500000 	cmp	r0, #0	; 0x0
  4ddf58:	0a000006 	beq	4ddf78 <_ZN3Car10GetBrakingEv+0x60>
  4ddf5c:	eef77a02 	fconsts	s15, #114
  4ddf60:	e59f3020 	ldr	r3, [pc, #32]	; 4ddf88 <_ZN3Car10GetBrakingEv+0x70>
  4ddf64:	e79f3003 	ldr	r3, [pc, r3]
  4ddf68:	ed937a00 	flds	s14, [r3]
  4ddf6c:	ee677a27 	fmuls	s15, s14, s15
  4ddf70:	ee170a90 	fmrs	r0, s15
  4ddf74:	e8bd8010 	pop	{r4, pc}
  4ddf78:	edd47abb 	flds	s15, [r4, #748]
  4ddf7c:	ee170a90 	fmrs	r0, s15
  4ddf80:	e8bd8010 	pop	{r4, pc}
  4ddf84:	009a7c30 	.word	0x009a7c30
  4ddf88:	009aa2c0 	.word	0x009aa2c0

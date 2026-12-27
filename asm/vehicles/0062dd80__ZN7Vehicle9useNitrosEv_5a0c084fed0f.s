/* _ZN7Vehicle9useNitrosEv
 * Vehicle::useNitros()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13182
 * Address: 0x0062dd80  Size: 0x84
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 13182
 * Status: analysis listing
 */

0062dd80 <_ZN7Vehicle9useNitrosEv>:
  62dd80:	e92d4010 	push	{r4, lr}
  62dd84:	ed2d8b02 	vstmdb	sp!, {d8}
  62dd88:	e5d034fc 	ldrb	r3, [r0, #1276]
  62dd8c:	e1a04000 	mov	r4, r0
  62dd90:	e3530000 	cmp	r3, #0	; 0x0
  62dd94:	0a000001 	beq	62dda0 <_ZN7Vehicle9useNitrosEv+0x20>
  62dd98:	ecbd8b02 	vldmia	sp!, {d8}
  62dd9c:	e8bd8010 	pop	{r4, pc}
  62dda0:	e2803e5a 	add	r3, r0, #1440	; 0x5a0
  62dda4:	ed9f8a15 	flds	s16, [pc, #84]
  62dda8:	edd07a3e 	flds	s15, [r0, #248]
  62ddac:	e283300c 	add	r3, r3, #12	; 0xc
  62ddb0:	ee677a88 	fmuls	s15, s15, s16
  62ddb4:	ed937a00 	flds	s14, [r3]
  62ddb8:	e3a02001 	mov	r2, #1	; 0x1
  62ddbc:	ee277a08 	fmuls	s14, s14, s16
  62ddc0:	ee171a90 	fmrs	r1, s15
  62ddc4:	edc07a3d 	fsts	s15, [r0, #244]
  62ddc8:	ee173a10 	fmrs	r3, s14
  62ddcc:	e58035a8 	str	r3, [r0, #1448]
  62ddd0:	ebfffd11 	bl	62d21c <_ZN7Vehicle14setTargetSpeedEfb>
  62ddd4:	edd47ab9 	flds	s15, [r4, #740]
  62ddd8:	ee677a88 	fmuls	s15, s15, s16
  62dddc:	e3a03001 	mov	r3, #1	; 0x1
  62dde0:	e1a00004 	mov	r0, r4
  62dde4:	e5c434fc 	strb	r3, [r4, #1276]
  62dde8:	edc47ab9 	fsts	s15, [r4, #740]
  62ddec:	eb0000a7 	bl	62e090 <_ZN7Vehicle15resetNitroTimerEv>
  62ddf0:	e1a00004 	mov	r0, r4
  62ddf4:	ecbd8b02 	vldmia	sp!, {d8}
  62ddf8:	e8bd4010 	pop	{r4, lr}
  62ddfc:	ea0000e3 	b	62e190 <_ZN7Vehicle21triggerNitroParticlesEv>
  62de00:	3fb33334 	.word	0x3fb33334

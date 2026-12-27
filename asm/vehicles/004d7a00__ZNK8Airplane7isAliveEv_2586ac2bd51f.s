/* _ZNK8Airplane7isAliveEv
 * Airplane::isAlive() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35196
 * Address: 0x004d7a00  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 35196
 * Status: analysis listing
 */

004d7a00 <_ZNK8Airplane7isAliveEv>:
  4d7a00:	e92d4010 	push	{r4, lr}
  4d7a04:	e1a04000 	mov	r4, r0
  4d7a08:	ebfbdb6d 	bl	3ce7c4 <_ZNK11LevelObject7isAliveEv>
  4d7a0c:	e3500000 	cmp	r0, #0	; 0x0
  4d7a10:	0a000010 	beq	4d7a58 <_ZNK8Airplane7isAliveEv+0x58>
  4d7a14:	e5d43791 	ldrb	r3, [r4, #1937]
  4d7a18:	e3530000 	cmp	r3, #0	; 0x0
  4d7a1c:	1a00000d 	bne	4d7a58 <_ZNK8Airplane7isAliveEv+0x58>
  4d7a20:	e5943374 	ldr	r3, [r4, #884]
  4d7a24:	e3530000 	cmp	r3, #0	; 0x0
  4d7a28:	1a00000a 	bne	4d7a58 <_ZNK8Airplane7isAliveEv+0x58>
  4d7a2c:	e5d434f4 	ldrb	r3, [r4, #1268]
  4d7a30:	e3530000 	cmp	r3, #0	; 0x0
  4d7a34:	03a00001 	moveq	r0, #1	; 0x1
  4d7a38:	08bd8010 	popeq	{r4, pc}
  4d7a3c:	eef67a00 	fconsts	s15, #96
  4d7a40:	ed947a26 	flds	s14, [r4, #152]
  4d7a44:	eeb47ae7 	fcmpes	s14, s15
  4d7a48:	eef1fa10 	fmstat
  4d7a4c:	d3a00000 	movle	r0, #0	; 0x0
  4d7a50:	c3a00001 	movgt	r0, #1	; 0x1
  4d7a54:	e8bd8010 	pop	{r4, pc}
  4d7a58:	e3a00000 	mov	r0, #0	; 0x0
  4d7a5c:	e8bd8010 	pop	{r4, pc}

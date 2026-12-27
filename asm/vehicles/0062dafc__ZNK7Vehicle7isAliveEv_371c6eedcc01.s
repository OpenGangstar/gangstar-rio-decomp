/* _ZNK7Vehicle7isAliveEv
 * Vehicle::isAlive() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20316
 * Address: 0x0062dafc  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 20316
 * Status: analysis listing
 */

0062dafc <_ZNK7Vehicle7isAliveEv>:
  62dafc:	e92d4010 	push	{r4, lr}
  62db00:	e1a04000 	mov	r4, r0
  62db04:	ebf6832e 	bl	3ce7c4 <_ZNK11LevelObject7isAliveEv>
  62db08:	e3500000 	cmp	r0, #0	; 0x0
  62db0c:	0a000010 	beq	62db54 <_ZNK7Vehicle7isAliveEv+0x58>
  62db10:	e5d43791 	ldrb	r3, [r4, #1937]
  62db14:	e3530000 	cmp	r3, #0	; 0x0
  62db18:	1a00000d 	bne	62db54 <_ZNK7Vehicle7isAliveEv+0x58>
  62db1c:	e5943374 	ldr	r3, [r4, #884]
  62db20:	e3530000 	cmp	r3, #0	; 0x0
  62db24:	1a00000a 	bne	62db54 <_ZNK7Vehicle7isAliveEv+0x58>
  62db28:	e5d434f4 	ldrb	r3, [r4, #1268]
  62db2c:	e3530000 	cmp	r3, #0	; 0x0
  62db30:	03a00001 	moveq	r0, #1	; 0x1
  62db34:	08bd8010 	popeq	{r4, pc}
  62db38:	ed947a26 	flds	s14, [r4, #152]
  62db3c:	eddf7a06 	flds	s15, [pc, #24]
  62db40:	eeb47ae7 	fcmpes	s14, s15
  62db44:	eef1fa10 	fmstat
  62db48:	d3a00000 	movle	r0, #0	; 0x0
  62db4c:	c3a00001 	movgt	r0, #1	; 0x1
  62db50:	e8bd8010 	pop	{r4, pc}
  62db54:	e3a00000 	mov	r0, #0	; 0x0
  62db58:	e8bd8010 	pop	{r4, pc}
  62db5c:	3dcccccd 	.word	0x3dcccccd

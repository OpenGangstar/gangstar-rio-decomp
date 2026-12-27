/* _ZNK4Boat7isAliveEv
 * Boat::isAlive() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26833
 * Address: 0x004dd5c8  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 26833
 * Status: analysis listing
 */

004dd5c8 <_ZNK4Boat7isAliveEv>:
  4dd5c8:	e92d4010 	push	{r4, lr}
  4dd5cc:	e1a04000 	mov	r4, r0
  4dd5d0:	ebfbc47b 	bl	3ce7c4 <_ZNK11LevelObject7isAliveEv>
  4dd5d4:	e3500000 	cmp	r0, #0	; 0x0
  4dd5d8:	0a000005 	beq	4dd5f4 <_ZNK4Boat7isAliveEv+0x2c>
  4dd5dc:	e5d43791 	ldrb	r3, [r4, #1937]
  4dd5e0:	e3530000 	cmp	r3, #0	; 0x0
  4dd5e4:	1a000002 	bne	4dd5f4 <_ZNK4Boat7isAliveEv+0x2c>
  4dd5e8:	e5943374 	ldr	r3, [r4, #884]
  4dd5ec:	e3530000 	cmp	r3, #0	; 0x0
  4dd5f0:	0a000001 	beq	4dd5fc <_ZNK4Boat7isAliveEv+0x34>
  4dd5f4:	e3a00000 	mov	r0, #0	; 0x0
  4dd5f8:	e8bd8010 	pop	{r4, pc}
  4dd5fc:	e1a00004 	mov	r0, r4
  4dd600:	e5943000 	ldr	r3, [r4]
  4dd604:	e3a010a8 	mov	r1, #168	; 0xa8
  4dd608:	e1a0e00f 	mov	lr, pc
  4dd60c:	e593f024 	ldr	pc, [r3, #36]
  4dd610:	e2700001 	rsbs	r0, r0, #1	; 0x1
  4dd614:	33a00000 	movcc	r0, #0	; 0x0
  4dd618:	e8bd8010 	pop	{r4, pc}

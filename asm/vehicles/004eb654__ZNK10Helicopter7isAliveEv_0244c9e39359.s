/* _ZNK10Helicopter7isAliveEv
 * Helicopter::isAlive() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19719
 * Address: 0x004eb654  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 19719
 * Status: analysis listing
 */

004eb654 <_ZNK10Helicopter7isAliveEv>:
  4eb654:	e92d4010 	push	{r4, lr}
  4eb658:	e1a04000 	mov	r4, r0
  4eb65c:	ebfb8c58 	bl	3ce7c4 <_ZNK11LevelObject7isAliveEv>
  4eb660:	e3500000 	cmp	r0, #0	; 0x0
  4eb664:	0a00000d 	beq	4eb6a0 <_ZNK10Helicopter7isAliveEv+0x4c>
  4eb668:	e5d43791 	ldrb	r3, [r4, #1937]
  4eb66c:	e3530000 	cmp	r3, #0	; 0x0
  4eb670:	1a00000a 	bne	4eb6a0 <_ZNK10Helicopter7isAliveEv+0x4c>
  4eb674:	e5943374 	ldr	r3, [r4, #884]
  4eb678:	e3530000 	cmp	r3, #0	; 0x0
  4eb67c:	1a000007 	bne	4eb6a0 <_ZNK10Helicopter7isAliveEv+0x4c>
  4eb680:	e5d434f4 	ldrb	r3, [r4, #1268]
  4eb684:	e3530000 	cmp	r3, #0	; 0x0
  4eb688:	03a00001 	moveq	r0, #1	; 0x1
  4eb68c:	08bd8010 	popeq	{r4, pc}
  4eb690:	e5940838 	ldr	r0, [r4, #2104]
  4eb694:	e2500000 	subs	r0, r0, #0	; 0x0
  4eb698:	13a00001 	movne	r0, #1	; 0x1
  4eb69c:	e8bd8010 	pop	{r4, pc}
  4eb6a0:	e3a00000 	mov	r0, #0	; 0x0
  4eb6a4:	e8bd8010 	pop	{r4, pc}

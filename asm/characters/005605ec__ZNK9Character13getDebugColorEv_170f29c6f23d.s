/* _ZNK9Character13getDebugColorEv
 * Character::getDebugColor() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19123
 * Address: 0x005605ec  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 19123
 * Status: analysis listing
 */

005605ec <_ZNK9Character13getDebugColorEv>:
  5605ec:	e92d4070 	push	{r4, r5, r6, lr}
  5605f0:	e24dd008 	sub	sp, sp, #8	; 0x8
  5605f4:	e1a04000 	mov	r4, r0
  5605f8:	eb0029c1 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  5605fc:	e3500000 	cmp	r0, #0	; 0x0
  560600:	13a00002 	movne	r0, #2	; 0x2
  560604:	0a000001 	beq	560610 <_ZNK9Character13getDebugColorEv+0x24>
  560608:	e28dd008 	add	sp, sp, #8	; 0x8
  56060c:	e8bd8070 	pop	{r4, r5, r6, pc}
  560610:	e28d0004 	add	r0, sp, #4	; 0x4
  560614:	e1a01004 	mov	r1, r4
  560618:	ebf9b580 	bl	3cdc20 <_ZNK11LevelObject11getIdStringEv>
  56061c:	e59f306c 	ldr	r3, [pc, #108]	; 560690 <_ZNK9Character13getDebugColorEv+0xa4>
  560620:	e59d5004 	ldr	r5, [sp, #4]
  560624:	e79f3003 	ldr	r3, [pc, r3]
  560628:	e1a00005 	mov	r0, r5
  56062c:	e245500c 	sub	r5, r5, #12	; 0xc
  560630:	e5931000 	ldr	r1, [r3]
  560634:	ebf840ff 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  560638:	e59f3054 	ldr	r3, [pc, #84]	; 560694 <_ZNK9Character13getDebugColorEv+0xa8>
  56063c:	e79f3003 	ldr	r3, [pc, r3]
  560640:	e1550003 	cmp	r5, r3
  560644:	e1a06000 	mov	r6, r0
  560648:	1a000008 	bne	560670 <_ZNK9Character13getDebugColorEv+0x84>
  56064c:	e3560000 	cmp	r6, #0	; 0x0
  560650:	03a00004 	moveq	r0, #4	; 0x4
  560654:	0affffeb 	beq	560608 <_ZNK9Character13getDebugColorEv+0x1c>
  560658:	e1a00004 	mov	r0, r4
  56065c:	ebf9acee 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  560660:	e3500000 	cmp	r0, #0	; 0x0
  560664:	13a00009 	movne	r0, #9	; 0x9
  560668:	03a00007 	moveq	r0, #7	; 0x7
  56066c:	eaffffe5 	b	560608 <_ZNK9Character13getDebugColorEv+0x1c>
  560670:	e2850008 	add	r0, r5, #8	; 0x8
  560674:	e3e01000 	mvn	r1, #0	; 0x0
  560678:	eb1c8e18 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  56067c:	e3500000 	cmp	r0, #0	; 0x0
  560680:	cafffff1 	bgt	56064c <_ZNK9Character13getDebugColorEv+0x60>
  560684:	e1a00005 	mov	r0, r5
  560688:	ebf8af9b 	bl	38c4fc <_Z10GlitchFreePv>
  56068c:	eaffffee 	b	56064c <_ZNK9Character13getDebugColorEv+0x60>
  560690:	00926508 	.word	0x00926508
  560694:	009278dc 	.word	0x009278dc

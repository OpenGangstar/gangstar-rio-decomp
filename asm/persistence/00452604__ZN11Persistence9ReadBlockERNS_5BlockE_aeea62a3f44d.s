/* _ZN11Persistence9ReadBlockERNS_5BlockE
 * Persistence::ReadBlock(Persistence::Block&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27142
 * Address: 0x00452604  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence; source candidate from embedded path
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Alias symbol indices: 27142
 * Status: analysis listing
 */

00452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>:
  452604:	e92d4070 	push	{r4, r5, r6, lr}
  452608:	e5903004 	ldr	r3, [r0, #4]
  45260c:	e1a04000 	mov	r4, r0
  452610:	e1a05001 	mov	r5, r1
  452614:	e3530000 	cmp	r3, #0	; 0x0
  452618:	0a000002 	beq	452628 <_ZN11Persistence9ReadBlockERNS_5BlockE+0x24>
  45261c:	e5d32004 	ldrb	r2, [r3, #4]
  452620:	e3520000 	cmp	r2, #0	; 0x0
  452624:	1a000001 	bne	452630 <_ZN11Persistence9ReadBlockERNS_5BlockE+0x2c>
  452628:	e3a00000 	mov	r0, #0	; 0x0
  45262c:	e8bd8070 	pop	{r4, r5, r6, pc}
  452630:	e1a00003 	mov	r0, r3
  452634:	e5933000 	ldr	r3, [r3]
  452638:	e1a0e00f 	mov	lr, pc
  45263c:	e593f018 	ldr	pc, [r3, #24]
  452640:	e5941004 	ldr	r1, [r4, #4]
  452644:	e5953000 	ldr	r3, [r5]
  452648:	e1a06000 	mov	r6, r0
  45264c:	e1a00005 	mov	r0, r5
  452650:	e1a0e00f 	mov	lr, pc
  452654:	e593f008 	ldr	pc, [r3, #8]
  452658:	e5943004 	ldr	r3, [r4, #4]
  45265c:	e1a00003 	mov	r0, r3
  452660:	e5933000 	ldr	r3, [r3]
  452664:	e1a0e00f 	mov	lr, pc
  452668:	e593f018 	ldr	pc, [r3, #24]
  45266c:	e5953000 	ldr	r3, [r5]
  452670:	e1a04000 	mov	r4, r0
  452674:	e1a00005 	mov	r0, r5
  452678:	e1a0e00f 	mov	lr, pc
  45267c:	e593f010 	ldr	pc, [r3, #16]
  452680:	e0666004 	rsb	r6, r6, r4
  452684:	e1560000 	cmp	r6, r0
  452688:	13a00000 	movne	r0, #0	; 0x0
  45268c:	03a00001 	moveq	r0, #1	; 0x1
  452690:	e8bd8070 	pop	{r4, r5, r6, pc}

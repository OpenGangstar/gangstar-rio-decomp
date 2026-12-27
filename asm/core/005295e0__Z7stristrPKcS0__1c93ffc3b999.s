/* _Z7stristrPKcS0_
 * stristr(char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17317
 * Address: 0x005295e0  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:stristr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17317
 * Status: analysis listing
 */

005295e0 <_Z7stristrPKcS0_>:
  5295e0:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5295e4:	e5d1b000 	ldrb	fp, [r1]
  5295e8:	e1a0a001 	mov	sl, r1
  5295ec:	e35b0000 	cmp	fp, #0	; 0x0
  5295f0:	08bd8ff8 	popeq	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5295f4:	e1d030d0 	ldrsb	r3, [r0]
  5295f8:	e3530000 	cmp	r3, #0	; 0x0
  5295fc:	11a09000 	movne	r9, r0
  529600:	16efb07b 	uxtbne	fp, fp
  529604:	12808001 	addne	r8, r0, #1	; 0x1
  529608:	1a000004 	bne	529620 <_Z7stristrPKcS0_+0x40>
  52960c:	ea00001e 	b	52968c <_Z7stristrPKcS0_+0xac>
  529610:	e1a09008 	mov	r9, r8
  529614:	e0d830d1 	ldrsb	r3, [r8], #1
  529618:	e3530000 	cmp	r3, #0	; 0x0
  52961c:	0a00001a 	beq	52968c <_Z7stristrPKcS0_+0xac>
  529620:	e5d90000 	ldrb	r0, [r9]
  529624:	e3500000 	cmp	r0, #0	; 0x0
  529628:	11a0500a 	movne	r5, sl
  52962c:	11a0400b 	movne	r4, fp
  529630:	11a0600b 	movne	r6, fp
  529634:	0afffff5 	beq	529610 <_Z7stristrPKcS0_+0x30>
  529638:	e6af0070 	sxtb	r0, r0
  52963c:	ebf91d54 	bl	370b94 <tolower@plt>
  529640:	e1a07000 	mov	r7, r0
  529644:	e6af0076 	sxtb	r0, r6
  529648:	ebf91d51 	bl	370b94 <tolower@plt>
  52964c:	e1570000 	cmp	r7, r0
  529650:	0a000003 	beq	529664 <_Z7stristrPKcS0_+0x84>
  529654:	e3540000 	cmp	r4, #0	; 0x0
  529658:	1affffec 	bne	529610 <_Z7stristrPKcS0_+0x30>
  52965c:	e2480001 	sub	r0, r8, #1	; 0x1
  529660:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  529664:	e5f90001 	ldrb	r0, [r9, #1]!
  529668:	e3500000 	cmp	r0, #0	; 0x0
  52966c:	05d54001 	ldrbeq	r4, [r5, #1]
  529670:	0afffff7 	beq	529654 <_Z7stristrPKcS0_+0x74>
  529674:	e5f54001 	ldrb	r4, [r5, #1]!
  529678:	e3540000 	cmp	r4, #0	; 0x0
  52967c:	e6ef6074 	uxtb	r6, r4
  529680:	1affffec 	bne	529638 <_Z7stristrPKcS0_+0x58>
  529684:	e2480001 	sub	r0, r8, #1	; 0x1
  529688:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  52968c:	e3a00000 	mov	r0, #0	; 0x0
  529690:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* _ZN10AnimObject7SetAnimEi
 * AnimObject::SetAnim(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29055
 * Address: 0x005e73e4  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimObject
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29055
 * Status: analysis listing
 */

005e73e4 <_ZN10AnimObject7SetAnimEi>:
  5e73e4:	e92d4010 	push	{r4, lr}
  5e73e8:	e5903010 	ldr	r3, [r0, #16]
  5e73ec:	e1a04000 	mov	r4, r0
  5e73f0:	e1530001 	cmp	r3, r1
  5e73f4:	0a000006 	beq	5e7414 <_ZN10AnimObject7SetAnimEi+0x30>
  5e73f8:	e1a00004 	mov	r0, r4
  5e73fc:	ebfffff6 	bl	5e73dc <_ZN10AnimObject10ChangeAnimEi>
  5e7400:	e1a00004 	mov	r0, r4
  5e7404:	eb00000b 	bl	5e7438 <_ZN10AnimObject7RestartEv>
  5e7408:	e3e034ff 	mvn	r3, #-16777216	; 0xff000000
  5e740c:	e5843018 	str	r3, [r4, #24]
  5e7410:	e8bd8010 	pop	{r4, pc}
  5e7414:	e3510000 	cmp	r1, #0	; 0x0
  5e7418:	a8bd8010 	popge	{r4, pc}
  5e741c:	eafffff5 	b	5e73f8 <_ZN10AnimObject7SetAnimEi+0x14>

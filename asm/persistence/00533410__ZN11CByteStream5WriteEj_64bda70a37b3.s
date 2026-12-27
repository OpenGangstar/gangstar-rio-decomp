/* _ZN11CByteStream5WriteEj
 * CByteStream::Write(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 785
 * Address: 0x00533410  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 785
 * Status: analysis listing
 */

00533410 <_ZN11CByteStream5WriteEj>:
  533410:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  533414:	e1a05001 	mov	r5, r1
  533418:	e3a01004 	mov	r1, #4	; 0x4
  53341c:	e1a04000 	mov	r4, r0
  533420:	ebfffe67 	bl	532dc4 <_ZN11CByteStream13AssureAddSizeEi>
  533424:	e3500000 	cmp	r0, #0	; 0x0
  533428:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  53342c:	e594300c 	ldr	r3, [r4, #12]
  533430:	e1a06c25 	lsr	r6, r5, #24
  533434:	e5942000 	ldr	r2, [r4]
  533438:	e1a07825 	lsr	r7, r5, #16
  53343c:	e2830001 	add	r0, r3, #1	; 0x1
  533440:	e1a0c425 	lsr	ip, r5, #8
  533444:	e2801001 	add	r1, r0, #1	; 0x1
  533448:	e7c26003 	strb	r6, [r2, r3]
  53344c:	e2812001 	add	r2, r1, #1	; 0x1
  533450:	e5946000 	ldr	r6, [r4]
  533454:	e2823001 	add	r3, r2, #1	; 0x1
  533458:	e7c67000 	strb	r7, [r6, r0]
  53345c:	e5940000 	ldr	r0, [r4]
  533460:	e7c0c001 	strb	ip, [r0, r1]
  533464:	e5941000 	ldr	r1, [r4]
  533468:	e7c15002 	strb	r5, [r1, r2]
  53346c:	e5942008 	ldr	r2, [r4, #8]
  533470:	e584300c 	str	r3, [r4, #12]
  533474:	e1530002 	cmp	r3, r2
  533478:	c5843008 	strgt	r3, [r4, #8]
  53347c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}

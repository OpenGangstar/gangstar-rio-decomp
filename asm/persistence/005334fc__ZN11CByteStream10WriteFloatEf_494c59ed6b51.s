/* _ZN11CByteStream10WriteFloatEf
 * CByteStream::WriteFloat(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25785
 * Address: 0x005334fc  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25785
 * Status: analysis listing
 */

005334fc <_ZN11CByteStream10WriteFloatEf>:
  5334fc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  533500:	e1a05001 	mov	r5, r1
  533504:	e3a01004 	mov	r1, #4	; 0x4
  533508:	e1a04000 	mov	r4, r0
  53350c:	ebfffe2c 	bl	532dc4 <_ZN11CByteStream13AssureAddSizeEi>
  533510:	e3500000 	cmp	r0, #0	; 0x0
  533514:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  533518:	e594300c 	ldr	r3, [r4, #12]
  53351c:	e1a0cc25 	lsr	ip, r5, #24
  533520:	e5942000 	ldr	r2, [r4]
  533524:	e1a07845 	asr	r7, r5, #16
  533528:	e2830001 	add	r0, r3, #1	; 0x1
  53352c:	e2801001 	add	r1, r0, #1	; 0x1
  533530:	e7c2c003 	strb	ip, [r2, r3]
  533534:	e2812001 	add	r2, r1, #1	; 0x1
  533538:	e5946000 	ldr	r6, [r4]
  53353c:	e1a0c445 	asr	ip, r5, #8
  533540:	e2823001 	add	r3, r2, #1	; 0x1
  533544:	e7c67000 	strb	r7, [r6, r0]
  533548:	e5940000 	ldr	r0, [r4]
  53354c:	e7c0c001 	strb	ip, [r0, r1]
  533550:	e5941000 	ldr	r1, [r4]
  533554:	e7c15002 	strb	r5, [r1, r2]
  533558:	e5942008 	ldr	r2, [r4, #8]
  53355c:	e584300c 	str	r3, [r4, #12]
  533560:	e1530002 	cmp	r3, r2
  533564:	c5843008 	strgt	r3, [r4, #8]
  533568:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}

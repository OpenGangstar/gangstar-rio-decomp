/* _ZN11CByteStream10WriteShortEs
 * CByteStream::WriteShort(short)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22238
 * Address: 0x005330bc  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22238
 * Status: analysis listing
 */

005330bc <_ZN11CByteStream10WriteShortEs>:
  5330bc:	e92d4070 	push	{r4, r5, r6, lr}
  5330c0:	e1a05001 	mov	r5, r1
  5330c4:	e3a01002 	mov	r1, #2	; 0x2
  5330c8:	e1a04000 	mov	r4, r0
  5330cc:	ebffff3c 	bl	532dc4 <_ZN11CByteStream13AssureAddSizeEi>
  5330d0:	e3500000 	cmp	r0, #0	; 0x0
  5330d4:	08bd8070 	popeq	{r4, r5, r6, pc}
  5330d8:	e594100c 	ldr	r1, [r4, #12]
  5330dc:	e1a0c445 	asr	ip, r5, #8
  5330e0:	e5940000 	ldr	r0, [r4]
  5330e4:	e2812001 	add	r2, r1, #1	; 0x1
  5330e8:	e2823001 	add	r3, r2, #1	; 0x1
  5330ec:	e7c0c001 	strb	ip, [r0, r1]
  5330f0:	e5941000 	ldr	r1, [r4]
  5330f4:	e7c15002 	strb	r5, [r1, r2]
  5330f8:	e5942008 	ldr	r2, [r4, #8]
  5330fc:	e584300c 	str	r3, [r4, #12]
  533100:	e1530002 	cmp	r3, r2
  533104:	c5843008 	strgt	r3, [r4, #8]
  533108:	e8bd8070 	pop	{r4, r5, r6, pc}

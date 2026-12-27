/* _ZN11CByteStream5WriteEt
 * CByteStream::Write(unsigned short)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9508
 * Address: 0x005331cc  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9508
 * Status: analysis listing
 */

005331cc <_ZN11CByteStream5WriteEt>:
  5331cc:	e92d4070 	push	{r4, r5, r6, lr}
  5331d0:	e1a05001 	mov	r5, r1
  5331d4:	e3a01002 	mov	r1, #2	; 0x2
  5331d8:	e1a04000 	mov	r4, r0
  5331dc:	ebfffef8 	bl	532dc4 <_ZN11CByteStream13AssureAddSizeEi>
  5331e0:	e3500000 	cmp	r0, #0	; 0x0
  5331e4:	08bd8070 	popeq	{r4, r5, r6, pc}
  5331e8:	e594100c 	ldr	r1, [r4, #12]
  5331ec:	e1a0c425 	lsr	ip, r5, #8
  5331f0:	e5940000 	ldr	r0, [r4]
  5331f4:	e2812001 	add	r2, r1, #1	; 0x1
  5331f8:	e2823001 	add	r3, r2, #1	; 0x1
  5331fc:	e7c0c001 	strb	ip, [r0, r1]
  533200:	e5941000 	ldr	r1, [r4]
  533204:	e7c15002 	strb	r5, [r1, r2]
  533208:	e5942008 	ldr	r2, [r4, #8]
  53320c:	e584300c 	str	r3, [r4, #12]
  533210:	e1530002 	cmp	r3, r2
  533214:	c5843008 	strgt	r3, [r4, #8]
  533218:	e8bd8070 	pop	{r4, r5, r6, pc}

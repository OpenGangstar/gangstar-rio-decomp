/* _ZN11CByteStream5WriteEb
 * CByteStream::Write(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 642
 * Address: 0x00532ee8  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 642
 * Status: analysis listing
 */

00532ee8 <_ZN11CByteStream5WriteEb>:
  532ee8:	e92d4070 	push	{r4, r5, r6, lr}
  532eec:	e1a05001 	mov	r5, r1
  532ef0:	e3a01001 	mov	r1, #1	; 0x1
  532ef4:	e1a04000 	mov	r4, r0
  532ef8:	ebffffb1 	bl	532dc4 <_ZN11CByteStream13AssureAddSizeEi>
  532efc:	e3500000 	cmp	r0, #0	; 0x0
  532f00:	08bd8070 	popeq	{r4, r5, r6, pc}
  532f04:	e594200c 	ldr	r2, [r4, #12]
  532f08:	e5941000 	ldr	r1, [r4]
  532f0c:	e2823001 	add	r3, r2, #1	; 0x1
  532f10:	e7c15002 	strb	r5, [r1, r2]
  532f14:	e5942008 	ldr	r2, [r4, #8]
  532f18:	e584300c 	str	r3, [r4, #12]
  532f1c:	e1530002 	cmp	r3, r2
  532f20:	c5843008 	strgt	r3, [r4, #8]
  532f24:	e8bd8070 	pop	{r4, r5, r6, pc}

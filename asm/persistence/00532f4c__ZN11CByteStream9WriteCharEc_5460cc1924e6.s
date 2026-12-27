/* _ZN11CByteStream9WriteCharEc
 * CByteStream::WriteChar(char)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17596
 * Address: 0x00532f4c  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17596
 * Status: analysis listing
 */

00532f4c <_ZN11CByteStream9WriteCharEc>:
  532f4c:	e92d4070 	push	{r4, r5, r6, lr}
  532f50:	e1a05001 	mov	r5, r1
  532f54:	e3a01001 	mov	r1, #1	; 0x1
  532f58:	e1a04000 	mov	r4, r0
  532f5c:	ebffff98 	bl	532dc4 <_ZN11CByteStream13AssureAddSizeEi>
  532f60:	e3500000 	cmp	r0, #0	; 0x0
  532f64:	08bd8070 	popeq	{r4, r5, r6, pc}
  532f68:	e594200c 	ldr	r2, [r4, #12]
  532f6c:	e5941000 	ldr	r1, [r4]
  532f70:	e2823001 	add	r3, r2, #1	; 0x1
  532f74:	e7c15002 	strb	r5, [r1, r2]
  532f78:	e5942008 	ldr	r2, [r4, #8]
  532f7c:	e584300c 	str	r3, [r4, #12]
  532f80:	e1530002 	cmp	r3, r2
  532f84:	c5843008 	strgt	r3, [r4, #8]
  532f88:	e8bd8070 	pop	{r4, r5, r6, pc}

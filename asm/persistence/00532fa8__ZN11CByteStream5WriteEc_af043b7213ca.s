/* _ZN11CByteStream5WriteEc
 * CByteStream::Write(char)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5138
 * Address: 0x00532fa8  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5138
 * Status: analysis listing
 */

00532fa8 <_ZN11CByteStream5WriteEc>:
  532fa8:	e92d4070 	push	{r4, r5, r6, lr}
  532fac:	e1a05001 	mov	r5, r1
  532fb0:	e3a01001 	mov	r1, #1	; 0x1
  532fb4:	e1a04000 	mov	r4, r0
  532fb8:	ebffff81 	bl	532dc4 <_ZN11CByteStream13AssureAddSizeEi>
  532fbc:	e3500000 	cmp	r0, #0	; 0x0
  532fc0:	08bd8070 	popeq	{r4, r5, r6, pc}
  532fc4:	e594200c 	ldr	r2, [r4, #12]
  532fc8:	e5941000 	ldr	r1, [r4]
  532fcc:	e2823001 	add	r3, r2, #1	; 0x1
  532fd0:	e7c15002 	strb	r5, [r1, r2]
  532fd4:	e5942008 	ldr	r2, [r4, #8]
  532fd8:	e584300c 	str	r3, [r4, #12]
  532fdc:	e1530002 	cmp	r3, r2
  532fe0:	c5843008 	strgt	r3, [r4, #8]
  532fe4:	e8bd8070 	pop	{r4, r5, r6, pc}

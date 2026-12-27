/* _ZN11CByteStream9WriteBoolEb
 * CByteStream::WriteBool(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19805
 * Address: 0x00532e84  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19805
 * Status: analysis listing
 */

00532e84 <_ZN11CByteStream9WriteBoolEb>:
  532e84:	e92d4070 	push	{r4, r5, r6, lr}
  532e88:	e1a05001 	mov	r5, r1
  532e8c:	e3a01001 	mov	r1, #1	; 0x1
  532e90:	e1a04000 	mov	r4, r0
  532e94:	ebffffca 	bl	532dc4 <_ZN11CByteStream13AssureAddSizeEi>
  532e98:	e3500000 	cmp	r0, #0	; 0x0
  532e9c:	08bd8070 	popeq	{r4, r5, r6, pc}
  532ea0:	e594200c 	ldr	r2, [r4, #12]
  532ea4:	e5941000 	ldr	r1, [r4]
  532ea8:	e2823001 	add	r3, r2, #1	; 0x1
  532eac:	e7c15002 	strb	r5, [r1, r2]
  532eb0:	e5942008 	ldr	r2, [r4, #8]
  532eb4:	e584300c 	str	r3, [r4, #12]
  532eb8:	e1530002 	cmp	r3, r2
  532ebc:	c5843008 	strgt	r3, [r4, #8]
  532ec0:	e8bd8070 	pop	{r4, r5, r6, pc}

/* _ZN11CByteStream9WriteByteEh
 * CByteStream::WriteByte(unsigned char)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23960
 * Address: 0x00533004  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23960
 * Status: analysis listing
 */

00533004 <_ZN11CByteStream9WriteByteEh>:
  533004:	e92d4070 	push	{r4, r5, r6, lr}
  533008:	e1a05001 	mov	r5, r1
  53300c:	e3a01001 	mov	r1, #1	; 0x1
  533010:	e1a04000 	mov	r4, r0
  533014:	ebffff6a 	bl	532dc4 <_ZN11CByteStream13AssureAddSizeEi>
  533018:	e3500000 	cmp	r0, #0	; 0x0
  53301c:	08bd8070 	popeq	{r4, r5, r6, pc}
  533020:	e594200c 	ldr	r2, [r4, #12]
  533024:	e5941000 	ldr	r1, [r4]
  533028:	e2823001 	add	r3, r2, #1	; 0x1
  53302c:	e7c15002 	strb	r5, [r1, r2]
  533030:	e5942008 	ldr	r2, [r4, #8]
  533034:	e584300c 	str	r3, [r4, #12]
  533038:	e1530002 	cmp	r3, r2
  53303c:	c5843008 	strgt	r3, [r4, #8]
  533040:	e8bd8070 	pop	{r4, r5, r6, pc}

/* _ZN11CByteStream5WriteEh
 * CByteStream::Write(unsigned char)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28080
 * Address: 0x00533060  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28080
 * Status: analysis listing
 */

00533060 <_ZN11CByteStream5WriteEh>:
  533060:	e92d4070 	push	{r4, r5, r6, lr}
  533064:	e1a05001 	mov	r5, r1
  533068:	e3a01001 	mov	r1, #1	; 0x1
  53306c:	e1a04000 	mov	r4, r0
  533070:	ebffff53 	bl	532dc4 <_ZN11CByteStream13AssureAddSizeEi>
  533074:	e3500000 	cmp	r0, #0	; 0x0
  533078:	08bd8070 	popeq	{r4, r5, r6, pc}
  53307c:	e594200c 	ldr	r2, [r4, #12]
  533080:	e5941000 	ldr	r1, [r4]
  533084:	e2823001 	add	r3, r2, #1	; 0x1
  533088:	e7c15002 	strb	r5, [r1, r2]
  53308c:	e5942008 	ldr	r2, [r4, #8]
  533090:	e584300c 	str	r3, [r4, #12]
  533094:	e1530002 	cmp	r3, r2
  533098:	c5843008 	strgt	r3, [r4, #8]
  53309c:	e8bd8070 	pop	{r4, r5, r6, pc}

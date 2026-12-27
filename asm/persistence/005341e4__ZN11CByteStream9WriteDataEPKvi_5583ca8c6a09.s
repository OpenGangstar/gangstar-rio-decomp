/* _ZN11CByteStream9WriteDataEPKvi
 * CByteStream::WriteData(void const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8851
 * Address: 0x005341e4  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8851
 * Status: analysis listing
 */

005341e4 <_ZN11CByteStream9WriteDataEPKvi>:
  5341e4:	e92d4070 	push	{r4, r5, r6, lr}
  5341e8:	e1a06001 	mov	r6, r1
  5341ec:	e1a01002 	mov	r1, r2
  5341f0:	e1a05002 	mov	r5, r2
  5341f4:	e1a04000 	mov	r4, r0
  5341f8:	ebfffaf1 	bl	532dc4 <_ZN11CByteStream13AssureAddSizeEi>
  5341fc:	e3500000 	cmp	r0, #0	; 0x0
  534200:	08bd8070 	popeq	{r4, r5, r6, pc}
  534204:	e594300c 	ldr	r3, [r4, #12]
  534208:	e1a02005 	mov	r2, r5
  53420c:	e5940000 	ldr	r0, [r4]
  534210:	e1a01006 	mov	r1, r6
  534214:	e0800003 	add	r0, r0, r3
  534218:	ebf8f365 	bl	370fb4 <memcpy@plt>
  53421c:	e594200c 	ldr	r2, [r4, #12]
  534220:	e5943008 	ldr	r3, [r4, #8]
  534224:	e0855002 	add	r5, r5, r2
  534228:	e584500c 	str	r5, [r4, #12]
  53422c:	e1550003 	cmp	r5, r3
  534230:	c5845008 	strgt	r5, [r4, #8]
  534234:	e8bd8070 	pop	{r4, r5, r6, pc}

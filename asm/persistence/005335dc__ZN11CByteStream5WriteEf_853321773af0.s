/* _ZN11CByteStream5WriteEf
 * CByteStream::Write(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18964
 * Address: 0x005335dc  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18964
 * Status: analysis listing
 */

005335dc <_ZN11CByteStream5WriteEf>:
  5335dc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5335e0:	e1a05001 	mov	r5, r1
  5335e4:	e3a01004 	mov	r1, #4	; 0x4
  5335e8:	e1a04000 	mov	r4, r0
  5335ec:	ebfffdf4 	bl	532dc4 <_ZN11CByteStream13AssureAddSizeEi>
  5335f0:	e3500000 	cmp	r0, #0	; 0x0
  5335f4:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  5335f8:	e594300c 	ldr	r3, [r4, #12]
  5335fc:	e1a0cc25 	lsr	ip, r5, #24
  533600:	e5942000 	ldr	r2, [r4]
  533604:	e1a07845 	asr	r7, r5, #16
  533608:	e2830001 	add	r0, r3, #1	; 0x1
  53360c:	e2801001 	add	r1, r0, #1	; 0x1
  533610:	e7c2c003 	strb	ip, [r2, r3]
  533614:	e2812001 	add	r2, r1, #1	; 0x1
  533618:	e5946000 	ldr	r6, [r4]
  53361c:	e1a0c445 	asr	ip, r5, #8
  533620:	e2823001 	add	r3, r2, #1	; 0x1
  533624:	e7c67000 	strb	r7, [r6, r0]
  533628:	e5940000 	ldr	r0, [r4]
  53362c:	e7c0c001 	strb	ip, [r0, r1]
  533630:	e5941000 	ldr	r1, [r4]
  533634:	e7c15002 	strb	r5, [r1, r2]
  533638:	e5942008 	ldr	r2, [r4, #8]
  53363c:	e584300c 	str	r3, [r4, #12]
  533640:	e1530002 	cmp	r3, r2
  533644:	c5843008 	strgt	r3, [r4, #8]
  533648:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}

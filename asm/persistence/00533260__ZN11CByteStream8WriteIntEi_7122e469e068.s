/* _ZN11CByteStream8WriteIntEi
 * CByteStream::WriteInt(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13867
 * Address: 0x00533260  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13867
 * Status: analysis listing
 */

00533260 <_ZN11CByteStream8WriteIntEi>:
  533260:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  533264:	e1a05001 	mov	r5, r1
  533268:	e3a01004 	mov	r1, #4	; 0x4
  53326c:	e1a04000 	mov	r4, r0
  533270:	ebfffed3 	bl	532dc4 <_ZN11CByteStream13AssureAddSizeEi>
  533274:	e3500000 	cmp	r0, #0	; 0x0
  533278:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  53327c:	e594300c 	ldr	r3, [r4, #12]
  533280:	e1a06c25 	lsr	r6, r5, #24
  533284:	e5942000 	ldr	r2, [r4]
  533288:	e1a07845 	asr	r7, r5, #16
  53328c:	e2830001 	add	r0, r3, #1	; 0x1
  533290:	e1a0c445 	asr	ip, r5, #8
  533294:	e2801001 	add	r1, r0, #1	; 0x1
  533298:	e7c26003 	strb	r6, [r2, r3]
  53329c:	e2812001 	add	r2, r1, #1	; 0x1
  5332a0:	e5946000 	ldr	r6, [r4]
  5332a4:	e2823001 	add	r3, r2, #1	; 0x1
  5332a8:	e7c67000 	strb	r7, [r6, r0]
  5332ac:	e5940000 	ldr	r0, [r4]
  5332b0:	e7c0c001 	strb	ip, [r0, r1]
  5332b4:	e5941000 	ldr	r1, [r4]
  5332b8:	e7c15002 	strb	r5, [r1, r2]
  5332bc:	e5942008 	ldr	r2, [r4, #8]
  5332c0:	e584300c 	str	r3, [r4, #12]
  5332c4:	e1530002 	cmp	r3, r2
  5332c8:	c5843008 	strgt	r3, [r4, #8]
  5332cc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}

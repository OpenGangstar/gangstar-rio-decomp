/* _ZN11CByteStream5WriteEi
 * CByteStream::Write(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32527
 * Address: 0x00533324  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32527
 * Status: analysis listing
 */

00533324 <_ZN11CByteStream5WriteEi>:
  533324:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  533328:	e1a05001 	mov	r5, r1
  53332c:	e3a01004 	mov	r1, #4	; 0x4
  533330:	e1a04000 	mov	r4, r0
  533334:	ebfffea2 	bl	532dc4 <_ZN11CByteStream13AssureAddSizeEi>
  533338:	e3500000 	cmp	r0, #0	; 0x0
  53333c:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  533340:	e594300c 	ldr	r3, [r4, #12]
  533344:	e1a06c25 	lsr	r6, r5, #24
  533348:	e5942000 	ldr	r2, [r4]
  53334c:	e1a07845 	asr	r7, r5, #16
  533350:	e2830001 	add	r0, r3, #1	; 0x1
  533354:	e1a0c445 	asr	ip, r5, #8
  533358:	e2801001 	add	r1, r0, #1	; 0x1
  53335c:	e7c26003 	strb	r6, [r2, r3]
  533360:	e2812001 	add	r2, r1, #1	; 0x1
  533364:	e5946000 	ldr	r6, [r4]
  533368:	e2823001 	add	r3, r2, #1	; 0x1
  53336c:	e7c67000 	strb	r7, [r6, r0]
  533370:	e5940000 	ldr	r0, [r4]
  533374:	e7c0c001 	strb	ip, [r0, r1]
  533378:	e5941000 	ldr	r1, [r4]
  53337c:	e7c15002 	strb	r5, [r1, r2]
  533380:	e5942008 	ldr	r2, [r4, #8]
  533384:	e584300c 	str	r3, [r4, #12]
  533388:	e1530002 	cmp	r3, r2
  53338c:	c5843008 	strgt	r3, [r4, #8]
  533390:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}

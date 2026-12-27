/* _ZN10DataStreamC1ER6StreamNS_6endianE
 * DataStream::DataStream(Stream&, DataStream::endian)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34347
 * Address: 0x0053526c  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34347
 * Status: analysis listing
 */

0053526c <_ZN10DataStreamC1ER6StreamNS_6endianE>:
  53526c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  535270:	e59f404c 	ldr	r4, [pc, #76]	; 5352c4 <_ZN10DataStreamC1ER6StreamNS_6endianE+0x58>
  535274:	e24dd00c 	sub	sp, sp, #12	; 0xc
  535278:	e1a06000 	mov	r6, r0
  53527c:	e1a05001 	mov	r5, r1
  535280:	e1a07002 	mov	r7, r2
  535284:	eb000438 	bl	53636c <_ZN6StreamC2Ev>
  535288:	e59f3038 	ldr	r3, [pc, #56]	; 5352c8 <_ZN10DataStreamC1ER6StreamNS_6endianE+0x5c>
  53528c:	e08f4004 	add	r4, pc, r4
  535290:	e5865008 	str	r5, [r6, #8]
  535294:	e3570001 	cmp	r7, #1	; 0x1
  535298:	13a02000 	movne	r2, #0	; 0x0
  53529c:	03a02001 	moveq	r2, #1	; 0x1
  5352a0:	e1a00006 	mov	r0, r6
  5352a4:	e7943003 	ldr	r3, [r4, r3]
  5352a8:	e2833008 	add	r3, r3, #8	; 0x8
  5352ac:	e5863000 	str	r3, [r6]
  5352b0:	e5d53004 	ldrb	r3, [r5, #4]
  5352b4:	e5c6200c 	strb	r2, [r6, #12]
  5352b8:	e5c63004 	strb	r3, [r6, #4]
  5352bc:	e28dd00c 	add	sp, sp, #12	; 0xc
  5352c0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5352c4:	00950218 	.word	0x00950218
  5352c8:	0000299c 	.word	0x0000299c

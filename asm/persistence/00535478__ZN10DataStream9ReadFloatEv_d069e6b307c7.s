/* _ZN10DataStream9ReadFloatEv
 * DataStream::ReadFloat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31042
 * Address: 0x00535478  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31042
 * Status: analysis listing
 */

00535478 <_ZN10DataStream9ReadFloatEv>:
  535478:	e92d4010 	push	{r4, lr}
  53547c:	e24dd008 	sub	sp, sp, #8	; 0x8
  535480:	e28d1004 	add	r1, sp, #4	; 0x4
  535484:	e3a02004 	mov	r2, #4	; 0x4
  535488:	e5903000 	ldr	r3, [r0]
  53548c:	e1a04000 	mov	r4, r0
  535490:	e1a0e00f 	mov	lr, pc
  535494:	e593f00c 	ldr	pc, [r3, #12]
  535498:	e5d4300c 	ldrb	r3, [r4, #12]
  53549c:	e3530000 	cmp	r3, #0	; 0x0
  5354a0:	159d3004 	ldrne	r3, [sp, #4]
  5354a4:	059d0004 	ldreq	r0, [sp, #4]
  5354a8:	120328ff 	andne	r2, r3, #16711680	; 0xff0000
  5354ac:	12030cff 	andne	r0, r3, #65280	; 0xff00
  5354b0:	11a01c23 	lsrne	r1, r3, #24
  5354b4:	11813c03 	orrne	r3, r1, r3, lsl #24
  5354b8:	11833422 	orrne	r3, r3, r2, lsr #8
  5354bc:	11830400 	orrne	r0, r3, r0, lsl #8
  5354c0:	e28dd008 	add	sp, sp, #8	; 0x8
  5354c4:	e8bd8010 	pop	{r4, pc}

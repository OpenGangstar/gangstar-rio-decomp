/* _ZN10DataStream7ReadIntEv
 * DataStream::ReadInt()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20033
 * Address: 0x005353e8  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20033
 * Status: analysis listing
 */

005353e8 <_ZN10DataStream7ReadIntEv>:
  5353e8:	e92d4010 	push	{r4, lr}
  5353ec:	e24dd008 	sub	sp, sp, #8	; 0x8
  5353f0:	e28d1008 	add	r1, sp, #8	; 0x8
  5353f4:	e3a02004 	mov	r2, #4	; 0x4
  5353f8:	e3a03000 	mov	r3, #0	; 0x0
  5353fc:	e1a04000 	mov	r4, r0
  535400:	e5213004 	str	r3, [r1, #-4]!
  535404:	e5903000 	ldr	r3, [r0]
  535408:	e1a0e00f 	mov	lr, pc
  53540c:	e593f00c 	ldr	pc, [r3, #12]
  535410:	e5d4300c 	ldrb	r3, [r4, #12]
  535414:	e3530000 	cmp	r3, #0	; 0x0
  535418:	159d3004 	ldrne	r3, [sp, #4]
  53541c:	059d0004 	ldreq	r0, [sp, #4]
  535420:	120328ff 	andne	r2, r3, #16711680	; 0xff0000
  535424:	12030cff 	andne	r0, r3, #65280	; 0xff00
  535428:	11a01c23 	lsrne	r1, r3, #24
  53542c:	11813c03 	orrne	r3, r1, r3, lsl #24
  535430:	11833422 	orrne	r3, r3, r2, lsr #8
  535434:	11830400 	orrne	r0, r3, r0, lsl #8
  535438:	e28dd008 	add	sp, sp, #8	; 0x8
  53543c:	e8bd8010 	pop	{r4, pc}

/* _ZlsIfER11WriteStreamS1_RKT_
 * WriteStream& operator<< <float>(WriteStream&, float const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30247
 * Address: 0x0054834c  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: typed WriteStream or ReadStream operator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30247
 * Status: analysis listing
 */

0054834c <_ZlsIfER11WriteStreamS1_RKT_>:
  54834c:	e92d4010 	push	{r4, lr}
  548350:	e5913000 	ldr	r3, [r1]
  548354:	e24dd008 	sub	sp, sp, #8	; 0x8
  548358:	e1a04000 	mov	r4, r0
  54835c:	e58d3004 	str	r3, [sp, #4]
  548360:	e5d02004 	ldrb	r2, [r0, #4]
  548364:	e3520000 	cmp	r2, #0	; 0x0
  548368:	0a000006 	beq	548388 <_ZlsIfER11WriteStreamS1_RKT_+0x3c>
  54836c:	e20318ff 	and	r1, r3, #16711680	; 0xff0000
  548370:	e1a00c23 	lsr	r0, r3, #24
  548374:	e2032cff 	and	r2, r3, #65280	; 0xff00
  548378:	e1803c03 	orr	r3, r0, r3, lsl #24
  54837c:	e1833421 	orr	r3, r3, r1, lsr #8
  548380:	e1833402 	orr	r3, r3, r2, lsl #8
  548384:	e58d3004 	str	r3, [sp, #4]
  548388:	e5943000 	ldr	r3, [r4]
  54838c:	e1a00004 	mov	r0, r4
  548390:	e28d1004 	add	r1, sp, #4	; 0x4
  548394:	e3a02004 	mov	r2, #4	; 0x4
  548398:	e1a0e00f 	mov	lr, pc
  54839c:	e593f000 	ldr	pc, [r3]
  5483a0:	e1a00004 	mov	r0, r4
  5483a4:	e28dd008 	add	sp, sp, #8	; 0x8
  5483a8:	e8bd8010 	pop	{r4, pc}

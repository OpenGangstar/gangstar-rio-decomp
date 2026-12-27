/* _ZlsIhER11WriteStreamS1_RKT_
 * WriteStream& operator<< <unsigned char>(WriteStream&, unsigned char const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6450
 * Address: 0x005483fc  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: typed WriteStream or ReadStream operator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6450
 * Status: analysis listing
 */

005483fc <_ZlsIhER11WriteStreamS1_RKT_>:
  5483fc:	e92d4010 	push	{r4, lr}
  548400:	e5d13000 	ldrb	r3, [r1]
  548404:	e24dd008 	sub	sp, sp, #8	; 0x8
  548408:	e5d02004 	ldrb	r2, [r0, #4]
  54840c:	e1a04000 	mov	r4, r0
  548410:	e28d1007 	add	r1, sp, #7	; 0x7
  548414:	e3520000 	cmp	r2, #0	; 0x0
  548418:	e5cd3007 	strb	r3, [sp, #7]
  54841c:	15cd3006 	strbne	r3, [sp, #6]
  548420:	e3a02001 	mov	r2, #1	; 0x1
  548424:	e5903000 	ldr	r3, [r0]
  548428:	e1a0e00f 	mov	lr, pc
  54842c:	e593f000 	ldr	pc, [r3]
  548430:	e1a00004 	mov	r0, r4
  548434:	e28dd008 	add	sp, sp, #8	; 0x8
  548438:	e8bd8010 	pop	{r4, pc}

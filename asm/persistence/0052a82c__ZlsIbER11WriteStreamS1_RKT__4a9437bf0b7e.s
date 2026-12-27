/* _ZlsIbER11WriteStreamS1_RKT_
 * WriteStream& operator<< <bool>(WriteStream&, bool const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11018
 * Address: 0x0052a82c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: typed WriteStream or ReadStream operator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11018
 * Status: analysis listing
 */

0052a82c <_ZlsIbER11WriteStreamS1_RKT_>:
  52a82c:	e92d4010 	push	{r4, lr}
  52a830:	e5d1c000 	ldrb	ip, [r1]
  52a834:	e24dd008 	sub	sp, sp, #8	; 0x8
  52a838:	e1a04000 	mov	r4, r0
  52a83c:	e28d1008 	add	r1, sp, #8	; 0x8
  52a840:	e35c0000 	cmp	ip, #0	; 0x0
  52a844:	e5903000 	ldr	r3, [r0]
  52a848:	13a0c0ff 	movne	ip, #255	; 0xff
  52a84c:	e3a02001 	mov	r2, #1	; 0x1
  52a850:	e561c001 	strb	ip, [r1, #-1]!
  52a854:	e1a0e00f 	mov	lr, pc
  52a858:	e593f000 	ldr	pc, [r3]
  52a85c:	e1a00004 	mov	r0, r4
  52a860:	e28dd008 	add	sp, sp, #8	; 0x8
  52a864:	e8bd8010 	pop	{r4, pc}

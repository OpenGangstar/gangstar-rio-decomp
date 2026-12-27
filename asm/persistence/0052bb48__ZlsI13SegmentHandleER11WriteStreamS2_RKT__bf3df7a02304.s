/* _ZlsI13SegmentHandleER11WriteStreamS2_RKT_
 * WriteStream& operator<< <SegmentHandle>(WriteStream&, SegmentHandle const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4886
 * Address: 0x0052bb48  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: typed WriteStream or ReadStream operator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4886
 * Status: analysis listing
 */

0052bb48 <_ZlsI13SegmentHandleER11WriteStreamS2_RKT_>:
  52bb48:	e92d4010 	push	{r4, lr}
  52bb4c:	e5d02004 	ldrb	r2, [r0, #4]
  52bb50:	e5913004 	ldr	r3, [r1, #4]
  52bb54:	e24dd008 	sub	sp, sp, #8	; 0x8
  52bb58:	e3520000 	cmp	r2, #0	; 0x0
  52bb5c:	e1a04000 	mov	r4, r0
  52bb60:	e58d3004 	str	r3, [sp, #4]
  52bb64:	0a000006 	beq	52bb84 <_ZlsI13SegmentHandleER11WriteStreamS2_RKT_+0x3c>
  52bb68:	e1a02c23 	lsr	r2, r3, #24
  52bb6c:	e20318ff 	and	r1, r3, #16711680	; 0xff0000
  52bb70:	e1822c03 	orr	r2, r2, r3, lsl #24
  52bb74:	e2033cff 	and	r3, r3, #65280	; 0xff00
  52bb78:	e1822421 	orr	r2, r2, r1, lsr #8
  52bb7c:	e1823403 	orr	r3, r2, r3, lsl #8
  52bb80:	e58d3004 	str	r3, [sp, #4]
  52bb84:	e5943000 	ldr	r3, [r4]
  52bb88:	e1a00004 	mov	r0, r4
  52bb8c:	e28d1004 	add	r1, sp, #4	; 0x4
  52bb90:	e3a02004 	mov	r2, #4	; 0x4
  52bb94:	e1a0e00f 	mov	lr, pc
  52bb98:	e593f000 	ldr	pc, [r3]
  52bb9c:	e1a00004 	mov	r0, r4
  52bba0:	e28dd008 	add	sp, sp, #8	; 0x8
  52bba4:	e8bd8010 	pop	{r4, pc}

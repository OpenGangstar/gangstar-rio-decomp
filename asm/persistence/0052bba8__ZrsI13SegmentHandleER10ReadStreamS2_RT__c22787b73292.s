/* _ZrsI13SegmentHandleER10ReadStreamS2_RT_
 * ReadStream& operator>><SegmentHandle>(ReadStream&, SegmentHandle&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4689
 * Address: 0x0052bba8  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: typed WriteStream or ReadStream operator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4689
 * Status: analysis listing
 */

0052bba8 <_ZrsI13SegmentHandleER10ReadStreamS2_RT_>:
  52bba8:	e92d4070 	push	{r4, r5, r6, lr}
  52bbac:	e5903004 	ldr	r3, [r0, #4]
  52bbb0:	e1a04000 	mov	r4, r0
  52bbb4:	e1a05001 	mov	r5, r1
  52bbb8:	e3a02004 	mov	r2, #4	; 0x4
  52bbbc:	e4813004 	str	r3, [r1], #4
  52bbc0:	e5903000 	ldr	r3, [r0]
  52bbc4:	e1a0e00f 	mov	lr, pc
  52bbc8:	e593f000 	ldr	pc, [r3]
  52bbcc:	e5d43008 	ldrb	r3, [r4, #8]
  52bbd0:	e3530000 	cmp	r3, #0	; 0x0
  52bbd4:	0a000007 	beq	52bbf8 <_ZrsI13SegmentHandleER10ReadStreamS2_RT_+0x50>
  52bbd8:	e5953004 	ldr	r3, [r5, #4]
  52bbdc:	e20318ff 	and	r1, r3, #16711680	; 0xff0000
  52bbe0:	e2032cff 	and	r2, r3, #65280	; 0xff00
  52bbe4:	e1a00c23 	lsr	r0, r3, #24
  52bbe8:	e1803c03 	orr	r3, r0, r3, lsl #24
  52bbec:	e1833421 	orr	r3, r3, r1, lsr #8
  52bbf0:	e1833402 	orr	r3, r3, r2, lsl #8
  52bbf4:	e5853004 	str	r3, [r5, #4]
  52bbf8:	e1a00004 	mov	r0, r4
  52bbfc:	e8bd8070 	pop	{r4, r5, r6, pc}

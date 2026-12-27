/* _ZrsIfER10ReadStreamS1_RT_
 * ReadStream& operator>><float>(ReadStream&, float&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23651
 * Address: 0x005483ac  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: typed WriteStream or ReadStream operator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23651
 * Status: analysis listing
 */

005483ac <_ZrsIfER10ReadStreamS1_RT_>:
  5483ac:	e92d4070 	push	{r4, r5, r6, lr}
  5483b0:	e1a04000 	mov	r4, r0
  5483b4:	e5903000 	ldr	r3, [r0]
  5483b8:	e3a02004 	mov	r2, #4	; 0x4
  5483bc:	e1a05001 	mov	r5, r1
  5483c0:	e1a0e00f 	mov	lr, pc
  5483c4:	e593f000 	ldr	pc, [r3]
  5483c8:	e5d43008 	ldrb	r3, [r4, #8]
  5483cc:	e3530000 	cmp	r3, #0	; 0x0
  5483d0:	0a000007 	beq	5483f4 <_ZrsIfER10ReadStreamS1_RT_+0x48>
  5483d4:	e5953000 	ldr	r3, [r5]
  5483d8:	e20318ff 	and	r1, r3, #16711680	; 0xff0000
  5483dc:	e2032cff 	and	r2, r3, #65280	; 0xff00
  5483e0:	e1a00c23 	lsr	r0, r3, #24
  5483e4:	e1803c03 	orr	r3, r0, r3, lsl #24
  5483e8:	e1833421 	orr	r3, r3, r1, lsr #8
  5483ec:	e1833402 	orr	r3, r3, r2, lsl #8
  5483f0:	e5853000 	str	r3, [r5]
  5483f4:	e1a00004 	mov	r0, r4
  5483f8:	e8bd8070 	pop	{r4, r5, r6, pc}

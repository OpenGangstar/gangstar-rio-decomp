/* _ZrsIbER10ReadStreamS1_RT_
 * ReadStream& operator>><bool>(ReadStream&, bool&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20380
 * Address: 0x0052a7ec  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: typed WriteStream or ReadStream operator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20380
 * Status: analysis listing
 */

0052a7ec <_ZrsIbER10ReadStreamS1_RT_>:
  52a7ec:	e92d4030 	push	{r4, r5, lr}
  52a7f0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  52a7f4:	e1a05001 	mov	r5, r1
  52a7f8:	e3a02001 	mov	r2, #1	; 0x1
  52a7fc:	e28d1007 	add	r1, sp, #7	; 0x7
  52a800:	e5903000 	ldr	r3, [r0]
  52a804:	e1a04000 	mov	r4, r0
  52a808:	e1a0e00f 	mov	lr, pc
  52a80c:	e593f000 	ldr	pc, [r3]
  52a810:	e5dd3007 	ldrb	r3, [sp, #7]
  52a814:	e1a00004 	mov	r0, r4
  52a818:	e2533000 	subs	r3, r3, #0	; 0x0
  52a81c:	13a03001 	movne	r3, #1	; 0x1
  52a820:	e5c53000 	strb	r3, [r5]
  52a824:	e28dd00c 	add	sp, sp, #12	; 0xc
  52a828:	e8bd8030 	pop	{r4, r5, pc}

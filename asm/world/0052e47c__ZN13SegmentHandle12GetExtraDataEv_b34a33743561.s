/* _ZN13SegmentHandle12GetExtraDataEv
 * SegmentHandle::GetExtraData()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32350
 * Address: 0x0052e47c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SegmentHandle
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32350
 * Status: analysis listing
 */

0052e47c <_ZN13SegmentHandle12GetExtraDataEv>:
  52e47c:	e92d4010 	push	{r4, lr}
  52e480:	e5903000 	ldr	r3, [r0]
  52e484:	e5901004 	ldr	r1, [r0, #4]
  52e488:	e1a00003 	mov	r0, r3
  52e48c:	e5933000 	ldr	r3, [r3]
  52e490:	e1a0e00f 	mov	lr, pc
  52e494:	e593f05c 	ldr	pc, [r3, #92]
  52e498:	e3500000 	cmp	r0, #0	; 0x0
  52e49c:	1a000001 	bne	52e4a8 <_ZN13SegmentHandle12GetExtraDataEv+0x2c>
  52e4a0:	e3a00000 	mov	r0, #0	; 0x0
  52e4a4:	e8bd8010 	pop	{r4, pc}
  52e4a8:	e5903000 	ldr	r3, [r0]
  52e4ac:	e3530000 	cmp	r3, #0	; 0x0
  52e4b0:	18bd8010 	popne	{r4, pc}
  52e4b4:	eafffff9 	b	52e4a0 <_ZN13SegmentHandle12GetExtraDataEv+0x24>

/* _ZN13SegmentHandle10SetVisibleEb
 * SegmentHandle::SetVisible(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13065
 * Address: 0x0052e53c  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SegmentHandle
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13065
 * Status: analysis listing
 */

0052e53c <_ZN13SegmentHandle10SetVisibleEb>:
  52e53c:	e92d4010 	push	{r4, lr}
  52e540:	e5903000 	ldr	r3, [r0]
  52e544:	e1a02001 	mov	r2, r1
  52e548:	e5901004 	ldr	r1, [r0, #4]
  52e54c:	e1a00003 	mov	r0, r3
  52e550:	e5933000 	ldr	r3, [r3]
  52e554:	e1a0e00f 	mov	lr, pc
  52e558:	e593f054 	ldr	pc, [r3, #84]
  52e55c:	e8bd8010 	pop	{r4, pc}

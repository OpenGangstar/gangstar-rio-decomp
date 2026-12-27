/* _ZN13SegmentHandle14GetSegmentInfoERN6glitch5scene12SSegmentInfoE
 * SegmentHandle::GetSegmentInfo(glitch::scene::SSegmentInfo&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35333
 * Address: 0x0052e4c8  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SegmentHandle
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35333
 * Status: analysis listing
 */

0052e4c8 <_ZN13SegmentHandle14GetSegmentInfoERN6glitch5scene12SSegmentInfoE>:
  52e4c8:	e92d4010 	push	{r4, lr}
  52e4cc:	e5903000 	ldr	r3, [r0]
  52e4d0:	e1a02001 	mov	r2, r1
  52e4d4:	e5901004 	ldr	r1, [r0, #4]
  52e4d8:	e1a00003 	mov	r0, r3
  52e4dc:	e5933000 	ldr	r3, [r3]
  52e4e0:	e1a0e00f 	mov	lr, pc
  52e4e4:	e593f044 	ldr	pc, [r3, #68]
  52e4e8:	e8bd8010 	pop	{r4, pc}

/* _ZN13SegmentHandleaSERKS_
 * SegmentHandle::operator=(SegmentHandle const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1737
 * Address: 0x0052e3e8  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SegmentHandle
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1737
 * Status: analysis listing
 */

0052e3e8 <_ZN13SegmentHandleaSERKS_>:
  52e3e8:	e5912000 	ldr	r2, [r1]
  52e3ec:	e5802000 	str	r2, [r0]
  52e3f0:	e5912004 	ldr	r2, [r1, #4]
  52e3f4:	e5802004 	str	r2, [r0, #4]
  52e3f8:	e12fff1e 	bx	lr

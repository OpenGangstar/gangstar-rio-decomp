/* _ZN13SegmentHandleC1ERKS_
 * SegmentHandle::SegmentHandle(SegmentHandle const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32810
 * Address: 0x0052e3d4  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SegmentHandle
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32810
 * Status: analysis listing
 */

0052e3d4 <_ZN13SegmentHandleC1ERKS_>:
  52e3d4:	e5912000 	ldr	r2, [r1]
  52e3d8:	e5802000 	str	r2, [r0]
  52e3dc:	e5912004 	ldr	r2, [r1, #4]
  52e3e0:	e5802004 	str	r2, [r0, #4]
  52e3e4:	e12fff1e 	bx	lr

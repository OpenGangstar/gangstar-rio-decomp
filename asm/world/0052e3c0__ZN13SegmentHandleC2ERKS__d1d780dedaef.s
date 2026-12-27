/* _ZN13SegmentHandleC2ERKS_
 * SegmentHandle::SegmentHandle(SegmentHandle const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26227
 * Address: 0x0052e3c0  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SegmentHandle
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26227
 * Status: analysis listing
 */

0052e3c0 <_ZN13SegmentHandleC2ERKS_>:
  52e3c0:	e5912000 	ldr	r2, [r1]
  52e3c4:	e5802000 	str	r2, [r0]
  52e3c8:	e5912004 	ldr	r2, [r1, #4]
  52e3cc:	e5802004 	str	r2, [r0, #4]
  52e3d0:	e12fff1e 	bx	lr

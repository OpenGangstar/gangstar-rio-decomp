/* _ZN13SegmentHandle5ResetEv
 * SegmentHandle::Reset()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22735
 * Address: 0x0052e428  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SegmentHandle
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22735
 * Status: analysis listing
 */

0052e428 <_ZN13SegmentHandle5ResetEv>:
  52e428:	e3e03000 	mvn	r3, #0	; 0x0
  52e42c:	e5803004 	str	r3, [r0, #4]
  52e430:	e3a03000 	mov	r3, #0	; 0x0
  52e434:	e5803000 	str	r3, [r0]
  52e438:	e12fff1e 	bx	lr

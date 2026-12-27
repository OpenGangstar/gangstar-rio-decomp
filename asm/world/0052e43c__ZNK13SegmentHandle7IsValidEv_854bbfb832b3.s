/* _ZNK13SegmentHandle7IsValidEv
 * SegmentHandle::IsValid() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27817
 * Address: 0x0052e43c  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SegmentHandle
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27817
 * Status: analysis listing
 */

0052e43c <_ZNK13SegmentHandle7IsValidEv>:
  52e43c:	e5903004 	ldr	r3, [r0, #4]
  52e440:	e3730001 	cmn	r3, #1	; 0x1
  52e444:	03a00000 	moveq	r0, #0	; 0x0
  52e448:	012fff1e 	bxeq	lr
  52e44c:	e5900000 	ldr	r0, [r0]
  52e450:	e2500000 	subs	r0, r0, #0	; 0x0
  52e454:	13a00001 	movne	r0, #1	; 0x1
  52e458:	e12fff1e 	bx	lr

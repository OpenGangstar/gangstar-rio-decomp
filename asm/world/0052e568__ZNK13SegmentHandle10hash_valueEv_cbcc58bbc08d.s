/* _ZNK13SegmentHandle10hash_valueEv
 * SegmentHandle::hash_value() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15876
 * Address: 0x0052e568  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SegmentHandle
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15876
 * Status: analysis listing
 */

0052e568 <_ZNK13SegmentHandle10hash_valueEv>:
  52e568:	e8900009 	ldm	r0, {r0, r3}
  52e56c:	e1a03903 	lsl	r3, r3, #18
  52e570:	e3c003ff 	bic	r0, r0, #-67108861	; 0xfc000003
  52e574:	e1a03923 	lsr	r3, r3, #18
  52e578:	e0830600 	add	r0, r3, r0, lsl #12
  52e57c:	e12fff1e 	bx	lr

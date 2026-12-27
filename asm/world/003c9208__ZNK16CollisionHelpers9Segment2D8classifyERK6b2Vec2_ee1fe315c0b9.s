/* _ZNK16CollisionHelpers9Segment2D8classifyERK6b2Vec2
 * CollisionHelpers::Segment2D::classify(b2Vec2 const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15997
 * Address: 0x003c9208  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionHelpers
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15997
 * Status: analysis listing
 */

003c9208 <_ZNK16CollisionHelpers9Segment2D8classifyERK6b2Vec2>:
  3c9208:	edd07a01 	flds	s15, [r0, #4]
  3c920c:	ed907a02 	flds	s14, [r0, #8]
  3c9210:	edd06a04 	flds	s13, [r0, #16]
  3c9214:	ed915a00 	flds	s10, [r1]
  3c9218:	ee766ac7 	fsubs	s13, s13, s14
  3c921c:	ed906a03 	flds	s12, [r0, #12]
  3c9220:	edd15a01 	flds	s11, [r1, #4]
  3c9224:	ee375ac5 	fsubs	s10, s15, s10
  3c9228:	ee656a26 	fmuls	s13, s10, s13
  3c922c:	ee377a65 	fsubs	s14, s14, s11
  3c9230:	ee767a67 	fsubs	s15, s12, s15
  3c9234:	ee576a27 	fmscs	s13, s14, s15
  3c9238:	ee160a90 	fmrs	r0, s13
  3c923c:	e12fff1e 	bx	lr

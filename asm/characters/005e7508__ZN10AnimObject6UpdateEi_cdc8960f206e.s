/* _ZN10AnimObject6UpdateEi
 * AnimObject::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13918
 * Address: 0x005e7508  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimObject
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13918
 * Status: analysis listing
 */

005e7508 <_ZN10AnimObject6UpdateEi>:
  5e7508:	ee071a90 	fmsr	s15, r1
  5e750c:	eef87ae7 	fsitos	s15, s15
  5e7510:	ee171a90 	fmrs	r1, s15
  5e7514:	eaffffcb 	b	5e7448 <_ZN10AnimObject11UpdateFrameEf>

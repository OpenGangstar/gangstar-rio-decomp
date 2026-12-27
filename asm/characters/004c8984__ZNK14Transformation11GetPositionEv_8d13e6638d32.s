/* _ZNK14Transformation11GetPositionEv
 * Transformation::GetPosition() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35952
 * Address: 0x004c8984  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Transformation
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35952
 * Status: analysis listing
 */

004c8984 <_ZNK14Transformation11GetPositionEv>:
  4c8984:	edd17a1b 	flds	s15, [r1, #108]
  4c8988:	edc07a00 	fsts	s15, [r0]
  4c898c:	edd17a1c 	flds	s15, [r1, #112]
  4c8990:	edc07a01 	fsts	s15, [r0, #4]
  4c8994:	edd17a1d 	flds	s15, [r1, #116]
  4c8998:	edc07a02 	fsts	s15, [r0, #8]
  4c899c:	e12fff1e 	bx	lr

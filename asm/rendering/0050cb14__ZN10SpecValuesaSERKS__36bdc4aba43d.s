/* _ZN10SpecValuesaSERKS_
 * SpecValues::operator=(SpecValues const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22101
 * Address: 0x0050cb14  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SpecValues
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22101
 * Status: analysis listing
 */

0050cb14 <_ZN10SpecValuesaSERKS_>:
  50cb14:	edd17a00 	flds	s15, [r1]
  50cb18:	edc07a00 	fsts	s15, [r0]
  50cb1c:	edd17a01 	flds	s15, [r1, #4]
  50cb20:	edc07a01 	fsts	s15, [r0, #4]
  50cb24:	edd17a03 	flds	s15, [r1, #12]
  50cb28:	edc07a03 	fsts	s15, [r0, #12]
  50cb2c:	edd17a04 	flds	s15, [r1, #16]
  50cb30:	edc07a04 	fsts	s15, [r0, #16]
  50cb34:	edd17a05 	flds	s15, [r1, #20]
  50cb38:	edc07a05 	fsts	s15, [r0, #20]
  50cb3c:	edd17a06 	flds	s15, [r1, #24]
  50cb40:	edc07a06 	fsts	s15, [r0, #24]
  50cb44:	e5912008 	ldr	r2, [r1, #8]
  50cb48:	e5802008 	str	r2, [r0, #8]
  50cb4c:	e12fff1e 	bx	lr

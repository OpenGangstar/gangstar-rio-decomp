/* _ZN14Transformation11SetPositionERKN6glitch4core8vector3dIfEE
 * Transformation::SetPosition(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3232
 * Address: 0x004c88dc  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Transformation
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3232
 * Status: analysis listing
 */

004c88dc <_ZN14Transformation11SetPositionERKN6glitch4core8vector3dIfEE>:
  4c88dc:	edd17a00 	flds	s15, [r1]
  4c88e0:	edc07a1b 	fsts	s15, [r0, #108]
  4c88e4:	edd17a01 	flds	s15, [r1, #4]
  4c88e8:	edc07a1c 	fsts	s15, [r0, #112]
  4c88ec:	edd17a02 	flds	s15, [r1, #8]
  4c88f0:	edc07a1d 	fsts	s15, [r0, #116]
  4c88f4:	e12fff1e 	bx	lr

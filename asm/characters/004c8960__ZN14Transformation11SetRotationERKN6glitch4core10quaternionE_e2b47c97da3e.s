/* _ZN14Transformation11SetRotationERKN6glitch4core10quaternionE
 * Transformation::SetRotation(glitch::core::quaternion const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33764
 * Address: 0x004c8960  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Transformation
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33764
 * Status: analysis listing
 */

004c8960 <_ZN14Transformation11SetRotationERKN6glitch4core10quaternionE>:
  4c8960:	edd17a00 	flds	s15, [r1]
  4c8964:	edc07a1e 	fsts	s15, [r0, #120]
  4c8968:	edd17a01 	flds	s15, [r1, #4]
  4c896c:	edc07a1f 	fsts	s15, [r0, #124]
  4c8970:	edd17a02 	flds	s15, [r1, #8]
  4c8974:	edc07a20 	fsts	s15, [r0, #128]
  4c8978:	edd17a03 	flds	s15, [r1, #12]
  4c897c:	edc07a21 	fsts	s15, [r0, #132]
  4c8980:	e12fff1e 	bx	lr

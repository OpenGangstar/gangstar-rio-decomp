/* _ZN10SpawnPoint11SetRotationERKN6glitch4core10quaternionE
 * SpawnPoint::SetRotation(glitch::core::quaternion const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11326
 * Address: 0x004af430  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint; source candidate from embedded path
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Alias symbol indices: 11326
 * Status: analysis listing
 */

004af430 <_ZN10SpawnPoint11SetRotationERKN6glitch4core10quaternionE>:
  4af430:	edd17a00 	flds	s15, [r1]
  4af434:	edc07a1e 	fsts	s15, [r0, #120]
  4af438:	edd17a01 	flds	s15, [r1, #4]
  4af43c:	edc07a1f 	fsts	s15, [r0, #124]
  4af440:	edd17a02 	flds	s15, [r1, #8]
  4af444:	edc07a20 	fsts	s15, [r0, #128]
  4af448:	edd17a03 	flds	s15, [r1, #12]
  4af44c:	edc07a21 	fsts	s15, [r0, #132]
  4af450:	e12fff1e 	bx	lr

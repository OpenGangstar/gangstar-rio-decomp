/* _ZN10SpawnPoint11SetPositionERKN6glitch4core8vector3dIfEE
 * SpawnPoint::SetPosition(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28077
 * Address: 0x004af3ac  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint; source candidate from embedded path
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Alias symbol indices: 28077
 * Status: analysis listing
 */

004af3ac <_ZN10SpawnPoint11SetPositionERKN6glitch4core8vector3dIfEE>:
  4af3ac:	edd17a00 	flds	s15, [r1]
  4af3b0:	edc07a1b 	fsts	s15, [r0, #108]
  4af3b4:	edd17a01 	flds	s15, [r1, #4]
  4af3b8:	edc07a1c 	fsts	s15, [r0, #112]
  4af3bc:	edd17a02 	flds	s15, [r1, #8]
  4af3c0:	edc07a1d 	fsts	s15, [r0, #116]
  4af3c4:	e12fff1e 	bx	lr

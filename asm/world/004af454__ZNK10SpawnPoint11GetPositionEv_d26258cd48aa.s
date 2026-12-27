/* _ZNK10SpawnPoint11GetPositionEv
 * SpawnPoint::GetPosition() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17747
 * Address: 0x004af454  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint; source candidate from embedded path
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Alias symbol indices: 17747
 * Status: analysis listing
 */

004af454 <_ZNK10SpawnPoint11GetPositionEv>:
  4af454:	edd17a1b 	flds	s15, [r1, #108]
  4af458:	edc07a00 	fsts	s15, [r0]
  4af45c:	edd17a1c 	flds	s15, [r1, #112]
  4af460:	edc07a01 	fsts	s15, [r0, #4]
  4af464:	edd17a1d 	flds	s15, [r1, #116]
  4af468:	edc07a02 	fsts	s15, [r0, #8]
  4af46c:	e12fff1e 	bx	lr

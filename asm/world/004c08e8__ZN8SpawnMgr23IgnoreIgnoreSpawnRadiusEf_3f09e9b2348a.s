/* _ZN8SpawnMgr23IgnoreIgnoreSpawnRadiusEf
 * SpawnMgr::IgnoreIgnoreSpawnRadius(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24419
 * Address: 0x004c08e8  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24419
 * Status: analysis listing
 */

004c08e8 <_ZN8SpawnMgr23IgnoreIgnoreSpawnRadiusEf>:
  4c08e8:	eddf7a04 	flds	s15, [pc, #16]
  4c08ec:	ee071a10 	fmsr	s14, r1
  4c08f0:	ee677a27 	fmuls	s15, s14, s15
  4c08f4:	eefd7ae7 	ftosizs	s15, s15
  4c08f8:	edc07a26 	fsts	s15, [r0, #152]
  4c08fc:	e12fff1e 	bx	lr
  4c0900:	447a0000 	.word	0x447a0000

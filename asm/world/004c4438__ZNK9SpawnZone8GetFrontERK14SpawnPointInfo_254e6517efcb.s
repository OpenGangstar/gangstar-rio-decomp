/* _ZNK9SpawnZone8GetFrontERK14SpawnPointInfo
 * SpawnZone::GetFront(SpawnPointInfo const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16246
 * Address: 0x004c4438  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16246
 * Status: analysis listing
 */

004c4438 <_ZNK9SpawnZone8GetFrontERK14SpawnPointInfo>:
  4c4438:	e92d4010 	push	{r4, lr}
  4c443c:	eddf7a0b 	flds	s15, [pc, #44]
  4c4440:	e24dd010 	sub	sp, sp, #16	; 0x10
  4c4444:	edcd7a03 	fsts	s15, [sp, #12]
  4c4448:	edcd7a01 	fsts	s15, [sp, #4]
  4c444c:	eeff7a00 	fconsts	s15, #240
  4c4450:	e2821010 	add	r1, r2, #16	; 0x10
  4c4454:	e1a04000 	mov	r4, r0
  4c4458:	e28d2004 	add	r2, sp, #4	; 0x4
  4c445c:	edcd7a02 	fsts	s15, [sp, #8]
  4c4460:	ebfb1398 	bl	3892c8 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  4c4464:	e1a00004 	mov	r0, r4
  4c4468:	e28dd010 	add	sp, sp, #16	; 0x10
  4c446c:	e8bd8010 	pop	{r4, pc}
  4c4470:	00000000 	.word	0x00000000

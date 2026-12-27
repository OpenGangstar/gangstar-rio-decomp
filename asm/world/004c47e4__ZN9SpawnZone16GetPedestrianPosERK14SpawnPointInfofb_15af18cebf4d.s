/* _ZN9SpawnZone16GetPedestrianPosERK14SpawnPointInfofb
 * SpawnZone::GetPedestrianPos(SpawnPointInfo const&, float, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23510
 * Address: 0x004c47e4  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23510
 * Status: analysis listing
 */

004c47e4 <_ZN9SpawnZone16GetPedestrianPosERK14SpawnPointInfofb>:
  4c47e4:	e92d4010 	push	{r4, lr}
  4c47e8:	e2821024 	add	r1, r2, #36	; 0x24
  4c47ec:	e1a04000 	mov	r4, r0
  4c47f0:	ebfffaac 	bl	4c32a8 <_Z26GetRandomPosInsideTriangleRK11TriangleUID>
  4c47f4:	e1a00004 	mov	r0, r4
  4c47f8:	e8bd8010 	pop	{r4, pc}

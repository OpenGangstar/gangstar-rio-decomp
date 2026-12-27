/* _ZN8SpawnMgr22GetOuterSpawnCenterCivEv
 * SpawnMgr::GetOuterSpawnCenterCiv()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 772
 * Address: 0x004c0878  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 772
 * Status: analysis listing
 */

004c0878 <_ZN8SpawnMgr22GetOuterSpawnCenterCivEv>:
  4c0878:	e59f3010 	ldr	r3, [pc, #16]	; 4c0890 <_ZN8SpawnMgr22GetOuterSpawnCenterCivEv+0x18>
  4c087c:	e59f0010 	ldr	r0, [pc, #16]	; 4c0894 <_ZN8SpawnMgr22GetOuterSpawnCenterCivEv+0x1c>
  4c0880:	e08f3003 	add	r3, pc, r3
  4c0884:	e7930000 	ldr	r0, [r3, r0]
  4c0888:	e2800028 	add	r0, r0, #40	; 0x28
  4c088c:	e12fff1e 	bx	lr
  4c0890:	009c4c24 	.word	0x009c4c24
  4c0894:	000049e8 	.word	0x000049e8

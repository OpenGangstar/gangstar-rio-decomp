/* _ZN8SpawnMgr22GetInnerSpawnCenterCarEv
 * SpawnMgr::GetInnerSpawnCenterCar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22342
 * Address: 0x004c0898  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22342
 * Status: analysis listing
 */

004c0898 <_ZN8SpawnMgr22GetInnerSpawnCenterCarEv>:
  4c0898:	e59f3010 	ldr	r3, [pc, #16]	; 4c08b0 <_ZN8SpawnMgr22GetInnerSpawnCenterCarEv+0x18>
  4c089c:	e59f0010 	ldr	r0, [pc, #16]	; 4c08b4 <_ZN8SpawnMgr22GetInnerSpawnCenterCarEv+0x1c>
  4c08a0:	e08f3003 	add	r3, pc, r3
  4c08a4:	e7930000 	ldr	r0, [r3, r0]
  4c08a8:	e2800050 	add	r0, r0, #80	; 0x50
  4c08ac:	e12fff1e 	bx	lr
  4c08b0:	009c4c04 	.word	0x009c4c04
  4c08b4:	000049e8 	.word	0x000049e8

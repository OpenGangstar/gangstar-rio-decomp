/* _ZN10SpawnPoint7ReleaseEv
 * SpawnPoint::Release()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15519
 * Address: 0x004c0fac  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint; source candidate from embedded path
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Alias symbol indices: 15519
 * Status: analysis listing
 */

004c0fac <_ZN10SpawnPoint7ReleaseEv>:
  4c0fac:	e59f301c 	ldr	r3, [pc, #28]	; 4c0fd0 <_ZN10SpawnPoint7ReleaseEv+0x24>
  4c0fb0:	e1a01000 	mov	r1, r0
  4c0fb4:	e92d4010 	push	{r4, lr}
  4c0fb8:	e1a04000 	mov	r4, r0
  4c0fbc:	e79f0003 	ldr	r0, [pc, r3]
  4c0fc0:	ebffef3b 	bl	4bccb4 <_ZN8SpawnMgr6RemoveEP11LevelObject>
  4c0fc4:	e1a00004 	mov	r0, r4
  4c0fc8:	e8bd4010 	pop	{r4, lr}
  4c0fcc:	eafc26cd 	b	3cab08 <_ZN11LevelObject7ReleaseEv>
  4c0fd0:	009c6edc 	.word	0x009c6edc

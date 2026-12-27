/* _ZNK9SpawnZone19peekSpawnedMetatypeERK14SpawnPointInfo
 * SpawnZone::peekSpawnedMetatype(SpawnPointInfo const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2943
 * Address: 0x004c47fc  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2943
 * Status: analysis listing
 */

004c47fc <_ZNK9SpawnZone19peekSpawnedMetatypeERK14SpawnPointInfo>:
  4c47fc:	e5913020 	ldr	r3, [r1, #32]
  4c4800:	e5902050 	ldr	r2, [r0, #80]
  4c4804:	e3530000 	cmp	r3, #0	; 0x0
  4c4808:	01a03002 	moveq	r3, r2
  4c480c:	15933050 	ldrne	r3, [r3, #80]
  4c4810:	e1a02303 	lsl	r2, r3, #6
  4c4814:	e0423183 	sub	r3, r2, r3, lsl #3
  4c4818:	e59f2010 	ldr	r2, [pc, #16]	; 4c4830 <_ZNK9SpawnZone19peekSpawnedMetatypeERK14SpawnPointInfo+0x34>
  4c481c:	e79f2002 	ldr	r2, [pc, r2]
  4c4820:	e0823003 	add	r3, r2, r3
  4c4824:	e59330b4 	ldr	r3, [r3, #180]
  4c4828:	e5930000 	ldr	r0, [r3]
  4c482c:	e12fff1e 	bx	lr
  4c4830:	009c367c 	.word	0x009c367c

/* _ZN11LevelObject3NewEb
 * LevelObject::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19143
 * Address: 0x003ca4cc  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 19143
 * Status: analysis listing
 */

003ca4cc <_ZN11LevelObject3NewEb>:
  3ca4cc:	e59f102c 	ldr	r1, [pc, #44]	; 3ca500 <_ZN11LevelObject3NewEb+0x34>
  3ca4d0:	e3a020e3 	mov	r2, #227	; 0xe3
  3ca4d4:	e92d4070 	push	{r4, r5, r6, lr}
  3ca4d8:	e3a03001 	mov	r3, #1	; 0x1
  3ca4dc:	e1a04000 	mov	r4, r0
  3ca4e0:	e08f1001 	add	r1, pc, r1
  3ca4e4:	e3a0006c 	mov	r0, #108	; 0x6c
  3ca4e8:	ebff076f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3ca4ec:	e1a01004 	mov	r1, r4
  3ca4f0:	e1a05000 	mov	r5, r0
  3ca4f4:	eb0000eb 	bl	3ca8a8 <_ZN11LevelObjectC1Eb>
  3ca4f8:	e1a00005 	mov	r0, r5
  3ca4fc:	e8bd8070 	pop	{r4, r5, r6, pc}
  3ca500:	009633cc 	.word	0x009633cc

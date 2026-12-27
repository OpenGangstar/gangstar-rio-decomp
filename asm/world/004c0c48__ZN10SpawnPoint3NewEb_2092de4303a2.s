/* _ZN10SpawnPoint3NewEb
 * SpawnPoint::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4550
 * Address: 0x004c0c48  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint; source candidate from embedded path
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Alias symbol indices: 4550
 * Status: analysis listing
 */

004c0c48 <_ZN10SpawnPoint3NewEb>:
  4c0c48:	e59f102c 	ldr	r1, [pc, #44]	; 4c0c7c <_ZN10SpawnPoint3NewEb+0x34>
  4c0c4c:	e3a020e3 	mov	r2, #227	; 0xe3
  4c0c50:	e92d4070 	push	{r4, r5, r6, lr}
  4c0c54:	e3a03001 	mov	r3, #1	; 0x1
  4c0c58:	e1a04000 	mov	r4, r0
  4c0c5c:	e08f1001 	add	r1, pc, r1
  4c0c60:	e3a00098 	mov	r0, #152	; 0x98
  4c0c64:	ebfb2d90 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4c0c68:	e1a01004 	mov	r1, r4
  4c0c6c:	e1a05000 	mov	r5, r0
  4c0c70:	eb000075 	bl	4c0e4c <_ZN10SpawnPointC1Eb>
  4c0c74:	e1a00005 	mov	r0, r5
  4c0c78:	e8bd8070 	pop	{r4, r5, r6, pc}
  4c0c7c:	0086cc50 	.word	0x0086cc50

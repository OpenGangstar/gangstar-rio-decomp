/* _ZN9SpawnZone3NewEb
 * SpawnZone::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18701
 * Address: 0x004c2690  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18701
 * Status: analysis listing
 */

004c2690 <_ZN9SpawnZone3NewEb>:
  4c2690:	e59f102c 	ldr	r1, [pc, #44]	; 4c26c4 <_ZN9SpawnZone3NewEb+0x34>
  4c2694:	e3a020e3 	mov	r2, #227	; 0xe3
  4c2698:	e92d4070 	push	{r4, r5, r6, lr}
  4c269c:	e3a03001 	mov	r3, #1	; 0x1
  4c26a0:	e1a04000 	mov	r4, r0
  4c26a4:	e08f1001 	add	r1, pc, r1
  4c26a8:	e3a000e8 	mov	r0, #232	; 0xe8
  4c26ac:	ebfb26fe 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4c26b0:	e1a01004 	mov	r1, r4
  4c26b4:	e1a05000 	mov	r5, r0
  4c26b8:	eb0000a2 	bl	4c2948 <_ZN9SpawnZoneC1Eb>
  4c26bc:	e1a00005 	mov	r0, r5
  4c26c0:	e8bd8070 	pop	{r4, r5, r6, pc}
  4c26c4:	0086b208 	.word	0x0086b208

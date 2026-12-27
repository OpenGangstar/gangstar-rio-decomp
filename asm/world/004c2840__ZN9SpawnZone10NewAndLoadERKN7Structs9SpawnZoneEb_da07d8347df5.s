/* _ZN9SpawnZone10NewAndLoadERKN7Structs9SpawnZoneEb
 * SpawnZone::NewAndLoad(Structs::SpawnZone const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28917
 * Address: 0x004c2840  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28917
 * Status: analysis listing
 */

004c2840 <_ZN9SpawnZone10NewAndLoadERKN7Structs9SpawnZoneEb>:
  4c2840:	e92d4070 	push	{r4, r5, r6, lr}
  4c2844:	e1a05000 	mov	r5, r0
  4c2848:	e1a00001 	mov	r0, r1
  4c284c:	ebffff8f 	bl	4c2690 <_ZN9SpawnZone3NewEb>
  4c2850:	e1a01005 	mov	r1, r5
  4c2854:	e1a04000 	mov	r4, r0
  4c2858:	e5903000 	ldr	r3, [r0]
  4c285c:	e1a0e00f 	mov	lr, pc
  4c2860:	e593f10c 	ldr	pc, [r3, #268]
  4c2864:	e1a00004 	mov	r0, r4
  4c2868:	e5943000 	ldr	r3, [r4]
  4c286c:	e1a0e00f 	mov	lr, pc
  4c2870:	e593f03c 	ldr	pc, [r3, #60]
  4c2874:	e1a00004 	mov	r0, r4
  4c2878:	e8bd8070 	pop	{r4, r5, r6, pc}

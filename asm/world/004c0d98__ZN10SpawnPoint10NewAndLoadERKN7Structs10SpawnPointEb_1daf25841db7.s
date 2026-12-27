/* _ZN10SpawnPoint10NewAndLoadERKN7Structs10SpawnPointEb
 * SpawnPoint::NewAndLoad(Structs::SpawnPoint const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5124
 * Address: 0x004c0d98  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint; source candidate from embedded path
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Alias symbol indices: 5124
 * Status: analysis listing
 */

004c0d98 <_ZN10SpawnPoint10NewAndLoadERKN7Structs10SpawnPointEb>:
  4c0d98:	e92d4070 	push	{r4, r5, r6, lr}
  4c0d9c:	e1a05000 	mov	r5, r0
  4c0da0:	e1a00001 	mov	r0, r1
  4c0da4:	ebffffa7 	bl	4c0c48 <_ZN10SpawnPoint3NewEb>
  4c0da8:	e1a01005 	mov	r1, r5
  4c0dac:	e1a04000 	mov	r4, r0
  4c0db0:	eb0000c0 	bl	4c10b8 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE>
  4c0db4:	e1a00004 	mov	r0, r4
  4c0db8:	e5943000 	ldr	r3, [r4]
  4c0dbc:	e1a0e00f 	mov	lr, pc
  4c0dc0:	e593f03c 	ldr	pc, [r3, #60]
  4c0dc4:	e1a00004 	mov	r0, r4
  4c0dc8:	e8bd8070 	pop	{r4, r5, r6, pc}

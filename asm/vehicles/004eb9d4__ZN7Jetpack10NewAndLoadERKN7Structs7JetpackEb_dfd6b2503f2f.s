/* _ZN7Jetpack10NewAndLoadERKN7Structs7JetpackEb
 * Jetpack::NewAndLoad(Structs::Jetpack const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33039
 * Address: 0x004eb9d4  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 33039
 * Status: analysis listing
 */

004eb9d4 <_ZN7Jetpack10NewAndLoadERKN7Structs7JetpackEb>:
  4eb9d4:	e92d4070 	push	{r4, r5, r6, lr}
  4eb9d8:	e1a05000 	mov	r5, r0
  4eb9dc:	e1a00001 	mov	r0, r1
  4eb9e0:	ebffffa2 	bl	4eb870 <_ZN7Jetpack3NewEb>
  4eb9e4:	e1a01005 	mov	r1, r5
  4eb9e8:	e1a04000 	mov	r4, r0
  4eb9ec:	e5903000 	ldr	r3, [r0]
  4eb9f0:	e1a0e00f 	mov	lr, pc
  4eb9f4:	e593f1d0 	ldr	pc, [r3, #464]
  4eb9f8:	e1a00004 	mov	r0, r4
  4eb9fc:	e5943000 	ldr	r3, [r4]
  4eba00:	e1a0e00f 	mov	lr, pc
  4eba04:	e593f03c 	ldr	pc, [r3, #60]
  4eba08:	e1a00004 	mov	r0, r4
  4eba0c:	e8bd8070 	pop	{r4, r5, r6, pc}

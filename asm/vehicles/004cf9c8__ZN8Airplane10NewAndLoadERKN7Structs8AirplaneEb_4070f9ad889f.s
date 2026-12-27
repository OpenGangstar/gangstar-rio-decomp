/* _ZN8Airplane10NewAndLoadERKN7Structs8AirplaneEb
 * Airplane::NewAndLoad(Structs::Airplane const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9906
 * Address: 0x004cf9c8  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 9906
 * Status: analysis listing
 */

004cf9c8 <_ZN8Airplane10NewAndLoadERKN7Structs8AirplaneEb>:
  4cf9c8:	e92d4070 	push	{r4, r5, r6, lr}
  4cf9cc:	e1a05000 	mov	r5, r0
  4cf9d0:	e1a00001 	mov	r0, r1
  4cf9d4:	ebffff99 	bl	4cf840 <_ZN8Airplane3NewEb>
  4cf9d8:	e1a01005 	mov	r1, r5
  4cf9dc:	e1a04000 	mov	r4, r0
  4cf9e0:	e5903000 	ldr	r3, [r0]
  4cf9e4:	e1a0e00f 	mov	lr, pc
  4cf9e8:	e593f1d0 	ldr	pc, [r3, #464]
  4cf9ec:	e1a00004 	mov	r0, r4
  4cf9f0:	e5943000 	ldr	r3, [r4]
  4cf9f4:	e1a0e00f 	mov	lr, pc
  4cf9f8:	e593f03c 	ldr	pc, [r3, #60]
  4cf9fc:	e1a00004 	mov	r0, r4
  4cfa00:	e8bd8070 	pop	{r4, r5, r6, pc}

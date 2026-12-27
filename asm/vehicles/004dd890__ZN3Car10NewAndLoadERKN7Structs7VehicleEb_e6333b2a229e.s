/* _ZN3Car10NewAndLoadERKN7Structs7VehicleEb
 * Car::NewAndLoad(Structs::Vehicle const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17522
 * Address: 0x004dd890  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car; source candidate from embedded path
 * Source file candidate: Car.cpp
 * Section: .text
 * Alias symbol indices: 17522
 * Status: analysis listing
 */

004dd890 <_ZN3Car10NewAndLoadERKN7Structs7VehicleEb>:
  4dd890:	e92d4070 	push	{r4, r5, r6, lr}
  4dd894:	e1a05000 	mov	r5, r0
  4dd898:	e1a00001 	mov	r0, r1
  4dd89c:	ebffff9c 	bl	4dd714 <_ZN3Car3NewEb>
  4dd8a0:	e1a01005 	mov	r1, r5
  4dd8a4:	e1a04000 	mov	r4, r0
  4dd8a8:	e5903000 	ldr	r3, [r0]
  4dd8ac:	e1a0e00f 	mov	lr, pc
  4dd8b0:	e593f110 	ldr	pc, [r3, #272]
  4dd8b4:	e1a00004 	mov	r0, r4
  4dd8b8:	e5943000 	ldr	r3, [r4]
  4dd8bc:	e1a0e00f 	mov	lr, pc
  4dd8c0:	e593f03c 	ldr	pc, [r3, #60]
  4dd8c4:	e1a00004 	mov	r0, r4
  4dd8c8:	e8bd8070 	pop	{r4, r5, r6, pc}

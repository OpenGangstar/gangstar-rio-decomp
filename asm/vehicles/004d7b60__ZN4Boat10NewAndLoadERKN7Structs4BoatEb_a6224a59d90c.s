/* _ZN4Boat10NewAndLoadERKN7Structs4BoatEb
 * Boat::NewAndLoad(Structs::Boat const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34342
 * Address: 0x004d7b60  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 34342
 * Status: analysis listing
 */

004d7b60 <_ZN4Boat10NewAndLoadERKN7Structs4BoatEb>:
  4d7b60:	e92d4070 	push	{r4, r5, r6, lr}
  4d7b64:	e1a05000 	mov	r5, r0
  4d7b68:	e1a00001 	mov	r0, r1
  4d7b6c:	ebffffbb 	bl	4d7a60 <_ZN4Boat3NewEb>
  4d7b70:	e1a01005 	mov	r1, r5
  4d7b74:	e1a04000 	mov	r4, r0
  4d7b78:	e5903000 	ldr	r3, [r0]
  4d7b7c:	e1a0e00f 	mov	lr, pc
  4d7b80:	e593f1d0 	ldr	pc, [r3, #464]
  4d7b84:	e1a00004 	mov	r0, r4
  4d7b88:	e5943000 	ldr	r3, [r4]
  4d7b8c:	e1a0e00f 	mov	lr, pc
  4d7b90:	e593f03c 	ldr	pc, [r3, #60]
  4d7b94:	e1a00004 	mov	r0, r4
  4d7b98:	e8bd8070 	pop	{r4, r5, r6, pc}

/* _ZN8TrainCar10NewAndLoadERKN7Structs8TrainCarEb
 * TrainCar::NewAndLoad(Structs::TrainCar const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33758
 * Address: 0x004f9d3c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33758
 * Status: analysis listing
 */

004f9d3c <_ZN8TrainCar10NewAndLoadERKN7Structs8TrainCarEb>:
  4f9d3c:	e92d4070 	push	{r4, r5, r6, lr}
  4f9d40:	e1a05000 	mov	r5, r0
  4f9d44:	e1a00001 	mov	r0, r1
  4f9d48:	ebffffce 	bl	4f9c88 <_ZN8TrainCar3NewEb>
  4f9d4c:	e1a01005 	mov	r1, r5
  4f9d50:	e1a04000 	mov	r4, r0
  4f9d54:	eb0000da 	bl	4fa0c4 <_ZN8TrainCar4LoadERKN7Structs8TrainCarE>
  4f9d58:	e1a00004 	mov	r0, r4
  4f9d5c:	e5943000 	ldr	r3, [r4]
  4f9d60:	e1a0e00f 	mov	lr, pc
  4f9d64:	e593f03c 	ldr	pc, [r3, #60]
  4f9d68:	e1a00004 	mov	r0, r4
  4f9d6c:	e8bd8070 	pop	{r4, r5, r6, pc}

/* _ZN12PassengerCar10NewAndLoadERKN7Structs12PassengerCarEb
 * PassengerCar::NewAndLoad(Structs::PassengerCar const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19341
 * Address: 0x004fd0d4  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:PassengerCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19341
 * Status: analysis listing
 */

004fd0d4 <_ZN12PassengerCar10NewAndLoadERKN7Structs12PassengerCarEb>:
  4fd0d4:	e92d4070 	push	{r4, r5, r6, lr}
  4fd0d8:	e1a05000 	mov	r5, r0
  4fd0dc:	e1a00001 	mov	r0, r1
  4fd0e0:	ebffffce 	bl	4fd020 <_ZN12PassengerCar3NewEb>
  4fd0e4:	e1a01005 	mov	r1, r5
  4fd0e8:	e1a04000 	mov	r4, r0
  4fd0ec:	eb000023 	bl	4fd180 <_ZN12PassengerCar4LoadERKN7Structs12PassengerCarE>
  4fd0f0:	e1a00004 	mov	r0, r4
  4fd0f4:	e5943000 	ldr	r3, [r4]
  4fd0f8:	e1a0e00f 	mov	lr, pc
  4fd0fc:	e593f03c 	ldr	pc, [r3, #60]
  4fd100:	e1a00004 	mov	r0, r4
  4fd104:	e8bd8070 	pop	{r4, r5, r6, pc}

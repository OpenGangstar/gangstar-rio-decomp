/* _ZN4Moto10NewAndLoadERKN7Structs4MotoEb
 * Moto::NewAndLoad(Structs::Moto const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2486
 * Address: 0x004f11c0  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 2486
 * Status: analysis listing
 */

004f11c0 <_ZN4Moto10NewAndLoadERKN7Structs4MotoEb>:
  4f11c0:	e92d4070 	push	{r4, r5, r6, lr}
  4f11c4:	e1a05000 	mov	r5, r0
  4f11c8:	e1a00001 	mov	r0, r1
  4f11cc:	ebffffc1 	bl	4f10d8 <_ZN4Moto3NewEb>
  4f11d0:	e1a01005 	mov	r1, r5
  4f11d4:	e1a04000 	mov	r4, r0
  4f11d8:	e5903000 	ldr	r3, [r0]
  4f11dc:	e1a0e00f 	mov	lr, pc
  4f11e0:	e593f1d0 	ldr	pc, [r3, #464]
  4f11e4:	e1a00004 	mov	r0, r4
  4f11e8:	e5943000 	ldr	r3, [r4]
  4f11ec:	e1a0e00f 	mov	lr, pc
  4f11f0:	e593f03c 	ldr	pc, [r3, #60]
  4f11f4:	e1a00004 	mov	r0, r4
  4f11f8:	e8bd8070 	pop	{r4, r5, r6, pc}

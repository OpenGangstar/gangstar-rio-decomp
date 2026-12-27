/* _ZN4Moto4LoadERKN7Structs4MotoE
 * Moto::Load(Structs::Moto const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12577
 * Address: 0x004f1a40  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 12577
 * Status: analysis listing
 */

004f1a40 <_ZN4Moto4LoadERKN7Structs4MotoE>:
  4f1a40:	e92d4070 	push	{r4, r5, r6, lr}
  4f1a44:	e1a05001 	mov	r5, r1
  4f1a48:	e1a04000 	mov	r4, r0
  4f1a4c:	eb04afcf 	bl	61d990 <_ZN7Vehicle4LoadERKN7Structs7VehicleE>
  4f1a50:	e595316c 	ldr	r3, [r5, #364]
  4f1a54:	e5843838 	str	r3, [r4, #2104]
  4f1a58:	e8bd8070 	pop	{r4, r5, r6, pc}

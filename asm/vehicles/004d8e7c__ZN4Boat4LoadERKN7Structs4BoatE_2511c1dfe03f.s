/* _ZN4Boat4LoadERKN7Structs4BoatE
 * Boat::Load(Structs::Boat const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15439
 * Address: 0x004d8e7c  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 15439
 * Status: analysis listing
 */

004d8e7c <_ZN4Boat4LoadERKN7Structs4BoatE>:
  4d8e7c:	e92d4070 	push	{r4, r5, r6, lr}
  4d8e80:	e1a05001 	mov	r5, r1
  4d8e84:	e1a04000 	mov	r4, r0
  4d8e88:	eb0512c0 	bl	61d990 <_ZN7Vehicle4LoadERKN7Structs7VehicleE>
  4d8e8c:	e5d5316c 	ldrb	r3, [r5, #364]
  4d8e90:	e5c4383c 	strb	r3, [r4, #2108]
  4d8e94:	edd57a5c 	flds	s15, [r5, #368]
  4d8e98:	eef87ae7 	fsitos	s15, s15
  4d8e9c:	ee173a90 	fmrs	r3, s15
  4d8ea0:	e584387c 	str	r3, [r4, #2172]
  4d8ea4:	e8bd8070 	pop	{r4, r5, r6, pc}

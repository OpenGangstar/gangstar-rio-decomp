/* _ZNK9Character22hasAssignedVehicleDoorEP7Vehicle
 * Character::hasAssignedVehicleDoor(Vehicle*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10951
 * Address: 0x00593584  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 10951
 * Status: analysis listing
 */

00593584 <_ZNK9Character22hasAssignedVehicleDoorEP7Vehicle>:
  593584:	e92d4070 	push	{r4, r5, r6, lr}
  593588:	e2515000 	subs	r5, r1, #0	; 0x0
  59358c:	e1a04000 	mov	r4, r0
  593590:	0a000005 	beq	5935ac <_ZNK9Character22hasAssignedVehicleDoorEP7Vehicle+0x28>
  593594:	e5906704 	ldr	r6, [r0, #1796]
  593598:	e1a00005 	mov	r0, r5
  59359c:	e1a01006 	mov	r1, r6
  5935a0:	eb026774 	bl	62d378 <_ZNK7Vehicle11getDoorUserEi>
  5935a4:	e1540000 	cmp	r4, r0
  5935a8:	0a000001 	beq	5935b4 <_ZNK9Character22hasAssignedVehicleDoorEP7Vehicle+0x30>
  5935ac:	e3a00000 	mov	r0, #0	; 0x0
  5935b0:	e8bd8070 	pop	{r4, r5, r6, pc}
  5935b4:	e1a00005 	mov	r0, r5
  5935b8:	e1a01004 	mov	r1, r4
  5935bc:	e1a02006 	mov	r2, r6
  5935c0:	e8bd4070 	pop	{r4, r5, r6, lr}
  5935c4:	ea026783 	b	62d3d8 <_ZNK7Vehicle12isDoorUsableEPK9Characteri>

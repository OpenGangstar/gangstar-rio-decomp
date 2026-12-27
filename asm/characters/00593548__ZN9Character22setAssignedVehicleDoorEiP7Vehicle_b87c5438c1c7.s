/* _ZN9Character22setAssignedVehicleDoorEiP7Vehicle
 * Character::setAssignedVehicleDoor(int, Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3080
 * Address: 0x00593548  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 3080
 * Status: analysis listing
 */

00593548 <_ZN9Character22setAssignedVehicleDoorEiP7Vehicle>:
  593548:	e92d4070 	push	{r4, r5, r6, lr}
  59354c:	e2524000 	subs	r4, r2, #0	; 0x0
  593550:	e1a06001 	mov	r6, r1
  593554:	e1a05000 	mov	r5, r0
  593558:	05801704 	streq	r1, [r0, #1796]
  59355c:	08bd8070 	popeq	{r4, r5, r6, pc}
  593560:	e1a01004 	mov	r1, r4
  593564:	eb000006 	bl	593584 <_ZNK9Character22hasAssignedVehicleDoorEP7Vehicle>
  593568:	e3500000 	cmp	r0, #0	; 0x0
  59356c:	18bd8070 	popne	{r4, r5, r6, pc}
  593570:	e1a00004 	mov	r0, r4
  593574:	e1a01005 	mov	r1, r5
  593578:	e1a02006 	mov	r2, r6
  59357c:	e8bd4070 	pop	{r4, r5, r6, lr}
  593580:	ea02672e 	b	62d240 <_ZN7Vehicle8grabDoorEP9Characteri>

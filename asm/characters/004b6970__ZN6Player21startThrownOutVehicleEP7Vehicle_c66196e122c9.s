/* _ZN6Player21startThrownOutVehicleEP7Vehicle
 * Player::startThrownOutVehicle(Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7171
 * Address: 0x004b6970  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 7171
 * Status: analysis listing
 */

004b6970 <_ZN6Player21startThrownOutVehicleEP7Vehicle>:
  4b6970:	e92d4010 	push	{r4, lr}
  4b6974:	eb033033 	bl	582a48 <_ZN9Character21startThrownOutVehicleEP7Vehicle>
  4b6978:	e3a00001 	mov	r0, #1	; 0x1
  4b697c:	e8bd4010 	pop	{r4, lr}
  4b6980:	eaff18c7 	b	47cca4 <_ZN18SideMissionManager4stopEb>

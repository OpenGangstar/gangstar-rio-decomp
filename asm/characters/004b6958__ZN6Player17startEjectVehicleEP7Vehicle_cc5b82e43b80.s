/* _ZN6Player17startEjectVehicleEP7Vehicle
 * Player::startEjectVehicle(Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31358
 * Address: 0x004b6958  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 31358
 * Status: analysis listing
 */

004b6958 <_ZN6Player17startEjectVehicleEP7Vehicle>:
  4b6958:	e92d4010 	push	{r4, lr}
  4b695c:	eb032ef6 	bl	58253c <_ZN9Character17startEjectVehicleEP7Vehicle>
  4b6960:	e3a00001 	mov	r0, #1	; 0x1
  4b6964:	e8bd4010 	pop	{r4, lr}
  4b6968:	eaff18cd 	b	47cca4 <_ZN18SideMissionManager4stopEb>

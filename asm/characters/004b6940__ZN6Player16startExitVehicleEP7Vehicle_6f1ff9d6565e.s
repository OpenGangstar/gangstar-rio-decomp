/* _ZN6Player16startExitVehicleEP7Vehicle
 * Player::startExitVehicle(Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6137
 * Address: 0x004b6940  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 6137
 * Status: analysis listing
 */

004b6940 <_ZN6Player16startExitVehicleEP7Vehicle>:
  4b6940:	e92d4010 	push	{r4, lr}
  4b6944:	eb032df8 	bl	58212c <_ZN9Character16startExitVehicleEP7Vehicle>
  4b6948:	e3a00001 	mov	r0, #1	; 0x1
  4b694c:	e8bd4010 	pop	{r4, lr}
  4b6950:	eaff18d3 	b	47cca4 <_ZN18SideMissionManager4stopEb>

/* _ZN6Player15endEnterVehicleEP7Vehiclei
 * Player::endEnterVehicle(Vehicle*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23087
 * Address: 0x004b6920  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 23087
 * Status: analysis listing
 */

004b6920 <_ZN6Player15endEnterVehicleEP7Vehiclei>:
  4b6920:	e92d4070 	push	{r4, r5, r6, lr}
  4b6924:	e1a05000 	mov	r5, r0
  4b6928:	e1a04001 	mov	r4, r1
  4b692c:	eb032d51 	bl	581e78 <_ZN9Character15endEnterVehicleEP7Vehiclei>
  4b6930:	e1a00005 	mov	r0, r5
  4b6934:	e1a01004 	mov	r1, r4
  4b6938:	e8bd4070 	pop	{r4, r5, r6, lr}
  4b693c:	eafffc6f 	b	4b5b00 <_ZN6Player12justStoleCarEP7Vehicle>

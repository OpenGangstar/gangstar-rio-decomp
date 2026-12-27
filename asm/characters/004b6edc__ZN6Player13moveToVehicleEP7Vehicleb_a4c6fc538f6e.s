/* _ZN6Player13moveToVehicleEP7Vehicleb
 * Player::moveToVehicle(Vehicle*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23449
 * Address: 0x004b6edc  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 23449
 * Status: analysis listing
 */

004b6edc <_ZN6Player13moveToVehicleEP7Vehicleb>:
  4b6edc:	e30038b8 	movw	r3, #2232	; 0x8b8
  4b6ee0:	e3520000 	cmp	r2, #0	; 0x0
  4b6ee4:	e92d03f0 	push	{r4, r5, r6, r7, r8, r9}
  4b6ee8:	e18080d3 	ldrd	r8, [r0, r3]
  4b6eec:	13a06502 	movne	r6, #8388608	; 0x800000
  4b6ef0:	13a07000 	movne	r7, #0	; 0x0
  4b6ef4:	03e06502 	mvneq	r6, #8388608	; 0x800000
  4b6ef8:	03e07000 	mvneq	r7, #0	; 0x0
  4b6efc:	11884006 	orrne	r4, r8, r6
  4b6f00:	11895007 	orrne	r5, r9, r7
  4b6f04:	00084006 	andeq	r4, r8, r6
  4b6f08:	00095007 	andeq	r5, r9, r7
  4b6f0c:	e18040f3 	strd	r4, [r0, r3]
  4b6f10:	e8bd03f0 	pop	{r4, r5, r6, r7, r8, r9}
  4b6f14:	ea03311d 	b	583390 <_ZN9Character13moveToVehicleEP7Vehicleb>

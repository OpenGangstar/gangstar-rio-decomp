/* _ZN9Character16setTaggedVehicleEP7Vehicle
 * Character::setTaggedVehicle(Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33846
 * Address: 0x0057e1c4  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 33846
 * Status: analysis listing
 */

0057e1c4 <_ZN9Character16setTaggedVehicleEP7Vehicle>:
  57e1c4:	e5903844 	ldr	r3, [r0, #2116]
  57e1c8:	e3530000 	cmp	r3, #0	; 0x0
  57e1cc:	13a02000 	movne	r2, #0	; 0x0
  57e1d0:	158324e4 	strne	r2, [r3, #1252]
  57e1d4:	e3510000 	cmp	r1, #0	; 0x0
  57e1d8:	e5801844 	str	r1, [r0, #2116]
  57e1dc:	158104e4 	strne	r0, [r1, #1252]
  57e1e0:	e12fff1e 	bx	lr

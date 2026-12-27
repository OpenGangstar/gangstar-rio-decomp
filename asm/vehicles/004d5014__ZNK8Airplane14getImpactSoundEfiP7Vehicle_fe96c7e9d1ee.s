/* _ZNK8Airplane14getImpactSoundEfiP7Vehicle
 * Airplane::getImpactSound(float, int, Vehicle*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4381
 * Address: 0x004d5014  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 4381
 * Status: analysis listing
 */

004d5014 <_ZNK8Airplane14getImpactSoundEfiP7Vehicle>:
  4d5014:	e352000a 	cmp	r2, #10	; 0xa
  4d5018:	1352000d 	cmpne	r2, #13	; 0xd
  4d501c:	05900968 	ldreq	r0, [r0, #2408]
  4d5020:	15900964 	ldrne	r0, [r0, #2404]
  4d5024:	e12fff1e 	bx	lr

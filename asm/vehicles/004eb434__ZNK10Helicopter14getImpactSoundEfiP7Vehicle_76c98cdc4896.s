/* _ZNK10Helicopter14getImpactSoundEfiP7Vehicle
 * Helicopter::getImpactSound(float, int, Vehicle*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29060
 * Address: 0x004eb434  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 29060
 * Status: analysis listing
 */

004eb434 <_ZNK10Helicopter14getImpactSoundEfiP7Vehicle>:
  4eb434:	e352000a 	cmp	r2, #10	; 0xa
  4eb438:	1352000d 	cmpne	r2, #13	; 0xd
  4eb43c:	059008c4 	ldreq	r0, [r0, #2244]
  4eb440:	159008c0 	ldrne	r0, [r0, #2240]
  4eb444:	e12fff1e 	bx	lr

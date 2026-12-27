/* _ZN7Vehicle16removeCollisionsEv
 * Vehicle::removeCollisions()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4342
 * Address: 0x00624410  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 4342
 * Status: analysis listing
 */

00624410 <_ZN7Vehicle16removeCollisionsEv>:
  624410:	e5900184 	ldr	r0, [r0, #388]
  624414:	e3500000 	cmp	r0, #0	; 0x0
  624418:	012fff1e 	bxeq	lr
  62441c:	e3a01000 	mov	r1, #0	; 0x0
  624420:	ea0d180b 	b	96a454 <_ZN6b2Body9SetActiveEb>

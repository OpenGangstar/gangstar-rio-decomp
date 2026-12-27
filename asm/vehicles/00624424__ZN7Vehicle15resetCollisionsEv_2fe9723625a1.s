/* _ZN7Vehicle15resetCollisionsEv
 * Vehicle::resetCollisions()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13233
 * Address: 0x00624424  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 13233
 * Status: analysis listing
 */

00624424 <_ZN7Vehicle15resetCollisionsEv>:
  624424:	e5900184 	ldr	r0, [r0, #388]
  624428:	e3500000 	cmp	r0, #0	; 0x0
  62442c:	012fff1e 	bxeq	lr
  624430:	e3a01001 	mov	r1, #1	; 0x1
  624434:	ea0d1806 	b	96a454 <_ZN6b2Body9SetActiveEb>

/* _ZN8TrainCar16removeCollisionsEv
 * TrainCar::removeCollisions()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15500
 * Address: 0x004faf40  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15500
 * Status: analysis listing
 */

004faf40 <_ZN8TrainCar16removeCollisionsEv>:
  4faf40:	e59000b0 	ldr	r0, [r0, #176]
  4faf44:	e3500000 	cmp	r0, #0	; 0x0
  4faf48:	012fff1e 	bxeq	lr
  4faf4c:	e3a01000 	mov	r1, #0	; 0x0
  4faf50:	ea11bd3f 	b	96a454 <_ZN6b2Body9SetActiveEb>

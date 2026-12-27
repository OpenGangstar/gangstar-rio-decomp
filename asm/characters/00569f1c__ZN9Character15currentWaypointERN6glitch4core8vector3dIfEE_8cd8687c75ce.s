/* _ZN9Character15currentWaypointERN6glitch4core8vector3dIfEE
 * Character::currentWaypoint(glitch::core::vector3d<float>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14526
 * Address: 0x00569f1c  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 14526
 * Status: analysis listing
 */

00569f1c <_ZN9Character15currentWaypointERN6glitch4core8vector3dIfEE>:
  569f1c:	e1a03000 	mov	r3, r0
  569f20:	e5900914 	ldr	r0, [r0, #2324]
  569f24:	e1a02001 	mov	r2, r1
  569f28:	e3500000 	cmp	r0, #0	; 0x0
  569f2c:	012fff1e 	bxeq	lr
  569f30:	e5931924 	ldr	r1, [r3, #2340]
  569f34:	eafd13dc 	b	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>

/* _ZN9Character16onVehicleDespawnEv
 * Character::onVehicleDespawn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10803
 * Address: 0x00583368  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 10803
 * Status: analysis listing
 */

00583368 <_ZN9Character16onVehicleDespawnEv>:
  583368:	e92d4010 	push	{r4, lr}
  58336c:	e5903008 	ldr	r3, [r0, #8]
  583370:	e3a01000 	mov	r1, #0	; 0x0
  583374:	e1a04000 	mov	r4, r0
  583378:	e3833080 	orr	r3, r3, #128	; 0x80
  58337c:	e5803008 	str	r3, [r0, #8]
  583380:	ebffc12a 	bl	573830 <_ZN9Character15reparentToWorldEb>
  583384:	e1a00004 	mov	r0, r4
  583388:	e8bd4010 	pop	{r4, lr}
  58338c:	eaf8c30c 	b	3b3fc4 <_ZN9GS3DStuff12forceDespawnEP11LevelObject>

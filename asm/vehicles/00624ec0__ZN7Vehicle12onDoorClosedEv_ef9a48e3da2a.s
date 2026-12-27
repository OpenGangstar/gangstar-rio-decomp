/* _ZN7Vehicle12onDoorClosedEv
 * Vehicle::onDoorClosed()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32879
 * Address: 0x00624ec0  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 32879
 * Status: analysis listing
 */

00624ec0 <_ZN7Vehicle12onDoorClosedEv>:
  624ec0:	e92d4010 	push	{r4, lr}
  624ec4:	e1a04000 	mov	r4, r0
  624ec8:	ebffff0a 	bl	624af8 <_ZNK7Vehicle14areDoorsClosedEv>
  624ecc:	e3500000 	cmp	r0, #0	; 0x0
  624ed0:	08bd8010 	popeq	{r4, pc}
  624ed4:	e1a00004 	mov	r0, r4
  624ed8:	e3a01000 	mov	r1, #0	; 0x0
  624edc:	ebfffd49 	bl	624408 <_ZN7Vehicle14toggleInteriorEb>
  624ee0:	e1a00004 	mov	r0, r4
  624ee4:	e3a01000 	mov	r1, #0	; 0x0
  624ee8:	e8bd4010 	pop	{r4, lr}
  624eec:	ea0000b5 	b	6251c8 <_ZN7Vehicle14enableSkinningEb>

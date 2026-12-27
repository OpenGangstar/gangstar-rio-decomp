/* _ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE
 * Path::getWaypoint(int, glitch::core::vector3d<float>&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17973
 * Address: 0x004aeeac  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Path
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17973
 * Status: analysis listing
 */

004aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>:
  4aeeac:	e59030a8 	ldr	r3, [r0, #168]
  4aeeb0:	e590c0a4 	ldr	ip, [r0, #164]
  4aeeb4:	e06c3003 	rsb	r3, ip, r3
  4aeeb8:	e1a03143 	asr	r3, r3, #2
  4aeebc:	e0830103 	add	r0, r3, r3, lsl #2
  4aeec0:	e0800200 	add	r0, r0, r0, lsl #4
  4aeec4:	e0800400 	add	r0, r0, r0, lsl #8
  4aeec8:	e0800800 	add	r0, r0, r0, lsl #16
  4aeecc:	e0833080 	add	r3, r3, r0, lsl #1
  4aeed0:	e1510003 	cmp	r1, r3
  4aeed4:	23a00000 	movcs	r0, #0	; 0x0
  4aeed8:	212fff1e 	bxcs	lr
  4aeedc:	e0811081 	add	r1, r1, r1, lsl #1
  4aeee0:	e3a00001 	mov	r0, #1	; 0x1
  4aeee4:	e08c3101 	add	r3, ip, r1, lsl #2
  4aeee8:	edd37a00 	flds	s15, [r3]
  4aeeec:	edc27a00 	fsts	s15, [r2]
  4aeef0:	edd37a01 	flds	s15, [r3, #4]
  4aeef4:	edc27a01 	fsts	s15, [r2, #4]
  4aeef8:	edd37a02 	flds	s15, [r3, #8]
  4aeefc:	edc27a02 	fsts	s15, [r2, #8]
  4aef00:	e12fff1e 	bx	lr

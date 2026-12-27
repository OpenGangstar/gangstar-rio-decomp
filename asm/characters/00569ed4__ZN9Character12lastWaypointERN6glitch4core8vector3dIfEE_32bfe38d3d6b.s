/* _ZN9Character12lastWaypointERN6glitch4core8vector3dIfEE
 * Character::lastWaypoint(glitch::core::vector3d<float>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23414
 * Address: 0x00569ed4  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 23414
 * Status: analysis listing
 */

00569ed4 <_ZN9Character12lastWaypointERN6glitch4core8vector3dIfEE>:
  569ed4:	e5903914 	ldr	r3, [r0, #2324]
  569ed8:	e3530000 	cmp	r3, #0	; 0x0
  569edc:	0a00000c 	beq	569f14 <_ZN9Character12lastWaypointERN6glitch4core8vector3dIfEE+0x40>
  569ee0:	e593c0a8 	ldr	ip, [r3, #168]
  569ee4:	e1a00003 	mov	r0, r3
  569ee8:	e59330a4 	ldr	r3, [r3, #164]
  569eec:	e1a02001 	mov	r2, r1
  569ef0:	e063300c 	rsb	r3, r3, ip
  569ef4:	e1a03143 	asr	r3, r3, #2
  569ef8:	e0831103 	add	r1, r3, r3, lsl #2
  569efc:	e0811201 	add	r1, r1, r1, lsl #4
  569f00:	e0811401 	add	r1, r1, r1, lsl #8
  569f04:	e0811801 	add	r1, r1, r1, lsl #16
  569f08:	e0831081 	add	r1, r3, r1, lsl #1
  569f0c:	e2411001 	sub	r1, r1, #1	; 0x1
  569f10:	eafd13e5 	b	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  569f14:	e1a00003 	mov	r0, r3
  569f18:	e12fff1e 	bx	lr

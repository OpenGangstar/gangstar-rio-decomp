/* _ZN16PhysicAttributes13SetIsOnGroundEib
 * PhysicAttributes::SetIsOnGround(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15378
 * Address: 0x003e10b8  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 15378
 * Status: analysis listing
 */

003e10b8 <_ZN16PhysicAttributes13SetIsOnGroundEib>:
  3e10b8:	e3a03f9a 	mov	r3, #616	; 0x268
  3e10bc:	e0030193 	mul	r3, r3, r1
  3e10c0:	e5901094 	ldr	r1, [r0, #148]
  3e10c4:	e0811003 	add	r1, r1, r3
  3e10c8:	e5d1c250 	ldrb	ip, [r1, #592]
  3e10cc:	e5c1c251 	strb	ip, [r1, #593]
  3e10d0:	e5901094 	ldr	r1, [r0, #148]
  3e10d4:	e0813003 	add	r3, r1, r3
  3e10d8:	e5c32250 	strb	r2, [r3, #592]
  3e10dc:	e12fff1e 	bx	lr

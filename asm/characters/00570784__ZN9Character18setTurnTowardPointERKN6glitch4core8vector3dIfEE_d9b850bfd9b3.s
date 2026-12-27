/* _ZN9Character18setTurnTowardPointERKN6glitch4core8vector3dIfEE
 * Character::setTurnTowardPoint(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2650
 * Address: 0x00570784  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 2650
 * Status: analysis listing
 */

00570784 <_ZN9Character18setTurnTowardPointERKN6glitch4core8vector3dIfEE>:
  570784:	e5d03623 	ldrb	r3, [r0, #1571]
  570788:	e3530000 	cmp	r3, #0	; 0x0
  57078c:	112fff1e 	bxne	lr
  570790:	e5d03624 	ldrb	r3, [r0, #1572]
  570794:	e3530000 	cmp	r3, #0	; 0x0
  570798:	112fff1e 	bxne	lr
  57079c:	edd17a00 	flds	s15, [r1]
  5707a0:	ee173a90 	fmrs	r3, s15
  5707a4:	e58039a4 	str	r3, [r0, #2468]
  5707a8:	edd17a01 	flds	s15, [r1, #4]
  5707ac:	ee173a90 	fmrs	r3, s15
  5707b0:	e58039a8 	str	r3, [r0, #2472]
  5707b4:	e3a03001 	mov	r3, #1	; 0x1
  5707b8:	edd17a02 	flds	s15, [r1, #8]
  5707bc:	e5c039b0 	strb	r3, [r0, #2480]
  5707c0:	ee173a90 	fmrs	r3, s15
  5707c4:	e58039ac 	str	r3, [r0, #2476]
  5707c8:	e12fff1e 	bx	lr

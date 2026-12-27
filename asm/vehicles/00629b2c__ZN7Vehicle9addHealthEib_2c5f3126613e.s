/* _ZN7Vehicle9addHealthEib
 * Vehicle::addHealth(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18519
 * Address: 0x00629b2c  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 18519
 * Status: analysis listing
 */

00629b2c <_ZN7Vehicle9addHealthEib>:
  629b2c:	e590c5dc 	ldr	ip, [r0, #1500]
  629b30:	e59035d8 	ldr	r3, [r0, #1496]
  629b34:	e081100c 	add	r1, r1, ip
  629b38:	e58015dc 	str	r1, [r0, #1500]
  629b3c:	e1510003 	cmp	r1, r3
  629b40:	d12fff1e 	bxle	lr
  629b44:	e3520000 	cmp	r2, #0	; 0x0
  629b48:	158015d8 	strne	r1, [r0, #1496]
  629b4c:	058035dc 	streq	r3, [r0, #1500]
  629b50:	e12fff1e 	bx	lr

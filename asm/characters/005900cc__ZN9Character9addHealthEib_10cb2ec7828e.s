/* _ZN9Character9addHealthEib
 * Character::addHealth(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15269
 * Address: 0x005900cc  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 15269
 * Status: analysis listing
 */

005900cc <_ZN9Character9addHealthEib>:
  5900cc:	e590c89c 	ldr	ip, [r0, #2204]
  5900d0:	e5903894 	ldr	r3, [r0, #2196]
  5900d4:	e081100c 	add	r1, r1, ip
  5900d8:	e580189c 	str	r1, [r0, #2204]
  5900dc:	e1510003 	cmp	r1, r3
  5900e0:	d12fff1e 	bxle	lr
  5900e4:	e3520000 	cmp	r2, #0	; 0x0
  5900e8:	15801894 	strne	r1, [r0, #2196]
  5900ec:	0580389c 	streq	r3, [r0, #2204]
  5900f0:	e12fff1e 	bx	lr

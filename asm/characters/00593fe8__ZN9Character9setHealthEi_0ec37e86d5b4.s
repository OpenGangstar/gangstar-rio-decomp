/* _ZN9Character9setHealthEi
 * Character::setHealth(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24717
 * Address: 0x00593fe8  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 24717
 * Status: analysis listing
 */

00593fe8 <_ZN9Character9setHealthEi>:
  593fe8:	e3510000 	cmp	r1, #0	; 0x0
  593fec:	e580189c 	str	r1, [r0, #2204]
  593ff0:	d3a03000 	movle	r3, #0	; 0x0
  593ff4:	d58038a8 	strle	r3, [r0, #2216]
  593ff8:	e12fff1e 	bx	lr

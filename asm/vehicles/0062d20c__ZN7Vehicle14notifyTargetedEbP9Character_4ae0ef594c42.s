/* _ZN7Vehicle14notifyTargetedEbP9Character
 * Vehicle::notifyTargeted(bool, Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23946
 * Address: 0x0062d20c  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 23946
 * Status: analysis listing
 */

0062d20c <_ZN7Vehicle14notifyTargetedEbP9Character>:
  62d20c:	e3510000 	cmp	r1, #0	; 0x0
  62d210:	01a02001 	moveq	r2, r1
  62d214:	e58024e4 	str	r2, [r0, #1252]
  62d218:	e12fff1e 	bx	lr

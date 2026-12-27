/* _ZNK9Character16isLockedToTargetEv
 * Character::isLockedToTarget() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20687
 * Address: 0x0057b2bc  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 20687
 * Status: analysis listing
 */

0057b2bc <_ZNK9Character16isLockedToTargetEv>:
  57b2bc:	e5d039b3 	ldrb	r3, [r0, #2483]
  57b2c0:	e3530000 	cmp	r3, #0	; 0x0
  57b2c4:	13a00001 	movne	r0, #1	; 0x1
  57b2c8:	05d009b4 	ldrbeq	r0, [r0, #2484]
  57b2cc:	e12fff1e 	bx	lr

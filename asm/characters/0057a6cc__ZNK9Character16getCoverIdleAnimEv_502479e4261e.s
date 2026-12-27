/* _ZNK9Character16getCoverIdleAnimEv
 * Character::getCoverIdleAnim() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25865
 * Address: 0x0057a6cc  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 25865
 * Status: analysis listing
 */

0057a6cc <_ZNK9Character16getCoverIdleAnimEv>:
  57a6cc:	e5d00556 	ldrb	r0, [r0, #1366]
  57a6d0:	e3500000 	cmp	r0, #0	; 0x0
  57a6d4:	13a00052 	movne	r0, #82	; 0x52
  57a6d8:	03a00054 	moveq	r0, #84	; 0x54
  57a6dc:	e12fff1e 	bx	lr

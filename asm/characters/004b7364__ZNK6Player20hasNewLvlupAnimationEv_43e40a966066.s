/* _ZNK6Player20hasNewLvlupAnimationEv
 * Player::hasNewLvlupAnimation() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21184
 * Address: 0x004b7364  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 21184
 * Status: analysis listing
 */

004b7364 <_ZNK6Player20hasNewLvlupAnimationEv>:
  4b7364:	e5900cd4 	ldr	r0, [r0, #3284]
  4b7368:	e2500000 	subs	r0, r0, #0	; 0x0
  4b736c:	13a00001 	movne	r0, #1	; 0x1
  4b7370:	e12fff1e 	bx	lr

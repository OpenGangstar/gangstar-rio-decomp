/* _ZN6Player20resetTimedKillStreakEv
 * Player::resetTimedKillStreak()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32903
 * Address: 0x004b9840  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 32903
 * Status: analysis listing
 */

004b9840 <_ZN6Player20resetTimedKillStreakEv>:
  4b9840:	e3a03000 	mov	r3, #0	; 0x0
  4b9844:	e5803b48 	str	r3, [r0, #2888]
  4b9848:	e5803b50 	str	r3, [r0, #2896]
  4b984c:	e12fff1e 	bx	lr

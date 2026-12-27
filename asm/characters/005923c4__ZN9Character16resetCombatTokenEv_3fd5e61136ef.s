/* _ZN9Character16resetCombatTokenEv
 * Character::resetCombatToken()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33133
 * Address: 0x005923c4  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 33133
 * Status: analysis listing
 */

005923c4 <_ZN9Character16resetCombatTokenEv>:
  5923c4:	e5903abc 	ldr	r3, [r0, #2748]
  5923c8:	e3530000 	cmp	r3, #0	; 0x0
  5923cc:	13a02000 	movne	r2, #0	; 0x0
  5923d0:	15832ad0 	strne	r2, [r3, #2768]
  5923d4:	e5902ac4 	ldr	r2, [r0, #2756]
  5923d8:	e3a03000 	mov	r3, #0	; 0x0
  5923dc:	e5803ac0 	str	r3, [r0, #2752]
  5923e0:	e5803abc 	str	r3, [r0, #2748]
  5923e4:	e5802ac8 	str	r2, [r0, #2760]
  5923e8:	e12fff1e 	bx	lr

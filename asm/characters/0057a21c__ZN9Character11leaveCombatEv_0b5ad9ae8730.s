/* _ZN9Character11leaveCombatEv
 * Character::leaveCombat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19844
 * Address: 0x0057a21c  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 19844
 * Status: analysis listing
 */

0057a21c <_ZN9Character11leaveCombatEv>:
  57a21c:	e92d4010 	push	{r4, lr}
  57a220:	e1a04000 	mov	r4, r0
  57a224:	e3a01001 	mov	r1, #1	; 0x1
  57a228:	ebfffbef 	bl	5791ec <_ZN9Character11lowerWeaponEb>
  57a22c:	e3a03000 	mov	r3, #0	; 0x0
  57a230:	e5c43ab8 	strb	r3, [r4, #2744]
  57a234:	e58439c4 	str	r3, [r4, #2500]
  57a238:	e8bd8010 	pop	{r4, pc}

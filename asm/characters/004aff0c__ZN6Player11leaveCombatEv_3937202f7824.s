/* _ZN6Player11leaveCombatEv
 * Player::leaveCombat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26171
 * Address: 0x004aff0c  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 26171
 * Status: analysis listing
 */

004aff0c <_ZN6Player11leaveCombatEv>:
  4aff0c:	e92d4010 	push	{r4, lr}
  4aff10:	e1a04000 	mov	r4, r0
  4aff14:	ebfffefb 	bl	4afb08 <_ZN6Player12delockTargetEv>
  4aff18:	e3a03000 	mov	r3, #0	; 0x0
  4aff1c:	e1a00004 	mov	r0, r4
  4aff20:	e58439c0 	str	r3, [r4, #2496]
  4aff24:	e8bd4010 	pop	{r4, lr}
  4aff28:	ea0328bb 	b	57a21c <_ZN9Character11leaveCombatEv>

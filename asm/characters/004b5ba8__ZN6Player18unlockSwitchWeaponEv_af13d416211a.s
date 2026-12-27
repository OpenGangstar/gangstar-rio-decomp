/* _ZN6Player18unlockSwitchWeaponEv
 * Player::unlockSwitchWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30925
 * Address: 0x004b5ba8  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 30925
 * Status: analysis listing
 */

004b5ba8 <_ZN6Player18unlockSwitchWeaponEv>:
  4b5ba8:	e3a03000 	mov	r3, #0	; 0x0
  4b5bac:	e5c03cd8 	strb	r3, [r0, #3288]
  4b5bb0:	e12fff1e 	bx	lr

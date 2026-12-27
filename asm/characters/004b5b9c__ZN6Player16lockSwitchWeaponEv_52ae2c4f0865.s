/* _ZN6Player16lockSwitchWeaponEv
 * Player::lockSwitchWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1839
 * Address: 0x004b5b9c  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 1839
 * Status: analysis listing
 */

004b5b9c <_ZN6Player16lockSwitchWeaponEv>:
  4b5b9c:	e3a03001 	mov	r3, #1	; 0x1
  4b5ba0:	e5c03cd8 	strb	r3, [r0, #3288]
  4b5ba4:	e12fff1e 	bx	lr

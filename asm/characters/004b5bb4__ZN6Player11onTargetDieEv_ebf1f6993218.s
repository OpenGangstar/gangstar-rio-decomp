/* _ZN6Player11onTargetDieEv
 * Player::onTargetDie()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9710
 * Address: 0x004b5bb4  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 9710
 * Status: analysis listing
 */

004b5bb4 <_ZN6Player11onTargetDieEv>:
  4b5bb4:	e92d4010 	push	{r4, lr}
  4b5bb8:	e3a01000 	mov	r1, #0	; 0x0
  4b5bbc:	e1a04000 	mov	r4, r0
  4b5bc0:	eb030716 	bl	577820 <_ZN9Character18removeSubAnimationEi>
  4b5bc4:	e1a00004 	mov	r0, r4
  4b5bc8:	eb030d10 	bl	579010 <_ZN9Character10drawWeaponEv>
  4b5bcc:	e1a00004 	mov	r0, r4
  4b5bd0:	e8bd4010 	pop	{r4, lr}
  4b5bd4:	ea03758c 	b	59320c <_ZN9Character14setAimingTimerEv>

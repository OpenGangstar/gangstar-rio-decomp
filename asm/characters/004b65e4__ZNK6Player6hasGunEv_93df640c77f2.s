/* _ZNK6Player6hasGunEv
 * Player::hasGun() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18953
 * Address: 0x004b65e4  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 18953
 * Status: analysis listing
 */

004b65e4 <_ZNK6Player6hasGunEv>:
  4b65e4:	e92d4010 	push	{r4, lr}
  4b65e8:	e1a04000 	mov	r4, r0
  4b65ec:	ebfb6a0c 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4b65f0:	e5941700 	ldr	r1, [r4, #1792]
  4b65f4:	e8bd4010 	pop	{r4, lr}
  4b65f8:	eafe5a97 	b	44d05c <_ZN13WeaponManager14hasUnlockedGunER11WeaponInfos>

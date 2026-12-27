/* _ZN6Player15equipBestWeaponEv
 * Player::equipBestWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10664
 * Address: 0x004b65fc  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 10664
 * Status: analysis listing
 */

004b65fc <_ZN6Player15equipBestWeaponEv>:
  4b65fc:	e92d4070 	push	{r4, r5, r6, lr}
  4b6600:	e5903000 	ldr	r3, [r0]
  4b6604:	e1a04000 	mov	r4, r0
  4b6608:	e5935120 	ldr	r5, [r3, #288]
  4b660c:	ebfb6a04 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4b6610:	e5941700 	ldr	r1, [r4, #1792]
  4b6614:	ebfe5aaa 	bl	44d0c4 <_ZN13WeaponManager21getBestUnlockedWeaponER11WeaponInfos>
  4b6618:	e1a01000 	mov	r1, r0
  4b661c:	e1a00004 	mov	r0, r4
  4b6620:	e12fff35 	blx	r5
  4b6624:	e8bd8070 	pop	{r4, r5, r6, pc}

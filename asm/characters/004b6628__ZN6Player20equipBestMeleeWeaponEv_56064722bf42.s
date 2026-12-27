/* _ZN6Player20equipBestMeleeWeaponEv
 * Player::equipBestMeleeWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12691
 * Address: 0x004b6628  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 12691
 * Status: analysis listing
 */

004b6628 <_ZN6Player20equipBestMeleeWeaponEv>:
  4b6628:	e92d4070 	push	{r4, r5, r6, lr}
  4b662c:	e5903000 	ldr	r3, [r0]
  4b6630:	e1a04000 	mov	r4, r0
  4b6634:	e5935120 	ldr	r5, [r3, #288]
  4b6638:	ebfb69f9 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4b663c:	e5941700 	ldr	r1, [r4, #1792]
  4b6640:	ebfe5ab8 	bl	44d128 <_ZN13WeaponManager26getBestUnlockedMeleeWeaponER11WeaponInfos>
  4b6644:	e1a01000 	mov	r1, r0
  4b6648:	e1a00004 	mov	r0, r4
  4b664c:	e12fff35 	blx	r5
  4b6650:	e8bd8070 	pop	{r4, r5, r6, pc}

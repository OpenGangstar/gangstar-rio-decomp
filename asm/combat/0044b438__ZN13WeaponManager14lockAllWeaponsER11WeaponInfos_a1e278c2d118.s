/* _ZN13WeaponManager14lockAllWeaponsER11WeaponInfos
 * WeaponManager::lockAllWeapons(WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4657
 * Address: 0x0044b438  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 4657
 * Status: analysis listing
 */

0044b438 <_ZN13WeaponManager14lockAllWeaponsER11WeaponInfos>:
  44b438:	e92d4070 	push	{r4, r5, r6, lr}
  44b43c:	e1a06000 	mov	r6, r0
  44b440:	e1a05001 	mov	r5, r1
  44b444:	e3a04001 	mov	r4, #1	; 0x1
  44b448:	e3540001 	cmp	r4, #1	; 0x1
  44b44c:	e1a01004 	mov	r1, r4
  44b450:	e1a02005 	mov	r2, r5
  44b454:	e1a00006 	mov	r0, r6
  44b458:	0a000007 	beq	44b47c <_ZN13WeaponManager14lockAllWeaponsER11WeaponInfos+0x44>
  44b45c:	eb000301 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44b460:	e1a01004 	mov	r1, r4
  44b464:	e1a02005 	mov	r2, r5
  44b468:	e3500000 	cmp	r0, #0	; 0x0
  44b46c:	e1a00006 	mov	r0, r6
  44b470:	0a000001 	beq	44b47c <_ZN13WeaponManager14lockAllWeaponsER11WeaponInfos+0x44>
  44b474:	eb0002fb 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44b478:	ebfffacf 	bl	449fbc <_ZN6Weapon4lockEv>
  44b47c:	e2844001 	add	r4, r4, #1	; 0x1
  44b480:	e354002c 	cmp	r4, #44	; 0x2c
  44b484:	1affffef 	bne	44b448 <_ZN13WeaponManager14lockAllWeaponsER11WeaponInfos+0x10>
  44b488:	e3a03000 	mov	r3, #0	; 0x0
  44b48c:	e28550c4 	add	r5, r5, #196	; 0xc4
  44b490:	e1a02003 	mov	r2, r3
  44b494:	e2833001 	add	r3, r3, #1	; 0x1
  44b498:	e5a52004 	str	r2, [r5, #4]!
  44b49c:	e3530017 	cmp	r3, #23	; 0x17
  44b4a0:	1afffffb 	bne	44b494 <_ZN13WeaponManager14lockAllWeaponsER11WeaponInfos+0x5c>
  44b4a4:	e8bd8070 	pop	{r4, r5, r6, pc}

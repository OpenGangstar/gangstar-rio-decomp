/* _ZN13WeaponManager11initWeaponsER11WeaponInfos
 * WeaponManager::initWeapons(WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16077
 * Address: 0x0044b7c4  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 16077
 * Status: analysis listing
 */

0044b7c4 <_ZN13WeaponManager11initWeaponsER11WeaponInfos>:
  44b7c4:	e92d4070 	push	{r4, r5, r6, lr}
  44b7c8:	e1a05001 	mov	r5, r1
  44b7cc:	e3a04000 	mov	r4, #0	; 0x0
  44b7d0:	ea000002 	b	44b7e0 <_ZN13WeaponManager11initWeaponsER11WeaponInfos+0x1c>
  44b7d4:	e2844001 	add	r4, r4, #1	; 0x1
  44b7d8:	e354002c 	cmp	r4, #44	; 0x2c
  44b7dc:	0a000009 	beq	44b808 <_ZN13WeaponManager11initWeaponsER11WeaponInfos+0x44>
  44b7e0:	e4953004 	ldr	r3, [r5], #4
  44b7e4:	e3530000 	cmp	r3, #0	; 0x0
  44b7e8:	1afffff9 	bne	44b7d4 <_ZN13WeaponManager11initWeaponsER11WeaponInfos+0x10>
  44b7ec:	e1a00004 	mov	r0, r4
  44b7f0:	e3a01001 	mov	r1, #1	; 0x1
  44b7f4:	eb000283 	bl	44c208 <_ZN13WeaponManager12createWeaponEib>
  44b7f8:	e2844001 	add	r4, r4, #1	; 0x1
  44b7fc:	e354002c 	cmp	r4, #44	; 0x2c
  44b800:	e5050004 	str	r0, [r5, #-4]
  44b804:	1afffff5 	bne	44b7e0 <_ZN13WeaponManager11initWeaponsER11WeaponInfos+0x1c>
  44b808:	e8bd8070 	pop	{r4, r5, r6, pc}

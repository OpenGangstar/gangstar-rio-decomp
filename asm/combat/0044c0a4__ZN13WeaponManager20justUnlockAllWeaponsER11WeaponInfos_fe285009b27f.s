/* _ZN13WeaponManager20justUnlockAllWeaponsER11WeaponInfos
 * WeaponManager::justUnlockAllWeapons(WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 118
 * Address: 0x0044c0a4  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 118
 * Status: analysis listing
 */

0044c0a4 <_ZN13WeaponManager20justUnlockAllWeaponsER11WeaponInfos>:
  44c0a4:	e92d4070 	push	{r4, r5, r6, lr}
  44c0a8:	e1a06000 	mov	r6, r0
  44c0ac:	e1a05001 	mov	r5, r1
  44c0b0:	e3a04001 	mov	r4, #1	; 0x1
  44c0b4:	e1a01004 	mov	r1, r4
  44c0b8:	e1a02005 	mov	r2, r5
  44c0bc:	e1a00006 	mov	r0, r6
  44c0c0:	e2844001 	add	r4, r4, #1	; 0x1
  44c0c4:	ebffffe7 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44c0c8:	ebfff7c8 	bl	449ff0 <_ZN6Weapon6unlockEv>
  44c0cc:	e354002c 	cmp	r4, #44	; 0x2c
  44c0d0:	1afffff7 	bne	44c0b4 <_ZN13WeaponManager20justUnlockAllWeaponsER11WeaponInfos+0x10>
  44c0d4:	e8bd8070 	pop	{r4, r5, r6, pc}

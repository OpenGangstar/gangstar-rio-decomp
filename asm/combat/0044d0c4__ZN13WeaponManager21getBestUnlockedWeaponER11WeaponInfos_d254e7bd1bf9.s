/* _ZN13WeaponManager21getBestUnlockedWeaponER11WeaponInfos
 * WeaponManager::getBestUnlockedWeapon(WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18596
 * Address: 0x0044d0c4  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 18596
 * Status: analysis listing
 */

0044d0c4 <_ZN13WeaponManager21getBestUnlockedWeaponER11WeaponInfos>:
  44d0c4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  44d0c8:	e1a05000 	mov	r5, r0
  44d0cc:	e1a06001 	mov	r6, r1
  44d0d0:	e3a0402b 	mov	r4, #43	; 0x2b
  44d0d4:	e3a07001 	mov	r7, #1	; 0x1
  44d0d8:	ea000001 	b	44d0e4 <_ZN13WeaponManager21getBestUnlockedWeaponER11WeaponInfos+0x20>
  44d0dc:	e2544001 	subs	r4, r4, #1	; 0x1
  44d0e0:	0a00000e 	beq	44d120 <_ZN13WeaponManager21getBestUnlockedWeaponER11WeaponInfos+0x5c>
  44d0e4:	e1a01004 	mov	r1, r4
  44d0e8:	e1a02006 	mov	r2, r6
  44d0ec:	e1a00005 	mov	r0, r5
  44d0f0:	ebfffbdc 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44d0f4:	ebfff32f 	bl	449db8 <_ZNK6Weapon8isLockedEv>
  44d0f8:	e3500000 	cmp	r0, #0	; 0x0
  44d0fc:	1afffff6 	bne	44d0dc <_ZN13WeaponManager21getBestUnlockedWeaponER11WeaponInfos+0x18>
  44d100:	e1a01004 	mov	r1, r4
  44d104:	e1a02007 	mov	r2, r7
  44d108:	e1a00005 	mov	r0, r5
  44d10c:	ebfffdeb 	bl	44c8c0 <_ZN13WeaponManager12isBetterThanEii>
  44d110:	e3500000 	cmp	r0, #0	; 0x0
  44d114:	11a07004 	movne	r7, r4
  44d118:	e2544001 	subs	r4, r4, #1	; 0x1
  44d11c:	1afffff0 	bne	44d0e4 <_ZN13WeaponManager21getBestUnlockedWeaponER11WeaponInfos+0x20>
  44d120:	e1a00007 	mov	r0, r7
  44d124:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}

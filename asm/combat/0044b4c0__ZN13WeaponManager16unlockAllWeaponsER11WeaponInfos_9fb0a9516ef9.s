/* _ZN13WeaponManager16unlockAllWeaponsER11WeaponInfos
 * WeaponManager::unlockAllWeapons(WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21631
 * Address: 0x0044b4c0  Size: 0xe0
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 21631
 * Status: analysis listing
 */

0044b4c0 <_ZN13WeaponManager16unlockAllWeaponsER11WeaponInfos>:
  44b4c0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  44b4c4:	e1a06000 	mov	r6, r0
  44b4c8:	e1a05001 	mov	r5, r1
  44b4cc:	e3a04001 	mov	r4, #1	; 0x1
  44b4d0:	ea000002 	b	44b4e0 <_ZN13WeaponManager16unlockAllWeaponsER11WeaponInfos+0x20>
  44b4d4:	e2844001 	add	r4, r4, #1	; 0x1
  44b4d8:	e354002c 	cmp	r4, #44	; 0x2c
  44b4dc:	0a00002e 	beq	44b59c <_ZN13WeaponManager16unlockAllWeaponsER11WeaponInfos+0xdc>
  44b4e0:	e1a01004 	mov	r1, r4
  44b4e4:	e1a02005 	mov	r2, r5
  44b4e8:	e1a00006 	mov	r0, r6
  44b4ec:	eb0002dd 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44b4f0:	e1a01004 	mov	r1, r4
  44b4f4:	e1a02005 	mov	r2, r5
  44b4f8:	e3500000 	cmp	r0, #0	; 0x0
  44b4fc:	e1a00006 	mov	r0, r6
  44b500:	0afffff3 	beq	44b4d4 <_ZN13WeaponManager16unlockAllWeaponsER11WeaponInfos+0x14>
  44b504:	eb0002d7 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44b508:	ebfffa94 	bl	449f60 <_ZNK6Weapon20isNotUseableByPlayerEv>
  44b50c:	e3500000 	cmp	r0, #0	; 0x0
  44b510:	1affffef 	bne	44b4d4 <_ZN13WeaponManager16unlockAllWeaponsER11WeaponInfos+0x14>
  44b514:	e1a01004 	mov	r1, r4
  44b518:	e1a02005 	mov	r2, r5
  44b51c:	e1a00006 	mov	r0, r6
  44b520:	eb0002d0 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44b524:	ebfffa81 	bl	449f30 <_ZNK6Weapon16isVehicleMountedEv>
  44b528:	e3500000 	cmp	r0, #0	; 0x0
  44b52c:	1affffe8 	bne	44b4d4 <_ZN13WeaponManager16unlockAllWeaponsER11WeaponInfos+0x14>
  44b530:	e1a01004 	mov	r1, r4
  44b534:	e1a02005 	mov	r2, r5
  44b538:	e1a00006 	mov	r0, r6
  44b53c:	eb0002c9 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44b540:	ebfffa1c 	bl	449db8 <_ZNK6Weapon8isLockedEv>
  44b544:	e1a01004 	mov	r1, r4
  44b548:	e1a02005 	mov	r2, r5
  44b54c:	e3500000 	cmp	r0, #0	; 0x0
  44b550:	e1a00006 	mov	r0, r6
  44b554:	0affffde 	beq	44b4d4 <_ZN13WeaponManager16unlockAllWeaponsER11WeaponInfos+0x14>
  44b558:	eb0002c2 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44b55c:	ebfffaa3 	bl	449ff0 <_ZN6Weapon6unlockEv>
  44b560:	e1a01004 	mov	r1, r4
  44b564:	e1a02005 	mov	r2, r5
  44b568:	e1a00006 	mov	r0, r6
  44b56c:	eb0002bd 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44b570:	ebfff9eb 	bl	449d24 <_ZNK6Weapon14getWeaponClassEv>
  44b574:	e1a01004 	mov	r1, r4
  44b578:	e1a02005 	mov	r2, r5
  44b57c:	e2844001 	add	r4, r4, #1	; 0x1
  44b580:	e1a07000 	mov	r7, r0
  44b584:	e1a00006 	mov	r0, r6
  44b588:	eb0002b6 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44b58c:	e287702c 	add	r7, r7, #44	; 0x2c
  44b590:	e354002c 	cmp	r4, #44	; 0x2c
  44b594:	e7850107 	str	r0, [r5, r7, lsl #2]
  44b598:	1affffd0 	bne	44b4e0 <_ZN13WeaponManager16unlockAllWeaponsER11WeaponInfos+0x20>
  44b59c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}

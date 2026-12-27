/* _ZN13WeaponManager9addWeaponER11WeaponInfosib
 * WeaponManager::addWeapon(WeaponInfos&, int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30911
 * Address: 0x0044d994  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager; source candidate from embedded path
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Alias symbol indices: 30911
 * Status: analysis listing
 */

0044d994 <_ZN13WeaponManager9addWeaponER11WeaponInfosib>:
  44d994:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  44d998:	e1a06003 	mov	r6, r3
  44d99c:	e5d13128 	ldrb	r3, [r1, #296]
  44d9a0:	e1a05001 	mov	r5, r1
  44d9a4:	e1a07000 	mov	r7, r0
  44d9a8:	e3530000 	cmp	r3, #0	; 0x0
  44d9ac:	13a04000 	movne	r4, #0	; 0x0
  44d9b0:	0a000001 	beq	44d9bc <_ZN13WeaponManager9addWeaponER11WeaponInfosib+0x28>
  44d9b4:	e1a00004 	mov	r0, r4
  44d9b8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  44d9bc:	e1a01002 	mov	r1, r2
  44d9c0:	e1a02005 	mov	r2, r5
  44d9c4:	ebfff9a7 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  44d9c8:	e1a04000 	mov	r4, r0
  44d9cc:	ebfff0d4 	bl	449d24 <_ZNK6Weapon14getWeaponClassEv>
  44d9d0:	e280302c 	add	r3, r0, #44	; 0x2c
  44d9d4:	e1a00004 	mov	r0, r4
  44d9d8:	e7854103 	str	r4, [r5, r3, lsl #2]
  44d9dc:	ebfff0f5 	bl	449db8 <_ZNK6Weapon8isLockedEv>
  44d9e0:	e3500000 	cmp	r0, #0	; 0x0
  44d9e4:	1a00000d 	bne	44da20 <_ZN13WeaponManager9addWeaponER11WeaponInfosib+0x8c>
  44d9e8:	e3560000 	cmp	r6, #0	; 0x0
  44d9ec:	0afffff0 	beq	44d9b4 <_ZN13WeaponManager9addWeaponER11WeaponInfosib+0x20>
  44d9f0:	e1a00004 	mov	r0, r4
  44d9f4:	ebfff0cc 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  44d9f8:	e1a06000 	mov	r6, r0
  44d9fc:	e1a00004 	mov	r0, r4
  44da00:	ebfff0cb 	bl	449d34 <_ZNK6Weapon11getClipSizeEv>
  44da04:	e1a01006 	mov	r1, r6
  44da08:	e1a03005 	mov	r3, r5
  44da0c:	e1a02000 	mov	r2, r0
  44da10:	e1a00007 	mov	r0, r7
  44da14:	eb000089 	bl	44dc40 <_ZN13WeaponManager7addAmmoEiiR11WeaponInfos>
  44da18:	e1a00004 	mov	r0, r4
  44da1c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  44da20:	e1a00004 	mov	r0, r4
  44da24:	ebfff171 	bl	449ff0 <_ZN6Weapon6unlockEv>
  44da28:	eaffffee 	b	44d9e8 <_ZN13WeaponManager9addWeaponER11WeaponInfosib+0x54>

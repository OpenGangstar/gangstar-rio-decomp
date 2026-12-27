/* _ZNK6Weapon11hasFullAmmoEP11WeaponInfos
 * Weapon::hasFullAmmo(WeaponInfos*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5959
 * Address: 0x0044986c  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5959
 * Status: analysis listing
 */

0044986c <_ZNK6Weapon11hasFullAmmoEP11WeaponInfos>:
  44986c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  449870:	e59f40b8 	ldr	r4, [pc, #184]	; 449930 <_ZNK6Weapon11hasFullAmmoEP11WeaponInfos+0xc4>
  449874:	e59f30b8 	ldr	r3, [pc, #184]	; 449934 <_ZNK6Weapon11hasFullAmmoEP11WeaponInfos+0xc8>
  449878:	e1a06000 	mov	r6, r0
  44987c:	e08f4004 	add	r4, pc, r4
  449880:	e1a05001 	mov	r5, r1
  449884:	e7947003 	ldr	r7, [r4, r3]
  449888:	e5973000 	ldr	r3, [r7]
  44988c:	e3130001 	tst	r3, #1	; 0x1
  449890:	0a000015 	beq	4498ec <_ZNK6Weapon11hasFullAmmoEP11WeaponInfos+0x80>
  449894:	e3550000 	cmp	r5, #0	; 0x0
  449898:	0a000006 	beq	4498b8 <_ZNK6Weapon11hasFullAmmoEP11WeaponInfos+0x4c>
  44989c:	e59f3094 	ldr	r3, [pc, #148]	; 449938 <_ZNK6Weapon11hasFullAmmoEP11WeaponInfos+0xcc>
  4498a0:	e1a01005 	mov	r1, r5
  4498a4:	e7944003 	ldr	r4, [r4, r3]
  4498a8:	e1a00004 	mov	r0, r4
  4498ac:	eb0007c2 	bl	44b7bc <_ZNK13WeaponManager16areAmmoUnlimitedER11WeaponInfos>
  4498b0:	e3500000 	cmp	r0, #0	; 0x0
  4498b4:	0a000001 	beq	4498c0 <_ZNK6Weapon11hasFullAmmoEP11WeaponInfos+0x54>
  4498b8:	e3a00001 	mov	r0, #1	; 0x1
  4498bc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4498c0:	e1a02005 	mov	r2, r5
  4498c4:	e1a00004 	mov	r0, r4
  4498c8:	e59610d0 	ldr	r1, [r6, #208]
  4498cc:	eb000825 	bl	44b968 <_ZN13WeaponManager7getAmmoEiR11WeaponInfos>
  4498d0:	e596308c 	ldr	r3, [r6, #140]
  4498d4:	e5962090 	ldr	r2, [r6, #144]
  4498d8:	e0823003 	add	r3, r2, r3
  4498dc:	e1500003 	cmp	r0, r3
  4498e0:	b3a00000 	movlt	r0, #0	; 0x0
  4498e4:	a3a00001 	movge	r0, #1	; 0x1
  4498e8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4498ec:	e1a00007 	mov	r0, r7
  4498f0:	ebfc9d70 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  4498f4:	e3500000 	cmp	r0, #0	; 0x0
  4498f8:	0affffe5 	beq	449894 <_ZNK6Weapon11hasFullAmmoEP11WeaponInfos+0x28>
  4498fc:	e59f3034 	ldr	r3, [pc, #52]	; 449938 <_ZNK6Weapon11hasFullAmmoEP11WeaponInfos+0xcc>
  449900:	e7948003 	ldr	r8, [r4, r3]
  449904:	e1a00008 	mov	r0, r8
  449908:	eb0005bd 	bl	44b004 <_ZN13WeaponManagerC1Ev>
  44990c:	e1a00007 	mov	r0, r7
  449910:	ebfc9e16 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  449914:	e59f3020 	ldr	r3, [pc, #32]	; 44993c <_ZNK6Weapon11hasFullAmmoEP11WeaponInfos+0xd0>
  449918:	e1a00008 	mov	r0, r8
  44991c:	e7941003 	ldr	r1, [r4, r3]
  449920:	e59f3018 	ldr	r3, [pc, #24]	; 449940 <_ZNK6Weapon11hasFullAmmoEP11WeaponInfos+0xd4>
  449924:	e7942003 	ldr	r2, [r4, r3]
  449928:	ebfc9c3c 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  44992c:	eaffffd8 	b	449894 <_ZNK6Weapon11hasFullAmmoEP11WeaponInfos+0x28>
  449930:	00a3bc28 	.word	0x00a3bc28
  449934:	000021d8 	.word	0x000021d8
  449938:	000020f0 	.word	0x000020f0
  44993c:	00001e00 	.word	0x00001e00
  449940:	00001838 	.word	0x00001838

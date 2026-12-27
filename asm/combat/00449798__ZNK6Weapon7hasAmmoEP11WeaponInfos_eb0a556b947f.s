/* _ZNK6Weapon7hasAmmoEP11WeaponInfos
 * Weapon::hasAmmo(WeaponInfos*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15732
 * Address: 0x00449798  Size: 0xd4
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15732
 * Status: analysis listing
 */

00449798 <_ZNK6Weapon7hasAmmoEP11WeaponInfos>:
  449798:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  44979c:	e2515000 	subs	r5, r1, #0	; 0x0
  4497a0:	e59f40b0 	ldr	r4, [pc, #176]	; 449858 <_ZNK6Weapon7hasAmmoEP11WeaponInfos+0xc0>
  4497a4:	e1a07000 	mov	r7, r0
  4497a8:	e08f4004 	add	r4, pc, r4
  4497ac:	0a00000a 	beq	4497dc <_ZNK6Weapon7hasAmmoEP11WeaponInfos+0x44>
  4497b0:	e59f30a4 	ldr	r3, [pc, #164]	; 44985c <_ZNK6Weapon7hasAmmoEP11WeaponInfos+0xc4>
  4497b4:	e7948003 	ldr	r8, [r4, r3]
  4497b8:	e5983000 	ldr	r3, [r8]
  4497bc:	e3130001 	tst	r3, #1	; 0x1
  4497c0:	0a000013 	beq	449814 <_ZNK6Weapon7hasAmmoEP11WeaponInfos+0x7c>
  4497c4:	e59f6094 	ldr	r6, [pc, #148]	; 449860 <_ZNK6Weapon7hasAmmoEP11WeaponInfos+0xc8>
  4497c8:	e7940006 	ldr	r0, [r4, r6]
  4497cc:	e1a01005 	mov	r1, r5
  4497d0:	eb0007f9 	bl	44b7bc <_ZNK13WeaponManager16areAmmoUnlimitedER11WeaponInfos>
  4497d4:	e3500000 	cmp	r0, #0	; 0x0
  4497d8:	0a000001 	beq	4497e4 <_ZNK6Weapon7hasAmmoEP11WeaponInfos+0x4c>
  4497dc:	e3a00001 	mov	r0, #1	; 0x1
  4497e0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4497e4:	ebfd1d8e 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4497e8:	e1a04000 	mov	r4, r0
  4497ec:	e1a00007 	mov	r0, r7
  4497f0:	eb00014d 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  4497f4:	e1a02005 	mov	r2, r5
  4497f8:	e1a01000 	mov	r1, r0
  4497fc:	e1a00004 	mov	r0, r4
  449800:	eb000858 	bl	44b968 <_ZN13WeaponManager7getAmmoEiR11WeaponInfos>
  449804:	e3500000 	cmp	r0, #0	; 0x0
  449808:	d3a00000 	movle	r0, #0	; 0x0
  44980c:	c3a00001 	movgt	r0, #1	; 0x1
  449810:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  449814:	e1a00008 	mov	r0, r8
  449818:	ebfc9da6 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  44981c:	e3500000 	cmp	r0, #0	; 0x0
  449820:	0affffe7 	beq	4497c4 <_ZNK6Weapon7hasAmmoEP11WeaponInfos+0x2c>
  449824:	e59f6034 	ldr	r6, [pc, #52]	; 449860 <_ZNK6Weapon7hasAmmoEP11WeaponInfos+0xc8>
  449828:	e794a006 	ldr	sl, [r4, r6]
  44982c:	e1a0000a 	mov	r0, sl
  449830:	eb0005f3 	bl	44b004 <_ZN13WeaponManagerC1Ev>
  449834:	e1a00008 	mov	r0, r8
  449838:	ebfc9e4c 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  44983c:	e59f3020 	ldr	r3, [pc, #32]	; 449864 <_ZNK6Weapon7hasAmmoEP11WeaponInfos+0xcc>
  449840:	e1a0000a 	mov	r0, sl
  449844:	e7941003 	ldr	r1, [r4, r3]
  449848:	e59f3018 	ldr	r3, [pc, #24]	; 449868 <_ZNK6Weapon7hasAmmoEP11WeaponInfos+0xd0>
  44984c:	e7942003 	ldr	r2, [r4, r3]
  449850:	ebfc9c72 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  449854:	eaffffdb 	b	4497c8 <_ZNK6Weapon7hasAmmoEP11WeaponInfos+0x30>
  449858:	00a3bcfc 	.word	0x00a3bcfc
  44985c:	000021d8 	.word	0x000021d8
  449860:	000020f0 	.word	0x000020f0
  449864:	00001e00 	.word	0x00001e00
  449868:	00001838 	.word	0x00001838

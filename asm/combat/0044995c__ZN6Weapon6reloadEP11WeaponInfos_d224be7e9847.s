/* _ZN6Weapon6reloadEP11WeaponInfos
 * Weapon::reload(WeaponInfos*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14394
 * Address: 0x0044995c  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14394
 * Status: analysis listing
 */

0044995c <_ZN6Weapon6reloadEP11WeaponInfos>:
  44995c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  449960:	e2516000 	subs	r6, r1, #0	; 0x0
  449964:	e59f40d0 	ldr	r4, [pc, #208]	; 449a3c <_ZN6Weapon6reloadEP11WeaponInfos+0xe0>
  449968:	e1a05000 	mov	r5, r0
  44996c:	e08f4004 	add	r4, pc, r4
  449970:	0a00000a 	beq	4499a0 <_ZN6Weapon6reloadEP11WeaponInfos+0x44>
  449974:	e59f30c4 	ldr	r3, [pc, #196]	; 449a40 <_ZN6Weapon6reloadEP11WeaponInfos+0xe4>
  449978:	e7948003 	ldr	r8, [r4, r3]
  44997c:	e5983000 	ldr	r3, [r8]
  449980:	e3130001 	tst	r3, #1	; 0x1
  449984:	0a00001b 	beq	4499f8 <_ZN6Weapon6reloadEP11WeaponInfos+0x9c>
  449988:	e59f70b4 	ldr	r7, [pc, #180]	; 449a44 <_ZN6Weapon6reloadEP11WeaponInfos+0xe8>
  44998c:	e7940007 	ldr	r0, [r4, r7]
  449990:	e1a01006 	mov	r1, r6
  449994:	eb000788 	bl	44b7bc <_ZNK13WeaponManager16areAmmoUnlimitedER11WeaponInfos>
  449998:	e3500000 	cmp	r0, #0	; 0x0
  44999c:	0a000002 	beq	4499ac <_ZN6Weapon6reloadEP11WeaponInfos+0x50>
  4499a0:	e5953088 	ldr	r3, [r5, #136]
  4499a4:	e585309c 	str	r3, [r5, #156]
  4499a8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4499ac:	e595409c 	ldr	r4, [r5, #156]
  4499b0:	e5957088 	ldr	r7, [r5, #136]
  4499b4:	ebfd1d1a 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4499b8:	e0647007 	rsb	r7, r4, r7
  4499bc:	e1a08000 	mov	r8, r0
  4499c0:	e1a00005 	mov	r0, r5
  4499c4:	eb0000d8 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  4499c8:	e1a02006 	mov	r2, r6
  4499cc:	e1a01000 	mov	r1, r0
  4499d0:	e1a00008 	mov	r0, r8
  4499d4:	eb0007e3 	bl	44b968 <_ZN13WeaponManager7getAmmoEiR11WeaponInfos>
  4499d8:	e595309c 	ldr	r3, [r5, #156]
  4499dc:	e0644000 	rsb	r4, r4, r0
  4499e0:	e1c44fc4 	bic	r4, r4, r4, asr #31
  4499e4:	e1540007 	cmp	r4, r7
  4499e8:	d0834004 	addle	r4, r3, r4
  4499ec:	c0834007 	addgt	r4, r3, r7
  4499f0:	e585409c 	str	r4, [r5, #156]
  4499f4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4499f8:	e1a00008 	mov	r0, r8
  4499fc:	ebfc9d2d 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  449a00:	e3500000 	cmp	r0, #0	; 0x0
  449a04:	0affffdf 	beq	449988 <_ZN6Weapon6reloadEP11WeaponInfos+0x2c>
  449a08:	e59f7034 	ldr	r7, [pc, #52]	; 449a44 <_ZN6Weapon6reloadEP11WeaponInfos+0xe8>
  449a0c:	e794a007 	ldr	sl, [r4, r7]
  449a10:	e1a0000a 	mov	r0, sl
  449a14:	eb00057a 	bl	44b004 <_ZN13WeaponManagerC1Ev>
  449a18:	e1a00008 	mov	r0, r8
  449a1c:	ebfc9dd3 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  449a20:	e59f3020 	ldr	r3, [pc, #32]	; 449a48 <_ZN6Weapon6reloadEP11WeaponInfos+0xec>
  449a24:	e1a0000a 	mov	r0, sl
  449a28:	e7941003 	ldr	r1, [r4, r3]
  449a2c:	e59f3018 	ldr	r3, [pc, #24]	; 449a4c <_ZN6Weapon6reloadEP11WeaponInfos+0xf0>
  449a30:	e7942003 	ldr	r2, [r4, r3]
  449a34:	ebfc9bf9 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  449a38:	eaffffd3 	b	44998c <_ZN6Weapon6reloadEP11WeaponInfos+0x30>
  449a3c:	00a3bb38 	.word	0x00a3bb38
  449a40:	000021d8 	.word	0x000021d8
  449a44:	000020f0 	.word	0x000020f0
  449a48:	00001e00 	.word	0x00001e00
  449a4c:	00001838 	.word	0x00001838

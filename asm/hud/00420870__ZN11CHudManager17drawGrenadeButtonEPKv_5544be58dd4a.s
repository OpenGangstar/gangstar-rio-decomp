/* _ZN11CHudManager17drawGrenadeButtonEPKv
 * CHudManager::drawGrenadeButton(void const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18196
 * Address: 0x00420870  Size: 0x174
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 18196
 * Status: analysis listing
 */

00420870 <_ZN11CHudManager17drawGrenadeButtonEPKv>:
  420870:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  420874:	ed2d8b02 	vstmdb	sp!, {d8}
  420878:	e59f514c 	ldr	r5, [pc, #332]	; 4209cc <_ZN11CHudManager17drawGrenadeButtonEPKv+0x15c>
  42087c:	e59f614c 	ldr	r6, [pc, #332]	; 4209d0 <_ZN11CHudManager17drawGrenadeButtonEPKv+0x160>
  420880:	e24dd018 	sub	sp, sp, #24	; 0x18
  420884:	e08f5005 	add	r5, pc, r5
  420888:	e1a04000 	mov	r4, r0
  42088c:	e7957006 	ldr	r7, [r5, r6]
  420890:	e5971000 	ldr	r1, [r7]
  420894:	e3510000 	cmp	r1, #0	; 0x0
  420898:	0a000034 	beq	420970 <_ZN11CHudManager17drawGrenadeButtonEPKv+0x100>
  42089c:	e59f3130 	ldr	r3, [pc, #304]	; 4209d4 <_ZN11CHudManager17drawGrenadeButtonEPKv+0x164>
  4208a0:	e795a003 	ldr	sl, [r5, r3]
  4208a4:	e59a3000 	ldr	r3, [sl]
  4208a8:	e3130001 	tst	r3, #1	; 0x1
  4208ac:	0a000032 	beq	42097c <_ZN11CHudManager17drawGrenadeButtonEPKv+0x10c>
  4208b0:	e59f8120 	ldr	r8, [pc, #288]	; 4209d8 <_ZN11CHudManager17drawGrenadeButtonEPKv+0x168>
  4208b4:	e7950008 	ldr	r0, [r5, r8]
  4208b8:	e3a02004 	mov	r2, #4	; 0x4
  4208bc:	eb00b394 	bl	44d714 <_ZNK13WeaponManager16getWeaponOfClassEP9Characteri>
  4208c0:	e2507000 	subs	r7, r0, #0	; 0x0
  4208c4:	0a000029 	beq	420970 <_ZN11CHudManager17drawGrenadeButtonEPKv+0x100>
  4208c8:	ebfdc155 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4208cc:	e7955006 	ldr	r5, [r5, r6]
  4208d0:	e5953000 	ldr	r3, [r5]
  4208d4:	e5931700 	ldr	r1, [r3, #1792]
  4208d8:	eb00abb7 	bl	44b7bc <_ZNK13WeaponManager16areAmmoUnlimitedER11WeaponInfos>
  4208dc:	e3500000 	cmp	r0, #0	; 0x0
  4208e0:	1a000022 	bne	420970 <_ZN11CHudManager17drawGrenadeButtonEPKv+0x100>
  4208e4:	ebfdc14e 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4208e8:	e1a06000 	mov	r6, r0
  4208ec:	e1a00007 	mov	r0, r7
  4208f0:	eb00a50d 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  4208f4:	e5953000 	ldr	r3, [r5]
  4208f8:	e5932700 	ldr	r2, [r3, #1792]
  4208fc:	e1a01000 	mov	r1, r0
  420900:	e1a00006 	mov	r0, r6
  420904:	eb00ac17 	bl	44b968 <_ZN13WeaponManager7getAmmoEiR11WeaponInfos>
  420908:	e2505000 	subs	r5, r0, #0	; 0x0
  42090c:	da000017 	ble	420970 <_ZN11CHudManager17drawGrenadeButtonEPKv+0x100>
  420910:	e28d1008 	add	r1, sp, #8	; 0x8
  420914:	e3a020d0 	mov	r2, #208	; 0xd0
  420918:	e1a00004 	mov	r0, r4
  42091c:	eddf7a29 	flds	s15, [pc, #164]
  420920:	edcd7a05 	fsts	s15, [sp, #20]
  420924:	edcd7a02 	fsts	s15, [sp, #8]
  420928:	edcd7a03 	fsts	s15, [sp, #12]
  42092c:	edcd7a04 	fsts	s15, [sp, #16]
  420930:	eb0046e8 	bl	4324d8 <_ZNK10HudElement20calculateFrameRegionERN6glitch4core4rectIfEEi>
  420934:	eddd8a02 	flds	s17, [sp, #8]
  420938:	ed9d8a03 	flds	s16, [sp, #12]
  42093c:	eefd8ae8 	ftosizs	s17, s17
  420940:	e1a00004 	mov	r0, r4
  420944:	eb004761 	bl	4326d0 <_ZNK10HudElement8setAlphaEv>
  420948:	e1a00004 	mov	r0, r4
  42094c:	e3e03001 	mvn	r3, #1	; 0x1
  420950:	e1a01005 	mov	r1, r5
  420954:	e58d3000 	str	r3, [sp]
  420958:	eebd8ac8 	ftosizs	s16, s16
  42095c:	ee182a90 	fmrs	r2, s17
  420960:	ee183a10 	fmrs	r3, s16
  420964:	eb004804 	bl	43297c <_ZNK10HudElement10drawNumberEiiii>
  420968:	e1a00004 	mov	r0, r4
  42096c:	eb0047fc 	bl	432964 <_ZNK10HudElement10resetAlphaEv>
  420970:	e28dd018 	add	sp, sp, #24	; 0x18
  420974:	ecbd8b02 	vldmia	sp!, {d8}
  420978:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  42097c:	e1a0000a 	mov	r0, sl
  420980:	ebfd414c 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  420984:	e3500000 	cmp	r0, #0	; 0x0
  420988:	05971000 	ldreq	r1, [r7]
  42098c:	0affffc7 	beq	4208b0 <_ZN11CHudManager17drawGrenadeButtonEPKv+0x40>
  420990:	e59f8040 	ldr	r8, [pc, #64]	; 4209d8 <_ZN11CHudManager17drawGrenadeButtonEPKv+0x168>
  420994:	e7959008 	ldr	r9, [r5, r8]
  420998:	e1a00009 	mov	r0, r9
  42099c:	eb00a998 	bl	44b004 <_ZN13WeaponManagerC1Ev>
  4209a0:	e1a0000a 	mov	r0, sl
  4209a4:	ebfd41f1 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  4209a8:	e59f302c 	ldr	r3, [pc, #44]	; 4209dc <_ZN11CHudManager17drawGrenadeButtonEPKv+0x16c>
  4209ac:	e1a00009 	mov	r0, r9
  4209b0:	e7951003 	ldr	r1, [r5, r3]
  4209b4:	e59f3024 	ldr	r3, [pc, #36]	; 4209e0 <_ZN11CHudManager17drawGrenadeButtonEPKv+0x170>
  4209b8:	e7952003 	ldr	r2, [r5, r3]
  4209bc:	ebfd4017 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  4209c0:	e5971000 	ldr	r1, [r7]
  4209c4:	eaffffba 	b	4208b4 <_ZN11CHudManager17drawGrenadeButtonEPKv+0x44>
  4209c8:	00000000 	.word	0x00000000
  4209cc:	00a64c20 	.word	0x00a64c20
  4209d0:	00003748 	.word	0x00003748
  4209d4:	000021d8 	.word	0x000021d8
  4209d8:	000020f0 	.word	0x000020f0
  4209dc:	00001e00 	.word	0x00001e00
  4209e0:	00001838 	.word	0x00001838

/* _ZN6Weapon16reloadProjectileEP11WeaponInfos
 * Weapon::reloadProjectile(WeaponInfos*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17796
 * Address: 0x00449a74  Size: 0x2a8
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17796
 * Status: analysis listing
 */

00449a74 <_ZN6Weapon16reloadProjectileEP11WeaponInfos>:
  449a74:	e92d4070 	push	{r4, r5, r6, lr}
  449a78:	e5903100 	ldr	r3, [r0, #256]
  449a7c:	e24dd030 	sub	sp, sp, #48	; 0x30
  449a80:	e1a04000 	mov	r4, r0
  449a84:	e3530000 	cmp	r3, #0	; 0x0
  449a88:	0a000002 	beq	449a98 <_ZN6Weapon16reloadProjectileEP11WeaponInfos+0x24>
  449a8c:	e3a00000 	mov	r0, #0	; 0x0
  449a90:	e28dd030 	add	sp, sp, #48	; 0x30
  449a94:	e8bd8070 	pop	{r4, r5, r6, pc}
  449a98:	e58d1004 	str	r1, [sp, #4]
  449a9c:	eb00011d 	bl	449f18 <_ZNK6Weapon9isGrenadeEv>
  449aa0:	e59d1004 	ldr	r1, [sp, #4]
  449aa4:	e3500000 	cmp	r0, #0	; 0x0
  449aa8:	1a000002 	bne	449ab8 <_ZN6Weapon16reloadProjectileEP11WeaponInfos+0x44>
  449aac:	e594309c 	ldr	r3, [r4, #156]
  449ab0:	e3530000 	cmp	r3, #0	; 0x0
  449ab4:	da00008c 	ble	449cec <_ZN6Weapon16reloadProjectileEP11WeaponInfos+0x278>
  449ab8:	e5943008 	ldr	r3, [r4, #8]
  449abc:	e1a00004 	mov	r0, r4
  449ac0:	e3833002 	orr	r3, r3, #2	; 0x2
  449ac4:	e5843008 	str	r3, [r4, #8]
  449ac8:	eb000159 	bl	44a034 <_ZN6Weapon4showEv>
  449acc:	e1a00004 	mov	r0, r4
  449ad0:	eb000095 	bl	449d2c <_ZNK6Weapon11getAmmoTypeEv>
  449ad4:	ebffffdd 	bl	449a50 <_ZN6Weapon33getProjectileMetatypeFromAmmoTypeEi>
  449ad8:	e59f3230 	ldr	r3, [pc, #560]	; 449d10 <_ZN6Weapon16reloadProjectileEP11WeaponInfos+0x29c>
  449adc:	e1a01000 	mov	r1, r0
  449ae0:	e79f0003 	ldr	r0, [pc, r3]
  449ae4:	eb064e74 	bl	5dd4bc <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi>
  449ae8:	e5943024 	ldr	r3, [r4, #36]
  449aec:	e3530000 	cmp	r3, #0	; 0x0
  449af0:	e5840100 	str	r0, [r4, #256]
  449af4:	0a000071 	beq	449cc0 <_ZN6Weapon16reloadProjectileEP11WeaponInfos+0x24c>
  449af8:	e1a00004 	mov	r0, r4
  449afc:	eb000086 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  449b00:	e3500028 	cmp	r0, #40	; 0x28
  449b04:	1a00003a 	bne	449bf4 <_ZN6Weapon16reloadProjectileEP11WeaponInfos+0x180>
  449b08:	eef77a00 	fconsts	s15, #112
  449b0c:	e5945170 	ldr	r5, [r4, #368]
  449b10:	e28d1018 	add	r1, sp, #24	; 0x18
  449b14:	e1a00005 	mov	r0, r5
  449b18:	e5953000 	ldr	r3, [r5]
  449b1c:	e5933098 	ldr	r3, [r3, #152]
  449b20:	edcd7a08 	fsts	s15, [sp, #32]
  449b24:	edcd7a06 	fsts	s15, [sp, #24]
  449b28:	edcd7a07 	fsts	s15, [sp, #28]
  449b2c:	e12fff33 	blx	r3
  449b30:	e3550000 	cmp	r5, #0	; 0x0
  449b34:	0a000061 	beq	449cc0 <_ZN6Weapon16reloadProjectileEP11WeaponInfos+0x24c>
  449b38:	e5943100 	ldr	r3, [r4, #256]
  449b3c:	e5952000 	ldr	r2, [r5]
  449b40:	e5933024 	ldr	r3, [r3, #36]
  449b44:	e5926070 	ldr	r6, [r2, #112]
  449b48:	e3530000 	cmp	r3, #0	; 0x0
  449b4c:	e58d3024 	str	r3, [sp, #36]
  449b50:	0a000005 	beq	449b6c <_ZN6Weapon16reloadProjectileEP11WeaponInfos+0xf8>
  449b54:	e5932000 	ldr	r2, [r3]
  449b58:	e3a01001 	mov	r1, #1	; 0x1
  449b5c:	e512000c 	ldr	r0, [r2, #-12]
  449b60:	e2800004 	add	r0, r0, #4	; 0x4
  449b64:	e0830000 	add	r0, r3, r0
  449b68:	ebfcf434 	bl	386c40 <__aeabi_uwrite8+0x610>
  449b6c:	e1a00005 	mov	r0, r5
  449b70:	e28d1024 	add	r1, sp, #36	; 0x24
  449b74:	e12fff36 	blx	r6
  449b78:	e59d3024 	ldr	r3, [sp, #36]
  449b7c:	e3530000 	cmp	r3, #0	; 0x0
  449b80:	0a000003 	beq	449b94 <_ZN6Weapon16reloadProjectileEP11WeaponInfos+0x120>
  449b84:	e5932000 	ldr	r2, [r3]
  449b88:	e512000c 	ldr	r0, [r2, #-12]
  449b8c:	e0830000 	add	r0, r3, r0
  449b90:	ebfcfe91 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  449b94:	e5943100 	ldr	r3, [r4, #256]
  449b98:	e3a01001 	mov	r1, #1	; 0x1
  449b9c:	e5933024 	ldr	r3, [r3, #36]
  449ba0:	e1a00003 	mov	r0, r3
  449ba4:	e5933000 	ldr	r3, [r3]
  449ba8:	e1a0e00f 	mov	lr, pc
  449bac:	e593f054 	ldr	pc, [r3, #84]
  449bb0:	e1a00004 	mov	r0, r4
  449bb4:	eb000058 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  449bb8:	e350001c 	cmp	r0, #28	; 0x1c
  449bbc:	1a000037 	bne	449ca0 <_ZN6Weapon16reloadProjectileEP11WeaponInfos+0x22c>
  449bc0:	e5943100 	ldr	r3, [r4, #256]
  449bc4:	eddf7a50 	flds	s15, [pc, #320]
  449bc8:	e28d100c 	add	r1, sp, #12	; 0xc
  449bcc:	e5933024 	ldr	r3, [r3, #36]
  449bd0:	e1a00003 	mov	r0, r3
  449bd4:	e5933000 	ldr	r3, [r3]
  449bd8:	e5933098 	ldr	r3, [r3, #152]
  449bdc:	edcd7a05 	fsts	s15, [sp, #20]
  449be0:	edcd7a03 	fsts	s15, [sp, #12]
  449be4:	edcd7a04 	fsts	s15, [sp, #16]
  449be8:	e12fff33 	blx	r3
  449bec:	e3a00001 	mov	r0, #1	; 0x1
  449bf0:	eaffffa6 	b	449a90 <_ZN6Weapon16reloadProjectileEP11WeaponInfos+0x1c>
  449bf4:	e1a00004 	mov	r0, r4
  449bf8:	eb000047 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  449bfc:	e3500029 	cmp	r0, #41	; 0x29
  449c00:	0affffc0 	beq	449b08 <_ZN6Weapon16reloadProjectileEP11WeaponInfos+0x94>
  449c04:	e1a00004 	mov	r0, r4
  449c08:	eb000043 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  449c0c:	e350002a 	cmp	r0, #42	; 0x2a
  449c10:	0affffbc 	beq	449b08 <_ZN6Weapon16reloadProjectileEP11WeaponInfos+0x94>
  449c14:	e1a00004 	mov	r0, r4
  449c18:	eb00003f 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  449c1c:	e3500021 	cmp	r0, #33	; 0x21
  449c20:	0affffb8 	beq	449b08 <_ZN6Weapon16reloadProjectileEP11WeaponInfos+0x94>
  449c24:	e1a00004 	mov	r0, r4
  449c28:	eb00003b 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  449c2c:	e3500022 	cmp	r0, #34	; 0x22
  449c30:	0affffb4 	beq	449b08 <_ZN6Weapon16reloadProjectileEP11WeaponInfos+0x94>
  449c34:	e1a00004 	mov	r0, r4
  449c38:	eb000037 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  449c3c:	e350001c 	cmp	r0, #28	; 0x1c
  449c40:	1a000020 	bne	449cc8 <_ZN6Weapon16reloadProjectileEP11WeaponInfos+0x254>
  449c44:	e59f20c8 	ldr	r2, [pc, #200]	; 449d14 <_ZN6Weapon16reloadProjectileEP11WeaponInfos+0x2a0>
  449c48:	e28d502c 	add	r5, sp, #44	; 0x2c
  449c4c:	e5941024 	ldr	r1, [r4, #36]
  449c50:	e1a00005 	mov	r0, r5
  449c54:	e08f2002 	add	r2, pc, r2
  449c58:	eb093b58 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  449c5c:	e1a00005 	mov	r0, r5
  449c60:	e59d502c 	ldr	r5, [sp, #44]
  449c64:	ebfeac15 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  449c68:	e1a00004 	mov	r0, r4
  449c6c:	eb00002a 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  449c70:	e350001e 	cmp	r0, #30	; 0x1e
  449c74:	1affffad 	bne	449b30 <_ZN6Weapon16reloadProjectileEP11WeaponInfos+0xbc>
  449c78:	e59f2098 	ldr	r2, [pc, #152]	; 449d18 <_ZN6Weapon16reloadProjectileEP11WeaponInfos+0x2a4>
  449c7c:	e28d5028 	add	r5, sp, #40	; 0x28
  449c80:	e1a00005 	mov	r0, r5
  449c84:	e5941024 	ldr	r1, [r4, #36]
  449c88:	e08f2002 	add	r2, pc, r2
  449c8c:	eb093b4b 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  449c90:	e1a00005 	mov	r0, r5
  449c94:	e59d5028 	ldr	r5, [sp, #40]
  449c98:	ebfeac08 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  449c9c:	eaffffa3 	b	449b30 <_ZN6Weapon16reloadProjectileEP11WeaponInfos+0xbc>
  449ca0:	e1a00004 	mov	r0, r4
  449ca4:	eb00001c 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  449ca8:	e350001d 	cmp	r0, #29	; 0x1d
  449cac:	0affffc3 	beq	449bc0 <_ZN6Weapon16reloadProjectileEP11WeaponInfos+0x14c>
  449cb0:	e1a00004 	mov	r0, r4
  449cb4:	eb000018 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  449cb8:	e350001e 	cmp	r0, #30	; 0x1e
  449cbc:	0affffbf 	beq	449bc0 <_ZN6Weapon16reloadProjectileEP11WeaponInfos+0x14c>
  449cc0:	e3a00001 	mov	r0, #1	; 0x1
  449cc4:	eaffff71 	b	449a90 <_ZN6Weapon16reloadProjectileEP11WeaponInfos+0x1c>
  449cc8:	e1a00004 	mov	r0, r4
  449ccc:	eb000012 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  449cd0:	e350001d 	cmp	r0, #29	; 0x1d
  449cd4:	0affffda 	beq	449c44 <_ZN6Weapon16reloadProjectileEP11WeaponInfos+0x1d0>
  449cd8:	e1a00004 	mov	r0, r4
  449cdc:	eb00000e 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  449ce0:	e350001e 	cmp	r0, #30	; 0x1e
  449ce4:	1afffff5 	bne	449cc0 <_ZN6Weapon16reloadProjectileEP11WeaponInfos+0x24c>
  449ce8:	eaffffd5 	b	449c44 <_ZN6Weapon16reloadProjectileEP11WeaponInfos+0x1d0>
  449cec:	e3510000 	cmp	r1, #0	; 0x0
  449cf0:	0affff70 	beq	449ab8 <_ZN6Weapon16reloadProjectileEP11WeaponInfos+0x44>
  449cf4:	ebfd1c4a 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  449cf8:	e59d1004 	ldr	r1, [sp, #4]
  449cfc:	eb0006ae 	bl	44b7bc <_ZNK13WeaponManager16areAmmoUnlimitedER11WeaponInfos>
  449d00:	e3500000 	cmp	r0, #0	; 0x0
  449d04:	0affff60 	beq	449a8c <_ZN6Weapon16reloadProjectileEP11WeaponInfos+0x18>
  449d08:	eaffff6a 	b	449ab8 <_ZN6Weapon16reloadProjectileEP11WeaponInfos+0x44>
  449d0c:	3c23d70a 	.word	0x3c23d70a
  449d10:	00a3efc4 	.word	0x00a3efc4
  449d14:	008eccec 	.word	0x008eccec
  449d18:	008ecc90 	.word	0x008ecc90

/* _ZN9Character11equipWeaponEP6Weaponbb
 * Character::equipWeapon(Weapon*, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2220
 * Address: 0x00578ba8  Size: 0x468
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 2220
 * Status: analysis listing
 */

00578ba8 <_ZN9Character11equipWeaponEP6Weaponbb>:
  578ba8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  578bac:	e24dd00c 	sub	sp, sp, #12	; 0xc
  578bb0:	e1a05001 	mov	r5, r1
  578bb4:	e1a08002 	mov	r8, r2
  578bb8:	e1a06003 	mov	r6, r3
  578bbc:	e1a04000 	mov	r4, r0
  578bc0:	eb01877d 	bl	5da9bc <_ZN17GameObjectManager9isCritterEP11LevelObject>
  578bc4:	e3500000 	cmp	r0, #0	; 0x0
  578bc8:	1a000005 	bne	578be4 <_ZN9Character11equipWeaponEP6Weaponbb+0x3c>
  578bcc:	e3550000 	cmp	r5, #0	; 0x0
  578bd0:	0a000003 	beq	578be4 <_ZN9Character11equipWeaponEP6Weaponbb+0x3c>
  578bd4:	e1a00005 	mov	r0, r5
  578bd8:	ebfb44d4 	bl	449f30 <_ZNK6Weapon16isVehicleMountedEv>
  578bdc:	e3500000 	cmp	r0, #0	; 0x0
  578be0:	0a000001 	beq	578bec <_ZN9Character11equipWeaponEP6Weaponbb+0x44>
  578be4:	e28dd00c 	add	sp, sp, #12	; 0xc
  578be8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  578bec:	e30038b8 	movw	r3, #2232	; 0x8b8
  578bf0:	e3a00c01 	mov	r0, #256	; 0x100
  578bf4:	e3a01000 	mov	r1, #0	; 0x0
  578bf8:	e184a0d3 	ldrd	sl, [r4, r3]
  578bfc:	e00a2000 	and	r2, sl, r0
  578c00:	e00b3001 	and	r3, fp, r1
  578c04:	e3520c01 	cmp	r2, #256	; 0x100
  578c08:	0a000060 	beq	578d90 <_ZN9Character11equipWeaponEP6Weaponbb+0x1e8>
  578c0c:	e3a09000 	mov	r9, #0	; 0x0
  578c10:	e1a00005 	mov	r0, r5
  578c14:	ebfb4440 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  578c18:	e3500001 	cmp	r0, #1	; 0x1
  578c1c:	03a07000 	moveq	r7, #0	; 0x0
  578c20:	01a0a007 	moveq	sl, r7
  578c24:	0a000009 	beq	578c50 <_ZN9Character11equipWeaponEP6Weaponbb+0xa8>
  578c28:	e5957168 	ldr	r7, [r5, #360]
  578c2c:	e1a00005 	mov	r0, r5
  578c30:	e3570000 	cmp	r7, #0	; 0x0
  578c34:	05957024 	ldreq	r7, [r5, #36]
  578c38:	ebfb4465 	bl	449dd4 <_ZNK6Weapon8isDoubleEv>
  578c3c:	e250a000 	subs	sl, r0, #0	; 0x0
  578c40:	0a000002 	beq	578c50 <_ZN9Character11equipWeaponEP6Weaponbb+0xa8>
  578c44:	e595a16c 	ldr	sl, [r5, #364]
  578c48:	e35a0000 	cmp	sl, #0	; 0x0
  578c4c:	0595a160 	ldreq	sl, [r5, #352]
  578c50:	e3590000 	cmp	r9, #0	; 0x0
  578c54:	0a000066 	beq	578df4 <_ZN9Character11equipWeaponEP6Weaponbb+0x24c>
  578c58:	e1a02007 	mov	r2, r7
  578c5c:	e5941a5c 	ldr	r1, [r4, #2652]
  578c60:	e1a00004 	mov	r0, r4
  578c64:	ebffff6f 	bl	578a28 <_ZN9Character18attachWeaponToHandEPN6glitch5scene10ISceneNodeES3_>
  578c68:	e1a00004 	mov	r0, r4
  578c6c:	e1a0200a 	mov	r2, sl
  578c70:	e5941a60 	ldr	r1, [r4, #2656]
  578c74:	ebffff6b 	bl	578a28 <_ZN9Character18attachWeaponToHandEPN6glitch5scene10ISceneNodeES3_>
  578c78:	e59f3384 	ldr	r3, [pc, #900]	; 579004 <_ZN9Character11equipWeaponEP6Weaponbb+0x45c>
  578c7c:	e79f7003 	ldr	r7, [pc, r3]
  578c80:	e5970000 	ldr	r0, [r7]
  578c84:	e3500000 	cmp	r0, #0	; 0x0
  578c88:	0a000062 	beq	578e18 <_ZN9Character11equipWeaponEP6Weaponbb+0x270>
  578c8c:	e1a01004 	mov	r1, r4
  578c90:	e1a02005 	mov	r2, r5
  578c94:	eb01b3aa 	bl	5e5b44 <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon>
  578c98:	e3560000 	cmp	r6, #0	; 0x0
  578c9c:	e3a03001 	mov	r3, #1	; 0x1
  578ca0:	eddf7ad5 	flds	s15, [pc, #852]
  578ca4:	e5c43a54 	strb	r3, [r4, #2644]
  578ca8:	13a03000 	movne	r3, #0	; 0x0
  578cac:	edc57a2a 	fsts	s15, [r5, #168]
  578cb0:	158439c0 	strne	r3, [r4, #2496]
  578cb4:	e3580000 	cmp	r8, #0	; 0x0
  578cb8:	0affffc9 	beq	578be4 <_ZN9Character11equipWeaponEP6Weaponbb+0x3c>
  578cbc:	e5943000 	ldr	r3, [r4]
  578cc0:	e1a00004 	mov	r0, r4
  578cc4:	e1a0e00f 	mov	lr, pc
  578cc8:	e593f098 	ldr	pc, [r3, #152]
  578ccc:	e3500000 	cmp	r0, #0	; 0x0
  578cd0:	1affffc3 	bne	578be4 <_ZN9Character11equipWeaponEP6Weaponbb+0x3c>
  578cd4:	e5943778 	ldr	r3, [r4, #1912]
  578cd8:	e3530000 	cmp	r3, #0	; 0x0
  578cdc:	1affffc0 	bne	578be4 <_ZN9Character11equipWeaponEP6Weaponbb+0x3c>
  578ce0:	e5d4377c 	ldrb	r3, [r4, #1916]
  578ce4:	e3530000 	cmp	r3, #0	; 0x0
  578ce8:	1affffbd 	bne	578be4 <_ZN9Character11equipWeaponEP6Weaponbb+0x3c>
  578cec:	e5d4377d 	ldrb	r3, [r4, #1917]
  578cf0:	e3530000 	cmp	r3, #0	; 0x0
  578cf4:	1affffba 	bne	578be4 <_ZN9Character11equipWeaponEP6Weaponbb+0x3c>
  578cf8:	e5d4377e 	ldrb	r3, [r4, #1918]
  578cfc:	e3530000 	cmp	r3, #0	; 0x0
  578d00:	1affffb7 	bne	578be4 <_ZN9Character11equipWeaponEP6Weaponbb+0x3c>
  578d04:	e5d438fa 	ldrb	r3, [r4, #2298]
  578d08:	e3530000 	cmp	r3, #0	; 0x0
  578d0c:	0a000002 	beq	578d1c <_ZN9Character11equipWeaponEP6Weaponbb+0x174>
  578d10:	e5d43af0 	ldrb	r3, [r4, #2800]
  578d14:	e3530000 	cmp	r3, #0	; 0x0
  578d18:	1affffb1 	bne	578be4 <_ZN9Character11equipWeaponEP6Weaponbb+0x3c>
  578d1c:	e5d43af2 	ldrb	r3, [r4, #2802]
  578d20:	e3530000 	cmp	r3, #0	; 0x0
  578d24:	1affffae 	bne	578be4 <_ZN9Character11equipWeaponEP6Weaponbb+0x3c>
  578d28:	e5943000 	ldr	r3, [r4]
  578d2c:	e1a00004 	mov	r0, r4
  578d30:	e1a0e00f 	mov	lr, pc
  578d34:	e593f144 	ldr	pc, [r3, #324]
  578d38:	e3500000 	cmp	r0, #0	; 0x0
  578d3c:	0a000042 	beq	578e4c <_ZN9Character11equipWeaponEP6Weaponbb+0x2a4>
  578d40:	e59439c0 	ldr	r3, [r4, #2496]
  578d44:	e3530000 	cmp	r3, #0	; 0x0
  578d48:	0a00008b 	beq	578f7c <_ZN9Character11equipWeaponEP6Weaponbb+0x3d4>
  578d4c:	e1a00004 	mov	r0, r4
  578d50:	eb000463 	bl	579ee4 <_ZNK9Character15getAimAnimationEv>
  578d54:	e1a05000 	mov	r5, r0
  578d58:	ebfcab3f 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  578d5c:	e2841070 	add	r1, r4, #112	; 0x70
  578d60:	e1a02005 	mov	r2, r5
  578d64:	eb01b83a 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  578d68:	e3500000 	cmp	r0, #0	; 0x0
  578d6c:	daffff9c 	ble	578be4 <_ZN9Character11equipWeaponEP6Weaponbb+0x3c>
  578d70:	e1a00004 	mov	r0, r4
  578d74:	e1a02005 	mov	r2, r5
  578d78:	e3a01001 	mov	r1, #1	; 0x1
  578d7c:	e3a035fe 	mov	r3, #1065353216	; 0x3f800000
  578d80:	eddf7a9e 	flds	s15, [pc, #632]
  578d84:	edcd7a00 	fsts	s15, [sp]
  578d88:	ebfff927 	bl	57722c <_ZN9Character15setAnimationSetEiiff>
  578d8c:	eaffff94 	b	578be4 <_ZN9Character11equipWeaponEP6Weaponbb+0x3c>
  578d90:	e3530000 	cmp	r3, #0	; 0x0
  578d94:	1affff9c 	bne	578c0c <_ZN9Character11equipWeaponEP6Weaponbb+0x64>
  578d98:	e5943708 	ldr	r3, [r4, #1800]
  578d9c:	e3530000 	cmp	r3, #0	; 0x0
  578da0:	1affff99 	bne	578c0c <_ZN9Character11equipWeaponEP6Weaponbb+0x64>
  578da4:	e5943884 	ldr	r3, [r4, #2180]
  578da8:	e5930050 	ldr	r0, [r3, #80]
  578dac:	e59f3254 	ldr	r3, [pc, #596]	; 579008 <_ZN9Character11equipWeaponEP6Weaponbb+0x460>
  578db0:	e79f3003 	ldr	r3, [pc, r3]
  578db4:	e5932010 	ldr	r2, [r3, #16]
  578db8:	e1a03300 	lsl	r3, r0, #6
  578dbc:	e0433180 	sub	r3, r3, r0, lsl #3
  578dc0:	e0823003 	add	r3, r2, r3
  578dc4:	e5933010 	ldr	r3, [r3, #16]
  578dc8:	e3530005 	cmp	r3, #5	; 0x5
  578dcc:	0affff8e 	beq	578c0c <_ZN9Character11equipWeaponEP6Weaponbb+0x64>
  578dd0:	e3500005 	cmp	r0, #5	; 0x5
  578dd4:	0affff8c 	beq	578c0c <_ZN9Character11equipWeaponEP6Weaponbb+0x64>
  578dd8:	e3530006 	cmp	r3, #6	; 0x6
  578ddc:	0affff8a 	beq	578c0c <_ZN9Character11equipWeaponEP6Weaponbb+0x64>
  578de0:	eb018707 	bl	5daa04 <_ZN17GameObjectManager9isJetpackEi>
  578de4:	e3500000 	cmp	r0, #0	; 0x0
  578de8:	03a09001 	moveq	r9, #1	; 0x1
  578dec:	0affff87 	beq	578c10 <_ZN9Character11equipWeaponEP6Weaponbb+0x68>
  578df0:	eaffff85 	b	578c0c <_ZN9Character11equipWeaponEP6Weaponbb+0x64>
  578df4:	e1a0200a 	mov	r2, sl
  578df8:	e5941a5c 	ldr	r1, [r4, #2652]
  578dfc:	e1a00004 	mov	r0, r4
  578e00:	ebffff08 	bl	578a28 <_ZN9Character18attachWeaponToHandEPN6glitch5scene10ISceneNodeES3_>
  578e04:	e1a00004 	mov	r0, r4
  578e08:	e1a02007 	mov	r2, r7
  578e0c:	e5941a60 	ldr	r1, [r4, #2656]
  578e10:	ebffff04 	bl	578a28 <_ZN9Character18attachWeaponToHandEPN6glitch5scene10ISceneNodeES3_>
  578e14:	eaffff97 	b	578c78 <_ZN9Character11equipWeaponEP6Weaponbb+0xd0>
  578e18:	e59f11ec 	ldr	r1, [pc, #492]	; 57900c <_ZN9Character11equipWeaponEP6Weaponbb+0x464>
  578e1c:	e3a020c0 	mov	r2, #192	; 0xc0
  578e20:	e3a03001 	mov	r3, #1	; 0x1
  578e24:	e3a0004c 	mov	r0, #76	; 0x4c
  578e28:	e08f1001 	add	r1, pc, r1
  578e2c:	ebf84d1e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  578e30:	e1a0a000 	mov	sl, r0
  578e34:	eb01b29f 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  578e38:	e1a0000a 	mov	r0, sl
  578e3c:	e587a000 	str	sl, [r7]
  578e40:	eb01b2ed 	bl	5e59fc <_ZN16AnimationManager4initEv>
  578e44:	e5970000 	ldr	r0, [r7]
  578e48:	eaffff8f 	b	578c8c <_ZN9Character11equipWeaponEP6Weaponbb+0xe4>
  578e4c:	e5d43554 	ldrb	r3, [r4, #1364]
  578e50:	e3530000 	cmp	r3, #0	; 0x0
  578e54:	1affff62 	bne	578be4 <_ZN9Character11equipWeaponEP6Weaponbb+0x3c>
  578e58:	e5943884 	ldr	r3, [r4, #2180]
  578e5c:	e3530000 	cmp	r3, #0	; 0x0
  578e60:	0a000059 	beq	578fcc <_ZN9Character11equipWeaponEP6Weaponbb+0x424>
  578e64:	e30058b8 	movw	r5, #2232	; 0x8b8
  578e68:	e3a06c01 	mov	r6, #256	; 0x100
  578e6c:	e3a07000 	mov	r7, #0	; 0x0
  578e70:	e18420d5 	ldrd	r2, [r4, r5]
  578e74:	e0020006 	and	r0, r2, r6
  578e78:	e0031007 	and	r1, r3, r7
  578e7c:	e3500c01 	cmp	r0, #256	; 0x100
  578e80:	0a000043 	beq	578f94 <_ZN9Character11equipWeaponEP6Weaponbb+0x3ec>
  578e84:	e3a06102 	mov	r6, #-2147483648	; 0x80000000
  578e88:	e3a07000 	mov	r7, #0	; 0x0
  578e8c:	e0020006 	and	r0, r2, r6
  578e90:	e0031007 	and	r1, r3, r7
  578e94:	e3500102 	cmp	r0, #-2147483648	; 0x80000000
  578e98:	0a000045 	beq	578fb4 <_ZN9Character11equipWeaponEP6Weaponbb+0x40c>
  578e9c:	e3a06000 	mov	r6, #0	; 0x0
  578ea0:	e3a07001 	mov	r7, #1	; 0x1
  578ea4:	e0020006 	and	r0, r2, r6
  578ea8:	e0031007 	and	r1, r3, r7
  578eac:	e3500000 	cmp	r0, #0	; 0x0
  578eb0:	1a000001 	bne	578ebc <_ZN9Character11equipWeaponEP6Weaponbb+0x314>
  578eb4:	e3510001 	cmp	r1, #1	; 0x1
  578eb8:	0affff49 	beq	578be4 <_ZN9Character11equipWeaponEP6Weaponbb+0x3c>
  578ebc:	e3a06000 	mov	r6, #0	; 0x0
  578ec0:	e3a07002 	mov	r7, #2	; 0x2
  578ec4:	e0020006 	and	r0, r2, r6
  578ec8:	e0031007 	and	r1, r3, r7
  578ecc:	e3500000 	cmp	r0, #0	; 0x0
  578ed0:	1a000001 	bne	578edc <_ZN9Character11equipWeaponEP6Weaponbb+0x334>
  578ed4:	e3510002 	cmp	r1, #2	; 0x2
  578ed8:	0affff41 	beq	578be4 <_ZN9Character11equipWeaponEP6Weaponbb+0x3c>
  578edc:	e1a00004 	mov	r0, r4
  578ee0:	e3a06702 	mov	r6, #524288	; 0x80000
  578ee4:	eb000864 	bl	57b07c <_ZN9Character18updateSubAnimationEv>
  578ee8:	e30038b8 	movw	r3, #2232	; 0x8b8
  578eec:	e3a07000 	mov	r7, #0	; 0x0
  578ef0:	e18320d4 	ldrd	r2, [r3, r4]
  578ef4:	e0020006 	and	r0, r2, r6
  578ef8:	e0031007 	and	r1, r3, r7
  578efc:	e3500702 	cmp	r0, #524288	; 0x80000
  578f00:	0a00003a 	beq	578ff0 <_ZN9Character11equipWeaponEP6Weaponbb+0x448>
  578f04:	e3a06602 	mov	r6, #2097152	; 0x200000
  578f08:	e3a07000 	mov	r7, #0	; 0x0
  578f0c:	e0020006 	and	r0, r2, r6
  578f10:	e0031007 	and	r1, r3, r7
  578f14:	e3500602 	cmp	r0, #2097152	; 0x200000
  578f18:	0a000028 	beq	578fc0 <_ZN9Character11equipWeaponEP6Weaponbb+0x418>
  578f1c:	e3a06601 	mov	r6, #1048576	; 0x100000
  578f20:	e3a07000 	mov	r7, #0	; 0x0
  578f24:	e0020006 	and	r0, r2, r6
  578f28:	e0031007 	and	r1, r3, r7
  578f2c:	e3500601 	cmp	r0, #1048576	; 0x100000
  578f30:	0a000028 	beq	578fd8 <_ZN9Character11equipWeaponEP6Weaponbb+0x430>
  578f34:	e3a06501 	mov	r6, #4194304	; 0x400000
  578f38:	e3a07000 	mov	r7, #0	; 0x0
  578f3c:	e0020006 	and	r0, r2, r6
  578f40:	e0031007 	and	r1, r3, r7
  578f44:	e3500501 	cmp	r0, #4194304	; 0x400000
  578f48:	0a000025 	beq	578fe4 <_ZN9Character11equipWeaponEP6Weaponbb+0x43c>
  578f4c:	e1a00004 	mov	r0, r4
  578f50:	e3a01000 	mov	r1, #0	; 0x0
  578f54:	e5d429b2 	ldrb	r2, [r4, #2482]
  578f58:	eb00070e 	bl	57ab98 <_ZN9Character16setMoveAnimationEfb>
  578f5c:	e59439c0 	ldr	r3, [r4, #2496]
  578f60:	e3530000 	cmp	r3, #0	; 0x0
  578f64:	0affff1e 	beq	578be4 <_ZN9Character11equipWeaponEP6Weaponbb+0x3c>
  578f68:	e1a00004 	mov	r0, r4
  578f6c:	e3a01001 	mov	r1, #1	; 0x1
  578f70:	e28dd00c 	add	sp, sp, #12	; 0xc
  578f74:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  578f78:	ea00009b 	b	5791ec <_ZN9Character11lowerWeaponEb>
  578f7c:	e3a01000 	mov	r1, #0	; 0x0
  578f80:	e1a00004 	mov	r0, r4
  578f84:	e1a02001 	mov	r2, r1
  578f88:	e28dd00c 	add	sp, sp, #12	; 0xc
  578f8c:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  578f90:	ea0008ce 	b	57b2d0 <_ZN9Character11moveCoveredEff>
  578f94:	e3510000 	cmp	r1, #0	; 0x0
  578f98:	1affffb9 	bne	578e84 <_ZN9Character11equipWeaponEP6Weaponbb+0x2dc>
  578f9c:	e1a00004 	mov	r0, r4
  578fa0:	eb0064c9 	bl	5922cc <_ZNK9Character10isInTurretEv>
  578fa4:	e3500000 	cmp	r0, #0	; 0x0
  578fa8:	0affff0d 	beq	578be4 <_ZN9Character11equipWeaponEP6Weaponbb+0x3c>
  578fac:	e18420d5 	ldrd	r2, [r4, r5]
  578fb0:	eaffffb3 	b	578e84 <_ZN9Character11equipWeaponEP6Weaponbb+0x2dc>
  578fb4:	e3510000 	cmp	r1, #0	; 0x0
  578fb8:	0affff09 	beq	578be4 <_ZN9Character11equipWeaponEP6Weaponbb+0x3c>
  578fbc:	eaffffb6 	b	578e9c <_ZN9Character11equipWeaponEP6Weaponbb+0x2f4>
  578fc0:	e3510000 	cmp	r1, #0	; 0x0
  578fc4:	0affffe4 	beq	578f5c <_ZN9Character11equipWeaponEP6Weaponbb+0x3b4>
  578fc8:	eaffffd3 	b	578f1c <_ZN9Character11equipWeaponEP6Weaponbb+0x374>
  578fcc:	e30038b8 	movw	r3, #2232	; 0x8b8
  578fd0:	e18320d4 	ldrd	r2, [r3, r4]
  578fd4:	eaffffaa 	b	578e84 <_ZN9Character11equipWeaponEP6Weaponbb+0x2dc>
  578fd8:	e3510000 	cmp	r1, #0	; 0x0
  578fdc:	0affffde 	beq	578f5c <_ZN9Character11equipWeaponEP6Weaponbb+0x3b4>
  578fe0:	eaffffd3 	b	578f34 <_ZN9Character11equipWeaponEP6Weaponbb+0x38c>
  578fe4:	e3510000 	cmp	r1, #0	; 0x0
  578fe8:	0affffdb 	beq	578f5c <_ZN9Character11equipWeaponEP6Weaponbb+0x3b4>
  578fec:	eaffffd6 	b	578f4c <_ZN9Character11equipWeaponEP6Weaponbb+0x3a4>
  578ff0:	e3510000 	cmp	r1, #0	; 0x0
  578ff4:	0affffd8 	beq	578f5c <_ZN9Character11equipWeaponEP6Weaponbb+0x3b4>
  578ff8:	eaffffc1 	b	578f04 <_ZN9Character11equipWeaponEP6Weaponbb+0x35c>
  578ffc:	00000000 	.word	0x00000000
  579000:	42fa0000 	.word	0x42fa0000
  579004:	00910e60 	.word	0x00910e60
  579008:	0090fcf4 	.word	0x0090fcf4
  57900c:	007bdbd0 	.word	0x007bdbd0

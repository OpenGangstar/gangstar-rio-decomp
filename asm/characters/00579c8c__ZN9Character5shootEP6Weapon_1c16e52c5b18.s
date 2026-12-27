/* _ZN9Character5shootEP6Weapon
 * Character::shoot(Weapon*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12408
 * Address: 0x00579c8c  Size: 0x258
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 12408
 * Status: analysis listing
 */

00579c8c <_ZN9Character5shootEP6Weapon>:
  579c8c:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  579c90:	e5903884 	ldr	r3, [r0, #2180]
  579c94:	e24dd024 	sub	sp, sp, #36	; 0x24
  579c98:	e1a04000 	mov	r4, r0
  579c9c:	e3530000 	cmp	r3, #0	; 0x0
  579ca0:	e1a05001 	mov	r5, r1
  579ca4:	0a000007 	beq	579cc8 <_ZN9Character5shootEP6Weapon+0x3c>
  579ca8:	e30028b8 	movw	r2, #2232	; 0x8b8
  579cac:	e3a06c01 	mov	r6, #256	; 0x100
  579cb0:	e3a07000 	mov	r7, #0	; 0x0
  579cb4:	e18080d2 	ldrd	r8, [r0, r2]
  579cb8:	e0080006 	and	r0, r8, r6
  579cbc:	e0091007 	and	r1, r9, r7
  579cc0:	e3500c01 	cmp	r0, #256	; 0x100
  579cc4:	0a00004a 	beq	579df4 <_ZN9Character5shootEP6Weapon+0x168>
  579cc8:	e3550000 	cmp	r5, #0	; 0x0
  579ccc:	0a000046 	beq	579dec <_ZN9Character5shootEP6Weapon+0x160>
  579cd0:	e3a06000 	mov	r6, #0	; 0x0
  579cd4:	e1a00005 	mov	r0, r5
  579cd8:	ebfb400f 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  579cdc:	e3500001 	cmp	r0, #1	; 0x1
  579ce0:	0a000041 	beq	579dec <_ZN9Character5shootEP6Weapon+0x160>
  579ce4:	e1a00004 	mov	r0, r4
  579ce8:	ebffc405 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  579cec:	e3500000 	cmp	r0, #0	; 0x0
  579cf0:	1a00001c 	bne	579d68 <_ZN9Character5shootEP6Weapon+0xdc>
  579cf4:	e5943960 	ldr	r3, [r4, #2400]
  579cf8:	e3530000 	cmp	r3, #0	; 0x0
  579cfc:	0a000019 	beq	579d68 <_ZN9Character5shootEP6Weapon+0xdc>
  579d00:	e28d0014 	add	r0, sp, #20	; 0x14
  579d04:	e1a01004 	mov	r1, r4
  579d08:	e5943000 	ldr	r3, [r4]
  579d0c:	e1a0e00f 	mov	lr, pc
  579d10:	e593f06c 	ldr	pc, [r3, #108]
  579d14:	e5943960 	ldr	r3, [r4, #2400]
  579d18:	e28d0008 	add	r0, sp, #8	; 0x8
  579d1c:	e1a01003 	mov	r1, r3
  579d20:	e5933000 	ldr	r3, [r3]
  579d24:	e1a0e00f 	mov	lr, pc
  579d28:	e593f06c 	ldr	pc, [r3, #108]
  579d2c:	ed9d7a06 	flds	s14, [sp, #24]
  579d30:	eddd7a03 	flds	s15, [sp, #12]
  579d34:	ee777a67 	fsubs	s15, s14, s15
  579d38:	eddd6a05 	flds	s13, [sp, #20]
  579d3c:	ed9d7a02 	flds	s14, [sp, #8]
  579d40:	ee677aa7 	fmuls	s15, s15, s15
  579d44:	ee367ac7 	fsubs	s14, s13, s14
  579d48:	eddd6a07 	flds	s13, [sp, #28]
  579d4c:	ee477a07 	fmacs	s15, s14, s14
  579d50:	ed9d7a04 	flds	s14, [sp, #16]
  579d54:	ee367ac7 	fsubs	s14, s13, s14
  579d58:	ee477a07 	fmacs	s15, s14, s14
  579d5c:	eef17ae7 	fsqrts	s15, s15
  579d60:	ee173a90 	fmrs	r3, s15
  579d64:	e58438e8 	str	r3, [r4, #2280]
  579d68:	e1a00004 	mov	r0, r4
  579d6c:	ebffc3e4 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  579d70:	e3500000 	cmp	r0, #0	; 0x0
  579d74:	0a000026 	beq	579e14 <_ZN9Character5shootEP6Weapon+0x188>
  579d78:	e1a00005 	mov	r0, r5
  579d7c:	e1a01004 	mov	r1, r4
  579d80:	ebfb3cc7 	bl	4490a4 <_ZN6Weapon5shootEP9Character>
  579d84:	e3500000 	cmp	r0, #0	; 0x0
  579d88:	1a000028 	bne	579e30 <_ZN9Character5shootEP6Weapon+0x1a4>
  579d8c:	e59f2148 	ldr	r2, [pc, #328]	; 579edc <_ZN9Character5shootEP6Weapon+0x250>
  579d90:	e3073abc 	movw	r3, #31420	; 0x7abc
  579d94:	e3403001 	movt	r3, #1	; 0x1
  579d98:	e79f2002 	ldr	r2, [pc, r2]
  579d9c:	e5922000 	ldr	r2, [r2]
  579da0:	e7923003 	ldr	r3, [r2, r3]
  579da4:	e593301c 	ldr	r3, [r3, #28]
  579da8:	e1a00003 	mov	r0, r3
  579dac:	e5933000 	ldr	r3, [r3]
  579db0:	e1a0e00f 	mov	lr, pc
  579db4:	e593f010 	ldr	pc, [r3, #16]
  579db8:	e5943000 	ldr	r3, [r4]
  579dbc:	e3a0100d 	mov	r1, #13	; 0xd
  579dc0:	e58409c4 	str	r0, [r4, #2500]
  579dc4:	e1a00004 	mov	r0, r4
  579dc8:	e1a0e00f 	mov	lr, pc
  579dcc:	e593f024 	ldr	pc, [r3, #36]
  579dd0:	e3500000 	cmp	r0, #0	; 0x0
  579dd4:	e1a00004 	mov	r0, r4
  579dd8:	059439c4 	ldreq	r3, [r4, #2500]
  579ddc:	058439cc 	streq	r3, [r4, #2508]
  579de0:	eb001c40 	bl	580ee8 <_ZN9Character8onCombatEv>
  579de4:	e3a03000 	mov	r3, #0	; 0x0
  579de8:	e5c43a07 	strb	r3, [r4, #2567]
  579dec:	e28dd024 	add	sp, sp, #36	; 0x24
  579df0:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  579df4:	e3510000 	cmp	r1, #0	; 0x0
  579df8:	1affffb2 	bne	579cc8 <_ZN9Character5shootEP6Weapon+0x3c>
  579dfc:	e5933364 	ldr	r3, [r3, #868]
  579e00:	e3530000 	cmp	r3, #0	; 0x0
  579e04:	11a05003 	movne	r5, r3
  579e08:	13a06001 	movne	r6, #1	; 0x1
  579e0c:	1affffb0 	bne	579cd4 <_ZN9Character5shootEP6Weapon+0x48>
  579e10:	eaffffac 	b	579cc8 <_ZN9Character5shootEP6Weapon+0x3c>
  579e14:	e1a00005 	mov	r0, r5
  579e18:	ebfb34f7 	bl	4471fc <_ZN6Weapon17startGrenadeTimerEv>
  579e1c:	e1a00005 	mov	r0, r5
  579e20:	e1a01004 	mov	r1, r4
  579e24:	ebfb3c9e 	bl	4490a4 <_ZN6Weapon5shootEP9Character>
  579e28:	e3500000 	cmp	r0, #0	; 0x0
  579e2c:	0affffd6 	beq	579d8c <_ZN9Character5shootEP6Weapon+0x100>
  579e30:	e1a00005 	mov	r0, r5
  579e34:	ebfb4037 	bl	449f18 <_ZNK6Weapon9isGrenadeEv>
  579e38:	e3500000 	cmp	r0, #0	; 0x0
  579e3c:	1affffd2 	bne	579d8c <_ZN9Character5shootEP6Weapon+0x100>
  579e40:	e3560000 	cmp	r6, #0	; 0x0
  579e44:	1affffd0 	bne	579d8c <_ZN9Character5shootEP6Weapon+0x100>
  579e48:	e1a00004 	mov	r0, r4
  579e4c:	eb000099 	bl	57a0b8 <_ZNK9Character17getShootAnimationEv>
  579e50:	e2505000 	subs	r5, r0, #0	; 0x0
  579e54:	ba00000c 	blt	579e8c <_ZN9Character5shootEP6Weapon+0x200>
  579e58:	ebfca6ff 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  579e5c:	e2841070 	add	r1, r4, #112	; 0x70
  579e60:	e1a02005 	mov	r2, r5
  579e64:	eb01b3fa 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  579e68:	e3500000 	cmp	r0, #0	; 0x0
  579e6c:	da000006 	ble	579e8c <_ZN9Character5shootEP6Weapon+0x200>
  579e70:	e1a02005 	mov	r2, r5
  579e74:	e1a00004 	mov	r0, r4
  579e78:	e3a01096 	mov	r1, #150	; 0x96
  579e7c:	e3a035fe 	mov	r3, #1065353216	; 0x3f800000
  579e80:	eddf7a14 	flds	s15, [pc, #80]
  579e84:	edcd7a00 	fsts	s15, [sp]
  579e88:	ebfff4e7 	bl	57722c <_ZN9Character15setAnimationSetEiiff>
  579e8c:	e1a00004 	mov	r0, r4
  579e90:	eb000013 	bl	579ee4 <_ZNK9Character15getAimAnimationEv>
  579e94:	e2505000 	subs	r5, r0, #0	; 0x0
  579e98:	baffffbb 	blt	579d8c <_ZN9Character5shootEP6Weapon+0x100>
  579e9c:	ebfca6ee 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  579ea0:	e2841070 	add	r1, r4, #112	; 0x70
  579ea4:	e1a02005 	mov	r2, r5
  579ea8:	eb01b3e9 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  579eac:	e3500000 	cmp	r0, #0	; 0x0
  579eb0:	daffffb5 	ble	579d8c <_ZN9Character5shootEP6Weapon+0x100>
  579eb4:	e59fc024 	ldr	ip, [pc, #36]	; 579ee0 <_ZN9Character5shootEP6Weapon+0x254>
  579eb8:	e1a01005 	mov	r1, r5
  579ebc:	e1a00004 	mov	r0, r4
  579ec0:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  579ec4:	e3a03000 	mov	r3, #0	; 0x0
  579ec8:	e79fc00c 	ldr	ip, [pc, ip]
  579ecc:	e58dc000 	str	ip, [sp]
  579ed0:	ebfff5ed 	bl	57768c <_ZN9Character16setNextAnimationEifiPFbPS_N16AnimationManager4ClipEE>
  579ed4:	eaffffac 	b	579d8c <_ZN9Character5shootEP6Weapon+0x100>
  579ed8:	00000000 	.word	0x00000000
  579edc:	0090feec 	.word	0x0090feec
  579ee0:	0090d91c 	.word	0x0090d91c

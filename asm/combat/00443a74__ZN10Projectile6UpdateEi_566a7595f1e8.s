/* _ZN10Projectile6UpdateEi
 * Projectile::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17023
 * Address: 0x00443a74  Size: 0x888
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Projectile; source candidate from embedded path
 * Source file candidate: Projectile.cpp
 * Section: .text
 * Alias symbol indices: 17023
 * Status: analysis listing
 */

00443a74 <_ZN10Projectile6UpdateEi>:
  443a74:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  443a78:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  443a7c:	e5d060a0 	ldrb	r6, [r0, #160]
  443a80:	e59f541c 	ldr	r5, [pc, #1052]	; 443ea4 <_ZN10Projectile6UpdateEi+0x430>
  443a84:	e24dde1a 	sub	sp, sp, #416	; 0x1a0
  443a88:	e3560000 	cmp	r6, #0	; 0x0
  443a8c:	e1a04000 	mov	r4, r0
  443a90:	e08f5005 	add	r5, pc, r5
  443a94:	e1a07001 	mov	r7, r1
  443a98:	0a000002 	beq	443aa8 <_ZN10Projectile6UpdateEi+0x34>
  443a9c:	e28dde1a 	add	sp, sp, #416	; 0x1a0
  443aa0:	ecbd8b06 	vldmia	sp!, {d8-d10}
  443aa4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  443aa8:	e28d8f61 	add	r8, sp, #388	; 0x184
  443aac:	e1a01000 	mov	r1, r0
  443ab0:	e5943000 	ldr	r3, [r4]
  443ab4:	e1a00008 	mov	r0, r8
  443ab8:	e594a02c 	ldr	sl, [r4, #44]
  443abc:	e1a0e00f 	mov	lr, pc
  443ac0:	e593f06c 	ldr	pc, [r3, #108]
  443ac4:	edd47a22 	flds	s15, [r4, #136]
  443ac8:	eef87ae7 	fsitos	s15, s15
  443acc:	e1a03006 	mov	r3, r6
  443ad0:	e1a01008 	mov	r1, r8
  443ad4:	e1a0000a 	mov	r0, sl
  443ad8:	ed9f7aef 	flds	s14, [pc, #956]
  443adc:	ed8d7a00 	fsts	s14, [sp]
  443ae0:	ee172a90 	fmrs	r2, s15
  443ae4:	ebfe4d4d 	bl	3d7020 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif>
  443ae8:	e5943070 	ldr	r3, [r4, #112]
  443aec:	e3530000 	cmp	r3, #0	; 0x0
  443af0:	ee090a10 	fmsr	s18, r0
  443af4:	0a000043 	beq	443c08 <_ZN10Projectile6UpdateEi+0x194>
  443af8:	e1a00004 	mov	r0, r4
  443afc:	eddf7ae7 	flds	s15, [pc, #924]
  443b00:	edd36a04 	flds	s13, [r3, #16]
  443b04:	ed937a03 	flds	s14, [r3, #12]
  443b08:	ee268aa7 	fmuls	s16, s13, s15
  443b0c:	ee678a27 	fmuls	s17, s14, s15
  443b10:	eb00056b 	bl	4450c4 <_ZNK10Projectile9isMissileEv>
  443b14:	e2508000 	subs	r8, r0, #0	; 0x0
  443b18:	1a000089 	bne	443d44 <_ZN10Projectile6UpdateEi+0x2d0>
  443b1c:	ee077a10 	fmsr	s14, r7
  443b20:	eef86ac7 	fsitos	s13, s14
  443b24:	edd47a38 	flds	s15, [r4, #224]
  443b28:	ed947a37 	flds	s14, [r4, #220]
  443b2c:	ee467a87 	fmacs	s15, s13, s14
  443b30:	eef79a00 	fconsts	s19, #112
  443b34:	ee799a29 	fadds	s19, s18, s19
  443b38:	eef49ae7 	fcmpes	s19, s15
  443b3c:	eef1fa10 	fmstat
  443b40:	aa0000e1 	bge	443ecc <_ZN10Projectile6UpdateEi+0x458>
  443b44:	edd45a22 	flds	s11, [r4, #136]
  443b48:	eef85ae5 	fsitos	s11, s11
  443b4c:	e594302c 	ldr	r3, [r4, #44]
  443b50:	e5933094 	ldr	r3, [r3, #148]
  443b54:	ed936a95 	flds	s12, [r3, #596]
  443b58:	ee755aa7 	fadds	s11, s11, s15
  443b5c:	eef45ac6 	fcmpes	s11, s12
  443b60:	eef1fa10 	fmstat
  443b64:	aa000158 	bge	4440cc <_ZN10Projectile6UpdateEi+0x658>
  443b68:	ed946a39 	flds	s12, [r4, #228]
  443b6c:	eec66a86 	fdivs	s13, s13, s12
  443b70:	e5943000 	ldr	r3, [r4]
  443b74:	edc47a38 	fsts	s15, [r4, #224]
  443b78:	e1a00004 	mov	r0, r4
  443b7c:	e28d1f52 	add	r1, sp, #328	; 0x148
  443b80:	ee377a66 	fsubs	s14, s14, s13
  443b84:	ed847a37 	fsts	s14, [r4, #220]
  443b88:	e593307c 	ldr	r3, [r3, #124]
  443b8c:	edcd8a52 	fsts	s17, [sp, #328]
  443b90:	ed8d8a53 	fsts	s16, [sp, #332]
  443b94:	edcd7a54 	fsts	s15, [sp, #336]
  443b98:	e12fff33 	blx	r3
  443b9c:	e5943000 	ldr	r3, [r4]
  443ba0:	e28d00c4 	add	r0, sp, #196	; 0xc4
  443ba4:	e1a01004 	mov	r1, r4
  443ba8:	e5946070 	ldr	r6, [r4, #112]
  443bac:	e1a0e00f 	mov	lr, pc
  443bb0:	e593f06c 	ldr	pc, [r3, #108]
  443bb4:	e5943024 	ldr	r3, [r4, #36]
  443bb8:	eddf7ab8 	flds	s15, [pc, #736]
  443bbc:	ed9d7a33 	flds	s14, [sp, #204]
  443bc0:	e3530000 	cmp	r3, #0	; 0x0
  443bc4:	ee878a27 	fdivs	s16, s14, s15
  443bc8:	0a000181 	beq	4441d4 <_ZN10Projectile6UpdateEi+0x760>
  443bcc:	e1a00003 	mov	r0, r3
  443bd0:	e5933000 	ldr	r3, [r3]
  443bd4:	e1a0e00f 	mov	lr, pc
  443bd8:	e593f050 	ldr	pc, [r3, #80]
  443bdc:	ee181a10 	fmrs	r1, s16
  443be0:	e28d20b8 	add	r2, sp, #184	; 0xb8
  443be4:	e1a03000 	mov	r3, r0
  443be8:	e1a00006 	mov	r0, r6
  443bec:	edd36a08 	flds	s13, [r3, #32]
  443bf0:	ed937a09 	flds	s14, [r3, #36]
  443bf4:	edd37a0a 	flds	s15, [r3, #40]
  443bf8:	edcd6a2e 	fsts	s13, [sp, #184]
  443bfc:	ed8d7a2f 	fsts	s14, [sp, #188]
  443c00:	edcd7a30 	fsts	s15, [sp, #192]
  443c04:	eb1498b7 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  443c08:	e5d430a0 	ldrb	r3, [r4, #160]
  443c0c:	e3530000 	cmp	r3, #0	; 0x0
  443c10:	1affffa1 	bne	443a9c <_ZN10Projectile6UpdateEi+0x28>
  443c14:	e1a00004 	mov	r0, r4
  443c18:	eb00052f 	bl	4450dc <_ZNK10Projectile11isProximityEv>
  443c1c:	e3500000 	cmp	r0, #0	; 0x0
  443c20:	0a00001c 	beq	443c98 <_ZN10Projectile6UpdateEi+0x224>
  443c24:	e594306c 	ldr	r3, [r4, #108]
  443c28:	e3530000 	cmp	r3, #0	; 0x0
  443c2c:	0a000019 	beq	443c98 <_ZN10Projectile6UpdateEi+0x224>
  443c30:	e28d80ac 	add	r8, sp, #172	; 0xac
  443c34:	e1a01004 	mov	r1, r4
  443c38:	e1a00008 	mov	r0, r8
  443c3c:	e5943000 	ldr	r3, [r4]
  443c40:	e1a0e00f 	mov	lr, pc
  443c44:	e593f06c 	ldr	pc, [r3, #108]
  443c48:	e594306c 	ldr	r3, [r4, #108]
  443c4c:	e28d60a0 	add	r6, sp, #160	; 0xa0
  443c50:	e1a01003 	mov	r1, r3
  443c54:	e1a00006 	mov	r0, r6
  443c58:	e5933000 	ldr	r3, [r3]
  443c5c:	e1a0e00f 	mov	lr, pc
  443c60:	e593f06c 	ldr	pc, [r3, #108]
  443c64:	e1a00008 	mov	r0, r8
  443c68:	e1a01006 	mov	r1, r6
  443c6c:	ebfec457 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  443c70:	e59f3230 	ldr	r3, [pc, #560]	; 443ea8 <_ZN10Projectile6UpdateEi+0x434>
  443c74:	e7953003 	ldr	r3, [r5, r3]
  443c78:	e5933000 	ldr	r3, [r3]
  443c7c:	e0030393 	mul	r3, r3, r3
  443c80:	ee073a90 	fmsr	s15, r3
  443c84:	eef87ae7 	fsitos	s15, s15
  443c88:	ee070a10 	fmsr	s14, r0
  443c8c:	eeb47a67 	fcmps	s14, s15
  443c90:	eef1fa10 	fmstat
  443c94:	9a0000eb 	bls	444048 <_ZN10Projectile6UpdateEi+0x5d4>
  443c98:	e1a00004 	mov	r0, r4
  443c9c:	eb000508 	bl	4450c4 <_ZNK10Projectile9isMissileEv>
  443ca0:	e3500000 	cmp	r0, #0	; 0x0
  443ca4:	1a0000cc 	bne	443fdc <_ZN10Projectile6UpdateEi+0x568>
  443ca8:	e5943098 	ldr	r3, [r4, #152]
  443cac:	e3530000 	cmp	r3, #0	; 0x0
  443cb0:	1a0000e9 	bne	44405c <_ZN10Projectile6UpdateEi+0x5e8>
  443cb4:	e594002c 	ldr	r0, [r4, #44]
  443cb8:	ed9f8a78 	flds	s16, [pc, #480]
  443cbc:	ebfe4e7a 	bl	3d76ac <_ZN16PhysicAttributes17ResetPlaneGroundsEv>
  443cc0:	e28d007c 	add	r0, sp, #124	; 0x7c
  443cc4:	e1a01004 	mov	r1, r4
  443cc8:	e5943000 	ldr	r3, [r4]
  443ccc:	e1a0e00f 	mov	lr, pc
  443cd0:	e593f06c 	ldr	pc, [r3, #108]
  443cd4:	e28d0070 	add	r0, sp, #112	; 0x70
  443cd8:	e1a01004 	mov	r1, r4
  443cdc:	e5943000 	ldr	r3, [r4]
  443ce0:	eddd8a1f 	flds	s17, [sp, #124]
  443ce4:	ed9d9a20 	flds	s18, [sp, #128]
  443ce8:	eddd9a21 	flds	s19, [sp, #132]
  443cec:	e1a0e00f 	mov	lr, pc
  443cf0:	e593f06c 	ldr	pc, [r3, #108]
  443cf4:	ed9d7a1e 	flds	s14, [sp, #120]
  443cf8:	ee377a08 	fadds	s14, s14, s16
  443cfc:	e594002c 	ldr	r0, [r4, #44]
  443d00:	eddd7a1c 	flds	s15, [sp, #112]
  443d04:	e1a01007 	mov	r1, r7
  443d08:	e28d2058 	add	r2, sp, #88	; 0x58
  443d0c:	ee788ac8 	fsubs	s17, s17, s16
  443d10:	ed8d7a1b 	fsts	s14, [sp, #108]
  443d14:	ed9d7a1d 	flds	s14, [sp, #116]
  443d18:	ee399a48 	fsubs	s18, s18, s16
  443d1c:	edcd8a16 	fsts	s17, [sp, #88]
  443d20:	ee799ac8 	fsubs	s19, s19, s16
  443d24:	ed8d9a17 	fsts	s18, [sp, #92]
  443d28:	ee777a88 	fadds	s15, s15, s16
  443d2c:	edcd9a18 	fsts	s19, [sp, #96]
  443d30:	ee378a08 	fadds	s16, s14, s16
  443d34:	edcd7a19 	fsts	s15, [sp, #100]
  443d38:	ed8d8a1a 	fsts	s16, [sp, #104]
  443d3c:	ebfe728f 	bl	3e0780 <_ZN16PhysicAttributes6UpdateEiN6glitch4core8aabbox3dIfEE>
  443d40:	eaffff55 	b	443a9c <_ZN10Projectile6UpdateEi+0x28>
  443d44:	e1a00004 	mov	r0, r4
  443d48:	eb0004e0 	bl	4450d0 <_ZNK10Projectile8isGuidedEv>
  443d4c:	e3500000 	cmp	r0, #0	; 0x0
  443d50:	0a00008c 	beq	443f88 <_ZN10Projectile6UpdateEi+0x514>
  443d54:	e594306c 	ldr	r3, [r4, #108]
  443d58:	e3530000 	cmp	r3, #0	; 0x0
  443d5c:	0a000089 	beq	443f88 <_ZN10Projectile6UpdateEi+0x514>
  443d60:	e28daf4f 	add	sl, sp, #316	; 0x13c
  443d64:	e1a01004 	mov	r1, r4
  443d68:	e1a0000a 	mov	r0, sl
  443d6c:	e5943000 	ldr	r3, [r4]
  443d70:	e1a0e00f 	mov	lr, pc
  443d74:	e593f06c 	ldr	pc, [r3, #108]
  443d78:	e594306c 	ldr	r3, [r4, #108]
  443d7c:	e28d8e13 	add	r8, sp, #304	; 0x130
  443d80:	e1a01003 	mov	r1, r3
  443d84:	e1a00008 	mov	r0, r8
  443d88:	e5933000 	ldr	r3, [r3]
  443d8c:	e1a0e00f 	mov	lr, pc
  443d90:	e593f06c 	ldr	pc, [r3, #108]
  443d94:	e1a0000a 	mov	r0, sl
  443d98:	e1a01008 	mov	r1, r8
  443d9c:	ebfec40b 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  443da0:	e59f3104 	ldr	r3, [pc, #260]	; 443eac <_ZN10Projectile6UpdateEi+0x438>
  443da4:	e7953003 	ldr	r3, [r5, r3]
  443da8:	e5933000 	ldr	r3, [r3]
  443dac:	e0030393 	mul	r3, r3, r3
  443db0:	ee073a90 	fmsr	s15, r3
  443db4:	eef87ae7 	fsitos	s15, s15
  443db8:	ee070a10 	fmsr	s14, r0
  443dbc:	eeb47a67 	fcmps	s14, s15
  443dc0:	eef1fa10 	fmstat
  443dc4:	4a00012a 	bmi	444274 <_ZN10Projectile6UpdateEi+0x800>
  443dc8:	e59f20e0 	ldr	r2, [pc, #224]	; 443eb0 <_ZN10Projectile6UpdateEi+0x43c>
  443dcc:	e59430e8 	ldr	r3, [r4, #232]
  443dd0:	e7952002 	ldr	r2, [r5, r2]
  443dd4:	e0873003 	add	r3, r7, r3
  443dd8:	e58430e8 	str	r3, [r4, #232]
  443ddc:	e5922000 	ldr	r2, [r2]
  443de0:	e1530002 	cmp	r3, r2
  443de4:	aa000140 	bge	4442ec <_ZN10Projectile6UpdateEi+0x878>
  443de8:	e5943000 	ldr	r3, [r4]
  443dec:	e28d0c01 	add	r0, sp, #256	; 0x100
  443df0:	e1a01004 	mov	r1, r4
  443df4:	e1a0e00f 	mov	lr, pc
  443df8:	e593f078 	ldr	pc, [r3, #120]
  443dfc:	eddd6a40 	flds	s13, [sp, #256]
  443e00:	ed9d7a41 	flds	s14, [sp, #260]
  443e04:	edd47a21 	flds	s15, [r4, #132]
  443e08:	eef87ae7 	fsitos	s15, s15
  443e0c:	e5940070 	ldr	r0, [r4, #112]
  443e10:	e28d1e19 	add	r1, sp, #400	; 0x190
  443e14:	ee277a87 	fmuls	s14, s15, s14
  443e18:	ee677aa6 	fmuls	s15, s15, s13
  443e1c:	ed8d7a65 	fsts	s14, [sp, #404]
  443e20:	edcd7a64 	fsts	s15, [sp, #400]
  443e24:	ebff6c54 	bl	41ef7c <_ZN6b2Body17SetLinearVelocityERK6b2Vec2>
  443e28:	edd49a2e 	flds	s19, [r4, #184]
  443e2c:	ee789a69 	fsubs	s19, s16, s19
  443e30:	e28d00f4 	add	r0, sp, #244	; 0xf4
  443e34:	e1a01004 	mov	r1, r4
  443e38:	e5943000 	ldr	r3, [r4]
  443e3c:	e1a0e00f 	mov	lr, pc
  443e40:	e593f078 	ldr	pc, [r3, #120]
  443e44:	eddd7a3e 	flds	s15, [sp, #248]
  443e48:	e28d00e8 	add	r0, sp, #232	; 0xe8
  443e4c:	e1a01004 	mov	r1, r4
  443e50:	e5943000 	ldr	r3, [r4]
  443e54:	ee89aaa7 	fdivs	s20, s19, s15
  443e58:	e1a0e00f 	mov	lr, pc
  443e5c:	e593f078 	ldr	pc, [r3, #120]
  443e60:	e28d00dc 	add	r0, sp, #220	; 0xdc
  443e64:	e5943000 	ldr	r3, [r4]
  443e68:	e1a01004 	mov	r1, r4
  443e6c:	eddd7a3c 	flds	s15, [sp, #240]
  443e70:	edd49a2f 	flds	s19, [r4, #188]
  443e74:	ee4a9a27 	fmacs	s19, s20, s15
  443e78:	e1a0e00f 	mov	lr, pc
  443e7c:	e593f06c 	ldr	pc, [r3, #108]
  443e80:	eddd7a37 	flds	s15, [sp, #220]
  443e84:	edc47a2d 	fsts	s15, [r4, #180]
  443e88:	eddd7a38 	flds	s15, [sp, #224]
  443e8c:	edc47a2e 	fsts	s15, [r4, #184]
  443e90:	eddd7a39 	flds	s15, [sp, #228]
  443e94:	edc47a2f 	fsts	s15, [r4, #188]
  443e98:	ea000041 	b	443fa4 <_ZN10Projectile6UpdateEi+0x530>
  443e9c:	00000000 	.word	0x00000000
  443ea0:	42c80000 	.word	0x42c80000
  443ea4:	00a41a14 	.word	0x00a41a14
  443ea8:	00000f48 	.word	0x00000f48
  443eac:	00000d2c 	.word	0x00000d2c
  443eb0:	00001e2c 	.word	0x00001e2c
  443eb4:	000047e0 	.word	0x000047e0
  443eb8:	008f2790 	.word	0x008f2790
  443ebc:	008e5bb0 	.word	0x008e5bb0
  443ec0:	008f2d88 	.word	0x008f2d88
  443ec4:	008e5be4 	.word	0x008e5be4
  443ec8:	008f26a8 	.word	0x008f26a8
  443ecc:	e1a00004 	mov	r0, r4
  443ed0:	eb000484 	bl	4450e8 <_ZNK10Projectile9canBounceEv>
  443ed4:	e3500000 	cmp	r0, #0	; 0x0
  443ed8:	0a00003a 	beq	443fc8 <_ZN10Projectile6UpdateEi+0x554>
  443edc:	e5943000 	ldr	r3, [r4]
  443ee0:	e1a00004 	mov	r0, r4
  443ee4:	e1a0e00f 	mov	lr, pc
  443ee8:	e593f08c 	ldr	pc, [r3, #140]
  443eec:	e28d6f66 	add	r6, sp, #408	; 0x198
  443ef0:	e5943000 	ldr	r3, [r4]
  443ef4:	e2800054 	add	r0, r0, #84	; 0x54
  443ef8:	e8900003 	ldm	r0, {r0, r1}
  443efc:	e8860003 	stm	r6, {r0, r1}
  443f00:	e1a00004 	mov	r0, r4
  443f04:	e1a0e00f 	mov	lr, pc
  443f08:	e593f08c 	ldr	pc, [r3, #140]
  443f0c:	eddd7a67 	flds	s15, [sp, #412]
  443f10:	e5943000 	ldr	r3, [r4]
  443f14:	e5902078 	ldr	r2, [r0, #120]
  443f18:	ed92aa0b 	flds	s20, [r2, #44]
  443f1c:	ee2a7a27 	fmuls	s14, s20, s15
  443f20:	eddd7a66 	flds	s15, [sp, #408]
  443f24:	e1a00004 	mov	r0, r4
  443f28:	ee677a8a 	fmuls	s15, s15, s20
  443f2c:	ed8d7a67 	fsts	s14, [sp, #412]
  443f30:	edcd7a66 	fsts	s15, [sp, #408]
  443f34:	e1a0e00f 	mov	lr, pc
  443f38:	e593f08c 	ldr	pc, [r3, #140]
  443f3c:	e1a01006 	mov	r1, r6
  443f40:	ebff6c0d 	bl	41ef7c <_ZN6b2Body17SetLinearVelocityERK6b2Vec2>
  443f44:	e5d430a1 	ldrb	r3, [r4, #161]
  443f48:	e3530000 	cmp	r3, #0	; 0x0
  443f4c:	1a0000aa 	bne	4441fc <_ZN10Projectile6UpdateEi+0x788>
  443f50:	edd47a29 	flds	s15, [r4, #164]
  443f54:	ee6a7a27 	fmuls	s15, s20, s15
  443f58:	edc47a37 	fsts	s15, [r4, #220]
  443f5c:	edc47a29 	fsts	s15, [r4, #164]
  443f60:	e5943000 	ldr	r3, [r4]
  443f64:	edc49a38 	fsts	s19, [r4, #224]
  443f68:	e1a00004 	mov	r0, r4
  443f6c:	e28d1f5b 	add	r1, sp, #364	; 0x16c
  443f70:	e593307c 	ldr	r3, [r3, #124]
  443f74:	edcd8a5b 	fsts	s17, [sp, #364]
  443f78:	ed8d8a5c 	fsts	s16, [sp, #368]
  443f7c:	edcd9a5d 	fsts	s19, [sp, #372]
  443f80:	e12fff33 	blx	r3
  443f84:	eaffff04 	b	443b9c <_ZN10Projectile6UpdateEi+0x128>
  443f88:	edd46a2e 	flds	s13, [r4, #184]
  443f8c:	ee786a66 	fsubs	s13, s16, s13
  443f90:	ed947a2b 	flds	s14, [r4, #172]
  443f94:	edd47a2c 	flds	s15, [r4, #176]
  443f98:	edd49a2f 	flds	s19, [r4, #188]
  443f9c:	ee867a87 	fdivs	s14, s13, s14
  443fa0:	ee479a27 	fmacs	s19, s14, s15
  443fa4:	e5943000 	ldr	r3, [r4]
  443fa8:	e1a00004 	mov	r0, r4
  443fac:	e28d10d0 	add	r1, sp, #208	; 0xd0
  443fb0:	e593307c 	ldr	r3, [r3, #124]
  443fb4:	edcd8a34 	fsts	s17, [sp, #208]
  443fb8:	ed8d8a35 	fsts	s16, [sp, #212]
  443fbc:	edcd9a36 	fsts	s19, [sp, #216]
  443fc0:	e12fff33 	blx	r3
  443fc4:	eafffef4 	b	443b9c <_ZN10Projectile6UpdateEi+0x128>
  443fc8:	e3a01001 	mov	r1, #1	; 0x1
  443fcc:	e1a00004 	mov	r0, r4
  443fd0:	e1a02001 	mov	r2, r1
  443fd4:	eb00038c 	bl	444e0c <_ZN10Projectile7explodeEbb>
  443fd8:	eafffeef 	b	443b9c <_ZN10Projectile6UpdateEi+0x128>
  443fdc:	e5943000 	ldr	r3, [r4]
  443fe0:	e28d0094 	add	r0, sp, #148	; 0x94
  443fe4:	e1a01004 	mov	r1, r4
  443fe8:	e1a0e00f 	mov	lr, pc
  443fec:	e593f06c 	ldr	pc, [r3, #108]
  443ff0:	edd47a22 	flds	s15, [r4, #136]
  443ff4:	eef87ae7 	fsitos	s15, s15
  443ff8:	ee399a27 	fadds	s18, s18, s15
  443ffc:	eddd7a27 	flds	s15, [sp, #156]
  444000:	eef47ac9 	fcmpes	s15, s18
  444004:	eef1fa10 	fmstat
  444008:	9a00000e 	bls	444048 <_ZN10Projectile6UpdateEi+0x5d4>
  44400c:	e5943000 	ldr	r3, [r4]
  444010:	e28d0088 	add	r0, sp, #136	; 0x88
  444014:	e1a01004 	mov	r1, r4
  444018:	e1a0e00f 	mov	lr, pc
  44401c:	e593f06c 	ldr	pc, [r3, #108]
  444020:	edd46a22 	flds	s13, [r4, #136]
  444024:	eef86ae6 	fsitos	s13, s13
  444028:	ed9d7a24 	flds	s14, [sp, #144]
  44402c:	e594302c 	ldr	r3, [r4, #44]
  444030:	e5933094 	ldr	r3, [r3, #148]
  444034:	edd37a95 	flds	s15, [r3, #596]
  444038:	ee367a87 	fadds	s14, s13, s14
  44403c:	eeb47ae7 	fcmpes	s14, s15
  444040:	eef1fa10 	fmstat
  444044:	daffff17 	ble	443ca8 <_ZN10Projectile6UpdateEi+0x234>
  444048:	e3a01001 	mov	r1, #1	; 0x1
  44404c:	e1a00004 	mov	r0, r4
  444050:	e1a02001 	mov	r2, r1
  444054:	eb00036c 	bl	444e0c <_ZN10Projectile7explodeEbb>
  444058:	eafffe8f 	b	443a9c <_ZN10Projectile6UpdateEi+0x28>
  44405c:	e51f21b0 	ldr	r2, [pc, #-432]	; 443eb4 <_ZN10Projectile6UpdateEi+0x440>
  444060:	e3073abc 	movw	r3, #31420	; 0x7abc
  444064:	e3403001 	movt	r3, #1	; 0x1
  444068:	e7952002 	ldr	r2, [r5, r2]
  44406c:	e5922000 	ldr	r2, [r2]
  444070:	e7923003 	ldr	r3, [r2, r3]
  444074:	e593301c 	ldr	r3, [r3, #28]
  444078:	e1a00003 	mov	r0, r3
  44407c:	e5933000 	ldr	r3, [r3]
  444080:	e1a0e00f 	mov	lr, pc
  444084:	e593f010 	ldr	pc, [r3, #16]
  444088:	e5942094 	ldr	r2, [r4, #148]
  44408c:	e5943098 	ldr	r3, [r4, #152]
  444090:	e0823003 	add	r3, r2, r3
  444094:	e1530000 	cmp	r3, r0
  444098:	8affff05 	bhi	443cb4 <_ZN10Projectile6UpdateEi+0x240>
  44409c:	e1a00004 	mov	r0, r4
  4440a0:	eb000407 	bl	4450c4 <_ZNK10Projectile9isMissileEv>
  4440a4:	e1a05000 	mov	r5, r0
  4440a8:	e1a00004 	mov	r0, r4
  4440ac:	eb000404 	bl	4450c4 <_ZNK10Projectile9isMissileEv>
  4440b0:	e2251001 	eor	r1, r5, #1	; 0x1
  4440b4:	e6ef1071 	uxtb	r1, r1
  4440b8:	e2202001 	eor	r2, r0, #1	; 0x1
  4440bc:	e1a00004 	mov	r0, r4
  4440c0:	e6ef2072 	uxtb	r2, r2
  4440c4:	eb000350 	bl	444e0c <_ZN10Projectile7explodeEbb>
  4440c8:	eafffe73 	b	443a9c <_ZN10Projectile6UpdateEi+0x28>
  4440cc:	e1a00004 	mov	r0, r4
  4440d0:	eb000404 	bl	4450e8 <_ZNK10Projectile9canBounceEv>
  4440d4:	e3500000 	cmp	r0, #0	; 0x0
  4440d8:	0affffba 	beq	443fc8 <_ZN10Projectile6UpdateEi+0x554>
  4440dc:	e5943000 	ldr	r3, [r4]
  4440e0:	e1a00004 	mov	r0, r4
  4440e4:	e1a0e00f 	mov	lr, pc
  4440e8:	e593f08c 	ldr	pc, [r3, #140]
  4440ec:	e28daf66 	add	sl, sp, #408	; 0x198
  4440f0:	e5943000 	ldr	r3, [r4]
  4440f4:	e28d9e16 	add	r9, sp, #352	; 0x160
  4440f8:	e28d6008 	add	r6, sp, #8	; 0x8
  4440fc:	e2800054 	add	r0, r0, #84	; 0x54
  444100:	e8900003 	ldm	r0, {r0, r1}
  444104:	e88a0003 	stm	sl, {r0, r1}
  444108:	e1a00004 	mov	r0, r4
  44410c:	e1a0e00f 	mov	lr, pc
  444110:	e593f08c 	ldr	pc, [r3, #140]
  444114:	eddd7a67 	flds	s15, [sp, #412]
  444118:	e5943000 	ldr	r3, [r4]
  44411c:	e5902078 	ldr	r2, [r0, #120]
  444120:	edd29a0b 	flds	s19, [r2, #44]
  444124:	ee297aa7 	fmuls	s14, s19, s15
  444128:	eddd7a66 	flds	s15, [sp, #408]
  44412c:	e1a00004 	mov	r0, r4
  444130:	ee677aa9 	fmuls	s15, s15, s19
  444134:	ed8d7a67 	fsts	s14, [sp, #412]
  444138:	edcd7a66 	fsts	s15, [sp, #408]
  44413c:	e1a0e00f 	mov	lr, pc
  444140:	e593f08c 	ldr	pc, [r3, #140]
  444144:	e1a0100a 	mov	r1, sl
  444148:	ebff6b8b 	bl	41ef7c <_ZN6b2Body17SetLinearVelocityERK6b2Vec2>
  44414c:	ebfd32f7 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  444150:	e1a01004 	mov	r1, r4
  444154:	e5943000 	ldr	r3, [r4]
  444158:	e1a0a000 	mov	sl, r0
  44415c:	e1a00009 	mov	r0, r9
  444160:	e1a0e00f 	mov	lr, pc
  444164:	e593f06c 	ldr	pc, [r3, #108]
  444168:	e51f22b8 	ldr	r2, [pc, #-696]	; 443eb8 <_ZN10Projectile6UpdateEi+0x444>
  44416c:	e1a0100a 	mov	r1, sl
  444170:	e1a03009 	mov	r3, r9
  444174:	e08f2002 	add	r2, pc, r2
  444178:	e1a00006 	mov	r0, r6
  44417c:	e58d8000 	str	r8, [sp]
  444180:	eb004195 	bl	4547dc <_ZNSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EED1Ev+0x4b0>
  444184:	e1a00006 	mov	r0, r6
  444188:	eb13519a 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  44418c:	edd47a37 	flds	s15, [r4, #220]
  444190:	eefd7ae7 	ftosizs	s15, s15
  444194:	e5943000 	ldr	r3, [r4]
  444198:	e1a00004 	mov	r0, r4
  44419c:	e28d1f55 	add	r1, sp, #340	; 0x154
  4441a0:	ee172a90 	fmrs	r2, s15
  4441a4:	e3520000 	cmp	r2, #0	; 0x0
  4441a8:	b2622000 	rsblt	r2, r2, #0	; 0x0
  4441ac:	ee072a90 	fmsr	s15, r2
  4441b0:	eef87ae7 	fsitos	s15, s15
  4441b4:	ee677ae9 	fnmuls	s15, s15, s19
  4441b8:	edc47a37 	fsts	s15, [r4, #220]
  4441bc:	e593307c 	ldr	r3, [r3, #124]
  4441c0:	edcd8a55 	fsts	s17, [sp, #340]
  4441c4:	ed8d8a56 	fsts	s16, [sp, #344]
  4441c8:	ed8d9a57 	fsts	s18, [sp, #348]
  4441cc:	e12fff33 	blx	r3
  4441d0:	eafffe71 	b	443b9c <_ZN10Projectile6UpdateEi+0x128>
  4441d4:	e51f0320 	ldr	r0, [pc, #-800]	; 443ebc <_ZN10Projectile6UpdateEi+0x448>
  4441d8:	e3a010a6 	mov	r1, #166	; 0xa6
  4441dc:	e51f2324 	ldr	r2, [pc, #-804]	; 443ec0 <_ZN10Projectile6UpdateEi+0x44c>
  4441e0:	e51f3324 	ldr	r3, [pc, #-804]	; 443ec4 <_ZN10Projectile6UpdateEi+0x450>
  4441e4:	e08f0000 	add	r0, pc, r0
  4441e8:	e08f2002 	add	r2, pc, r2
  4441ec:	e08f3003 	add	r3, pc, r3
  4441f0:	ebfcb462 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4441f4:	e5943024 	ldr	r3, [r4, #36]
  4441f8:	eafffe73 	b	443bcc <_ZN10Projectile6UpdateEi+0x158>
  4441fc:	edd47a37 	flds	s15, [r4, #220]
  444200:	eefd7ae7 	ftosizs	s15, s15
  444204:	e5c480a1 	strb	r8, [r4, #161]
  444208:	e28daf5e 	add	sl, sp, #376	; 0x178
  44420c:	e28d6030 	add	r6, sp, #48	; 0x30
  444210:	ee172a90 	fmrs	r2, s15
  444214:	e3520000 	cmp	r2, #0	; 0x0
  444218:	b2622000 	rsblt	r2, r2, #0	; 0x0
  44421c:	ee072a90 	fmsr	s15, r2
  444220:	eef87ae7 	fsitos	s15, s15
  444224:	ee677a8a 	fmuls	s15, s15, s20
  444228:	edc47a29 	fsts	s15, [r4, #164]
  44422c:	edc47a37 	fsts	s15, [r4, #220]
  444230:	ebfd32be 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  444234:	e1a01004 	mov	r1, r4
  444238:	e5943000 	ldr	r3, [r4]
  44423c:	e1a09000 	mov	r9, r0
  444240:	e1a0000a 	mov	r0, sl
  444244:	e1a0e00f 	mov	lr, pc
  444248:	e593f06c 	ldr	pc, [r3, #108]
  44424c:	e51f238c 	ldr	r2, [pc, #-908]	; 443ec8 <_ZN10Projectile6UpdateEi+0x454>
  444250:	e1a00006 	mov	r0, r6
  444254:	e1a01009 	mov	r1, r9
  444258:	e1a0300a 	mov	r3, sl
  44425c:	e08f2002 	add	r2, pc, r2
  444260:	e58d8000 	str	r8, [sp]
  444264:	eb00415c 	bl	4547dc <_ZNSt6vectorIN6glitch4core8aabbox3dIfEE13GameAllocatorIS3_EED1Ev+0x4b0>
  444268:	e1a00006 	mov	r0, r6
  44426c:	eb135161 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  444270:	eaffff3a 	b	443f60 <_ZN10Projectile6UpdateEi+0x4ec>
  444274:	e1a00004 	mov	r0, r4
  444278:	eb00001f 	bl	4442fc <_ZN10Projectile21updateMissileRotationEv>
  44427c:	e594306c 	ldr	r3, [r4, #108]
  444280:	e28d0f49 	add	r0, sp, #292	; 0x124
  444284:	e1a01003 	mov	r1, r3
  444288:	e5933000 	ldr	r3, [r3]
  44428c:	e1a0e00f 	mov	lr, pc
  444290:	e593f06c 	ldr	pc, [r3, #108]
  444294:	e28d0f46 	add	r0, sp, #280	; 0x118
  444298:	e1a01004 	mov	r1, r4
  44429c:	e5943000 	ldr	r3, [r4]
  4442a0:	e1a0e00f 	mov	lr, pc
  4442a4:	e593f06c 	ldr	pc, [r3, #108]
  4442a8:	ed9d7a49 	flds	s14, [sp, #292]
  4442ac:	eddd7a46 	flds	s15, [sp, #280]
  4442b0:	ee777a67 	fsubs	s15, s14, s15
  4442b4:	eddd6a4a 	flds	s13, [sp, #296]
  4442b8:	ed9d7a47 	flds	s14, [sp, #284]
  4442bc:	e28d0f43 	add	r0, sp, #268	; 0x10c
  4442c0:	ee367ac7 	fsubs	s14, s13, s14
  4442c4:	edcd7a43 	fsts	s15, [sp, #268]
  4442c8:	eddd6a4b 	flds	s13, [sp, #300]
  4442cc:	eddd7a48 	flds	s15, [sp, #288]
  4442d0:	ee767ae7 	fsubs	s15, s13, s15
  4442d4:	ed8d7a44 	fsts	s14, [sp, #272]
  4442d8:	edcd7a45 	fsts	s15, [sp, #276]
  4442dc:	ebfec13d 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4442e0:	ed907a01 	flds	s14, [r0, #4]
  4442e4:	edd06a00 	flds	s13, [r0]
  4442e8:	eafffec5 	b	443e04 <_ZN10Projectile6UpdateEi+0x390>
  4442ec:	e1a00004 	mov	r0, r4
  4442f0:	eb000001 	bl	4442fc <_ZN10Projectile21updateMissileRotationEv>
  4442f4:	e58460e8 	str	r6, [r4, #232]
  4442f8:	eafffeba 	b	443de8 <_ZN10Projectile6UpdateEi+0x374>

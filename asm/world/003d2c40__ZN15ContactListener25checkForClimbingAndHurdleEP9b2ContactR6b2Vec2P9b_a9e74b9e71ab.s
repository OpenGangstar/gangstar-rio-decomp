/* _ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_
 * ContactListener::checkForClimbingAndHurdle(b2Contact*, b2Vec2&, b2Fixture*, Box2DUserInfo*, Box2DUserInfo*, LevelObject*, LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3374
 * Address: 0x003d2c40  Size: 0xfcc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ContactListener
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3374
 * Status: analysis listing
 */

003d2c40 <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_>:
  3d2c40:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3d2c44:	ed2d8b0c 	vstmdb	sp!, {d8-d13}
  3d2c48:	e24ddd12 	sub	sp, sp, #1152	; 0x480
  3d2c4c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  3d2c50:	e1a06002 	mov	r6, r2
  3d2c54:	e1a07003 	mov	r7, r3
  3d2c58:	e59d44e8 	ldr	r4, [sp, #1256]
  3d2c5c:	e59d54ec 	ldr	r5, [sp, #1260]
  3d2c60:	e3540000 	cmp	r4, #0	; 0x0
  3d2c64:	0a00000c 	beq	3d2c9c <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x5c>
  3d2c68:	e594304c 	ldr	r3, [r4, #76]
  3d2c6c:	e3a01000 	mov	r1, #0	; 0x0
  3d2c70:	e3a00002 	mov	r0, #2	; 0x2
  3d2c74:	e1c381d8 	ldrd	r8, [r3, #24]
  3d2c78:	e0082000 	and	r2, r8, r0
  3d2c7c:	e0093001 	and	r3, r9, r1
  3d2c80:	e1921003 	orrs	r1, r2, r3
  3d2c84:	0a000004 	beq	3d2c9c <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x5c>
  3d2c88:	e5d7303a 	ldrb	r3, [r7, #58]
  3d2c8c:	e3530000 	cmp	r3, #0	; 0x0
  3d2c90:	1a000001 	bne	3d2c9c <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x5c>
  3d2c94:	e3550000 	cmp	r5, #0	; 0x0
  3d2c98:	0a000003 	beq	3d2cac <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x6c>
  3d2c9c:	e28dd08c 	add	sp, sp, #140	; 0x8c
  3d2ca0:	e28ddb01 	add	sp, sp, #1024	; 0x400
  3d2ca4:	ecbd8b0c 	vldmia	sp!, {d8-d13}
  3d2ca8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3d2cac:	e5943778 	ldr	r3, [r4, #1912]
  3d2cb0:	e3a08001 	mov	r8, #1	; 0x1
  3d2cb4:	e5c48900 	strb	r8, [r4, #2304]
  3d2cb8:	e3530000 	cmp	r3, #0	; 0x0
  3d2cbc:	0a0000a1 	beq	3d2f48 <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x308>
  3d2cc0:	e3530001 	cmp	r3, #1	; 0x1
  3d2cc4:	13530006 	cmpne	r3, #6	; 0x6
  3d2cc8:	1afffff3 	bne	3d2c9c <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x5c>
  3d2ccc:	e5943000 	ldr	r3, [r4]
  3d2cd0:	e28d00a4 	add	r0, sp, #164	; 0xa4
  3d2cd4:	e1a01004 	mov	r1, r4
  3d2cd8:	ed9f8a98 	flds	s16, [pc, #608]
  3d2cdc:	e1a0e00f 	mov	lr, pc
  3d2ce0:	e593f078 	ldr	pc, [r3, #120]
  3d2ce4:	ed967a01 	flds	s14, [r6, #4]
  3d2ce8:	eddd7a2a 	flds	s15, [sp, #168]
  3d2cec:	ee677a27 	fmuls	s15, s14, s15
  3d2cf0:	edd66a00 	flds	s13, [r6]
  3d2cf4:	ed9d7a29 	flds	s14, [sp, #164]
  3d2cf8:	ee467a87 	fmacs	s15, s13, s14
  3d2cfc:	ed9d7a2b 	flds	s14, [sp, #172]
  3d2d00:	ee477a08 	fmacs	s15, s14, s16
  3d2d04:	ed9f7a89 	flds	s14, [pc, #548]
  3d2d08:	eef47ac7 	fcmpes	s15, s14
  3d2d0c:	eef1fa10 	fmstat
  3d2d10:	8affffe1 	bhi	3d2c9c <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x5c>
  3d2d14:	e28d708c 	add	r7, sp, #140	; 0x8c
  3d2d18:	ed8d8a26 	fsts	s16, [sp, #152]
  3d2d1c:	e1a00007 	mov	r0, r7
  3d2d20:	ed8d8a27 	fsts	s16, [sp, #156]
  3d2d24:	ed8d8a28 	fsts	s16, [sp, #160]
  3d2d28:	e1a01004 	mov	r1, r4
  3d2d2c:	ed8d8a0a 	fsts	s16, [sp, #40]
  3d2d30:	ed8d8a0b 	fsts	s16, [sp, #44]
  3d2d34:	ed8d8a0c 	fsts	s16, [sp, #48]
  3d2d38:	e28da078 	add	sl, sp, #120	; 0x78
  3d2d3c:	e5943000 	ldr	r3, [r4]
  3d2d40:	e24aa004 	sub	sl, sl, #4	; 0x4
  3d2d44:	e1a0e00f 	mov	lr, pc
  3d2d48:	e593f06c 	ldr	pc, [r3, #108]
  3d2d4c:	e28d2088 	add	r2, sp, #136	; 0x88
  3d2d50:	e1a01007 	mov	r1, r7
  3d2d54:	e2422008 	sub	r2, r2, #8	; 0x8
  3d2d58:	e1a0000a 	mov	r0, sl
  3d2d5c:	eddf7a6a 	flds	s15, [pc, #424]
  3d2d60:	ed8d8a20 	fsts	s16, [sp, #128]
  3d2d64:	edcd7a22 	fsts	s15, [sp, #136]
  3d2d68:	ed8d8a21 	fsts	s16, [sp, #132]
  3d2d6c:	eb008689 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3d2d70:	e28d1068 	add	r1, sp, #104	; 0x68
  3d2d74:	edd67a00 	flds	s15, [r6]
  3d2d78:	e241700c 	sub	r7, r1, #12	; 0xc
  3d2d7c:	edcd7a1a 	fsts	s15, [sp, #104]
  3d2d80:	e3002000 	movw	r2, #0	; 0x0
  3d2d84:	edd67a01 	flds	s15, [r6, #4]
  3d2d88:	e28d6058 	add	r6, sp, #88	; 0x58
  3d2d8c:	e344220c 	movt	r2, #16908	; 0x420c
  3d2d90:	e1a00007 	mov	r0, r7
  3d2d94:	e2466008 	sub	r6, r6, #8	; 0x8
  3d2d98:	edcd7a1b 	fsts	s15, [sp, #108]
  3d2d9c:	ed8d8a1c 	fsts	s16, [sp, #112]
  3d2da0:	eb0086a5 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3d2da4:	e1a0100a 	mov	r1, sl
  3d2da8:	e1a02007 	mov	r2, r7
  3d2dac:	e1a00006 	mov	r0, r6
  3d2db0:	eb0086ae 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d2db4:	e28d2048 	add	r2, sp, #72	; 0x48
  3d2db8:	e1a01006 	mov	r1, r6
  3d2dbc:	e2422004 	sub	r2, r2, #4	; 0x4
  3d2dc0:	e1a03005 	mov	r3, r5
  3d2dc4:	e1a00004 	mov	r0, r4
  3d2dc8:	eddf7a50 	flds	s15, [pc, #320]
  3d2dcc:	e28dc098 	add	ip, sp, #152	; 0x98
  3d2dd0:	ed8d8a12 	fsts	s16, [sp, #72]
  3d2dd4:	e58dc00c 	str	ip, [sp, #12]
  3d2dd8:	e58d8008 	str	r8, [sp, #8]
  3d2ddc:	e28dc028 	add	ip, sp, #40	; 0x28
  3d2de0:	edcd7a13 	fsts	s15, [sp, #76]
  3d2de4:	e58dc010 	str	ip, [sp, #16]
  3d2de8:	ed8d8a11 	fsts	s16, [sp, #68]
  3d2dec:	e58d5000 	str	r5, [sp]
  3d2df0:	e58d5004 	str	r5, [sp, #4]
  3d2df4:	e58d5014 	str	r5, [sp, #20]
  3d2df8:	e58d5018 	str	r5, [sp, #24]
  3d2dfc:	ebffe6f4 	bl	3cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>
  3d2e00:	e3500000 	cmp	r0, #0	; 0x0
  3d2e04:	1affffa4 	bne	3d2c9c <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x5c>
  3d2e08:	ed9d7a0c 	flds	s14, [sp, #48]
  3d2e0c:	eddf7a48 	flds	s15, [pc, #288]
  3d2e10:	eeb47ae7 	fcmpes	s14, s15
  3d2e14:	eef1fa10 	fmstat
  3d2e18:	daffff9f 	ble	3d2c9c <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x5c>
  3d2e1c:	e5943000 	ldr	r3, [r4]
  3d2e20:	e28d0038 	add	r0, sp, #56	; 0x38
  3d2e24:	e1a01004 	mov	r1, r4
  3d2e28:	ed9d8a28 	flds	s16, [sp, #160]
  3d2e2c:	e1a0e00f 	mov	lr, pc
  3d2e30:	e593f06c 	ldr	pc, [r3, #108]
  3d2e34:	eddd7a10 	flds	s15, [sp, #64]
  3d2e38:	ee388a67 	fsubs	s16, s16, s15
  3d2e3c:	eddf7a2c 	flds	s15, [pc, #176]
  3d2e40:	eeb48ae7 	fcmpes	s16, s15
  3d2e44:	eef1fa10 	fmstat
  3d2e48:	5affff93 	bpl	3d2c9c <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x5c>
  3d2e4c:	e3a0c000 	mov	ip, #0	; 0x0
  3d2e50:	e59fe0a4 	ldr	lr, [pc, #164]	; 3d2efc <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x2bc>
  3d2e54:	e1a0300c 	mov	r3, ip
  3d2e58:	e3a01066 	mov	r1, #102	; 0x66
  3d2e5c:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  3d2e60:	e3a00003 	mov	r0, #3	; 0x3
  3d2e64:	e5840778 	str	r0, [r4, #1912]
  3d2e68:	e1a00004 	mov	r0, r4
  3d2e6c:	e79fe00e 	ldr	lr, [pc, lr]
  3d2e70:	e58dc004 	str	ip, [sp, #4]
  3d2e74:	e58de000 	str	lr, [sp]
  3d2e78:	eb069100 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  3d2e7c:	e5943430 	ldr	r3, [r4, #1072]
  3d2e80:	e3a05001 	mov	r5, #1	; 0x1
  3d2e84:	e5c4565c 	strb	r5, [r4, #1628]
  3d2e88:	e1a00003 	mov	r0, r3
  3d2e8c:	e5933000 	ldr	r3, [r3]
  3d2e90:	e1a0e00f 	mov	lr, pc
  3d2e94:	e593f0a4 	ldr	pc, [r3, #164]
  3d2e98:	eddf7a28 	flds	s15, [pc, #160]
  3d2e9c:	ee181a10 	fmrs	r1, s16
  3d2ea0:	ee17ca90 	fmrs	ip, s15
  3d2ea4:	ed907a02 	flds	s14, [r0, #8]
  3d2ea8:	e5841644 	str	r1, [r4, #1604]
  3d2eac:	ee173a10 	fmrs	r3, s14
  3d2eb0:	e1a00004 	mov	r0, r4
  3d2eb4:	ed9f7a0f 	flds	s14, [pc, #60]
  3d2eb8:	e5843660 	str	r3, [r4, #1632]
  3d2ebc:	ee17ea10 	fmrs	lr, s14
  3d2ec0:	e584c64c 	str	ip, [r4, #1612]
  3d2ec4:	e584e658 	str	lr, [r4, #1624]
  3d2ec8:	e584c640 	str	ip, [r4, #1600]
  3d2ecc:	e584c648 	str	ip, [r4, #1608]
  3d2ed0:	e5845650 	str	r5, [r4, #1616]
  3d2ed4:	e5c45654 	strb	r5, [r4, #1620]
  3d2ed8:	eb065f89 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  3d2edc:	e3500000 	cmp	r0, #0	; 0x0
  3d2ee0:	0affff6d 	beq	3d2c9c <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x5c>
  3d2ee4:	eb04b9ae 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3d2ee8:	e1a01005 	mov	r1, r5
  3d2eec:	eb04c45b 	bl	504060 <_ZN13CameraManager15setClimbingModeEb>
  3d2ef0:	eaffff69 	b	3d2c9c <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x5c>
  3d2ef4:	43160000 	.word	0x43160000
  3d2ef8:	459c4000 	.word	0x459c4000
  3d2efc:	00ab4978 	.word	0x00ab4978
  3d2f00:	00ab572c 	.word	0x00ab572c
  3d2f04:	43820000 	.word	0x43820000
  3d2f08:	430c0000 	.word	0x430c0000
  3d2f0c:	43a00000 	.word	0x43a00000
  3d2f10:	c3a00000 	.word	0xc3a00000
  3d2f14:	439b0000 	.word	0x439b0000
  3d2f18:	c32a0000 	.word	0xc32a0000
  3d2f1c:	42f00000 	.word	0x42f00000
  3d2f20:	432a0000 	.word	0x432a0000
  3d2f24:	43e10000 	.word	0x43e10000
  3d2f28:	c3e60000 	.word	0xc3e60000
  3d2f2c:	43e60000 	.word	0x43e60000
  3d2f30:	bf34fdf4 	.word	0xbf34fdf4
  3d2f34:	3f34fdf4 	.word	0x3f34fdf4
  3d2f38:	42dc0000 	.word	0x42dc0000
  3d2f3c:	42480000 	.word	0x42480000
  3d2f40:	00000000 	.word	0x00000000
  3d2f44:	80000000 	.word	0x80000000
  3d2f48:	e1a00004 	mov	r0, r4
  3d2f4c:	eefbda0e 	fconsts	s27, #190
  3d2f50:	eb065a4a 	bl	569880 <_ZNK9Character9isInWaterEv>
  3d2f54:	ed5f8a07 	flds	s17, [pc, #-28]
  3d2f58:	ed5f7a17 	flds	s15, [pc, #-92]
  3d2f5c:	ed1fda12 	flds	s26, [pc, #-72]
  3d2f60:	ed5faa15 	flds	s21, [pc, #-84]
  3d2f64:	ed1faa17 	flds	s20, [pc, #-92]
  3d2f68:	ed5f9a19 	flds	s19, [pc, #-100]
  3d2f6c:	ed1fba1b 	flds	s22, [pc, #-108]
  3d2f70:	eef3ba0e 	fconsts	s23, #62
  3d2f74:	e3500000 	cmp	r0, #0	; 0x0
  3d2f78:	e1a00004 	mov	r0, r4
  3d2f7c:	1eb0da67 	fcpysne	s26, s15
  3d2f80:	ed5f7a1c 	flds	s15, [pc, #-112]
  3d2f84:	0eb0ba68 	fcpyseq	s22, s17
  3d2f88:	1ef0da67 	fcpysne	s27, s15
  3d2f8c:	ed5f7a1d 	flds	s15, [pc, #-116]
  3d2f90:	1ef0ba67 	fcpysne	s23, s15
  3d2f94:	ed5f7a1e 	flds	s15, [pc, #-120]
  3d2f98:	1ef0aa67 	fcpysne	s21, s15
  3d2f9c:	ed5f7a1f 	flds	s15, [pc, #-124]
  3d2fa0:	1eb0aa67 	fcpysne	s20, s15
  3d2fa4:	ed5f7a20 	flds	s15, [pc, #-128]
  3d2fa8:	1ef09a67 	fcpysne	s19, s15
  3d2fac:	eb065f54 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  3d2fb0:	e3500000 	cmp	r0, #0	; 0x0
  3d2fb4:	1a000126 	bne	3d3454 <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x814>
  3d2fb8:	e28d0e46 	add	r0, sp, #1120	; 0x460
  3d2fbc:	e5943000 	ldr	r3, [r4]
  3d2fc0:	e1a01004 	mov	r1, r4
  3d2fc4:	e2800004 	add	r0, r0, #4	; 0x4
  3d2fc8:	e1a0e00f 	mov	lr, pc
  3d2fcc:	e593f078 	ldr	pc, [r3, #120]
  3d2fd0:	e28dce46 	add	ip, sp, #1120	; 0x460
  3d2fd4:	ed967a01 	flds	s14, [r6, #4]
  3d2fd8:	e28cc008 	add	ip, ip, #8	; 0x8
  3d2fdc:	eddc7a00 	flds	s15, [ip]
  3d2fe0:	ee677a27 	fmuls	s15, s14, s15
  3d2fe4:	e28d1e46 	add	r1, sp, #1120	; 0x460
  3d2fe8:	edd66a00 	flds	s13, [r6]
  3d2fec:	e2811004 	add	r1, r1, #4	; 0x4
  3d2ff0:	ed917a00 	flds	s14, [r1]
  3d2ff4:	e28d3e46 	add	r3, sp, #1120	; 0x460
  3d2ff8:	ed1f8a30 	flds	s16, [pc, #-192]
  3d2ffc:	e283300c 	add	r3, r3, #12	; 0xc
  3d3000:	ee467a87 	fmacs	s15, s13, s14
  3d3004:	ed937a00 	flds	s14, [r3]
  3d3008:	ee477a08 	fmacs	s15, s14, s16
  3d300c:	ed1f7a39 	flds	s14, [pc, #-228]
  3d3010:	eef47ac7 	fcmpes	s15, s14
  3d3014:	eef1fa10 	fmstat
  3d3018:	8affff1f 	bhi	3d2c9c <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x5c>
  3d301c:	e28d9d11 	add	r9, sp, #1088	; 0x440
  3d3020:	e28dae43 	add	sl, sp, #1072	; 0x430
  3d3024:	e289900c 	add	r9, r9, #12	; 0xc
  3d3028:	ee18ca10 	fmrs	ip, s16
  3d302c:	e1a00009 	mov	r0, r9
  3d3030:	e58dc458 	str	ip, [sp, #1112]
  3d3034:	e58dc45c 	str	ip, [sp, #1116]
  3d3038:	e1a01004 	mov	r1, r4
  3d303c:	e58dc460 	str	ip, [sp, #1120]
  3d3040:	ed8d8a0a 	fsts	s16, [sp, #40]
  3d3044:	e28aa004 	add	sl, sl, #4	; 0x4
  3d3048:	ed8d8a0b 	fsts	s16, [sp, #44]
  3d304c:	ed8d8a0c 	fsts	s16, [sp, #48]
  3d3050:	ed8d8a26 	fsts	s16, [sp, #152]
  3d3054:	ed8d8a27 	fsts	s16, [sp, #156]
  3d3058:	ed8d8a28 	fsts	s16, [sp, #160]
  3d305c:	e5943000 	ldr	r3, [r4]
  3d3060:	e28d8e41 	add	r8, sp, #1040	; 0x410
  3d3064:	e1a0e00f 	mov	lr, pc
  3d3068:	e593f06c 	ldr	pc, [r3, #108]
  3d306c:	e1a01009 	mov	r1, r9
  3d3070:	e1a0000a 	mov	r0, sl
  3d3074:	e28d2d11 	add	r2, sp, #1088	; 0x440
  3d3078:	ee183a10 	fmrs	r3, s16
  3d307c:	ee19ea90 	fmrs	lr, s19
  3d3080:	e288800c 	add	r8, r8, #12	; 0xc
  3d3084:	e58de448 	str	lr, [sp, #1096]
  3d3088:	e58d3440 	str	r3, [sp, #1088]
  3d308c:	e28d5e41 	add	r5, sp, #1040	; 0x410
  3d3090:	e58d3444 	str	r3, [sp, #1092]
  3d3094:	eb0085bf 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3d3098:	e28d1e42 	add	r1, sp, #1056	; 0x420
  3d309c:	e3002000 	movw	r2, #0	; 0x0
  3d30a0:	e1a00008 	mov	r0, r8
  3d30a4:	e2811008 	add	r1, r1, #8	; 0x8
  3d30a8:	e344220c 	movt	r2, #16908	; 0x420c
  3d30ac:	edd67a01 	flds	s15, [r6, #4]
  3d30b0:	ee183a10 	fmrs	r3, s16
  3d30b4:	ee17ca90 	fmrs	ip, s15
  3d30b8:	e58dc42c 	str	ip, [sp, #1068]
  3d30bc:	edd67a00 	flds	s15, [r6]
  3d30c0:	e58d3430 	str	r3, [sp, #1072]
  3d30c4:	ee17ea90 	fmrs	lr, s15
  3d30c8:	e58de428 	str	lr, [sp, #1064]
  3d30cc:	eb0085da 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3d30d0:	e1a0100a 	mov	r1, sl
  3d30d4:	e1a02008 	mov	r2, r8
  3d30d8:	e1a00005 	mov	r0, r5
  3d30dc:	e28db028 	add	fp, sp, #40	; 0x28
  3d30e0:	eb0085e2 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d30e4:	e3a0c000 	mov	ip, #0	; 0x0
  3d30e8:	e28d2b01 	add	r2, sp, #1024	; 0x400
  3d30ec:	e1a01005 	mov	r1, r5
  3d30f0:	e1a0300c 	mov	r3, ip
  3d30f4:	e1a00004 	mov	r0, r4
  3d30f8:	e2822004 	add	r2, r2, #4	; 0x4
  3d30fc:	ee18ea10 	fmrs	lr, s16
  3d3100:	e58dc000 	str	ip, [sp]
  3d3104:	e58de408 	str	lr, [sp, #1032]
  3d3108:	ee1aea10 	fmrs	lr, s20
  3d310c:	e58dc004 	str	ip, [sp, #4]
  3d3110:	e58de40c 	str	lr, [sp, #1036]
  3d3114:	e3a0e001 	mov	lr, #1	; 0x1
  3d3118:	e58db00c 	str	fp, [sp, #12]
  3d311c:	e58de008 	str	lr, [sp, #8]
  3d3120:	e28de098 	add	lr, sp, #152	; 0x98
  3d3124:	e58dc014 	str	ip, [sp, #20]
  3d3128:	e58de010 	str	lr, [sp, #16]
  3d312c:	ee18ea10 	fmrs	lr, s16
  3d3130:	e58dc018 	str	ip, [sp, #24]
  3d3134:	e58de404 	str	lr, [sp, #1028]
  3d3138:	ebffe625 	bl	3cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>
  3d313c:	e3500000 	cmp	r0, #0	; 0x0
  3d3140:	1afffed5 	bne	3d2c9c <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x5c>
  3d3144:	ed9d7a28 	flds	s14, [sp, #160]
  3d3148:	ed5f7a87 	flds	s15, [pc, #-540]
  3d314c:	eeb47ae7 	fcmpes	s14, s15
  3d3150:	eef1fa10 	fmstat
  3d3154:	dafffed0 	ble	3d2c9c <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x5c>
  3d3158:	e28d0ffe 	add	r0, sp, #1016	; 0x3f8
  3d315c:	e1a01004 	mov	r1, r4
  3d3160:	e5943000 	ldr	r3, [r4]
  3d3164:	ed9d8a0c 	flds	s16, [sp, #48]
  3d3168:	e1a0e00f 	mov	lr, pc
  3d316c:	e593f06c 	ldr	pc, [r3, #108]
  3d3170:	e28d1b01 	add	r1, sp, #1024	; 0x400
  3d3174:	edd17a00 	flds	s15, [r1]
  3d3178:	ee388a67 	fsubs	s16, s16, s15
  3d317c:	e1a00004 	mov	r0, r4
  3d3180:	ee181a10 	fmrs	r1, s16
  3d3184:	eb06b5a0 	bl	58080c <_ZN9Character8canClimbEf>
  3d3188:	e3500000 	cmp	r0, #0	; 0x0
  3d318c:	0afffec2 	beq	3d2c9c <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x5c>
  3d3190:	eeb48aea 	fcmpes	s16, s21
  3d3194:	eef1fa10 	fmstat
  3d3198:	8afffebf 	bhi	3d2c9c <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x5c>
  3d319c:	eeb48aeb 	fcmpes	s16, s23
  3d31a0:	eef1fa10 	fmstat
  3d31a4:	aa000002 	bge	3d31b4 <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x574>
  3d31a8:	eeb5ba40 	fcmpzs	s22
  3d31ac:	eef1fa10 	fmstat
  3d31b0:	0afffeb9 	beq	3d2c9c <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x5c>
  3d31b4:	e5973024 	ldr	r3, [r7, #36]
  3d31b8:	e5937004 	ldr	r7, [r3, #4]
  3d31bc:	e3570001 	cmp	r7, #1	; 0x1
  3d31c0:	1afffeb5 	bne	3d2c9c <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x5c>
  3d31c4:	e28d8ffb 	add	r8, sp, #1004	; 0x3ec
  3d31c8:	e1a01004 	mov	r1, r4
  3d31cc:	e1a00008 	mov	r0, r8
  3d31d0:	e5943000 	ldr	r3, [r4]
  3d31d4:	e1a0e00f 	mov	lr, pc
  3d31d8:	e593f06c 	ldr	pc, [r3, #108]
  3d31dc:	e5943000 	ldr	r3, [r4]
  3d31e0:	e1a00004 	mov	r0, r4
  3d31e4:	eef29a04 	fconsts	s19, #36
  3d31e8:	e1a0e00f 	mov	lr, pc
  3d31ec:	e593f0bc 	ldr	pc, [r3, #188]
  3d31f0:	e3a05000 	mov	r5, #0	; 0x0
  3d31f4:	ed5f8aaf 	flds	s17, [pc, #-700]
  3d31f8:	e1a01000 	mov	r1, r0
  3d31fc:	e1a02000 	mov	r2, r0
  3d3200:	e281100c 	add	r1, r1, #12	; 0xc
  3d3204:	e28d0e3e 	add	r0, sp, #992	; 0x3e0
  3d3208:	eb008598 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d320c:	eddd7afa 	flds	s15, [sp, #1000]
  3d3210:	ee787a27 	fadds	s15, s16, s15
  3d3214:	e1a01008 	mov	r1, r8
  3d3218:	e1a00004 	mov	r0, r4
  3d321c:	e28d2ff5 	add	r2, sp, #980	; 0x3d4
  3d3220:	e1a03005 	mov	r3, r5
  3d3224:	e58d5000 	str	r5, [sp]
  3d3228:	e58d5004 	str	r5, [sp, #4]
  3d322c:	edcd8af5 	fsts	s17, [sp, #980]
  3d3230:	edcd8af6 	fsts	s17, [sp, #984]
  3d3234:	e58d7008 	str	r7, [sp, #8]
  3d3238:	e58d500c 	str	r5, [sp, #12]
  3d323c:	e58d5010 	str	r5, [sp, #16]
  3d3240:	e58d5014 	str	r5, [sp, #20]
  3d3244:	e58d5018 	str	r5, [sp, #24]
  3d3248:	ee777aa9 	fadds	s15, s15, s19
  3d324c:	ee777a8b 	fadds	s15, s15, s22
  3d3250:	edcd7af7 	fsts	s15, [sp, #988]
  3d3254:	ebffe5de 	bl	3cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>
  3d3258:	e1500005 	cmp	r0, r5
  3d325c:	0afffe8e 	beq	3d2c9c <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x5c>
  3d3260:	ed5f7acc 	flds	s15, [pc, #-816]
  3d3264:	eeb48ae7 	fcmpes	s16, s15
  3d3268:	eef1fa10 	fmstat
  3d326c:	ca000003 	bgt	3d3280 <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x640>
  3d3270:	ed5f7acf 	flds	s15, [pc, #-828]
  3d3274:	eeb48ae7 	fcmpes	s16, s15
  3d3278:	eef1fa10 	fmstat
  3d327c:	5a0000b4 	bpl	3d3554 <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x914>
  3d3280:	e28d5ff2 	add	r5, sp, #968	; 0x3c8
  3d3284:	e5943000 	ldr	r3, [r4]
  3d3288:	e1a00005 	mov	r0, r5
  3d328c:	e1a01004 	mov	r1, r4
  3d3290:	e1a0e00f 	mov	lr, pc
  3d3294:	e593f06c 	ldr	pc, [r3, #108]
  3d3298:	eef27a04 	fconsts	s15, #36
  3d329c:	e28d8e3b 	add	r8, sp, #944	; 0x3b0
  3d32a0:	e1a01005 	mov	r1, r5
  3d32a4:	e1a00008 	mov	r0, r8
  3d32a8:	e28d2fef 	add	r2, sp, #956	; 0x3bc
  3d32ac:	ed5f8add 	flds	s17, [pc, #-884]
  3d32b0:	edcd8aef 	fsts	s17, [sp, #956]
  3d32b4:	edcd8af0 	fsts	s17, [sp, #960]
  3d32b8:	e28d7fe6 	add	r7, sp, #920	; 0x398
  3d32bc:	e3a05000 	mov	r5, #0	; 0x0
  3d32c0:	e3a0a001 	mov	sl, #1	; 0x1
  3d32c4:	ee787a27 	fadds	s15, s16, s15
  3d32c8:	ee37ba8b 	fadds	s22, s15, s22
  3d32cc:	ed8dbaf1 	fsts	s22, [sp, #964]
  3d32d0:	eb008530 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3d32d4:	ed967a00 	flds	s14, [r6]
  3d32d8:	edd67a01 	flds	s15, [r6, #4]
  3d32dc:	eeb17a47 	fnegs	s14, s14
  3d32e0:	e3002000 	movw	r2, #0	; 0x0
  3d32e4:	e1a00007 	mov	r0, r7
  3d32e8:	e28d1fe9 	add	r1, sp, #932	; 0x3a4
  3d32ec:	e34422a0 	movt	r2, #17056	; 0x42a0
  3d32f0:	ed5f6aed 	flds	s13, [pc, #-948]
  3d32f4:	edcd6aeb 	fsts	s13, [sp, #940]
  3d32f8:	eef17a67 	fnegs	s15, s15
  3d32fc:	ed8d7ae9 	fsts	s14, [sp, #932]
  3d3300:	edcd7aea 	fsts	s15, [sp, #936]
  3d3304:	eb00854c 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3d3308:	e1a01008 	mov	r1, r8
  3d330c:	e1a02007 	mov	r2, r7
  3d3310:	e1a00004 	mov	r0, r4
  3d3314:	e1a03005 	mov	r3, r5
  3d3318:	e58db00c 	str	fp, [sp, #12]
  3d331c:	e58d5000 	str	r5, [sp]
  3d3320:	e98d0420 	stmib	sp, {r5, sl}
  3d3324:	e58d5010 	str	r5, [sp, #16]
  3d3328:	e58d5014 	str	r5, [sp, #20]
  3d332c:	e58d5018 	str	r5, [sp, #24]
  3d3330:	ebffe5a7 	bl	3cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>
  3d3334:	e1500005 	cmp	r0, r5
  3d3338:	0afffe57 	beq	3d2c9c <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x5c>
  3d333c:	e28d7fe3 	add	r7, sp, #908	; 0x38c
  3d3340:	edcd8a0a 	fsts	s17, [sp, #40]
  3d3344:	e1a00007 	mov	r0, r7
  3d3348:	edcd8a0b 	fsts	s17, [sp, #44]
  3d334c:	edcd8a0c 	fsts	s17, [sp, #48]
  3d3350:	e1a01004 	mov	r1, r4
  3d3354:	e5943000 	ldr	r3, [r4]
  3d3358:	e28d8fdd 	add	r8, sp, #884	; 0x374
  3d335c:	e1a0e00f 	mov	lr, pc
  3d3360:	e593f06c 	ldr	pc, [r3, #108]
  3d3364:	e1a01007 	mov	r1, r7
  3d3368:	e1a00008 	mov	r0, r8
  3d336c:	e28d2d0e 	add	r2, sp, #896	; 0x380
  3d3370:	e28d7fd7 	add	r7, sp, #860	; 0x35c
  3d3374:	ed8dbae2 	fsts	s22, [sp, #904]
  3d3378:	edcd8ae0 	fsts	s17, [sp, #896]
  3d337c:	edcd8ae1 	fsts	s17, [sp, #900]
  3d3380:	eb008504 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3d3384:	e3002000 	movw	r2, #0	; 0x0
  3d3388:	e28d9e35 	add	r9, sp, #848	; 0x350
  3d338c:	e1a00007 	mov	r0, r7
  3d3390:	e28d1fda 	add	r1, sp, #872	; 0x368
  3d3394:	e34422a0 	movt	r2, #17056	; 0x42a0
  3d3398:	edd67a01 	flds	s15, [r6, #4]
  3d339c:	edcd7adb 	fsts	s15, [sp, #876]
  3d33a0:	edd67a00 	flds	s15, [r6]
  3d33a4:	edcd8adc 	fsts	s17, [sp, #880]
  3d33a8:	edcd7ada 	fsts	s15, [sp, #872]
  3d33ac:	eb008522 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3d33b0:	e1a01008 	mov	r1, r8
  3d33b4:	e1a02007 	mov	r2, r7
  3d33b8:	e1a00009 	mov	r0, r9
  3d33bc:	eb00852b 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d33c0:	e5943000 	ldr	r3, [r4]
  3d33c4:	e1a00004 	mov	r0, r4
  3d33c8:	e1a0e00f 	mov	lr, pc
  3d33cc:	e593f0bc 	ldr	pc, [r3, #188]
  3d33d0:	e1a01000 	mov	r1, r0
  3d33d4:	e1a02000 	mov	r2, r0
  3d33d8:	e281100c 	add	r1, r1, #12	; 0xc
  3d33dc:	e28d0fd1 	add	r0, sp, #836	; 0x344
  3d33e0:	eb008522 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d33e4:	e1a01009 	mov	r1, r9
  3d33e8:	e1a03005 	mov	r3, r5
  3d33ec:	e1a00004 	mov	r0, r4
  3d33f0:	e28d2fce 	add	r2, sp, #824	; 0x338
  3d33f4:	eddd7ad3 	flds	s15, [sp, #844]
  3d33f8:	e58da008 	str	sl, [sp, #8]
  3d33fc:	edcd7ad0 	fsts	s15, [sp, #832]
  3d3400:	edcd8ace 	fsts	s17, [sp, #824]
  3d3404:	edcd8acf 	fsts	s17, [sp, #828]
  3d3408:	e58d5000 	str	r5, [sp]
  3d340c:	e58d5004 	str	r5, [sp, #4]
  3d3410:	e58d500c 	str	r5, [sp, #12]
  3d3414:	e58d5010 	str	r5, [sp, #16]
  3d3418:	e58d5014 	str	r5, [sp, #20]
  3d341c:	e58d5018 	str	r5, [sp, #24]
  3d3420:	ebffe56b 	bl	3cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>
  3d3424:	e1500005 	cmp	r0, r5
  3d3428:	0afffe1b 	beq	3d2c9c <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x5c>
  3d342c:	e1a00004 	mov	r0, r4
  3d3430:	ee181a10 	fmrs	r1, s16
  3d3434:	e28d2fcb 	add	r2, sp, #812	; 0x32c
  3d3438:	edcd8acd 	fsts	s17, [sp, #820]
  3d343c:	edd67a00 	flds	s15, [r6]
  3d3440:	edcd7acb 	fsts	s15, [sp, #812]
  3d3444:	edd67a01 	flds	s15, [r6, #4]
  3d3448:	edcd7acc 	fsts	s15, [sp, #816]
  3d344c:	eb06b567 	bl	5809f0 <_ZN9Character5climbEfN6glitch4core8vector3dIfEE>
  3d3450:	eafffe11 	b	3d2c9c <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x5c>
  3d3454:	eef77a00 	fconsts	s15, #112
  3d3458:	edcd8a0a 	fsts	s17, [sp, #40]
  3d345c:	edcd8a0b 	fsts	s17, [sp, #44]
  3d3460:	edcd8a0c 	fsts	s17, [sp, #48]
  3d3464:	e28d8e47 	add	r8, sp, #1136	; 0x470
  3d3468:	e28d5e45 	add	r5, sp, #1104	; 0x450
  3d346c:	e288800c 	add	r8, r8, #12	; 0xc
  3d3470:	e2855008 	add	r5, r5, #8	; 0x8
  3d3474:	edcd7a0d 	fsts	s15, [sp, #52]
  3d3478:	eb04b849 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3d347c:	e1a01000 	mov	r1, r0
  3d3480:	e1a00008 	mov	r0, r8
  3d3484:	eb04bb33 	bl	502158 <_ZNK13CameraManager9getLookAtEv>
  3d3488:	eb04b845 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3d348c:	eb04bb11 	bl	5020d8 <_ZNK13CameraManager11getPositionEv>
  3d3490:	e1a01008 	mov	r1, r8
  3d3494:	e1a02000 	mov	r2, r0
  3d3498:	e1a00005 	mov	r0, r5
  3d349c:	eb0084f3 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d34a0:	e1a00005 	mov	r0, r5
  3d34a4:	ee183a90 	fmrs	r3, s17
  3d34a8:	e58d3460 	str	r3, [sp, #1120]
  3d34ac:	eb0084c9 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3d34b0:	eef67a00 	fconsts	s15, #96
  3d34b4:	e51f35bc 	ldr	r3, [pc, #-1468]	; 3d2f00 <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x2c0>
  3d34b8:	ed96ca01 	flds	s24, [r6, #4]
  3d34bc:	edd6ca00 	flds	s25, [r6]
  3d34c0:	e79f3003 	ldr	r3, [pc, r3]
  3d34c4:	e5933000 	ldr	r3, [r3]
  3d34c8:	e2833eba 	add	r3, r3, #2976	; 0xba0
  3d34cc:	ed937a00 	flds	s14, [r3]
  3d34d0:	ee279a27 	fmuls	s18, s14, s15
  3d34d4:	ee190a10 	fmrs	r0, s18
  3d34d8:	eeb1ca4c 	fnegs	s24, s24
  3d34dc:	ebfe7759 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  3d34e0:	eef1ca6c 	fnegs	s25, s25
  3d34e4:	ee080a10 	fmsr	s16, r0
  3d34e8:	ee190a10 	fmrs	r0, s18
  3d34ec:	ebfe7668 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  3d34f0:	ee687a28 	fmuls	s15, s16, s17
  3d34f4:	e28d1028 	add	r1, sp, #40	; 0x28
  3d34f8:	e1a02005 	mov	r2, r5
  3d34fc:	ed8d8a0c 	fsts	s16, [sp, #48]
  3d3500:	edcd7a0b 	fsts	s15, [sp, #44]
  3d3504:	edcd7a0a 	fsts	s15, [sp, #40]
  3d3508:	e58d0034 	str	r0, [sp, #52]
  3d350c:	e28d0e47 	add	r0, sp, #1136	; 0x470
  3d3510:	ebfed76c 	bl	3892c8 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  3d3514:	e28dce47 	add	ip, sp, #1136	; 0x470
  3d3518:	e28cc004 	add	ip, ip, #4	; 0x4
  3d351c:	eddc7a00 	flds	s15, [ip]
  3d3520:	ee6c7a27 	fmuls	s15, s24, s15
  3d3524:	e28d1e47 	add	r1, sp, #1136	; 0x470
  3d3528:	ed917a00 	flds	s14, [r1]
  3d352c:	e28d3e47 	add	r3, sp, #1136	; 0x470
  3d3530:	e2833008 	add	r3, r3, #8	; 0x8
  3d3534:	ee4c7a87 	fmacs	s15, s25, s14
  3d3538:	ed937a00 	flds	s14, [r3]
  3d353c:	ee477a28 	fmacs	s15, s14, s17
  3d3540:	ed9f7a85 	flds	s14, [pc, #532]
  3d3544:	eef47ac7 	fcmpes	s15, s14
  3d3548:	eef1fa10 	fmstat
  3d354c:	dafffdd2 	ble	3d2c9c <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x5c>
  3d3550:	eafffe98 	b	3d2fb8 <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x378>
  3d3554:	e28d9e32 	add	r9, sp, #800	; 0x320
  3d3558:	e28d8fc2 	add	r8, sp, #776	; 0x308
  3d355c:	e1a00009 	mov	r0, r9
  3d3560:	e1a01004 	mov	r1, r4
  3d3564:	e5943000 	ldr	r3, [r4]
  3d3568:	e28dae2f 	add	sl, sp, #752	; 0x2f0
  3d356c:	e1a0e00f 	mov	lr, pc
  3d3570:	e593f06c 	ldr	pc, [r3, #108]
  3d3574:	e1a01009 	mov	r1, r9
  3d3578:	e1a00008 	mov	r0, r8
  3d357c:	e28d2fc5 	add	r2, sp, #788	; 0x314
  3d3580:	e28d3fb3 	add	r3, sp, #716	; 0x2cc
  3d3584:	edcdbac7 	fsts	s23, [sp, #796]
  3d3588:	e58d3020 	str	r3, [sp, #32]
  3d358c:	edcd8ac5 	fsts	s17, [sp, #788]
  3d3590:	edcd8ac6 	fsts	s17, [sp, #792]
  3d3594:	eb00847f 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3d3598:	e3002000 	movw	r2, #0	; 0x0
  3d359c:	e28d9fb9 	add	r9, sp, #740	; 0x2e4
  3d35a0:	e1a0000a 	mov	r0, sl
  3d35a4:	e28d1fbf 	add	r1, sp, #764	; 0x2fc
  3d35a8:	e3442348 	movt	r2, #17224	; 0x4348
  3d35ac:	e28dce45 	add	ip, sp, #1104	; 0x450
  3d35b0:	edd67a01 	flds	s15, [r6, #4]
  3d35b4:	e28cc008 	add	ip, ip, #8	; 0x8
  3d35b8:	edcd7ac0 	fsts	s15, [sp, #768]
  3d35bc:	edd67a00 	flds	s15, [r6]
  3d35c0:	e58dc024 	str	ip, [sp, #36]
  3d35c4:	edcd7abf 	fsts	s15, [sp, #764]
  3d35c8:	edcd8ac1 	fsts	s17, [sp, #772]
  3d35cc:	eb00849a 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3d35d0:	e1a01008 	mov	r1, r8
  3d35d4:	e1a0200a 	mov	r2, sl
  3d35d8:	e1a00009 	mov	r0, r9
  3d35dc:	eb0084a3 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d35e0:	e3002000 	movw	r2, #0	; 0x0
  3d35e4:	e59d0020 	ldr	r0, [sp, #32]
  3d35e8:	e28d1fb6 	add	r1, sp, #728	; 0x2d8
  3d35ec:	e3442315 	movt	r2, #17173	; 0x4315
  3d35f0:	edcd8ab8 	fsts	s17, [sp, #736]
  3d35f4:	edd67a01 	flds	s15, [r6, #4]
  3d35f8:	edcd7ab7 	fsts	s15, [sp, #732]
  3d35fc:	edd67a00 	flds	s15, [r6]
  3d3600:	edcd7ab6 	fsts	s15, [sp, #728]
  3d3604:	eb00848c 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3d3608:	e59de024 	ldr	lr, [sp, #36]
  3d360c:	e1a01009 	mov	r1, r9
  3d3610:	e59d2020 	ldr	r2, [sp, #32]
  3d3614:	e1a00004 	mov	r0, r4
  3d3618:	e1a03005 	mov	r3, r5
  3d361c:	e58d5000 	str	r5, [sp]
  3d3620:	e98d40a0 	stmib	sp, {r5, r7, lr}
  3d3624:	e58d5010 	str	r5, [sp, #16]
  3d3628:	e58d5014 	str	r5, [sp, #20]
  3d362c:	e58d5018 	str	r5, [sp, #24]
  3d3630:	ebffe4e7 	bl	3cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>
  3d3634:	e2508000 	subs	r8, r0, #0	; 0x0
  3d3638:	0a00004c 	beq	3d3770 <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0xb30>
  3d363c:	ee789a29 	fadds	s19, s16, s19
  3d3640:	e28d8e11 	add	r8, sp, #272	; 0x110
  3d3644:	e1a00008 	mov	r0, r8
  3d3648:	edcd8a0a 	fsts	s17, [sp, #40]
  3d364c:	edcd8a0b 	fsts	s17, [sp, #44]
  3d3650:	edcd8a0c 	fsts	s17, [sp, #48]
  3d3654:	e1a01004 	mov	r1, r4
  3d3658:	e5943000 	ldr	r3, [r4]
  3d365c:	e28da0f8 	add	sl, sp, #248	; 0xf8
  3d3660:	e1a0e00f 	mov	lr, pc
  3d3664:	e593f06c 	ldr	pc, [r3, #108]
  3d3668:	e1a01008 	mov	r1, r8
  3d366c:	e1a0000a 	mov	r0, sl
  3d3670:	e28d2f41 	add	r2, sp, #260	; 0x104
  3d3674:	e28d80e0 	add	r8, sp, #224	; 0xe0
  3d3678:	edcd8a41 	fsts	s17, [sp, #260]
  3d367c:	edcd8a42 	fsts	s17, [sp, #264]
  3d3680:	e28d90d4 	add	r9, sp, #212	; 0xd4
  3d3684:	ee39ba8b 	fadds	s22, s19, s22
  3d3688:	ed8dba43 	fsts	s22, [sp, #268]
  3d368c:	eb008441 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3d3690:	e3002000 	movw	r2, #0	; 0x0
  3d3694:	e1a00008 	mov	r0, r8
  3d3698:	e28d10ec 	add	r1, sp, #236	; 0xec
  3d369c:	e34422a0 	movt	r2, #17056	; 0x42a0
  3d36a0:	edd67a01 	flds	s15, [r6, #4]
  3d36a4:	edcd7a3c 	fsts	s15, [sp, #240]
  3d36a8:	edd67a00 	flds	s15, [r6]
  3d36ac:	edcd8a3d 	fsts	s17, [sp, #244]
  3d36b0:	edcd7a3b 	fsts	s15, [sp, #236]
  3d36b4:	eb008460 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3d36b8:	e1a0100a 	mov	r1, sl
  3d36bc:	e1a02008 	mov	r2, r8
  3d36c0:	e1a00009 	mov	r0, r9
  3d36c4:	eb008469 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d36c8:	e5943000 	ldr	r3, [r4]
  3d36cc:	e1a00004 	mov	r0, r4
  3d36d0:	e1a0e00f 	mov	lr, pc
  3d36d4:	e593f0bc 	ldr	pc, [r3, #188]
  3d36d8:	e1a01000 	mov	r1, r0
  3d36dc:	e1a02000 	mov	r2, r0
  3d36e0:	e281100c 	add	r1, r1, #12	; 0xc
  3d36e4:	e28d00c8 	add	r0, sp, #200	; 0xc8
  3d36e8:	eb008460 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d36ec:	e1a01009 	mov	r1, r9
  3d36f0:	e1a03005 	mov	r3, r5
  3d36f4:	e1a00004 	mov	r0, r4
  3d36f8:	e28d20bc 	add	r2, sp, #188	; 0xbc
  3d36fc:	eddd7a34 	flds	s15, [sp, #208]
  3d3700:	e58d7008 	str	r7, [sp, #8]
  3d3704:	edcd7a31 	fsts	s15, [sp, #196]
  3d3708:	edcd8a2f 	fsts	s17, [sp, #188]
  3d370c:	edcd8a30 	fsts	s17, [sp, #192]
  3d3710:	e58d5000 	str	r5, [sp]
  3d3714:	e58d5004 	str	r5, [sp, #4]
  3d3718:	e58d500c 	str	r5, [sp, #12]
  3d371c:	e58d5010 	str	r5, [sp, #16]
  3d3720:	e58d5014 	str	r5, [sp, #20]
  3d3724:	e58d5018 	str	r5, [sp, #24]
  3d3728:	ebffe4a9 	bl	3cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>
  3d372c:	e3500000 	cmp	r0, #0	; 0x0
  3d3730:	0afffd59 	beq	3d2c9c <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x5c>
  3d3734:	e1a00004 	mov	r0, r4
  3d3738:	ee181a10 	fmrs	r1, s16
  3d373c:	e28d20b0 	add	r2, sp, #176	; 0xb0
  3d3740:	edcd8a2e 	fsts	s17, [sp, #184]
  3d3744:	edd67a00 	flds	s15, [r6]
  3d3748:	edcd7a2c 	fsts	s15, [sp, #176]
  3d374c:	edd67a01 	flds	s15, [r6, #4]
  3d3750:	edcd7a2d 	fsts	s15, [sp, #180]
  3d3754:	eb06b4a5 	bl	5809f0 <_ZN9Character5climbEfN6glitch4core8vector3dIfEE>
  3d3758:	eafffd4f 	b	3d2c9c <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x5c>
  3d375c:	3f34fdf4 	.word	0x3f34fdf4
  3d3760:	80000000 	.word	0x80000000
  3d3764:	463d1000 	.word	0x463d1000
  3d3768:	00000000 	.word	0x00000000
  3d376c:	42f00000 	.word	0x42f00000
  3d3770:	e28dad0b 	add	sl, sp, #704	; 0x2c0
  3d3774:	e5943000 	ldr	r3, [r4]
  3d3778:	e1a01004 	mov	r1, r4
  3d377c:	e1a0000a 	mov	r0, sl
  3d3780:	e1a0e00f 	mov	lr, pc
  3d3784:	e593f06c 	ldr	pc, [r3, #108]
  3d3788:	eef37a0e 	fconsts	s15, #62
  3d378c:	edd66a01 	flds	s13, [r6, #4]
  3d3790:	ed967a00 	flds	s14, [r6]
  3d3794:	e28d5faa 	add	r5, sp, #680	; 0x2a8
  3d3798:	e1a0100a 	mov	r1, sl
  3d379c:	e1a00005 	mov	r0, r5
  3d37a0:	e28d2fad 	add	r2, sp, #692	; 0x2b4
  3d37a4:	edcddaaf 	fsts	s27, [sp, #700]
  3d37a8:	ee277a27 	fmuls	s14, s14, s15
  3d37ac:	ee667aa7 	fmuls	s15, s13, s15
  3d37b0:	ed8d7aad 	fsts	s14, [sp, #692]
  3d37b4:	edcd7aae 	fsts	s15, [sp, #696]
  3d37b8:	eb00842c 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d37bc:	e59d1024 	ldr	r1, [sp, #36]
  3d37c0:	e1a02005 	mov	r2, r5
  3d37c4:	e28d0fa7 	add	r0, sp, #668	; 0x29c
  3d37c8:	eb008428 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d37cc:	eddd6aa8 	flds	s13, [sp, #672]
  3d37d0:	ee269aa6 	fmuls	s18, s13, s13
  3d37d4:	ed9d7aa7 	flds	s14, [sp, #668]
  3d37d8:	eddd7aa9 	flds	s15, [sp, #676]
  3d37dc:	ee079a07 	fmacs	s18, s14, s14
  3d37e0:	ee079aa7 	fmacs	s18, s15, s15
  3d37e4:	eef37a09 	fconsts	s15, #57
  3d37e8:	eeb49ae7 	fcmpes	s18, s15
  3d37ec:	eef1fa10 	fmstat
  3d37f0:	dafffd29 	ble	3d2c9c <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x5c>
  3d37f4:	ee789a29 	fadds	s19, s16, s19
  3d37f8:	e28d5e29 	add	r5, sp, #656	; 0x290
  3d37fc:	e1a00005 	mov	r0, r5
  3d3800:	edcd8a0a 	fsts	s17, [sp, #40]
  3d3804:	edcd8a0b 	fsts	s17, [sp, #44]
  3d3808:	edcd8a0c 	fsts	s17, [sp, #48]
  3d380c:	e1a01004 	mov	r1, r4
  3d3810:	e5943000 	ldr	r3, [r4]
  3d3814:	e28daf9e 	add	sl, sp, #632	; 0x278
  3d3818:	e1a0e00f 	mov	lr, pc
  3d381c:	e593f06c 	ldr	pc, [r3, #108]
  3d3820:	e1a01005 	mov	r1, r5
  3d3824:	e1a0000a 	mov	r0, sl
  3d3828:	e28d2fa1 	add	r2, sp, #644	; 0x284
  3d382c:	edcd8aa1 	fsts	s17, [sp, #644]
  3d3830:	edcd8aa2 	fsts	s17, [sp, #648]
  3d3834:	e28d5e26 	add	r5, sp, #608	; 0x260
  3d3838:	ee39ba8b 	fadds	s22, s19, s22
  3d383c:	ed8dbaa3 	fsts	s22, [sp, #652]
  3d3840:	eb0083d4 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3d3844:	ed967a00 	flds	s14, [r6]
  3d3848:	edd67a01 	flds	s15, [r6, #4]
  3d384c:	eeb17a47 	fnegs	s14, s14
  3d3850:	e3002000 	movw	r2, #0	; 0x0
  3d3854:	e1a00005 	mov	r0, r5
  3d3858:	e28d1f9b 	add	r1, sp, #620	; 0x26c
  3d385c:	e3442348 	movt	r2, #17224	; 0x4348
  3d3860:	ed5f6a42 	flds	s13, [pc, #-264]
  3d3864:	edcd6a9d 	fsts	s13, [sp, #628]
  3d3868:	eef17a67 	fnegs	s15, s15
  3d386c:	ed8d7a9b 	fsts	s14, [sp, #620]
  3d3870:	edcd7a9c 	fsts	s15, [sp, #624]
  3d3874:	eb0083f0 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3d3878:	e1a02005 	mov	r2, r5
  3d387c:	e1a0100a 	mov	r1, sl
  3d3880:	e1a00004 	mov	r0, r4
  3d3884:	e1a03008 	mov	r3, r8
  3d3888:	e58d8000 	str	r8, [sp]
  3d388c:	e58d8004 	str	r8, [sp, #4]
  3d3890:	e58d7008 	str	r7, [sp, #8]
  3d3894:	e58db00c 	str	fp, [sp, #12]
  3d3898:	e58d8010 	str	r8, [sp, #16]
  3d389c:	e58d8014 	str	r8, [sp, #20]
  3d38a0:	e58d8018 	str	r8, [sp, #24]
  3d38a4:	ebffe44a 	bl	3cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>
  3d38a8:	e2505000 	subs	r5, r0, #0	; 0x0
  3d38ac:	0a000049 	beq	3d39d8 <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0xd98>
  3d38b0:	ed5f7a55 	flds	s15, [pc, #-340]
  3d38b4:	eeb49ae7 	fcmpes	s18, s15
  3d38b8:	eef1fa10 	fmstat
  3d38bc:	9a000088 	bls	3d3ae4 <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0xea4>
  3d38c0:	e28d5f7a 	add	r5, sp, #488	; 0x1e8
  3d38c4:	e5943000 	ldr	r3, [r4]
  3d38c8:	e1a00005 	mov	r0, r5
  3d38cc:	e1a01004 	mov	r1, r4
  3d38d0:	e28d8e1d 	add	r8, sp, #464	; 0x1d0
  3d38d4:	e1a0e00f 	mov	lr, pc
  3d38d8:	e593f06c 	ldr	pc, [r3, #108]
  3d38dc:	e1a01005 	mov	r1, r5
  3d38e0:	e1a00008 	mov	r0, r8
  3d38e4:	e28d2f77 	add	r2, sp, #476	; 0x1dc
  3d38e8:	ed5f8a62 	flds	s17, [pc, #-392]
  3d38ec:	e28d7f6e 	add	r7, sp, #440	; 0x1b8
  3d38f0:	ed8dda79 	fsts	s26, [sp, #484]
  3d38f4:	edcd8a77 	fsts	s17, [sp, #476]
  3d38f8:	edcd8a78 	fsts	s17, [sp, #480]
  3d38fc:	eb0083a5 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3d3900:	e3002000 	movw	r2, #0	; 0x0
  3d3904:	e28d5f6b 	add	r5, sp, #428	; 0x1ac
  3d3908:	e1a00007 	mov	r0, r7
  3d390c:	e28d1f71 	add	r1, sp, #452	; 0x1c4
  3d3910:	e34422a0 	movt	r2, #17056	; 0x42a0
  3d3914:	edd67a01 	flds	s15, [r6, #4]
  3d3918:	edcd7a72 	fsts	s15, [sp, #456]
  3d391c:	edd67a00 	flds	s15, [r6]
  3d3920:	edcd8a73 	fsts	s17, [sp, #460]
  3d3924:	edcd7a71 	fsts	s15, [sp, #452]
  3d3928:	eb0083c3 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3d392c:	e1a01008 	mov	r1, r8
  3d3930:	e1a02007 	mov	r2, r7
  3d3934:	e1a00005 	mov	r0, r5
  3d3938:	eb0083cc 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d393c:	e5943000 	ldr	r3, [r4]
  3d3940:	e1a00004 	mov	r0, r4
  3d3944:	e1a0e00f 	mov	lr, pc
  3d3948:	e593f0bc 	ldr	pc, [r3, #188]
  3d394c:	e1a01000 	mov	r1, r0
  3d3950:	e1a02000 	mov	r2, r0
  3d3954:	e281100c 	add	r1, r1, #12	; 0xc
  3d3958:	e28d0e1a 	add	r0, sp, #416	; 0x1a0
  3d395c:	eb0083c3 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d3960:	e3a0c000 	mov	ip, #0	; 0x0
  3d3964:	e1a01005 	mov	r1, r5
  3d3968:	e1a0300c 	mov	r3, ip
  3d396c:	e1a00004 	mov	r0, r4
  3d3970:	e28d2f65 	add	r2, sp, #404	; 0x194
  3d3974:	eddd7a6a 	flds	s15, [sp, #424]
  3d3978:	e3a0e001 	mov	lr, #1	; 0x1
  3d397c:	edcd7a67 	fsts	s15, [sp, #412]
  3d3980:	edcd8a65 	fsts	s17, [sp, #404]
  3d3984:	e58de008 	str	lr, [sp, #8]
  3d3988:	edcd8a66 	fsts	s17, [sp, #408]
  3d398c:	e58dc000 	str	ip, [sp]
  3d3990:	e58dc004 	str	ip, [sp, #4]
  3d3994:	e58dc00c 	str	ip, [sp, #12]
  3d3998:	e58dc010 	str	ip, [sp, #16]
  3d399c:	e58dc014 	str	ip, [sp, #20]
  3d39a0:	e58dc018 	str	ip, [sp, #24]
  3d39a4:	ebffe40a 	bl	3cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>
  3d39a8:	e3500000 	cmp	r0, #0	; 0x0
  3d39ac:	0afffcba 	beq	3d2c9c <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x5c>
  3d39b0:	e1a00004 	mov	r0, r4
  3d39b4:	ee181a10 	fmrs	r1, s16
  3d39b8:	e28d2f62 	add	r2, sp, #392	; 0x188
  3d39bc:	edcd8a64 	fsts	s17, [sp, #400]
  3d39c0:	edd67a00 	flds	s15, [r6]
  3d39c4:	edcd7a62 	fsts	s15, [sp, #392]
  3d39c8:	edd67a01 	flds	s15, [r6, #4]
  3d39cc:	edcd7a63 	fsts	s15, [sp, #396]
  3d39d0:	eb06b406 	bl	5809f0 <_ZN9Character5climbEfN6glitch4core8vector3dIfEE>
  3d39d4:	eafffcb0 	b	3d2c9c <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x5c>
  3d39d8:	e28d9f5f 	add	r9, sp, #380	; 0x17c
  3d39dc:	e5943000 	ldr	r3, [r4]
  3d39e0:	e1a00009 	mov	r0, r9
  3d39e4:	e1a01004 	mov	r1, r4
  3d39e8:	e28daf59 	add	sl, sp, #356	; 0x164
  3d39ec:	e1a0e00f 	mov	lr, pc
  3d39f0:	e593f06c 	ldr	pc, [r3, #108]
  3d39f4:	e1a01009 	mov	r1, r9
  3d39f8:	e1a0000a 	mov	r0, sl
  3d39fc:	e28d2e17 	add	r2, sp, #368	; 0x170
  3d3a00:	e28d8f53 	add	r8, sp, #332	; 0x14c
  3d3a04:	ed8dda5e 	fsts	s26, [sp, #376]
  3d3a08:	edcd8a5c 	fsts	s17, [sp, #368]
  3d3a0c:	edcd8a5d 	fsts	s17, [sp, #372]
  3d3a10:	eb008360 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3d3a14:	e3002000 	movw	r2, #0	; 0x0
  3d3a18:	e28d9d05 	add	r9, sp, #320	; 0x140
  3d3a1c:	e1a00008 	mov	r0, r8
  3d3a20:	e28d1f56 	add	r1, sp, #344	; 0x158
  3d3a24:	e34422a0 	movt	r2, #17056	; 0x42a0
  3d3a28:	edd67a01 	flds	s15, [r6, #4]
  3d3a2c:	edcd7a57 	fsts	s15, [sp, #348]
  3d3a30:	edd67a00 	flds	s15, [r6]
  3d3a34:	edcd8a58 	fsts	s17, [sp, #352]
  3d3a38:	edcd7a56 	fsts	s15, [sp, #344]
  3d3a3c:	eb00837e 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3d3a40:	e1a0100a 	mov	r1, sl
  3d3a44:	e1a02008 	mov	r2, r8
  3d3a48:	e1a00009 	mov	r0, r9
  3d3a4c:	eb008387 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d3a50:	e5943000 	ldr	r3, [r4]
  3d3a54:	e1a00004 	mov	r0, r4
  3d3a58:	e1a0e00f 	mov	lr, pc
  3d3a5c:	e593f0bc 	ldr	pc, [r3, #188]
  3d3a60:	e1a01000 	mov	r1, r0
  3d3a64:	e1a02000 	mov	r2, r0
  3d3a68:	e281100c 	add	r1, r1, #12	; 0xc
  3d3a6c:	e28d0f4d 	add	r0, sp, #308	; 0x134
  3d3a70:	eb00837e 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d3a74:	e1a01009 	mov	r1, r9
  3d3a78:	e1a03005 	mov	r3, r5
  3d3a7c:	e1a00004 	mov	r0, r4
  3d3a80:	e28d2f4a 	add	r2, sp, #296	; 0x128
  3d3a84:	eddd7a4f 	flds	s15, [sp, #316]
  3d3a88:	e58d7008 	str	r7, [sp, #8]
  3d3a8c:	edcd7a4c 	fsts	s15, [sp, #304]
  3d3a90:	edcd8a4a 	fsts	s17, [sp, #296]
  3d3a94:	edcd8a4b 	fsts	s17, [sp, #300]
  3d3a98:	e58d5000 	str	r5, [sp]
  3d3a9c:	e58d5004 	str	r5, [sp, #4]
  3d3aa0:	e58d500c 	str	r5, [sp, #12]
  3d3aa4:	e58d5010 	str	r5, [sp, #16]
  3d3aa8:	e58d5014 	str	r5, [sp, #20]
  3d3aac:	e58d5018 	str	r5, [sp, #24]
  3d3ab0:	ebffe3c7 	bl	3cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>
  3d3ab4:	e3500000 	cmp	r0, #0	; 0x0
  3d3ab8:	0afffc77 	beq	3d2c9c <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x5c>
  3d3abc:	e1a00004 	mov	r0, r4
  3d3ac0:	ee181a10 	fmrs	r1, s16
  3d3ac4:	e28d2f47 	add	r2, sp, #284	; 0x11c
  3d3ac8:	edcd8a49 	fsts	s17, [sp, #292]
  3d3acc:	edd67a00 	flds	s15, [r6]
  3d3ad0:	edcd7a47 	fsts	s15, [sp, #284]
  3d3ad4:	edd67a01 	flds	s15, [r6, #4]
  3d3ad8:	edcd7a48 	fsts	s15, [sp, #288]
  3d3adc:	eb06b3c3 	bl	5809f0 <_ZN9Character5climbEfN6glitch4core8vector3dIfEE>
  3d3ae0:	eafffc6d 	b	3d2c9c <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x5c>
  3d3ae4:	e28d5f95 	add	r5, sp, #596	; 0x254
  3d3ae8:	e5943000 	ldr	r3, [r4]
  3d3aec:	e1a00005 	mov	r0, r5
  3d3af0:	e1a01004 	mov	r1, r4
  3d3af4:	e28daf8f 	add	sl, sp, #572	; 0x23c
  3d3af8:	e1a0e00f 	mov	lr, pc
  3d3afc:	e593f06c 	ldr	pc, [r3, #108]
  3d3b00:	e1a01005 	mov	r1, r5
  3d3b04:	e1a0000a 	mov	r0, sl
  3d3b08:	e28d2f92 	add	r2, sp, #584	; 0x248
  3d3b0c:	ed5f7aea 	flds	s15, [pc, #-936]
  3d3b10:	e28d9f89 	add	r9, sp, #548	; 0x224
  3d3b14:	edcd7a94 	fsts	s15, [sp, #592]
  3d3b18:	edcd8a92 	fsts	s17, [sp, #584]
  3d3b1c:	edcd8a93 	fsts	s17, [sp, #588]
  3d3b20:	eb00831c 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3d3b24:	e3002000 	movw	r2, #0	; 0x0
  3d3b28:	e28d5f86 	add	r5, sp, #536	; 0x218
  3d3b2c:	e1a00009 	mov	r0, r9
  3d3b30:	e28d1e23 	add	r1, sp, #560	; 0x230
  3d3b34:	e3442348 	movt	r2, #17224	; 0x4348
  3d3b38:	edd67a01 	flds	s15, [r6, #4]
  3d3b3c:	edcd7a8d 	fsts	s15, [sp, #564]
  3d3b40:	edd67a00 	flds	s15, [r6]
  3d3b44:	edcd8a8e 	fsts	s17, [sp, #568]
  3d3b48:	edcd7a8c 	fsts	s15, [sp, #560]
  3d3b4c:	eb00833a 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3d3b50:	e1a0100a 	mov	r1, sl
  3d3b54:	e1a02009 	mov	r2, r9
  3d3b58:	e1a00005 	mov	r0, r5
  3d3b5c:	eb008343 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d3b60:	e1a01005 	mov	r1, r5
  3d3b64:	e1a03008 	mov	r3, r8
  3d3b68:	e1a00004 	mov	r0, r4
  3d3b6c:	e28d2f83 	add	r2, sp, #524	; 0x20c
  3d3b70:	eddf7a23 	flds	s15, [pc, #140]
  3d3b74:	edcd8a84 	fsts	s17, [sp, #528]
  3d3b78:	e58d7008 	str	r7, [sp, #8]
  3d3b7c:	e58db00c 	str	fp, [sp, #12]
  3d3b80:	edcd7a85 	fsts	s15, [sp, #532]
  3d3b84:	edcd8a83 	fsts	s17, [sp, #524]
  3d3b88:	e88d0180 	stm	sp, {r7, r8}
  3d3b8c:	e58d8010 	str	r8, [sp, #16]
  3d3b90:	e58d8014 	str	r8, [sp, #20]
  3d3b94:	e58d8018 	str	r8, [sp, #24]
  3d3b98:	ebffe38d 	bl	3cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>
  3d3b9c:	e3500000 	cmp	r0, #0	; 0x0
  3d3ba0:	1affff46 	bne	3d38c0 <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0xc80>
  3d3ba4:	e5943000 	ldr	r3, [r4]
  3d3ba8:	e28d0c02 	add	r0, sp, #512	; 0x200
  3d3bac:	e1a01004 	mov	r1, r4
  3d3bb0:	e1a0e00f 	mov	lr, pc
  3d3bb4:	e593f06c 	ldr	pc, [r3, #108]
  3d3bb8:	eef37a04 	fconsts	s15, #52
  3d3bbc:	ed9d7a82 	flds	s14, [sp, #520]
  3d3bc0:	ee377a27 	fadds	s14, s14, s15
  3d3bc4:	eddd7a0c 	flds	s15, [sp, #48]
  3d3bc8:	eeb47ae7 	fcmpes	s14, s15
  3d3bcc:	eef1fa10 	fmstat
  3d3bd0:	daffff3a 	ble	3d38c0 <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0xc80>
  3d3bd4:	e1a00004 	mov	r0, r4
  3d3bd8:	ee181a10 	fmrs	r1, s16
  3d3bdc:	ee192a10 	fmrs	r2, s18
  3d3be0:	e28d3f7d 	add	r3, sp, #500	; 0x1f4
  3d3be4:	edd67a00 	flds	s15, [r6]
  3d3be8:	edcd7a7d 	fsts	s15, [sp, #500]
  3d3bec:	edd67a01 	flds	s15, [r6, #4]
  3d3bf0:	edcd7a7e 	fsts	s15, [sp, #504]
  3d3bf4:	eddf7a03 	flds	s15, [pc, #12]
  3d3bf8:	edcd7a7f 	fsts	s15, [sp, #508]
  3d3bfc:	eb06b351 	bl	580948 <_ZN9Character6hurdleEffN6glitch4core8vector3dIfEE>
  3d3c00:	eafffc25 	b	3d2c9c <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_+0x5c>
  3d3c04:	c3340000 	.word	0xc3340000
  3d3c08:	00000000 	.word	0x00000000

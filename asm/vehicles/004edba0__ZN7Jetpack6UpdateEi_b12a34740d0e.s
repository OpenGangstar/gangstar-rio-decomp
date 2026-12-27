/* _ZN7Jetpack6UpdateEi
 * Jetpack::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16108
 * Address: 0x004edba0  Size: 0x49c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 16108
 * Status: analysis listing
 */

004edba0 <_ZN7Jetpack6UpdateEi>:
  4edba0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4edba4:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4edba8:	e59035dc 	ldr	r3, [r0, #1500]
  4edbac:	ee073a90 	fmsr	s15, r3
  4edbb0:	eef87ae7 	fsitos	s15, s15
  4edbb4:	e59f53a0 	ldr	r5, [pc, #928]	; 4edf5c <_ZN7Jetpack6UpdateEi+0x3bc>
  4edbb8:	e24dd080 	sub	sp, sp, #128	; 0x80
  4edbbc:	e1a04000 	mov	r4, r0
  4edbc0:	e08f5005 	add	r5, pc, r5
  4edbc4:	e1a06001 	mov	r6, r1
  4edbc8:	eef57ac0 	fcmpezs	s15
  4edbcc:	eef1fa10 	fmstat
  4edbd0:	8a00000c 	bhi	4edc08 <_ZN7Jetpack6UpdateEi+0x68>
  4edbd4:	e2803d22 	add	r3, r0, #2176	; 0x880
  4edbd8:	ed9f7ade 	flds	s14, [pc, #888]
  4edbdc:	e2833004 	add	r3, r3, #4	; 0x4
  4edbe0:	edd37a00 	flds	s15, [r3]
  4edbe4:	eef47ac7 	fcmpes	s15, s14
  4edbe8:	eef1fa10 	fmstat
  4edbec:	cef07a47 	fcpysgt	s15, s14
  4edbf0:	da0000b5 	ble	4edecc <_ZN7Jetpack6UpdateEi+0x32c>
  4edbf4:	ee173a90 	fmrs	r3, s15
  4edbf8:	eddf7ae8 	flds	s15, [pc, #928]
  4edbfc:	e5843884 	str	r3, [r4, #2180]
  4edc00:	ee173a90 	fmrs	r3, s15
  4edc04:	e5843888 	str	r3, [r4, #2184]
  4edc08:	ee076a90 	fmsr	s15, r6
  4edc0c:	eeb88ae7 	fsitos	s16, s15
  4edc10:	e1a00004 	mov	r0, r4
  4edc14:	e1a01006 	mov	r1, r6
  4edc18:	eb04cf23 	bl	6218ac <_ZN7Vehicle6UpdateEi>
  4edc1c:	e1a00004 	mov	r0, r4
  4edc20:	ee181a10 	fmrs	r1, s16
  4edc24:	eb000b75 	bl	4f0a00 <_ZN7Jetpack10updateLeanEf>
  4edc28:	e1a00004 	mov	r0, r4
  4edc2c:	ee181a10 	fmrs	r1, s16
  4edc30:	eb000101 	bl	4ee03c <_ZN7Jetpack19updateReactorLightsEf>
  4edc34:	e59f3324 	ldr	r3, [pc, #804]	; 4edf60 <_ZN7Jetpack6UpdateEi+0x3c0>
  4edc38:	e7958003 	ldr	r8, [r5, r3]
  4edc3c:	e5987000 	ldr	r7, [r8]
  4edc40:	e3570000 	cmp	r7, #0	; 0x0
  4edc44:	0a0000b6 	beq	4edf24 <_ZN7Jetpack6UpdateEi+0x384>
  4edc48:	e5943874 	ldr	r3, [r4, #2164]
  4edc4c:	e3730001 	cmn	r3, #1	; 0x1
  4edc50:	0a000003 	beq	4edc64 <_ZN7Jetpack6UpdateEi+0xc4>
  4edc54:	e0663003 	rsb	r3, r6, r3
  4edc58:	e5843874 	str	r3, [r4, #2164]
  4edc5c:	e3530000 	cmp	r3, #0	; 0x0
  4edc60:	ba0000cf 	blt	4edfa4 <_ZN7Jetpack6UpdateEi+0x404>
  4edc64:	e2843d22 	add	r3, r4, #2176	; 0x880
  4edc68:	e2833008 	add	r3, r3, #8	; 0x8
  4edc6c:	edd37a00 	flds	s15, [r3]
  4edc70:	eef57ac0 	fcmpezs	s15
  4edc74:	eef1fa10 	fmstat
  4edc78:	c5943878 	ldrgt	r3, [r4, #2168]
  4edc7c:	c0663003 	rsbgt	r3, r6, r3
  4edc80:	c5843878 	strgt	r3, [r4, #2168]
  4edc84:	e594387c 	ldr	r3, [r4, #2172]
  4edc88:	e3730001 	cmn	r3, #1	; 0x1
  4edc8c:	0a000003 	beq	4edca0 <_ZN7Jetpack6UpdateEi+0x100>
  4edc90:	e0666003 	rsb	r6, r6, r3
  4edc94:	e584687c 	str	r6, [r4, #2172]
  4edc98:	e3560000 	cmp	r6, #0	; 0x0
  4edc9c:	ba000099 	blt	4edf08 <_ZN7Jetpack6UpdateEi+0x368>
  4edca0:	e5943000 	ldr	r3, [r4]
  4edca4:	ee181a10 	fmrs	r1, s16
  4edca8:	e1a00004 	mov	r0, r4
  4edcac:	e1a0e00f 	mov	lr, pc
  4edcb0:	e593f1d4 	ldr	pc, [r3, #468]
  4edcb4:	e2843d22 	add	r3, r4, #2176	; 0x880
  4edcb8:	e2833004 	add	r3, r3, #4	; 0x4
  4edcbc:	edd37a00 	flds	s15, [r3]
  4edcc0:	eef57ac0 	fcmpezs	s15
  4edcc4:	eef1fa10 	fmstat
  4edcc8:	ca00000d 	bgt	4edd04 <_ZN7Jetpack6UpdateEi+0x164>
  4edccc:	e2843d22 	add	r3, r4, #2176	; 0x880
  4edcd0:	e2833008 	add	r3, r3, #8	; 0x8
  4edcd4:	edd37a00 	flds	s15, [r3]
  4edcd8:	eef57ac0 	fcmpezs	s15
  4edcdc:	eef1fa10 	fmstat
  4edce0:	ca000007 	bgt	4edd04 <_ZN7Jetpack6UpdateEi+0x164>
  4edce4:	e59f3278 	ldr	r3, [pc, #632]	; 4edf64 <_ZN7Jetpack6UpdateEi+0x3c4>
  4edce8:	e7954003 	ldr	r4, [r5, r3]
  4edcec:	e5d43000 	ldrb	r3, [r4]
  4edcf0:	e3530000 	cmp	r3, #0	; 0x0
  4edcf4:	1a00003e 	bne	4eddf4 <_ZN7Jetpack6UpdateEi+0x254>
  4edcf8:	e28dd080 	add	sp, sp, #128	; 0x80
  4edcfc:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4edd00:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4edd04:	e59f325c 	ldr	r3, [pc, #604]	; 4edf68 <_ZN7Jetpack6UpdateEi+0x3c8>
  4edd08:	e7953003 	ldr	r3, [r5, r3]
  4edd0c:	e5936000 	ldr	r6, [r3]
  4edd10:	e5963024 	ldr	r3, [r6, #36]
  4edd14:	e3530000 	cmp	r3, #0	; 0x0
  4edd18:	0a000070 	beq	4edee0 <_ZN7Jetpack6UpdateEi+0x340>
  4edd1c:	e1a00003 	mov	r0, r3
  4edd20:	e5933000 	ldr	r3, [r3]
  4edd24:	e1a0e00f 	mov	lr, pc
  4edd28:	e593f050 	ldr	pc, [r3, #80]
  4edd2c:	e5963000 	ldr	r3, [r6]
  4edd30:	e1a01006 	mov	r1, r6
  4edd34:	e1a02000 	mov	r2, r0
  4edd38:	e28d0068 	add	r0, sp, #104	; 0x68
  4edd3c:	ed929a0a 	flds	s18, [r2, #40]
  4edd40:	ed928a08 	flds	s16, [r2, #32]
  4edd44:	edd28a09 	flds	s17, [r2, #36]
  4edd48:	e1a0e00f 	mov	lr, pc
  4edd4c:	e593f06c 	ldr	pc, [r3, #108]
  4edd50:	e2843d22 	add	r3, r4, #2176	; 0x880
  4edd54:	eeb19a49 	fnegs	s18, s18
  4edd58:	e2833008 	add	r3, r3, #8	; 0x8
  4edd5c:	edd37a00 	flds	s15, [r3]
  4edd60:	eef57ac0 	fcmpezs	s15
  4edd64:	eeb18a48 	fnegs	s16, s16
  4edd68:	eef1fa10 	fmstat
  4edd6c:	eef18a68 	fnegs	s17, s17
  4edd70:	da000039 	ble	4ede5c <_ZN7Jetpack6UpdateEi+0x2bc>
  4edd74:	e59f31f0 	ldr	r3, [pc, #496]	; 4edf6c <_ZN7Jetpack6UpdateEi+0x3cc>
  4edd78:	e1a00004 	mov	r0, r4
  4edd7c:	e59fc1ec 	ldr	ip, [pc, #492]	; 4edf70 <_ZN7Jetpack6UpdateEi+0x3d0>
  4edd80:	e1a01006 	mov	r1, r6
  4edd84:	e28d205c 	add	r2, sp, #92	; 0x5c
  4edd88:	ed9d7a1a 	flds	s14, [sp, #104]
  4edd8c:	e7953003 	ldr	r3, [r5, r3]
  4edd90:	edd37a00 	flds	s15, [r3]
  4edd94:	eefd7ae7 	ftosizs	s15, s15
  4edd98:	e795c00c 	ldr	ip, [r5, ip]
  4edd9c:	e28d3050 	add	r3, sp, #80	; 0x50
  4edda0:	ed8d7a17 	fsts	s14, [sp, #92]
  4edda4:	ed8d8a14 	fsts	s16, [sp, #80]
  4edda8:	ed9d7a1b 	flds	s14, [sp, #108]
  4eddac:	edcd8a15 	fsts	s17, [sp, #84]
  4eddb0:	ed8d7a18 	fsts	s14, [sp, #96]
  4eddb4:	ed8d9a16 	fsts	s18, [sp, #88]
  4eddb8:	ed9d7a1c 	flds	s14, [sp, #112]
  4eddbc:	ed8d7a19 	fsts	s14, [sp, #100]
  4eddc0:	edcd7a02 	fsts	s15, [sp, #8]
  4eddc4:	eddc7a00 	flds	s15, [ip]
  4eddc8:	e59fc1a4 	ldr	ip, [pc, #420]	; 4edf74 <_ZN7Jetpack6UpdateEi+0x3d4>
  4eddcc:	edcd7a00 	fsts	s15, [sp]
  4eddd0:	e795c00c 	ldr	ip, [r5, ip]
  4eddd4:	eddc7a00 	flds	s15, [ip]
  4eddd8:	edcd7a01 	fsts	s15, [sp, #4]
  4edddc:	eb000bfe 	bl	4f0ddc <_ZN7Jetpack9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi>
  4edde0:	e59f317c 	ldr	r3, [pc, #380]	; 4edf64 <_ZN7Jetpack6UpdateEi+0x3c4>
  4edde4:	e7954003 	ldr	r4, [r5, r3]
  4edde8:	e5d43000 	ldrb	r3, [r4]
  4eddec:	e3530000 	cmp	r3, #0	; 0x0
  4eddf0:	0affffc0 	beq	4edcf8 <_ZN7Jetpack6UpdateEi+0x158>
  4eddf4:	ebfa8b89 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4eddf8:	eb01a2c3 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  4eddfc:	e2506000 	subs	r6, r0, #0	; 0x0
  4ede00:	1affffbc 	bne	4edcf8 <_ZN7Jetpack6UpdateEi+0x158>
  4ede04:	e59f316c 	ldr	r3, [pc, #364]	; 4edf78 <_ZN7Jetpack6UpdateEi+0x3d8>
  4ede08:	e3a02001 	mov	r2, #1	; 0x1
  4ede0c:	e5c46000 	strb	r6, [r4]
  4ede10:	e7953003 	ldr	r3, [r5, r3]
  4ede14:	e5c32000 	strb	r2, [r3]
  4ede18:	ebfa8afb 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4ede1c:	e5903004 	ldr	r3, [r0, #4]
  4ede20:	e3530000 	cmp	r3, #0	; 0x0
  4ede24:	0a000005 	beq	4ede40 <_ZN7Jetpack6UpdateEi+0x2a0>
  4ede28:	ebfa8af7 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  4ede2c:	e1a03006 	mov	r3, r6
  4ede30:	e3031253 	movw	r1, #12883	; 0x3253
  4ede34:	e3032254 	movw	r2, #12884	; 0x3254
  4ede38:	e5900004 	ldr	r0, [r0, #4]
  4ede3c:	eb034117 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  4ede40:	ebfa732c 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4ede44:	e3a0100d 	mov	r1, #13	; 0xd
  4ede48:	ebfcd94a 	bl	424378 <_ZN11CHudManager5blinkEi>
  4ede4c:	ebfa7329 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4ede50:	e3a01000 	mov	r1, #0	; 0x0
  4ede54:	ebfcd947 	bl	424378 <_ZN11CHudManager5blinkEi>
  4ede58:	eaffffa6 	b	4edcf8 <_ZN7Jetpack6UpdateEi+0x158>
  4ede5c:	e59f3118 	ldr	r3, [pc, #280]	; 4edf7c <_ZN7Jetpack6UpdateEi+0x3dc>
  4ede60:	e1a00004 	mov	r0, r4
  4ede64:	e59fc114 	ldr	ip, [pc, #276]	; 4edf80 <_ZN7Jetpack6UpdateEi+0x3e0>
  4ede68:	e1a01006 	mov	r1, r6
  4ede6c:	e28d2044 	add	r2, sp, #68	; 0x44
  4ede70:	ed9d7a1a 	flds	s14, [sp, #104]
  4ede74:	e7953003 	ldr	r3, [r5, r3]
  4ede78:	edd37a00 	flds	s15, [r3]
  4ede7c:	eefd7ae7 	ftosizs	s15, s15
  4ede80:	e795c00c 	ldr	ip, [r5, ip]
  4ede84:	e28d3038 	add	r3, sp, #56	; 0x38
  4ede88:	ed8d7a11 	fsts	s14, [sp, #68]
  4ede8c:	ed8d8a0e 	fsts	s16, [sp, #56]
  4ede90:	ed9d7a1b 	flds	s14, [sp, #108]
  4ede94:	edcd8a0f 	fsts	s17, [sp, #60]
  4ede98:	ed8d7a12 	fsts	s14, [sp, #72]
  4ede9c:	ed8d9a10 	fsts	s18, [sp, #64]
  4edea0:	ed9d7a1c 	flds	s14, [sp, #112]
  4edea4:	ed8d7a13 	fsts	s14, [sp, #76]
  4edea8:	edcd7a02 	fsts	s15, [sp, #8]
  4edeac:	eddc7a00 	flds	s15, [ip]
  4edeb0:	e59fc0cc 	ldr	ip, [pc, #204]	; 4edf84 <_ZN7Jetpack6UpdateEi+0x3e4>
  4edeb4:	edcd7a00 	fsts	s15, [sp]
  4edeb8:	e795c00c 	ldr	ip, [r5, ip]
  4edebc:	eddc7a00 	flds	s15, [ip]
  4edec0:	edcd7a01 	fsts	s15, [sp, #4]
  4edec4:	eb000bc4 	bl	4f0ddc <_ZN7Jetpack9AOEDamageEP11LevelObjectN6glitch4core8vector3dIfEES5_ffi>
  4edec8:	eaffff85 	b	4edce4 <_ZN7Jetpack6UpdateEi+0x144>
  4edecc:	eef57a40 	fcmpzs	s15
  4eded0:	ed9f7a32 	flds	s14, [pc, #200]
  4eded4:	eef1fa10 	fmstat
  4eded8:	4ef07a47 	fcpysmi	s15, s14
  4ededc:	eaffff44 	b	4edbf4 <_ZN7Jetpack6UpdateEi+0x54>
  4edee0:	e59f00a0 	ldr	r0, [pc, #160]	; 4edf88 <_ZN7Jetpack6UpdateEi+0x3e8>
  4edee4:	e3a010a6 	mov	r1, #166	; 0xa6
  4edee8:	e59f209c 	ldr	r2, [pc, #156]	; 4edf8c <_ZN7Jetpack6UpdateEi+0x3ec>
  4edeec:	e59f309c 	ldr	r3, [pc, #156]	; 4edf90 <_ZN7Jetpack6UpdateEi+0x3f0>
  4edef0:	e08f0000 	add	r0, pc, r0
  4edef4:	e08f2002 	add	r2, pc, r2
  4edef8:	e08f3003 	add	r3, pc, r3
  4edefc:	ebfa0d1f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4edf00:	e5963024 	ldr	r3, [r6, #36]
  4edf04:	eaffff84 	b	4edd1c <_ZN7Jetpack6UpdateEi+0x17c>
  4edf08:	e3a03001 	mov	r3, #1	; 0x1
  4edf0c:	e3e02000 	mvn	r2, #0	; 0x0
  4edf10:	e5c4356d 	strb	r3, [r4, #1389]
  4edf14:	e5c434f4 	strb	r3, [r4, #1268]
  4edf18:	e584287c 	str	r2, [r4, #2172]
  4edf1c:	e5c4391c 	strb	r3, [r4, #2332]
  4edf20:	eaffff74 	b	4edcf8 <_ZN7Jetpack6UpdateEi+0x158>
  4edf24:	eb1089eb 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  4edf28:	e59f1064 	ldr	r1, [pc, #100]	; 4edf94 <_ZN7Jetpack6UpdateEi+0x3f4>
  4edf2c:	e30021df 	movw	r2, #479	; 0x1df
  4edf30:	e3a03001 	mov	r3, #1	; 0x1
  4edf34:	e08f1001 	add	r1, pc, r1
  4edf38:	e1a0a000 	mov	sl, r0
  4edf3c:	e3a00f56 	mov	r0, #344	; 0x158
  4edf40:	ebfa78d9 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4edf44:	e1a0100a 	mov	r1, sl
  4edf48:	e1a07000 	mov	r7, r0
  4edf4c:	eb0149af 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  4edf50:	e5887000 	str	r7, [r8]
  4edf54:	eaffff3b 	b	4edc48 <_ZN7Jetpack6UpdateEi+0xa8>
  4edf58:	3e4ccccd 	.word	0x3e4ccccd
  4edf5c:	009978e4 	.word	0x009978e4
  4edf60:	00001ad4 	.word	0x00001ad4
  4edf64:	000017f8 	.word	0x000017f8
  4edf68:	00003748 	.word	0x00003748
  4edf6c:	00001dbc 	.word	0x00001dbc
  4edf70:	00001c40 	.word	0x00001c40
  4edf74:	00002fa8 	.word	0x00002fa8
  4edf78:	00004474 	.word	0x00004474
  4edf7c:	0000191c 	.word	0x0000191c
  4edf80:	00003fac 	.word	0x00003fac
  4edf84:	000031b0 	.word	0x000031b0
  4edf88:	0083bea4 	.word	0x0083bea4
  4edf8c:	00856b8c 	.word	0x00856b8c
  4edf90:	0083bed8 	.word	0x0083bed8
  4edf94:	0083c004 	.word	0x0083c004
  4edf98:	00855b4c 	.word	0x00855b4c
  4edf9c:	00001bc0 	.word	0x00001bc0
  4edfa0:	00000000 	.word	0x00000000
  4edfa4:	e28d9074 	add	r9, sp, #116	; 0x74
  4edfa8:	e1a01004 	mov	r1, r4
  4edfac:	e1a00009 	mov	r0, r9
  4edfb0:	e3e03000 	mvn	r3, #0	; 0x0
  4edfb4:	e5843874 	str	r3, [r4, #2164]
  4edfb8:	e28d8010 	add	r8, sp, #16	; 0x10
  4edfbc:	e5943000 	ldr	r3, [r4]
  4edfc0:	e594a824 	ldr	sl, [r4, #2084]
  4edfc4:	e1a0e00f 	mov	lr, pc
  4edfc8:	e593f06c 	ldr	pc, [r3, #108]
  4edfcc:	e51f203c 	ldr	r2, [pc, #-60]	; 4edf98 <_ZN7Jetpack6UpdateEi+0x3f8>
  4edfd0:	e1a03009 	mov	r3, r9
  4edfd4:	e1a01007 	mov	r1, r7
  4edfd8:	e1a00008 	mov	r0, r8
  4edfdc:	e08f2002 	add	r2, pc, r2
  4edfe0:	e28aa050 	add	sl, sl, #80	; 0x50
  4edfe4:	ed5f7a13 	flds	s15, [pc, #-76]
  4edfe8:	e3a0c000 	mov	ip, #0	; 0x0
  4edfec:	edcd7a02 	fsts	s15, [sp, #8]
  4edff0:	e58dc000 	str	ip, [sp]
  4edff4:	e3a07001 	mov	r7, #1	; 0x1
  4edff8:	e58d7004 	str	r7, [sp, #4]
  4edffc:	eb00bc99 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  4ee000:	e1a01008 	mov	r1, r8
  4ee004:	e1a0000a 	mov	r0, sl
  4ee008:	eb10aa5d 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4ee00c:	e1a00008 	mov	r0, r8
  4ee010:	eb10a9f8 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4ee014:	e51f2080 	ldr	r2, [pc, #-128]	; 4edf9c <_ZN7Jetpack6UpdateEi+0x3fc>
  4ee018:	e5943830 	ldr	r3, [r4, #2096]
  4ee01c:	ed937a01 	flds	s14, [r3, #4]
  4ee020:	e7952002 	ldr	r2, [r5, r2]
  4ee024:	edd27a00 	flds	s15, [r2]
  4ee028:	eef47a47 	fcmps	s15, s14
  4ee02c:	eef1fa10 	fmstat
  4ee030:	15c47840 	strbne	r7, [r4, #2112]
  4ee034:	1dc37a01 	fstsne	s15, [r3, #4]
  4ee038:	eaffff09 	b	4edc64 <_ZN7Jetpack6UpdateEi+0xc4>

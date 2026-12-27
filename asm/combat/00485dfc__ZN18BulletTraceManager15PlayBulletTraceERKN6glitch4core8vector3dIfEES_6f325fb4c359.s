/* _ZN18BulletTraceManager15PlayBulletTraceERKN6glitch4core8vector3dIfEES5_bS5_fNS_11eImpactSizeE
 * BulletTraceManager::PlayBulletTrace(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, bool, glitch::core::vector3d<float> const&, float, BulletTraceManager::eImpactSize)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7984
 * Address: 0x00485dfc  Size: 0x188
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:BulletTraceManager; source candidate from embedded path
 * Source file candidate: BulletTraceManager.cpp
 * Section: .text
 * Alias symbol indices: 7984
 * Status: analysis listing
 */

00485dfc <_ZN18BulletTraceManager15PlayBulletTraceERKN6glitch4core8vector3dIfEES5_bS5_fNS_11eImpactSizeE>:
  485dfc:	e92d4070 	push	{r4, r5, r6, lr}
  485e00:	ed2d8b02 	vstmdb	sp!, {d8}
  485e04:	e590c2e8 	ldr	ip, [r0, #744]
  485e08:	e59d5018 	ldr	r5, [sp, #24]
  485e0c:	e35c0007 	cmp	ip, #7	; 0x7
  485e10:	ca00004e 	bgt	485f50 <_ZN18BulletTraceManager15PlayBulletTraceERKN6glitch4core8vector3dIfEES5_bS5_fNS_11eImpactSizeE+0x154>
  485e14:	e1a0630c 	lsl	r6, ip, #6
  485e18:	e1a0410c 	lsl	r4, ip, #2
  485e1c:	e064e006 	rsb	lr, r4, r6
  485e20:	e28cc001 	add	ip, ip, #1	; 0x1
  485e24:	e080e00e 	add	lr, r0, lr
  485e28:	e580c2e8 	str	ip, [r0, #744]
  485e2c:	edd17a00 	flds	s15, [r1]
  485e30:	edce7a43 	fsts	s15, [lr, #268]
  485e34:	edd17a01 	flds	s15, [r1, #4]
  485e38:	edce7a44 	fsts	s15, [lr, #272]
  485e3c:	edd17a02 	flds	s15, [r1, #8]
  485e40:	edce7a45 	fsts	s15, [lr, #276]
  485e44:	edd27a00 	flds	s15, [r2]
  485e48:	edce7a46 	fsts	s15, [lr, #280]
  485e4c:	edd27a01 	flds	s15, [r2, #4]
  485e50:	edce7a47 	fsts	s15, [lr, #284]
  485e54:	edd27a02 	flds	s15, [r2, #8]
  485e58:	e59d2020 	ldr	r2, [sp, #32]
  485e5c:	e3530000 	cmp	r3, #0	; 0x0
  485e60:	edce7a48 	fsts	s15, [lr, #288]
  485e64:	e5ce3130 	strb	r3, [lr, #304]
  485e68:	e58e2108 	str	r2, [lr, #264]
  485e6c:	0a000005 	beq	485e88 <_ZN18BulletTraceManager15PlayBulletTraceERKN6glitch4core8vector3dIfEES5_bS5_fNS_11eImpactSizeE+0x8c>
  485e70:	edd57a00 	flds	s15, [r5]
  485e74:	edce7a49 	fsts	s15, [lr, #292]
  485e78:	edd57a01 	flds	s15, [r5, #4]
  485e7c:	edce7a4a 	fsts	s15, [lr, #296]
  485e80:	edd57a02 	flds	s15, [r5, #8]
  485e84:	edce7a4b 	fsts	s15, [lr, #300]
  485e88:	e0643006 	rsb	r3, r4, r6
  485e8c:	eddd7a07 	flds	s15, [sp, #28]
  485e90:	e0803003 	add	r3, r0, r3
  485e94:	ed937a47 	flds	s14, [r3, #284]
  485e98:	edd35a44 	flds	s11, [r3, #272]
  485e9c:	ee377a65 	fsubs	s14, s14, s11
  485ea0:	edc37a50 	fsts	s15, [r3, #320]
  485ea4:	edd36a46 	flds	s13, [r3, #280]
  485ea8:	ed935a43 	flds	s10, [r3, #268]
  485eac:	ed936a48 	flds	s12, [r3, #288]
  485eb0:	edd34a45 	flds	s9, [r3, #276]
  485eb4:	ed9f4a2f 	flds	s8, [pc, #188]
  485eb8:	ee677a07 	fmuls	s15, s14, s14
  485ebc:	ee766ac5 	fsubs	s13, s13, s10
  485ec0:	ee467aa6 	fmacs	s15, s13, s13
  485ec4:	ee366a64 	fsubs	s12, s12, s9
  485ec8:	ee467a06 	fmacs	s15, s12, s12
  485ecc:	eef17ae7 	fsqrts	s15, s15
  485ed0:	eef47ac4 	fcmpes	s15, s8
  485ed4:	eef1fa10 	fmstat
  485ed8:	4a00001e 	bmi	485f58 <_ZN18BulletTraceManager15PlayBulletTraceERKN6glitch4core8vector3dIfEES5_bS5_fNS_11eImpactSizeE+0x15c>
  485edc:	eeb78a00 	fconsts	s16, #112
  485ee0:	e0644006 	rsb	r4, r4, r6
  485ee4:	e0804004 	add	r4, r0, r4
  485ee8:	ed848a4e 	fsts	s16, [r4, #312]
  485eec:	ed848a4f 	fsts	s16, [r4, #316]
  485ef0:	ebfbad7c 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  485ef4:	e308351f 	movw	r3, #34079	; 0x851f
  485ef8:	e34531eb 	movt	r3, #20971	; 0x51eb
  485efc:	eeb06a48 	fcpys	s12, s16
  485f00:	eddf6a1d 	flds	s13, [pc, #116]
  485f04:	ed947a4e 	flds	s14, [r4, #312]
  485f08:	e0c31093 	smull	r1, r3, r3, r0
  485f0c:	e1a02fc0 	asr	r2, r0, #31
  485f10:	e06232c3 	rsb	r3, r2, r3, asr #5
  485f14:	e3a02064 	mov	r2, #100	; 0x64
  485f18:	e0620392 	mls	r2, r2, r3, r0
  485f1c:	ee072a90 	fmsr	s15, r2
  485f20:	eef87ae7 	fsitos	s15, s15
  485f24:	ee066aa7 	fmacs	s12, s13, s15
  485f28:	ee766a07 	fadds	s13, s12, s14
  485f2c:	ed846a4d 	fsts	s12, [r4, #308]
  485f30:	eef07a46 	fcpys	s15, s12
  485f34:	eef46ac8 	fcmpes	s13, s16
  485f38:	eef1fa10 	fmstat
  485f3c:	cdd47a4f 	fldsgt	s15, [r4, #316]
  485f40:	ce377ac7 	fsubsgt	s14, s15, s14
  485f44:	cddf7a0d 	fldsgt	s15, [pc, #52]
  485f48:	ce377a67 	fsubsgt	s14, s14, s15
  485f4c:	cd847a4d 	fstsgt	s14, [r4, #308]
  485f50:	ecbd8b02 	vldmia	sp!, {d8}
  485f54:	e8bd8070 	pop	{r4, r5, r6, pc}
  485f58:	eec47a27 	fdivs	s15, s8, s15
  485f5c:	ee474a86 	fmacs	s9, s15, s12
  485f60:	ee075aa6 	fmacs	s10, s15, s13
  485f64:	edc34a48 	fsts	s9, [r3, #288]
  485f68:	ee475a87 	fmacs	s11, s15, s14
  485f6c:	ed835a46 	fsts	s10, [r3, #280]
  485f70:	edc35a47 	fsts	s11, [r3, #284]
  485f74:	eaffffd8 	b	485edc <_ZN18BulletTraceManager15PlayBulletTraceERKN6glitch4core8vector3dIfEES5_bS5_fNS_11eImpactSizeE+0xe0>
  485f78:	43c80000 	.word	0x43c80000
  485f7c:	bc23d70a 	.word	0xbc23d70a
  485f80:	3a83126f 	.word	0x3a83126f

/* _ZN9Explosion13updateShakeFxEi
 * Explosion::updateShakeFx(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16386
 * Address: 0x00442f94  Size: 0x118
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Explosion
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16386
 * Status: analysis listing
 */

00442f94 <_ZN9Explosion13updateShakeFxEi>:
  442f94:	e59f3108 	ldr	r3, [pc, #264]	; 4430a4 <_ZN9Explosion13updateShakeFxEi+0x110>
  442f98:	eddf7a3e 	flds	s15, [pc, #248]
  442f9c:	e59f2104 	ldr	r2, [pc, #260]	; 4430a8 <_ZN9Explosion13updateShakeFxEi+0x114>
  442fa0:	e08f3003 	add	r3, pc, r3
  442fa4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  442fa8:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  442fac:	e7935002 	ldr	r5, [r3, r2]
  442fb0:	edc07a00 	fsts	s15, [r0]
  442fb4:	edc07a01 	fsts	s15, [r0, #4]
  442fb8:	edc07a02 	fsts	s15, [r0, #8]
  442fbc:	ed957a00 	flds	s14, [r5]
  442fc0:	eeb47ae7 	fcmpes	s14, s15
  442fc4:	e1a04000 	mov	r4, r0
  442fc8:	eef1fa10 	fmstat
  442fcc:	da00002e 	ble	44308c <_ZN9Explosion13updateShakeFxEi+0xf8>
  442fd0:	ee061a10 	fmsr	s12, r1
  442fd4:	eef86ac6 	fsitos	s13, s12
  442fd8:	e3016979 	movw	r6, #6521	; 0x1979
  442fdc:	e3a070c9 	mov	r7, #201	; 0xc9
  442fe0:	e340628c 	movt	r6, #652	; 0x28c
  442fe4:	ed9f9a2c 	flds	s18, [pc, #176]
  442fe8:	ee377a66 	fsubs	s14, s14, s13
  442fec:	eeb47a67 	fcmps	s14, s15
  442ff0:	eef1fa10 	fmstat
  442ff4:	4eb07a67 	fcpysmi	s14, s15
  442ff8:	ed857a00 	fsts	s14, [r5]
  442ffc:	ebfcb939 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  443000:	e0c23096 	smull	r3, r2, r6, r0
  443004:	e1a03fc0 	asr	r3, r0, #31
  443008:	e06330c2 	rsb	r3, r3, r2, asr #1
  44300c:	e0600397 	mls	r0, r7, r3, r0
  443010:	e2400064 	sub	r0, r0, #100	; 0x64
  443014:	ee070a90 	fmsr	s15, r0
  443018:	eef87ae7 	fsitos	s15, s15
  44301c:	ee278a89 	fmuls	s16, s15, s18
  443020:	ebfcb930 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  443024:	e0c23096 	smull	r3, r2, r6, r0
  443028:	e1a03fc0 	asr	r3, r0, #31
  44302c:	e06330c2 	rsb	r3, r3, r2, asr #1
  443030:	e0600397 	mls	r0, r7, r3, r0
  443034:	e2400064 	sub	r0, r0, #100	; 0x64
  443038:	ee070a90 	fmsr	s15, r0
  44303c:	eef87ae7 	fsitos	s15, s15
  443040:	ee678a89 	fmuls	s17, s15, s18
  443044:	ebfcb927 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  443048:	ed957a00 	flds	s14, [r5]
  44304c:	eddf7a13 	flds	s15, [pc, #76]
  443050:	ee677a27 	fmuls	s15, s14, s15
  443054:	e0c63096 	smull	r3, r6, r6, r0
  443058:	e1a03fc0 	asr	r3, r0, #31
  44305c:	e06360c6 	rsb	r6, r3, r6, asr #1
  443060:	e0670697 	mls	r7, r7, r6, r0
  443064:	e2477064 	sub	r7, r7, #100	; 0x64
  443068:	ee077a10 	fmsr	s14, r7
  44306c:	eeb87ac7 	fsitos	s14, s14
  443070:	ee277a09 	fmuls	s14, s14, s18
  443074:	ee676a27 	fmuls	s13, s14, s15
  443078:	ee287a27 	fmuls	s14, s16, s15
  44307c:	edc46a02 	fsts	s13, [r4, #8]
  443080:	ee687aa7 	fmuls	s15, s17, s15
  443084:	ed847a00 	fsts	s14, [r4]
  443088:	edc47a01 	fsts	s15, [r4, #4]
  44308c:	e1a00004 	mov	r0, r4
  443090:	ecbd8b04 	vldmia	sp!, {d8-d9}
  443094:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  443098:	00000000 	.word	0x00000000
  44309c:	3c23d70a 	.word	0x3c23d70a
  4430a0:	3ccccccd 	.word	0x3ccccccd
  4430a4:	00a42504 	.word	0x00a42504
  4430a8:	00003b3c 	.word	0x00003b3c

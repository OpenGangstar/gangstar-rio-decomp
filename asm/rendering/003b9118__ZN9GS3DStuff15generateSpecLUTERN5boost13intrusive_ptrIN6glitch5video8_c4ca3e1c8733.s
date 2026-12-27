/* _ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb
 * GS3DStuff::generateSpecLUT(boost::intrusive_ptr<glitch::video::ITexture>&, int, float, char const*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19106
 * Address: 0x003b9118  Size: 0x4a4
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 19106
 * Status: analysis listing
 */

003b9118 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb>:
  3b9118:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3b911c:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  3b9120:	e24dd034 	sub	sp, sp, #52	; 0x34
  3b9124:	e1a0a000 	mov	sl, r0
  3b9128:	e1a06001 	mov	r6, r1
  3b912c:	e58d3008 	str	r3, [sp, #8]
  3b9130:	e1a07002 	mov	r7, r2
  3b9134:	e5905000 	ldr	r5, [r0]
  3b9138:	e5dd4070 	ldrb	r4, [sp, #112]
  3b913c:	e3550000 	cmp	r5, #0	; 0x0
  3b9140:	0a000009 	beq	3b916c <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x54>
  3b9144:	ebff611f 	bl	3915c8 <_Z14GetVideoDriverv>
  3b9148:	e1a01005 	mov	r1, r5
  3b914c:	e59000c8 	ldr	r0, [r0, #200]
  3b9150:	eb0e8c85 	bl	75c36c <_ZN6glitch5video15CTextureManager13removeTextureEPNS0_8ITextureE>
  3b9154:	e59a3000 	ldr	r3, [sl]
  3b9158:	e28d0030 	add	r0, sp, #48	; 0x30
  3b915c:	e3a02000 	mov	r2, #0	; 0x0
  3b9160:	e58a2000 	str	r2, [sl]
  3b9164:	e5203014 	str	r3, [r0, #-20]!
  3b9168:	eb00ee0f 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  3b916c:	e59f3408 	ldr	r3, [pc, #1032]	; 3b957c <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x464>
  3b9170:	e3a01000 	mov	r1, #0	; 0x0
  3b9174:	e1540001 	cmp	r4, r1
  3b9178:	e1a02001 	mov	r2, r1
  3b917c:	e08f3003 	add	r3, pc, r3
  3b9180:	e3a0002c 	mov	r0, #44	; 0x2c
  3b9184:	11a0c006 	movne	ip, r6
  3b9188:	03a0c001 	moveq	ip, #1	; 0x1
  3b918c:	e58d6010 	str	r6, [sp, #16]
  3b9190:	e58dc014 	str	ip, [sp, #20]
  3b9194:	e301c6ac 	movw	ip, #5804	; 0x16ac
  3b9198:	e58dc000 	str	ip, [sp]
  3b919c:	ebff4d2a 	bl	38c64c <_ZnwjiiPKci>
  3b91a0:	e3a01002 	mov	r1, #2	; 0x2
  3b91a4:	e28d2010 	add	r2, sp, #16	; 0x10
  3b91a8:	e1a05000 	mov	r5, r0
  3b91ac:	eb0e9b39 	bl	75fe98 <_ZN6glitch5video6CImageC1ENS0_14E_PIXEL_FORMATERKNS_4core11dimension2dIiEE>
  3b91b0:	e3550000 	cmp	r5, #0	; 0x0
  3b91b4:	e58d502c 	str	r5, [sp, #44]
  3b91b8:	0a000002 	beq	3b91c8 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0xb0>
  3b91bc:	e2850004 	add	r0, r5, #4	; 0x4
  3b91c0:	e3a01001 	mov	r1, #1	; 0x1
  3b91c4:	ebff369d 	bl	386c40 <__aeabi_uwrite8+0x610>
  3b91c8:	ee076a10 	fmsr	s14, r6
  3b91cc:	eef87ac7 	fsitos	s15, s14
  3b91d0:	e0863fa6 	add	r3, r6, r6, lsr #31
  3b91d4:	e3540000 	cmp	r4, #0	; 0x0
  3b91d8:	e1a030c3 	asr	r3, r3, #1
  3b91dc:	ee083a90 	fmsr	s17, r3
  3b91e0:	eeb77a00 	fconsts	s14, #112
  3b91e4:	eef88ae8 	fsitos	s17, s17
  3b91e8:	ee879a27 	fdivs	s18, s14, s15
  3b91ec:	1a00006c 	bne	3b93a4 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x28c>
  3b91f0:	e3560000 	cmp	r6, #0	; 0x0
  3b91f4:	da000024 	ble	3b928c <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x174>
  3b91f8:	e59f9380 	ldr	r9, [pc, #896]	; 3b9580 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x468>
  3b91fc:	e28d8024 	add	r8, sp, #36	; 0x24
  3b9200:	e59fb37c 	ldr	fp, [pc, #892]	; 3b9584 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x46c>
  3b9204:	e1a05004 	mov	r5, r4
  3b9208:	e59f3378 	ldr	r3, [pc, #888]	; 3b9588 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x470>
  3b920c:	e08f9009 	add	r9, pc, r9
  3b9210:	e08fb00b 	add	fp, pc, fp
  3b9214:	eddf8ad6 	flds	s17, [pc, #856]
  3b9218:	e08f3003 	add	r3, pc, r3
  3b921c:	eddf9ad5 	flds	s19, [pc, #852]
  3b9220:	e58d300c 	str	r3, [sp, #12]
  3b9224:	ea000000 	b	3b922c <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x114>
  3b9228:	ee788a89 	fadds	s17, s17, s18
  3b922c:	e1a01007 	mov	r1, r7
  3b9230:	ee180a90 	fmrs	r0, s17
  3b9234:	ebfee018 	bl	37129c <_ZN3glf11GlobalsBaseD1Ev-0x2ac>
  3b9238:	e59d302c 	ldr	r3, [sp, #44]
  3b923c:	e3530000 	cmp	r3, #0	; 0x0
  3b9240:	ee070a90 	fmsr	s15, r0
  3b9244:	ee278aa9 	fmuls	s16, s15, s19
  3b9248:	eebd8ac8 	ftosizs	s16, s16
  3b924c:	0a00009f 	beq	3b94d0 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x3b8>
  3b9250:	e1a01004 	mov	r1, r4
  3b9254:	e1a00003 	mov	r0, r3
  3b9258:	e2844001 	add	r4, r4, #1	; 0x1
  3b925c:	e3a02000 	mov	r2, #0	; 0x0
  3b9260:	e1a03008 	mov	r3, r8
  3b9264:	e5cd5024 	strb	r5, [sp, #36]
  3b9268:	e5cd5025 	strb	r5, [sp, #37]
  3b926c:	ee18ca10 	fmrs	ip, s16
  3b9270:	e5cd5026 	strb	r5, [sp, #38]
  3b9274:	e35c00ff 	cmp	ip, #255	; 0xff
  3b9278:	a3a0c0ff 	movge	ip, #255	; 0xff
  3b927c:	e5cdc027 	strb	ip, [sp, #39]
  3b9280:	eb0ea081 	bl	76148c <_ZN6glitch5video6CImage8setPixelEjjRKNS0_6SColorE>
  3b9284:	e1540006 	cmp	r4, r6
  3b9288:	1affffe6 	bne	3b9228 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x110>
  3b928c:	ebff60cd 	bl	3915c8 <_Z14GetVideoDriverv>
  3b9290:	e3a01001 	mov	r1, #1	; 0x1
  3b9294:	e3a02000 	mov	r2, #0	; 0x0
  3b9298:	e1a05001 	mov	r5, r1
  3b929c:	e28d4020 	add	r4, sp, #32	; 0x20
  3b92a0:	e5903000 	ldr	r3, [r0]
  3b92a4:	e1a0e00f 	mov	lr, pc
  3b92a8:	e593f084 	ldr	pc, [r3, #132]
  3b92ac:	ebff60c5 	bl	3915c8 <_Z14GetVideoDriverv>
  3b92b0:	e59d2008 	ldr	r2, [sp, #8]
  3b92b4:	e28d302c 	add	r3, sp, #44	; 0x2c
  3b92b8:	e3a0c000 	mov	ip, #0	; 0x0
  3b92bc:	e59010c8 	ldr	r1, [r0, #200]
  3b92c0:	e1a00004 	mov	r0, r4
  3b92c4:	e88d1020 	stm	sp, {r5, ip}
  3b92c8:	eb0e887d 	bl	75b4c4 <_ZN6glitch5video15CTextureManager10addTextureEPKcRKN5boost13intrusive_ptrINS0_6CImageEEEbNS0_16E_TEXTURE_LAYOUTE>
  3b92cc:	e59d0020 	ldr	r0, [sp, #32]
  3b92d0:	e3500000 	cmp	r0, #0	; 0x0
  3b92d4:	e58d0018 	str	r0, [sp, #24]
  3b92d8:	01a02000 	moveq	r2, r0
  3b92dc:	0a000003 	beq	3b92f0 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x1d8>
  3b92e0:	e2800004 	add	r0, r0, #4	; 0x4
  3b92e4:	e1a01005 	mov	r1, r5
  3b92e8:	ebff3654 	bl	386c40 <__aeabi_uwrite8+0x610>
  3b92ec:	e59d2018 	ldr	r2, [sp, #24]
  3b92f0:	e59a3000 	ldr	r3, [sl]
  3b92f4:	e28d0030 	add	r0, sp, #48	; 0x30
  3b92f8:	e58a2000 	str	r2, [sl]
  3b92fc:	e5203018 	str	r3, [r0, #-24]!
  3b9300:	eb00eda9 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  3b9304:	e1a00004 	mov	r0, r4
  3b9308:	eb00eda7 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  3b930c:	ebff60ad 	bl	3915c8 <_Z14GetVideoDriverv>
  3b9310:	e3a01001 	mov	r1, #1	; 0x1
  3b9314:	e1a02001 	mov	r2, r1
  3b9318:	e5903000 	ldr	r3, [r0]
  3b931c:	e1a0e00f 	mov	lr, pc
  3b9320:	e593f084 	ldr	pc, [r3, #132]
  3b9324:	e59a4000 	ldr	r4, [sl]
  3b9328:	e3540000 	cmp	r4, #0	; 0x0
  3b932c:	0a00006e 	beq	3b94ec <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x3d4>
  3b9330:	e3a01000 	mov	r1, #0	; 0x0
  3b9334:	e3a02002 	mov	r2, #2	; 0x2
  3b9338:	e1a00004 	mov	r0, r4
  3b933c:	eb0e95e9 	bl	75eae8 <_ZN6glitch5video8ITexture7setWrapENS0_15E_TEXTURE_COORDENS0_15E_TEXTURE_CLAMPE>
  3b9340:	e1a00004 	mov	r0, r4
  3b9344:	e3a01001 	mov	r1, #1	; 0x1
  3b9348:	e3a02002 	mov	r2, #2	; 0x2
  3b934c:	eb0e95e5 	bl	75eae8 <_ZN6glitch5video8ITexture7setWrapENS0_15E_TEXTURE_COORDENS0_15E_TEXTURE_CLAMPE>
  3b9350:	e3a01002 	mov	r1, #2	; 0x2
  3b9354:	e1a00004 	mov	r0, r4
  3b9358:	e1a02001 	mov	r2, r1
  3b935c:	eb0e95e1 	bl	75eae8 <_ZN6glitch5video8ITexture7setWrapENS0_15E_TEXTURE_COORDENS0_15E_TEXTURE_CLAMPE>
  3b9360:	e59a0000 	ldr	r0, [sl]
  3b9364:	e3500000 	cmp	r0, #0	; 0x0
  3b9368:	0a000069 	beq	3b9514 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x3fc>
  3b936c:	e3a01001 	mov	r1, #1	; 0x1
  3b9370:	eb0e95d0 	bl	75eab8 <_ZN6glitch5video8ITexture12setMagFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  3b9374:	e59a0000 	ldr	r0, [sl]
  3b9378:	e3500000 	cmp	r0, #0	; 0x0
  3b937c:	0a000072 	beq	3b954c <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x434>
  3b9380:	e3a01001 	mov	r1, #1	; 0x1
  3b9384:	eb0e95b9 	bl	75ea70 <_ZN6glitch5video8ITexture12setMinFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  3b9388:	e59d002c 	ldr	r0, [sp, #44]
  3b938c:	e3500000 	cmp	r0, #0	; 0x0
  3b9390:	0a000000 	beq	3b9398 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x280>
  3b9394:	ebff4090 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3b9398:	e28dd034 	add	sp, sp, #52	; 0x34
  3b939c:	ecbd8b06 	vldmia	sp!, {d8-d10}
  3b93a0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3b93a4:	e3560000 	cmp	r6, #0	; 0x0
  3b93a8:	daffffb7 	ble	3b928c <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x174>
  3b93ac:	e59f31d8 	ldr	r3, [pc, #472]	; 3b958c <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x474>
  3b93b0:	e3a05000 	mov	r5, #0	; 0x0
  3b93b4:	e59f91d4 	ldr	r9, [pc, #468]	; 3b9590 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x478>
  3b93b8:	e28d8028 	add	r8, sp, #40	; 0x28
  3b93bc:	e59fb1d0 	ldr	fp, [pc, #464]	; 3b9594 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x47c>
  3b93c0:	e08f3003 	add	r3, pc, r3
  3b93c4:	e58da00c 	str	sl, [sp, #12]
  3b93c8:	e08f9009 	add	r9, pc, r9
  3b93cc:	e08fb00b 	add	fp, pc, fp
  3b93d0:	e1a0a003 	mov	sl, r3
  3b93d4:	ee075a10 	fmsr	s14, r5
  3b93d8:	eef87ac7 	fsitos	s15, s14
  3b93dc:	e3a04000 	mov	r4, #0	; 0x0
  3b93e0:	eddf9a63 	flds	s19, [pc, #396]
  3b93e4:	ed9faa63 	flds	s20, [pc, #396]
  3b93e8:	ee777ae8 	fsubs	s15, s15, s17
  3b93ec:	ee279aa7 	fmuls	s18, s15, s15
  3b93f0:	eef7aa00 	fconsts	s21, #112
  3b93f4:	ee074a90 	fmsr	s15, r4
  3b93f8:	eeb87ae7 	fsitos	s14, s15
  3b93fc:	ee377a68 	fsubs	s14, s14, s17
  3b9400:	eef07a49 	fcpys	s15, s18
  3b9404:	ee477a07 	fmacs	s15, s14, s14
  3b9408:	eeb07a67 	fcpys	s14, s15
  3b940c:	eef17ae7 	fsqrts	s15, s15
  3b9410:	ee170a10 	fmrs	r0, s14
  3b9414:	eef47a67 	fcmps	s15, s15
  3b9418:	eef1fa10 	fmstat
  3b941c:	0a000001 	beq	3b9428 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x310>
  3b9420:	ebfedd00 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  3b9424:	ee070a90 	fmsr	s15, r0
  3b9428:	eec77aa8 	fdivs	s15, s15, s17
  3b942c:	e1a01007 	mov	r1, r7
  3b9430:	ee7a7ae7 	fsubs	s15, s21, s15
  3b9434:	eef57ac0 	fcmpezs	s15
  3b9438:	eef1fa10 	fmstat
  3b943c:	de190a90 	fmrsle	r0, s19
  3b9440:	ce170a90 	fmrsgt	r0, s15
  3b9444:	ebfedf94 	bl	37129c <_ZN3glf11GlobalsBaseD1Ev-0x2ac>
  3b9448:	e59d302c 	ldr	r3, [sp, #44]
  3b944c:	e3530000 	cmp	r3, #0	; 0x0
  3b9450:	ee070a10 	fmsr	s14, r0
  3b9454:	ee278a0a 	fmuls	s16, s14, s20
  3b9458:	eebd8ac8 	ftosizs	s16, s16
  3b945c:	0a000014 	beq	3b94b4 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x39c>
  3b9460:	e1a01004 	mov	r1, r4
  3b9464:	e1a00003 	mov	r0, r3
  3b9468:	e2844001 	add	r4, r4, #1	; 0x1
  3b946c:	e1a02005 	mov	r2, r5
  3b9470:	e1a03008 	mov	r3, r8
  3b9474:	e3a0c000 	mov	ip, #0	; 0x0
  3b9478:	e5cdc02a 	strb	ip, [sp, #42]
  3b947c:	e5cdc028 	strb	ip, [sp, #40]
  3b9480:	e5cdc029 	strb	ip, [sp, #41]
  3b9484:	ee18ca10 	fmrs	ip, s16
  3b9488:	e35c00ff 	cmp	ip, #255	; 0xff
  3b948c:	a3a0c0ff 	movge	ip, #255	; 0xff
  3b9490:	e5cdc02b 	strb	ip, [sp, #43]
  3b9494:	eb0e9ffc 	bl	76148c <_ZN6glitch5video6CImage8setPixelEjjRKNS0_6SColorE>
  3b9498:	e1540006 	cmp	r4, r6
  3b949c:	1affffd4 	bne	3b93f4 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x2dc>
  3b94a0:	e2855001 	add	r5, r5, #1	; 0x1
  3b94a4:	e1550006 	cmp	r5, r6
  3b94a8:	1affffc9 	bne	3b93d4 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x2bc>
  3b94ac:	e59da00c 	ldr	sl, [sp, #12]
  3b94b0:	eaffff75 	b	3b928c <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x174>
  3b94b4:	e1a0300a 	mov	r3, sl
  3b94b8:	e1a00009 	mov	r0, r9
  3b94bc:	e3a010a6 	mov	r1, #166	; 0xa6
  3b94c0:	e1a0200b 	mov	r2, fp
  3b94c4:	ebfedfad 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b94c8:	e59d302c 	ldr	r3, [sp, #44]
  3b94cc:	eaffffe3 	b	3b9460 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x348>
  3b94d0:	e59d300c 	ldr	r3, [sp, #12]
  3b94d4:	e1a00009 	mov	r0, r9
  3b94d8:	e1a0200b 	mov	r2, fp
  3b94dc:	e3a010a6 	mov	r1, #166	; 0xa6
  3b94e0:	ebfedfa6 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b94e4:	e59d302c 	ldr	r3, [sp, #44]
  3b94e8:	eaffff58 	b	3b9250 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x138>
  3b94ec:	e59f00a4 	ldr	r0, [pc, #164]	; 3b9598 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x480>
  3b94f0:	e3a010a6 	mov	r1, #166	; 0xa6
  3b94f4:	e59f20a0 	ldr	r2, [pc, #160]	; 3b959c <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x484>
  3b94f8:	e59f30a0 	ldr	r3, [pc, #160]	; 3b95a0 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x488>
  3b94fc:	e08f0000 	add	r0, pc, r0
  3b9500:	e08f2002 	add	r2, pc, r2
  3b9504:	e08f3003 	add	r3, pc, r3
  3b9508:	ebfedf9c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b950c:	e59a4000 	ldr	r4, [sl]
  3b9510:	eaffff86 	b	3b9330 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x218>
  3b9514:	e59f0088 	ldr	r0, [pc, #136]	; 3b95a4 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x48c>
  3b9518:	e3a010a6 	mov	r1, #166	; 0xa6
  3b951c:	e59f2084 	ldr	r2, [pc, #132]	; 3b95a8 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x490>
  3b9520:	e59f3084 	ldr	r3, [pc, #132]	; 3b95ac <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x494>
  3b9524:	e08f0000 	add	r0, pc, r0
  3b9528:	e08f2002 	add	r2, pc, r2
  3b952c:	e08f3003 	add	r3, pc, r3
  3b9530:	ebfedf92 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b9534:	e59a0000 	ldr	r0, [sl]
  3b9538:	e3a01001 	mov	r1, #1	; 0x1
  3b953c:	eb0e955d 	bl	75eab8 <_ZN6glitch5video8ITexture12setMagFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  3b9540:	e59a0000 	ldr	r0, [sl]
  3b9544:	e3500000 	cmp	r0, #0	; 0x0
  3b9548:	1affff8c 	bne	3b9380 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x268>
  3b954c:	e59f005c 	ldr	r0, [pc, #92]	; 3b95b0 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x498>
  3b9550:	e3a010a6 	mov	r1, #166	; 0xa6
  3b9554:	e59f2058 	ldr	r2, [pc, #88]	; 3b95b4 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x49c>
  3b9558:	e59f3058 	ldr	r3, [pc, #88]	; 3b95b8 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x4a0>
  3b955c:	e08f0000 	add	r0, pc, r0
  3b9560:	e08f2002 	add	r2, pc, r2
  3b9564:	e08f3003 	add	r3, pc, r3
  3b9568:	ebfedf84 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3b956c:	e59a0000 	ldr	r0, [sl]
  3b9570:	eaffff82 	b	3b9380 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb+0x268>
  3b9574:	00000000 	.word	0x00000000
  3b9578:	437f0000 	.word	0x437f0000
  3b957c:	009739f0 	.word	0x009739f0
  3b9580:	00970b88 	.word	0x00970b88
  3b9584:	0097cf68 	.word	0x0097cf68
  3b9588:	00970bb8 	.word	0x00970bb8
  3b958c:	00970a10 	.word	0x00970a10
  3b9590:	009709cc 	.word	0x009709cc
  3b9594:	0097cdac 	.word	0x0097cdac
  3b9598:	00970898 	.word	0x00970898
  3b959c:	00975a6c 	.word	0x00975a6c
  3b95a0:	009708cc 	.word	0x009708cc
  3b95a4:	00970870 	.word	0x00970870
  3b95a8:	00975a44 	.word	0x00975a44
  3b95ac:	009708a4 	.word	0x009708a4
  3b95b0:	00970838 	.word	0x00970838
  3b95b4:	00975a0c 	.word	0x00975a0c
  3b95b8:	0097086c 	.word	0x0097086c

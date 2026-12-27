/* _ZNK9HudScreen12tappedTargetERN3glf5PointIsEERKN6glitch4core8vector3dIfEE
 * HudScreen::tappedTarget(glf::Point<short>&, glitch::core::vector3d<float> const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23428
 * Address: 0x00438230  Size: 0x258
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23428
 * Status: analysis listing
 */

00438230 <_ZNK9HudScreen12tappedTargetERN3glf5PointIsEERKN6glitch4core8vector3dIfEE>:
  438230:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  438234:	e59f4234 	ldr	r4, [pc, #564]	; 438470 <_ZNK9HudScreen12tappedTargetERN3glf5PointIsEERKN6glitch4core8vector3dIfEE+0x240>
  438238:	e59f2234 	ldr	r2, [pc, #564]	; 438474 <_ZNK9HudScreen12tappedTargetERN3glf5PointIsEERKN6glitch4core8vector3dIfEE+0x244>
  43823c:	e3073abc 	movw	r3, #31420	; 0x7abc
  438240:	e08f4004 	add	r4, pc, r4
  438244:	e1d1c0f0 	ldrsh	ip, [r1]
  438248:	e1d110f2 	ldrsh	r1, [r1, #2]
  43824c:	e24dd058 	sub	sp, sp, #88	; 0x58
  438250:	e7942002 	ldr	r2, [r4, r2]
  438254:	e3403001 	movt	r3, #1	; 0x1
  438258:	e58dc04c 	str	ip, [sp, #76]
  43825c:	e1a05000 	mov	r5, r0
  438260:	e58d1050 	str	r1, [sp, #80]
  438264:	e5922000 	ldr	r2, [r2]
  438268:	e7923003 	ldr	r3, [r2, r3]
  43826c:	e5933018 	ldr	r3, [r3, #24]
  438270:	e5937024 	ldr	r7, [r3, #36]
  438274:	e5973000 	ldr	r3, [r7]
  438278:	e5936014 	ldr	r6, [r3, #20]
  43827c:	eb0324c8 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  438280:	eb032f4c 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  438284:	e3500000 	cmp	r0, #0	; 0x0
  438288:	e58d0054 	str	r0, [sp, #84]
  43828c:	0a000005 	beq	4382a8 <_ZNK9HudScreen12tappedTargetERN3glf5PointIsEERKN6glitch4core8vector3dIfEE+0x78>
  438290:	e5903000 	ldr	r3, [r0]
  438294:	e3a01001 	mov	r1, #1	; 0x1
  438298:	e513300c 	ldr	r3, [r3, #-12]
  43829c:	e2833004 	add	r3, r3, #4	; 0x4
  4382a0:	e0800003 	add	r0, r0, r3
  4382a4:	ebfd3a65 	bl	386c40 <__aeabi_uwrite8+0x610>
  4382a8:	e1a01007 	mov	r1, r7
  4382ac:	e28d0034 	add	r0, sp, #52	; 0x34
  4382b0:	e28d204c 	add	r2, sp, #76	; 0x4c
  4382b4:	e28d3054 	add	r3, sp, #84	; 0x54
  4382b8:	e12fff36 	blx	r6
  4382bc:	e59d6054 	ldr	r6, [sp, #84]
  4382c0:	e3560000 	cmp	r6, #0	; 0x0
  4382c4:	0a000007 	beq	4382e8 <_ZNK9HudScreen12tappedTargetERN3glf5PointIsEERKN6glitch4core8vector3dIfEE+0xb8>
  4382c8:	e5963000 	ldr	r3, [r6]
  4382cc:	e3a01001 	mov	r1, #1	; 0x1
  4382d0:	e513800c 	ldr	r8, [r3, #-12]
  4382d4:	e0867008 	add	r7, r6, r8
  4382d8:	e2870004 	add	r0, r7, #4	; 0x4
  4382dc:	ebfd3a65 	bl	386c78 <__aeabi_uwrite8+0x648>
  4382e0:	e3500000 	cmp	r0, #0	; 0x0
  4382e4:	0a000038 	beq	4383cc <_ZNK9HudScreen12tappedTargetERN3glf5PointIsEERKN6glitch4core8vector3dIfEE+0x19c>
  4382e8:	eddd6a11 	flds	s13, [sp, #68]
  4382ec:	ed9d5a0e 	flds	s10, [sp, #56]
  4382f0:	ee767ac5 	fsubs	s15, s13, s10
  4382f4:	ed9d6a10 	flds	s12, [sp, #64]
  4382f8:	eddd4a0d 	flds	s9, [sp, #52]
  4382fc:	ed9d7a12 	flds	s14, [sp, #72]
  438300:	eddd5a0f 	flds	s11, [sp, #60]
  438304:	ee677aa7 	fmuls	s15, s15, s15
  438308:	ee364a64 	fsubs	s8, s12, s9
  43830c:	ee447a04 	fmacs	s15, s8, s8
  438310:	ee374a65 	fsubs	s8, s14, s11
  438314:	ee447a04 	fmacs	s15, s8, s8
  438318:	eef57a40 	fcmpzs	s15
  43831c:	eef1fa10 	fmstat
  438320:	1a000032 	bne	4383f0 <_ZNK9HudScreen12tappedTargetERN3glf5PointIsEERKN6glitch4core8vector3dIfEE+0x1c0>
  438324:	e59f314c 	ldr	r3, [pc, #332]	; 438478 <_ZNK9HudScreen12tappedTargetERN3glf5PointIsEERKN6glitch4core8vector3dIfEE+0x248>
  438328:	e7943003 	ldr	r3, [r4, r3]
  43832c:	e5d33000 	ldrb	r3, [r3]
  438330:	e3530000 	cmp	r3, #0	; 0x0
  438334:	0a00000f 	beq	438378 <_ZNK9HudScreen12tappedTargetERN3glf5PointIsEERKN6glitch4core8vector3dIfEE+0x148>
  438338:	e59f313c 	ldr	r3, [pc, #316]	; 43847c <_ZNK9HudScreen12tappedTargetERN3glf5PointIsEERKN6glitch4core8vector3dIfEE+0x24c>
  43833c:	e7941003 	ldr	r1, [r4, r3]
  438340:	e59f3138 	ldr	r3, [pc, #312]	; 438480 <_ZNK9HudScreen12tappedTargetERN3glf5PointIsEERKN6glitch4core8vector3dIfEE+0x250>
  438344:	e591c000 	ldr	ip, [r1]
  438348:	e7942003 	ldr	r2, [r4, r3]
  43834c:	e59f3130 	ldr	r3, [pc, #304]	; 438484 <_ZNK9HudScreen12tappedTargetERN3glf5PointIsEERKN6glitch4core8vector3dIfEE+0x254>
  438350:	e581c004 	str	ip, [r1, #4]
  438354:	e5920000 	ldr	r0, [r2]
  438358:	e7943003 	ldr	r3, [r4, r3]
  43835c:	ed837a05 	fsts	s14, [r3, #20]
  438360:	edc34a00 	fsts	s9, [r3]
  438364:	ed835a01 	fsts	s10, [r3, #4]
  438368:	edc35a02 	fsts	s11, [r3, #8]
  43836c:	ed836a03 	fsts	s12, [r3, #12]
  438370:	edc36a04 	fsts	s13, [r3, #16]
  438374:	e5820004 	str	r0, [r2, #4]
  438378:	e1a00005 	mov	r0, r5
  43837c:	e28d101c 	add	r1, sp, #28	; 0x1c
  438380:	e3a02001 	mov	r2, #1	; 0x1
  438384:	edcd4a07 	fsts	s9, [sp, #28]
  438388:	ed8d5a08 	fsts	s10, [sp, #32]
  43838c:	edcd5a09 	fsts	s11, [sp, #36]
  438390:	ed8d6a0a 	fsts	s12, [sp, #40]
  438394:	edcd6a0b 	fsts	s13, [sp, #44]
  438398:	ed8d7a0c 	fsts	s14, [sp, #48]
  43839c:	eb000039 	bl	438488 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb>
  4383a0:	e2504000 	subs	r4, r0, #0	; 0x0
  4383a4:	0a00001e 	beq	438424 <_ZNK9HudScreen12tappedTargetERN3glf5PointIsEERKN6glitch4core8vector3dIfEE+0x1f4>
  4383a8:	e5943000 	ldr	r3, [r4]
  4383ac:	e1a00004 	mov	r0, r4
  4383b0:	e1a0e00f 	mov	lr, pc
  4383b4:	e593f098 	ldr	pc, [r3, #152]
  4383b8:	e3500000 	cmp	r0, #0	; 0x0
  4383bc:	13a04000 	movne	r4, #0	; 0x0
  4383c0:	e1a00004 	mov	r0, r4
  4383c4:	e28dd058 	add	sp, sp, #88	; 0x58
  4383c8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4383cc:	e1a00007 	mov	r0, r7
  4383d0:	e7963008 	ldr	r3, [r6, r8]
  4383d4:	e1a0e00f 	mov	lr, pc
  4383d8:	e593f008 	ldr	pc, [r3, #8]
  4383dc:	e7963008 	ldr	r3, [r6, r8]
  4383e0:	e1a00007 	mov	r0, r7
  4383e4:	e1a0e00f 	mov	lr, pc
  4383e8:	e593f004 	ldr	pc, [r3, #4]
  4383ec:	eaffffbd 	b	4382e8 <_ZNK9HudScreen12tappedTargetERN3glf5PointIsEERKN6glitch4core8vector3dIfEE+0xb8>
  4383f0:	eeb14ae7 	fsqrts	s8, s15
  4383f4:	eeb44a44 	fcmps	s8, s8
  4383f8:	eef1fa10 	fmstat
  4383fc:	0affffc8 	beq	438324 <_ZNK9HudScreen12tappedTargetERN3glf5PointIsEERKN6glitch4core8vector3dIfEE+0xf4>
  438400:	ee170a90 	fmrs	r0, s15
  438404:	ebfce107 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  438408:	ed9d6a10 	flds	s12, [sp, #64]
  43840c:	eddd6a11 	flds	s13, [sp, #68]
  438410:	ed9d7a12 	flds	s14, [sp, #72]
  438414:	eddd4a0d 	flds	s9, [sp, #52]
  438418:	ed9d5a0e 	flds	s10, [sp, #56]
  43841c:	eddd5a0f 	flds	s11, [sp, #60]
  438420:	eaffffbf 	b	438324 <_ZNK9HudScreen12tappedTargetERN3glf5PointIsEERKN6glitch4core8vector3dIfEE+0xf4>
  438424:	e1a02004 	mov	r2, r4
  438428:	e1a00005 	mov	r0, r5
  43842c:	e28d1004 	add	r1, sp, #4	; 0x4
  438430:	eddd7a0d 	flds	s15, [sp, #52]
  438434:	edcd7a01 	fsts	s15, [sp, #4]
  438438:	eddd7a0e 	flds	s15, [sp, #56]
  43843c:	edcd7a02 	fsts	s15, [sp, #8]
  438440:	eddd7a0f 	flds	s15, [sp, #60]
  438444:	edcd7a03 	fsts	s15, [sp, #12]
  438448:	eddd7a10 	flds	s15, [sp, #64]
  43844c:	edcd7a04 	fsts	s15, [sp, #16]
  438450:	eddd7a11 	flds	s15, [sp, #68]
  438454:	edcd7a05 	fsts	s15, [sp, #20]
  438458:	eddd7a12 	flds	s15, [sp, #72]
  43845c:	edcd7a06 	fsts	s15, [sp, #24]
  438460:	eb000008 	bl	438488 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb>
  438464:	e2504000 	subs	r4, r0, #0	; 0x0
  438468:	0affffd4 	beq	4383c0 <_ZNK9HudScreen12tappedTargetERN3glf5PointIsEERKN6glitch4core8vector3dIfEE+0x190>
  43846c:	eaffffcd 	b	4383a8 <_ZNK9HudScreen12tappedTargetERN3glf5PointIsEERKN6glitch4core8vector3dIfEE+0x178>
  438470:	00a4d264 	.word	0x00a4d264
  438474:	000047e0 	.word	0x000047e0
  438478:	000016ac 	.word	0x000016ac
  43847c:	00002014 	.word	0x00002014
  438480:	0000173c 	.word	0x0000173c
  438484:	000033a0 	.word	0x000033a0

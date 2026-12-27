/* _ZN7Vehicle14_handleWheelieERKN6glitch4core8vector2dIfEERKNS1_8vector3dIfEE
 * Vehicle::_handleWheelie(glitch::core::vector2d<float> const&, glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19165
 * Address: 0x006212e4  Size: 0x2c4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 19165
 * Status: analysis listing
 */

006212e4 <_ZN7Vehicle14_handleWheelieERKN6glitch4core8vector2dIfEERKNS1_8vector3dIfEE>:
  6212e4:	e92d4070 	push	{r4, r5, r6, lr}
  6212e8:	ed2d8b02 	vstmdb	sp!, {d8}
  6212ec:	e5d03352 	ldrb	r3, [r0, #850]
  6212f0:	e24dd010 	sub	sp, sp, #16	; 0x10
  6212f4:	e1a04000 	mov	r4, r0
  6212f8:	e3530000 	cmp	r3, #0	; 0x0
  6212fc:	e1a05001 	mov	r5, r1
  621300:	e1a06002 	mov	r6, r2
  621304:	1a000002 	bne	621314 <_ZN7Vehicle14_handleWheelieERKN6glitch4core8vector2dIfEERKNS1_8vector3dIfEE+0x30>
  621308:	e28dd010 	add	sp, sp, #16	; 0x10
  62130c:	ecbd8b02 	vldmia	sp!, {d8}
  621310:	e8bd8070 	pop	{r4, r5, r6, pc}
  621314:	ebf5bdbc 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  621318:	e5d030ca 	ldrb	r3, [r0, #202]
  62131c:	e3530000 	cmp	r3, #0	; 0x0
  621320:	0afffff8 	beq	621308 <_ZN7Vehicle14_handleWheelieERKN6glitch4core8vector2dIfEERKNS1_8vector3dIfEE+0x24>
  621324:	e59437d0 	ldr	r3, [r4, #2000]
  621328:	ed9f6a92 	flds	s12, [pc, #584]
  62132c:	ed846acc 	fsts	s12, [r4, #816]
  621330:	e3530000 	cmp	r3, #0	; 0x0
  621334:	dafffff3 	ble	621308 <_ZN7Vehicle14_handleWheelieERKN6glitch4core8vector2dIfEERKNS1_8vector3dIfEE+0x24>
  621338:	e59f2260 	ldr	r2, [pc, #608]	; 6215a0 <_ZN7Vehicle14_handleWheelieERKN6glitch4core8vector2dIfEERKNS1_8vector3dIfEE+0x2bc>
  62133c:	e59437dc 	ldr	r3, [r4, #2012]
  621340:	e79f2002 	ldr	r2, [pc, r2]
  621344:	e5931000 	ldr	r1, [r3]
  621348:	e5922000 	ldr	r2, [r2]
  62134c:	e1510002 	cmp	r1, r2
  621350:	1affffec 	bne	621308 <_ZN7Vehicle14_handleWheelieERKN6glitch4core8vector2dIfEERKNS1_8vector3dIfEE+0x24>
  621354:	e5d42350 	ldrb	r2, [r4, #848]
  621358:	e3520000 	cmp	r2, #0	; 0x0
  62135c:	1affffe9 	bne	621308 <_ZN7Vehicle14_handleWheelieERKN6glitch4core8vector2dIfEERKNS1_8vector3dIfEE+0x24>
  621360:	edd67a01 	flds	s15, [r6, #4]
  621364:	ee277aa7 	fmuls	s14, s15, s15
  621368:	edd63a00 	flds	s7, [r6]
  62136c:	edd56a01 	flds	s13, [r5, #4]
  621370:	ed964a02 	flds	s8, [r6, #8]
  621374:	edd54a00 	flds	s9, [r5]
  621378:	edd47a52 	flds	s15, [r4, #328]
  62137c:	ed945a51 	flds	s10, [r4, #324]
  621380:	edd45a53 	flds	s11, [r4, #332]
  621384:	ee037aa3 	fmacs	s14, s7, s7
  621388:	ee666aa6 	fmuls	s13, s13, s13
  62138c:	ee047a04 	fmacs	s14, s8, s8
  621390:	ee446aa4 	fmacs	s13, s9, s9
  621394:	ee677aa7 	fmuls	s15, s15, s15
  621398:	ee867a87 	fdivs	s14, s13, s14
  62139c:	ee457a05 	fmacs	s15, s10, s10
  6213a0:	ee457aa5 	fmacs	s15, s11, s11
  6213a4:	eef76a00 	fconsts	s13, #112
  6213a8:	ee367ac7 	fsubs	s14, s13, s14
  6213ac:	eddf6a72 	flds	s13, [pc, #456]
  6213b0:	eef47ae6 	fcmpes	s15, s13
  6213b4:	ed847acd 	fsts	s14, [r4, #820]
  6213b8:	e5933000 	ldr	r3, [r3]
  6213bc:	e2833e6a 	add	r3, r3, #1696	; 0x6a0
  6213c0:	e283300c 	add	r3, r3, #12	; 0xc
  6213c4:	eef1fa10 	fmstat
  6213c8:	ed938a00 	flds	s16, [r3]
  6213cc:	da000005 	ble	6213e8 <_ZN7Vehicle14_handleWheelieERKN6glitch4core8vector2dIfEERKNS1_8vector3dIfEE+0x104>
  6213d0:	ed947ad7 	flds	s14, [r4, #860]
  6213d4:	ee387a47 	fsubs	s14, s16, s14
  6213d8:	eddf7a68 	flds	s15, [pc, #416]
  6213dc:	ed848ad7 	fsts	s16, [r4, #860]
  6213e0:	ee076a27 	fmacs	s12, s14, s15
  6213e4:	ed846acc 	fsts	s12, [r4, #816]
  6213e8:	e28d5004 	add	r5, sp, #4	; 0x4
  6213ec:	e5943000 	ldr	r3, [r4]
  6213f0:	e1a01004 	mov	r1, r4
  6213f4:	e1a00005 	mov	r0, r5
  6213f8:	e1a0e00f 	mov	lr, pc
  6213fc:	e593f078 	ldr	pc, [r3, #120]
  621400:	e1a00005 	mov	r0, r5
  621404:	eddf7a5b 	flds	s15, [pc, #364]
  621408:	edcd7a03 	fsts	s15, [sp, #12]
  62140c:	ebf74cf1 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  621410:	e59f318c 	ldr	r3, [pc, #396]	; 6215a4 <_ZN7Vehicle14_handleWheelieERKN6glitch4core8vector2dIfEERKNS1_8vector3dIfEE+0x2c0>
  621414:	eef71a00 	fconsts	s3, #112
  621418:	edd45a52 	flds	s11, [r4, #328]
  62141c:	e79f3003 	ldr	r3, [pc, r3]
  621420:	ed937a00 	flds	s14, [r3]
  621424:	edd47a4f 	flds	s15, [r4, #316]
  621428:	eddf6a55 	flds	s13, [pc, #340]
  62142c:	ed946a51 	flds	s12, [r4, #324]
  621430:	edd42a4e 	flds	s5, [r4, #312]
  621434:	ed945a53 	flds	s10, [r4, #332]
  621438:	ed942a50 	flds	s4, [r4, #320]
  62143c:	ed9d4a02 	flds	s8, [sp, #8]
  621440:	eddd4a01 	flds	s9, [sp, #4]
  621444:	eddd3a03 	flds	s7, [sp, #12]
  621448:	ed9f3a4e 	flds	s6, [pc, #312]
  62144c:	eebc7ac7 	ftouizs	s14, s14
  621450:	eeb87a47 	fuitos	s14, s14
  621454:	ee817a87 	fdivs	s14, s3, s14
  621458:	ee757ae7 	fsubs	s15, s11, s15
  62145c:	ee677aa6 	fmuls	s15, s15, s13
  621460:	ee762a62 	fsubs	s5, s12, s5
  621464:	ee677a87 	fmuls	s15, s15, s14
  621468:	ee622aa6 	fmuls	s5, s5, s13
  62146c:	ee352a42 	fsubs	s4, s10, s4
  621470:	ee622a87 	fmuls	s5, s5, s14
  621474:	ee677a84 	fmuls	s15, s15, s8
  621478:	ee626a26 	fmuls	s13, s4, s13
  62147c:	ee427aa4 	fmacs	s15, s5, s9
  621480:	ee267a87 	fmuls	s14, s13, s14
  621484:	ee477a23 	fmacs	s15, s14, s7
  621488:	eef47ac3 	fcmpes	s15, s6
  62148c:	eef1fa10 	fmstat
  621490:	ca000024 	bgt	621528 <_ZN7Vehicle14_handleWheelieERKN6glitch4core8vector2dIfEERKNS1_8vector3dIfEE+0x244>
  621494:	eddf6a3c 	flds	s13, [pc, #240]
  621498:	eef47ae6 	fcmpes	s15, s13
  62149c:	eef1fa10 	fmstat
  6214a0:	4a00002e 	bmi	621560 <_ZN7Vehicle14_handleWheelieERKN6glitch4core8vector2dIfEERKNS1_8vector3dIfEE+0x27c>
  6214a4:	ed9f7a34 	flds	s14, [pc, #208]
  6214a8:	ee273a87 	fmuls	s6, s15, s14
  6214ac:	eddf6a37 	flds	s13, [pc, #220]
  6214b0:	ed947acc 	flds	s14, [r4, #816]
  6214b4:	ee037a26 	fmacs	s14, s6, s13
  6214b8:	eef57ac0 	fcmpezs	s15
  6214bc:	ed847acc 	fsts	s14, [r4, #816]
  6214c0:	eef1fa10 	fmstat
  6214c4:	5a00001c 	bpl	62153c <_ZN7Vehicle14_handleWheelieERKN6glitch4core8vector2dIfEERKNS1_8vector3dIfEE+0x258>
  6214c8:	eeb73a00 	fconsts	s6, #112
  6214cc:	eef16a48 	fnegs	s13, s16
  6214d0:	eef46ac3 	fcmpes	s13, s6
  6214d4:	eef1fa10 	fmstat
  6214d8:	cef06a43 	fcpysgt	s13, s6
  6214dc:	ca000003 	bgt	6214f0 <_ZN7Vehicle14_handleWheelieERKN6glitch4core8vector2dIfEERKNS1_8vector3dIfEE+0x20c>
  6214e0:	eef56a40 	fcmpzs	s13
  6214e4:	ed9f3a23 	flds	s6, [pc, #140]
  6214e8:	eef1fa10 	fmstat
  6214ec:	4ef06a43 	fcpysmi	s13, s6
  6214f0:	ee676aa6 	fmuls	s13, s15, s13
  6214f4:	eddf7a26 	flds	s15, [pc, #152]
  6214f8:	ee263aa7 	fmuls	s6, s13, s15
  6214fc:	edd46ad5 	flds	s13, [r4, #852]
  621500:	ee657a84 	fmuls	s15, s11, s8
  621504:	ee467a24 	fmacs	s15, s12, s9
  621508:	ee457a23 	fmacs	s15, s10, s7
  62150c:	ee286a27 	fmuls	s12, s16, s15
  621510:	ee737a07 	fadds	s15, s6, s14
  621514:	ed9f7a1f 	flds	s14, [pc, #124]
  621518:	ee467a07 	fmacs	s15, s12, s14
  62151c:	ee677aa6 	fmuls	s15, s15, s13
  621520:	edc47acc 	fsts	s15, [r4, #816]
  621524:	eaffff77 	b	621308 <_ZN7Vehicle14_handleWheelieERKN6glitch4core8vector2dIfEERKNS1_8vector3dIfEE+0x24>
  621528:	ed947acc 	flds	s14, [r4, #816]
  62152c:	eddf7a1a 	flds	s15, [pc, #104]
  621530:	ee377a27 	fadds	s14, s14, s15
  621534:	eef07a43 	fcpys	s15, s6
  621538:	ed847acc 	fsts	s14, [r4, #816]
  62153c:	eef76a00 	fconsts	s13, #112
  621540:	eeb48ae6 	fcmpes	s16, s13
  621544:	eef1fa10 	fmstat
  621548:	caffffe8 	bgt	6214f0 <_ZN7Vehicle14_handleWheelieERKN6glitch4core8vector2dIfEERKNS1_8vector3dIfEE+0x20c>
  62154c:	eeb58ac0 	fcmpezs	s16
  621550:	eddf6a08 	flds	s13, [pc, #32]
  621554:	eef1fa10 	fmstat
  621558:	5ef06a48 	fcpyspl	s13, s16
  62155c:	eaffffe3 	b	6214f0 <_ZN7Vehicle14_handleWheelieERKN6glitch4core8vector2dIfEERKNS1_8vector3dIfEE+0x20c>
  621560:	ed947acc 	flds	s14, [r4, #816]
  621564:	eddf7a0c 	flds	s15, [pc, #48]
  621568:	ee377a67 	fsubs	s14, s14, s15
  62156c:	eef07a66 	fcpys	s15, s13
  621570:	ed847acc 	fsts	s14, [r4, #816]
  621574:	eaffffd3 	b	6214c8 <_ZN7Vehicle14_handleWheelieERKN6glitch4core8vector2dIfEERKNS1_8vector3dIfEE+0x1e4>
  621578:	00000000 	.word	0x00000000
  62157c:	3dcccccd 	.word	0x3dcccccd
  621580:	4688b800 	.word	0x4688b800
  621584:	447a0000 	.word	0x447a0000
  621588:	42c80000 	.word	0x42c80000
  62158c:	c2c80000 	.word	0xc2c80000
  621590:	42c00000 	.word	0x42c00000
  621594:	43100000 	.word	0x43100000
  621598:	42340000 	.word	0x42340000
  62159c:	44700000 	.word	0x44700000
  6215a0:	008678ac 	.word	0x008678ac
  6215a4:	00868588 	.word	0x00868588

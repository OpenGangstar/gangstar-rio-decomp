/* _ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf
 * PhysicAttributes::GetTriangleFromPos(glitch::core::vector3d<float> const&, float&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26813
 * Address: 0x003d82b0  Size: 0x508
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 26813
 * Status: analysis listing
 */

003d82b0 <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf>:
  3d82b0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3d82b4:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  3d82b8:	e59f3348 	ldr	r3, [pc, #840]	; 3d8608 <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf+0x358>
  3d82bc:	e24dd064 	sub	sp, sp, #100	; 0x64
  3d82c0:	e08f3003 	add	r3, pc, r3
  3d82c4:	e58d3018 	str	r3, [sp, #24]
  3d82c8:	e59f333c 	ldr	r3, [pc, #828]	; 3d860c <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf+0x35c>
  3d82cc:	e59d5018 	ldr	r5, [sp, #24]
  3d82d0:	e58d002c 	str	r0, [sp, #44]
  3d82d4:	e58d2034 	str	r2, [sp, #52]
  3d82d8:	e7953003 	ldr	r3, [r5, r3]
  3d82dc:	e5933000 	ldr	r3, [r3]
  3d82e0:	ea000007 	b	3d8304 <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf+0x54>
  3d82e4:	e1a020a2 	lsr	r2, r2, #1
  3d82e8:	edd37a01 	flds	s15, [r3, #4]
  3d82ec:	e0812102 	add	r2, r1, r2, lsl #2
  3d82f0:	ed927a00 	flds	s14, [r2]
  3d82f4:	eeb47ae7 	fcmpes	s14, s15
  3d82f8:	eef1fa10 	fmstat
  3d82fc:	c593300c 	ldrgt	r3, [r3, #12]
  3d8300:	d5933008 	ldrle	r3, [r3, #8]
  3d8304:	e5d32000 	ldrb	r2, [r3]
  3d8308:	e3120001 	tst	r2, #1	; 0x1
  3d830c:	1afffff4 	bne	3d82e4 <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf+0x34>
  3d8310:	e59f22f8 	ldr	r2, [pc, #760]	; 3d8610 <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf+0x360>
  3d8314:	eddf7ab8 	flds	s15, [pc, #736]
  3d8318:	e59d0018 	ldr	r0, [sp, #24]
  3d831c:	e1d390bc 	ldrh	r9, [r3, #12]
  3d8320:	edcd7a11 	fsts	s15, [sp, #68]
  3d8324:	edcd7a15 	fsts	s15, [sp, #84]
  3d8328:	edcd7a16 	fsts	s15, [sp, #88]
  3d832c:	e7902002 	ldr	r2, [r0, r2]
  3d8330:	edcd7a17 	fsts	s15, [sp, #92]
  3d8334:	edcd7a12 	fsts	s15, [sp, #72]
  3d8338:	edcd7a13 	fsts	s15, [sp, #76]
  3d833c:	edcd7a14 	fsts	s15, [sp, #80]
  3d8340:	edcd7a0f 	fsts	s15, [sp, #60]
  3d8344:	edcd7a10 	fsts	s15, [sp, #64]
  3d8348:	e593c008 	ldr	ip, [r3, #8]
  3d834c:	e3590000 	cmp	r9, #0	; 0x0
  3d8350:	e5923000 	ldr	r3, [r2]
  3d8354:	e083c10c 	add	ip, r3, ip, lsl #2
  3d8358:	0a0000f8 	beq	3d8740 <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf+0x490>
  3d835c:	e28d2048 	add	r2, sp, #72	; 0x48
  3d8360:	e58d201c 	str	r2, [sp, #28]
  3d8364:	e59f22a8 	ldr	r2, [pc, #680]	; 3d8614 <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf+0x364>
  3d8368:	e28d303c 	add	r3, sp, #60	; 0x3c
  3d836c:	e58d3020 	str	r3, [sp, #32]
  3d8370:	e3e05000 	mvn	r5, #0	; 0x0
  3d8374:	e3a03000 	mov	r3, #0	; 0x0
  3d8378:	e58d5030 	str	r5, [sp, #48]
  3d837c:	e7904002 	ldr	r4, [r0, r2]
  3d8380:	e28da054 	add	sl, sp, #84	; 0x54
  3d8384:	e59d201c 	ldr	r2, [sp, #28]
  3d8388:	e28a0004 	add	r0, sl, #4	; 0x4
  3d838c:	e59d5020 	ldr	r5, [sp, #32]
  3d8390:	ed9f1a9a 	flds	s2, [pc, #616]
  3d8394:	e2822004 	add	r2, r2, #4	; 0x4
  3d8398:	e58d0014 	str	r0, [sp, #20]
  3d839c:	e2855004 	add	r5, r5, #4	; 0x4
  3d83a0:	e58d2024 	str	r2, [sp, #36]
  3d83a4:	e58d5028 	str	r5, [sp, #40]
  3d83a8:	eddf0a95 	flds	s1, [pc, #596]
  3d83ac:	e1a02103 	lsl	r2, r3, #2
  3d83b0:	e594700c 	ldr	r7, [r4, #12]
  3d83b4:	e08c0002 	add	r0, ip, r2
  3d83b8:	e594b02c 	ldr	fp, [r4, #44]
  3d83bc:	e19c50b2 	ldrh	r5, [ip, r2]
  3d83c0:	e1d080b2 	ldrh	r8, [r0, #2]
  3d83c4:	e5d00002 	ldrb	r0, [r0, #2]
  3d83c8:	e1a050a5 	lsr	r5, r5, #1
  3d83cc:	e1a081a8 	lsr	r8, r8, #3
  3d83d0:	e2000007 	and	r0, r0, #7	; 0x7
  3d83d4:	e0888188 	add	r8, r8, r8, lsl #3
  3d83d8:	e1a06280 	lsl	r6, r0, #5
  3d83dc:	e0877108 	add	r7, r7, r8, lsl #2
  3d83e0:	e0460100 	sub	r0, r6, r0, lsl #2
  3d83e4:	e5976008 	ldr	r6, [r7, #8]
  3d83e8:	e7960000 	ldr	r0, [r6, r0]
  3d83ec:	e0805285 	add	r5, r0, r5, lsl #5
  3d83f0:	e5950014 	ldr	r0, [r5, #20]
  3d83f4:	e7db0080 	ldrb	r0, [fp, r0, lsl #1]
  3d83f8:	e2000006 	and	r0, r0, #6	; 0x6
  3d83fc:	e3500004 	cmp	r0, #4	; 0x4
  3d8400:	0a000071 	beq	3d85cc <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf+0x31c>
  3d8404:	e1d560bc 	ldrh	r6, [r5, #12]
  3d8408:	e285500c 	add	r5, r5, #12	; 0xc
  3d840c:	e5978014 	ldr	r8, [r7, #20]
  3d8410:	e0866086 	add	r6, r6, r6, lsl #1
  3d8414:	e1a06086 	lsl	r6, r6, #1
  3d8418:	e0880006 	add	r0, r8, r6
  3d841c:	e19880f6 	ldrsh	r8, [r8, r6]
  3d8420:	e1d060f2 	ldrsh	r6, [r0, #2]
  3d8424:	e1d000f4 	ldrsh	r0, [r0, #4]
  3d8428:	ee040a10 	fmsr	s8, r0
  3d842c:	e1a08108 	lsl	r8, r8, #2
  3d8430:	eeb84ac4 	fsitos	s8, s8
  3d8434:	ee058a10 	fmsr	s10, r8
  3d8438:	e1a06106 	lsl	r6, r6, #2
  3d843c:	ee056a90 	fmsr	s11, r6
  3d8440:	eeb85ac5 	fsitos	s10, s10
  3d8444:	ed8d4a17 	fsts	s8, [sp, #92]
  3d8448:	eef85ae5 	fsitos	s11, s11
  3d844c:	ed8d5a15 	fsts	s10, [sp, #84]
  3d8450:	edcd5a16 	fsts	s11, [sp, #88]
  3d8454:	e1d560b2 	ldrh	r6, [r5, #2]
  3d8458:	e5978014 	ldr	r8, [r7, #20]
  3d845c:	e0866086 	add	r6, r6, r6, lsl #1
  3d8460:	e1a06086 	lsl	r6, r6, #1
  3d8464:	e0880006 	add	r0, r8, r6
  3d8468:	e19880f6 	ldrsh	r8, [r8, r6]
  3d846c:	e1d060f2 	ldrsh	r6, [r0, #2]
  3d8470:	e1d000f4 	ldrsh	r0, [r0, #4]
  3d8474:	ee030a10 	fmsr	s6, r0
  3d8478:	e1a08108 	lsl	r8, r8, #2
  3d847c:	eeb83ac3 	fsitos	s6, s6
  3d8480:	e1a06106 	lsl	r6, r6, #2
  3d8484:	ee078a10 	fmsr	s14, r8
  3d8488:	ee076a90 	fmsr	s15, r6
  3d848c:	eeb87ac7 	fsitos	s14, s14
  3d8490:	ed8d3a14 	fsts	s6, [sp, #80]
  3d8494:	eef87ae7 	fsitos	s15, s15
  3d8498:	ed8d7a12 	fsts	s14, [sp, #72]
  3d849c:	edcd7a13 	fsts	s15, [sp, #76]
  3d84a0:	e1d550b4 	ldrh	r5, [r5, #4]
  3d84a4:	e5976014 	ldr	r6, [r7, #20]
  3d84a8:	e0855085 	add	r5, r5, r5, lsl #1
  3d84ac:	e1a05085 	lsl	r5, r5, #1
  3d84b0:	e0860005 	add	r0, r6, r5
  3d84b4:	e19660f5 	ldrsh	r6, [r6, r5]
  3d84b8:	e1d050f2 	ldrsh	r5, [r0, #2]
  3d84bc:	e1d000f4 	ldrsh	r0, [r0, #4]
  3d84c0:	ee030a90 	fmsr	s7, r0
  3d84c4:	e1a06106 	lsl	r6, r6, #2
  3d84c8:	ee066a10 	fmsr	s12, r6
  3d84cc:	eeb86ac6 	fsitos	s12, s12
  3d84d0:	e1a05105 	lsl	r5, r5, #2
  3d84d4:	ee065a90 	fmsr	s13, r5
  3d84d8:	e59d5014 	ldr	r5, [sp, #20]
  3d84dc:	eeb47ac6 	fcmpes	s14, s12
  3d84e0:	ed8d6a0f 	fsts	s12, [sp, #60]
  3d84e4:	eef1fa10 	fmstat
  3d84e8:	cef04a46 	fcpysgt	s9, s12
  3d84ec:	c59d0020 	ldrgt	r0, [sp, #32]
  3d84f0:	d59d001c 	ldrle	r0, [sp, #28]
  3d84f4:	def04a47 	fcpysle	s9, s14
  3d84f8:	eef86ae6 	fsitos	s13, s13
  3d84fc:	eef44ac5 	fcmpes	s9, s10
  3d8500:	edcd6a10 	fsts	s13, [sp, #64]
  3d8504:	eef1fa10 	fmstat
  3d8508:	eef47ae6 	fcmpes	s15, s13
  3d850c:	51a0000a 	movpl	r0, sl
  3d8510:	eef1fa10 	fmstat
  3d8514:	cef04a66 	fcpysgt	s9, s13
  3d8518:	def04a67 	fcpysle	s9, s15
  3d851c:	eef83ae3 	fsitos	s7, s7
  3d8520:	eef44ae5 	fcmpes	s9, s11
  3d8524:	edcd3a11 	fsts	s7, [sp, #68]
  3d8528:	edd02a00 	flds	s5, [r0]
  3d852c:	c59d0028 	ldrgt	r0, [sp, #40]
  3d8530:	d59d0024 	ldrle	r0, [sp, #36]
  3d8534:	eef1fa10 	fmstat
  3d8538:	eeb47ac6 	fcmpes	s14, s12
  3d853c:	51a00005 	movpl	r0, r5
  3d8540:	edd01a00 	flds	s3, [r0]
  3d8544:	e59d5014 	ldr	r5, [sp, #20]
  3d8548:	eef1fa10 	fmstat
  3d854c:	4ef04a46 	fcpysmi	s9, s12
  3d8550:	459d0020 	ldrmi	r0, [sp, #32]
  3d8554:	559d001c 	ldrpl	r0, [sp, #28]
  3d8558:	5ef04a47 	fcpyspl	s9, s14
  3d855c:	eef44ac5 	fcmpes	s9, s10
  3d8560:	eef1fa10 	fmstat
  3d8564:	eef47ae6 	fcmpes	s15, s13
  3d8568:	d1a0000a 	movle	r0, sl
  3d856c:	ed902a00 	flds	s4, [r0]
  3d8570:	eef1fa10 	fmstat
  3d8574:	4ef04a66 	fcpysmi	s9, s13
  3d8578:	459d0028 	ldrmi	r0, [sp, #40]
  3d857c:	559d0024 	ldrpl	r0, [sp, #36]
  3d8580:	5ef04a67 	fcpyspl	s9, s15
  3d8584:	eef44ae5 	fcmpes	s9, s11
  3d8588:	edd14a00 	flds	s9, [r1]
  3d858c:	eef1fa10 	fmstat
  3d8590:	eef42ae4 	fcmpes	s5, s9
  3d8594:	d1a00005 	movle	r0, r5
  3d8598:	edd02a00 	flds	s5, [r0]
  3d859c:	eef1fa10 	fmstat
  3d85a0:	ca000009 	bgt	3d85cc <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf+0x31c>
  3d85a4:	eeb42ae4 	fcmpes	s4, s9
  3d85a8:	eef1fa10 	fmstat
  3d85ac:	4a000006 	bmi	3d85cc <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf+0x31c>
  3d85b0:	ed912a01 	flds	s4, [r1, #4]
  3d85b4:	eef41ac2 	fcmpes	s3, s4
  3d85b8:	eef1fa10 	fmstat
  3d85bc:	ca000002 	bgt	3d85cc <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf+0x31c>
  3d85c0:	eef42ac2 	fcmpes	s5, s4
  3d85c4:	eef1fa10 	fmstat
  3d85c8:	5a000015 	bpl	3d8624 <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf+0x374>
  3d85cc:	e2833001 	add	r3, r3, #1	; 0x1
  3d85d0:	e1590003 	cmp	r9, r3
  3d85d4:	8affff74 	bhi	3d83ac <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf+0xfc>
  3d85d8:	e59d2030 	ldr	r2, [sp, #48]
  3d85dc:	e3720001 	cmn	r2, #1	; 0x1
  3d85e0:	0a000056 	beq	3d8740 <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf+0x490>
  3d85e4:	e59d302c 	ldr	r3, [sp, #44]
  3d85e8:	e5832000 	str	r2, [r3]
  3d85ec:	e59d002c 	ldr	r0, [sp, #44]
  3d85f0:	e28dd064 	add	sp, sp, #100	; 0x64
  3d85f4:	ecbd8b06 	vldmia	sp!, {d8-d10}
  3d85f8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3d85fc:	00000000 	.word	0x00000000
  3d8600:	43160000 	.word	0x43160000
  3d8604:	c97423f0 	.word	0xc97423f0
  3d8608:	00aad1e4 	.word	0x00aad1e4
  3d860c:	00002c64 	.word	0x00002c64
  3d8610:	000006f0 	.word	0x000006f0
  3d8614:	00004680 	.word	0x00004680
  3d8618:	0000200c 	.word	0x0000200c
  3d861c:	009554bc 	.word	0x009554bc
  3d8620:	497423f0 	.word	0x497423f0
  3d8624:	ee742ac5 	fsubs	s5, s9, s10
  3d8628:	ed91aa02 	flds	s20, [r1, #8]
  3d862c:	ee379ae5 	fsubs	s18, s15, s11
  3d8630:	ee622a89 	fmuls	s5, s5, s18
  3d8634:	ee721a65 	fsubs	s3, s4, s11
  3d8638:	ee779a45 	fsubs	s19, s14, s10
  3d863c:	ee512aa9 	fmscs	s5, s3, s19
  3d8640:	eef52ac0 	fcmpezs	s5
  3d8644:	eef1fa10 	fmstat
  3d8648:	4affffdf 	bmi	3d85cc <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf+0x31c>
  3d864c:	ee741ac7 	fsubs	s3, s9, s14
  3d8650:	ee762ae7 	fsubs	s5, s13, s15
  3d8654:	ee612aa2 	fmuls	s5, s3, s5
  3d8658:	ee320a67 	fsubs	s0, s4, s15
  3d865c:	ee368a47 	fsubs	s16, s12, s14
  3d8660:	ee502a08 	fmscs	s5, s0, s16
  3d8664:	eef52ac0 	fcmpezs	s5
  3d8668:	eef1fa10 	fmstat
  3d866c:	4affffd6 	bmi	3d85cc <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf+0x31c>
  3d8670:	ee744ac6 	fsubs	s9, s9, s12
  3d8674:	ee358ae6 	fsubs	s16, s11, s13
  3d8678:	ee642a88 	fmuls	s5, s9, s16
  3d867c:	ee322a66 	fsubs	s4, s4, s13
  3d8680:	ee758a46 	fsubs	s17, s10, s12
  3d8684:	ee522a28 	fmscs	s5, s4, s17
  3d8688:	eef52ac0 	fcmpezs	s5
  3d868c:	eef1fa10 	fmstat
  3d8690:	4affffcd 	bmi	3d85cc <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf+0x31c>
  3d8694:	ee692a28 	fmuls	s5, s18, s17
  3d8698:	ee482a69 	fnmacs	s5, s16, s19
  3d869c:	eef52a40 	fcmpzs	s5
  3d86a0:	eef1fa10 	fmstat
  3d86a4:	0affffc8 	beq	3d85cc <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf+0x31c>
  3d86a8:	eeb78a00 	fconsts	s16, #112
  3d86ac:	e59d0034 	ldr	r0, [sp, #52]
  3d86b0:	edd08a00 	flds	s17, [r0]
  3d86b4:	ee365a45 	fsubs	s10, s12, s10
  3d86b8:	eec82a22 	fdivs	s5, s16, s5
  3d86bc:	ee255a02 	fmuls	s10, s10, s4
  3d86c0:	ee765ae5 	fsubs	s11, s13, s11
  3d86c4:	ee377a46 	fsubs	s14, s14, s12
  3d86c8:	ee155aa4 	fmscs	s10, s11, s9
  3d86cc:	ee276a00 	fmuls	s12, s14, s0
  3d86d0:	ee777ae6 	fsubs	s15, s15, s13
  3d86d4:	ee655a22 	fmuls	s11, s10, s5
  3d86d8:	ee176aa1 	fmscs	s12, s15, s3
  3d86dc:	ee737a44 	fsubs	s15, s6, s8
  3d86e0:	ee387a65 	fsubs	s14, s16, s11
  3d86e4:	eeb05a44 	fcpys	s10, s8
  3d86e8:	ee055aa7 	fmacs	s10, s11, s15
  3d86ec:	ee067a62 	fnmacs	s14, s12, s5
  3d86f0:	ee344a63 	fsubs	s8, s8, s7
  3d86f4:	eef07a45 	fcpys	s15, s10
  3d86f8:	ee477a44 	fnmacs	s15, s14, s8
  3d86fc:	ee3aaa01 	fadds	s20, s20, s2
  3d8700:	ee3a7a67 	fsubs	s14, s20, s15
  3d8704:	eeb57ac0 	fcmpezs	s14
  3d8708:	eef1fa10 	fmstat
  3d870c:	da000018 	ble	3d8774 <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf+0x4c4>
  3d8710:	ee3aaa68 	fsubs	s20, s20, s17
  3d8714:	eeb47aca 	fcmpes	s14, s20
  3d8718:	eef1fa10 	fmstat
  3d871c:	4a000002 	bmi	3d872c <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf+0x47c>
  3d8720:	eeb5aac0 	fcmpezs	s20
  3d8724:	eef1fa10 	fmstat
  3d8728:	5a000011 	bpl	3d8774 <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf+0x4c4>
  3d872c:	e59d0034 	ldr	r0, [sp, #52]
  3d8730:	edc07a00 	fsts	s15, [r0]
  3d8734:	e79c2002 	ldr	r2, [ip, r2]
  3d8738:	e58d2030 	str	r2, [sp, #48]
  3d873c:	eaffffa2 	b	3d85cc <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf+0x31c>
  3d8740:	e51f3130 	ldr	r3, [pc, #-304]	; 3d8618 <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf+0x368>
  3d8744:	e59d5018 	ldr	r5, [sp, #24]
  3d8748:	e7953003 	ldr	r3, [r5, r3]
  3d874c:	e5d33000 	ldrb	r3, [r3]
  3d8750:	e3530000 	cmp	r3, #0	; 0x0
  3d8754:	1a00000a 	bne	3d8784 <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf+0x4d4>
  3d8758:	e59d0034 	ldr	r0, [sp, #52]
  3d875c:	ed5f7a51 	flds	s15, [pc, #-324]
  3d8760:	edc07a00 	fsts	s15, [r0]
  3d8764:	e3e03000 	mvn	r3, #0	; 0x0
  3d8768:	e59d202c 	ldr	r2, [sp, #44]
  3d876c:	e5823000 	str	r3, [r2]
  3d8770:	eaffff9d 	b	3d85ec <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf+0x33c>
  3d8774:	eef48a60 	fcmps	s17, s1
  3d8778:	eef1fa10 	fmstat
  3d877c:	1affff92 	bne	3d85cc <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf+0x31c>
  3d8780:	eaffffe9 	b	3d872c <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf+0x47c>
  3d8784:	ed915a02 	flds	s10, [r1, #8]
  3d8788:	eeb75ac5 	fcvtds	d5, s10
  3d878c:	edd16a00 	flds	s13, [r1]
  3d8790:	ed917a01 	flds	s14, [r1, #4]
  3d8794:	e51f0180 	ldr	r0, [pc, #-384]	; 3d861c <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf+0x36c>
  3d8798:	e08f0000 	add	r0, pc, r0
  3d879c:	ed8d5b02 	vstr	d5, [sp, #8]
  3d87a0:	eeb75ae6 	fcvtds	d5, s13
  3d87a4:	eeb77ac7 	fcvtds	d7, s14
  3d87a8:	ec532b15 	vmov	r2, r3, d5
  3d87ac:	ed8d7b00 	vstr	d7, [sp]
  3d87b0:	eb14b1d4 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3d87b4:	eaffffe7 	b	3d8758 <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf+0x4a8>

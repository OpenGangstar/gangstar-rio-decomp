/* _ZN21CustomSkyBoxSceneNode6renderEPv
 * CustomSkyBoxSceneNode::render(void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3175
 * Address: 0x00473180  Size: 0x794
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode; source candidate from embedded path
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Alias symbol indices: 3175
 * Status: analysis listing
 */

00473180 <_ZN21CustomSkyBoxSceneNode6renderEPv>:
  473180:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  473184:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  473188:	e59f943c 	ldr	r9, [pc, #1084]	; 4735cc <_ZN21CustomSkyBoxSceneNode6renderEPv+0x44c>
  47318c:	e59f243c 	ldr	r2, [pc, #1084]	; 4735d0 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x450>
  473190:	e3073abc 	movw	r3, #31420	; 0x7abc
  473194:	e08f9009 	add	r9, pc, r9
  473198:	e3403001 	movt	r3, #1	; 0x1
  47319c:	e24dd05c 	sub	sp, sp, #92	; 0x5c
  4731a0:	e1a05000 	mov	r5, r0
  4731a4:	e7992002 	ldr	r2, [r9, r2]
  4731a8:	e5922000 	ldr	r2, [r2]
  4731ac:	e7923003 	ldr	r3, [r2, r3]
  4731b0:	e593a008 	ldr	sl, [r3, #8]
  4731b4:	eb0238fa 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4731b8:	eb02437e 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  4731bc:	e3a01002 	mov	r1, #2	; 0x2
  4731c0:	e3a02000 	mov	r2, #0	; 0x0
  4731c4:	e59a3000 	ldr	r3, [sl]
  4731c8:	e1a08000 	mov	r8, r0
  4731cc:	e1a0000a 	mov	r0, sl
  4731d0:	e1a0e00f 	mov	lr, pc
  4731d4:	e593f084 	ldr	pc, [r3, #132]
  4731d8:	e3580000 	cmp	r8, #0	; 0x0
  4731dc:	0a000187 	beq	473800 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x680>
  4731e0:	e59f33ec 	ldr	r3, [pc, #1004]	; 4735d4 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x454>
  4731e4:	e7993003 	ldr	r3, [r9, r3]
  4731e8:	e5d34000 	ldrb	r4, [r3]
  4731ec:	e3540000 	cmp	r4, #0	; 0x0
  4731f0:	0a000185 	beq	47380c <_ZN21CustomSkyBoxSceneNode6renderEPv+0x68c>
  4731f4:	e59f23e8 	ldr	r2, [pc, #1000]	; 4735e4 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x464>
  4731f8:	e1a0000a 	mov	r0, sl
  4731fc:	e28d7044 	add	r7, sp, #68	; 0x44
  473200:	ed9f9aee 	flds	s18, [pc, #952]
  473204:	e58d2008 	str	r2, [sp, #8]
  473208:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  47320c:	e59dc008 	ldr	ip, [sp, #8]
  473210:	e59a3000 	ldr	r3, [sl]
  473214:	e799100c 	ldr	r1, [r9, ip]
  473218:	e5911000 	ldr	r1, [r1]
  47321c:	e1a0e00f 	mov	lr, pc
  473220:	e593f100 	ldr	pc, [r3, #256]
  473224:	e1a00005 	mov	r0, r5
  473228:	e3a01001 	mov	r1, #1	; 0x1
  47322c:	e5953000 	ldr	r3, [r5]
  473230:	e1a0e00f 	mov	lr, pc
  473234:	e593f054 	ldr	pc, [r3, #84]
  473238:	e3061a00 	movw	r1, #27136	; 0x6a00
  47323c:	e1a00008 	mov	r0, r8
  473240:	e3441895 	movt	r1, #18581	; 0x4895
  473244:	e5983000 	ldr	r3, [r8]
  473248:	e1a0e00f 	mov	lr, pc
  47324c:	e593f12c 	ldr	pc, [r3, #300]
  473250:	e5983000 	ldr	r3, [r8]
  473254:	e1a00008 	mov	r0, r8
  473258:	e3a01000 	mov	r1, #0	; 0x0
  47325c:	e1a0e00f 	mov	lr, pc
  473260:	e593f028 	ldr	pc, [r3, #40]
  473264:	e1a00007 	mov	r0, r7
  473268:	e1a01008 	mov	r1, r8
  47326c:	eb08959b 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  473270:	ed8d9a13 	fsts	s18, [sp, #76]
  473274:	e1a00008 	mov	r0, r8
  473278:	e5983000 	ldr	r3, [r8]
  47327c:	e1a0e00f 	mov	lr, pc
  473280:	e593f104 	ldr	pc, [r3, #260]
  473284:	eddd7a12 	flds	s15, [sp, #72]
  473288:	ed9d7a11 	flds	s14, [sp, #68]
  47328c:	edd08a01 	flds	s17, [r0, #4]
  473290:	ee788ae7 	fsubs	s17, s17, s15
  473294:	ed908a00 	flds	s16, [r0]
  473298:	ee687aa8 	fmuls	s15, s17, s17
  47329c:	ee388a47 	fsubs	s16, s16, s14
  4732a0:	ed9d7a13 	flds	s14, [sp, #76]
  4732a4:	ee487a08 	fmacs	s15, s16, s16
  4732a8:	ee399a47 	fsubs	s18, s18, s14
  4732ac:	ee497a09 	fmacs	s15, s18, s18
  4732b0:	eef57a40 	fcmpzs	s15
  4732b4:	eef1fa10 	fmstat
  4732b8:	0a000004 	beq	4732d0 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x150>
  4732bc:	ee170a90 	fmrs	r0, s15
  4732c0:	ebfc57a7 	bl	389164 <_ZN6glitch4core21reciprocal_squarerootEf>
  4732c4:	ee070a90 	fmsr	s15, r0
  4732c8:	ee688aa7 	fmuls	s17, s17, s15
  4732cc:	ee288a27 	fmuls	s16, s16, s15
  4732d0:	eeb77ac8 	fcvtds	d7, s16
  4732d4:	e5956168 	ldr	r6, [r5, #360]
  4732d8:	e5961000 	ldr	r1, [r6]
  4732dc:	e59140a0 	ldr	r4, [r1, #160]
  4732e0:	ec532b17 	vmov	r2, r3, d7
  4732e4:	eeb77ae8 	fcvtds	d7, s17
  4732e8:	ec510b17 	vmov	r0, r1, d7
  4732ec:	ebfbf4cc 	bl	370624 <_ZN3glf11GlobalsBaseD1Ev-0xf24>
  4732f0:	ec410b17 	vmov	d7, r0, r1
  4732f4:	eeb76bc7 	fcvtsd	s12, d7
  4732f8:	eeb67b00 	fconstd	d7, #96
  4732fc:	eeb76ac6 	fcvtds	d6, s12
  473300:	ee268b07 	fmuld	d8, d6, d7
  473304:	ec510b18 	vmov	r0, r1, d8
  473308:	ebfbf4fb 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  47330c:	ec410b19 	vmov	d9, r0, r1
  473310:	ec510b18 	vmov	r0, r1, d8
  473314:	ebfbf54c 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  473318:	ed9f6ba6 	vldr	d6, [pc, #664]	; 4735b8 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x438>
  47331c:	ee295b06 	fmuld	d5, d9, d6
  473320:	ec410b13 	vmov	d3, r0, r1
  473324:	ee234b06 	fmuld	d4, d3, d6
  473328:	ee347b05 	faddd	d7, d4, d5
  47332c:	eef77bc7 	fcvtsd	s15, d7
  473330:	ee342b45 	fsubd	d2, d4, d5
  473334:	edcd7a08 	fsts	s15, [sp, #32]
  473338:	ee049b46 	fnmacd	d9, d4, d6
  47333c:	ee677aa7 	fmuls	s15, s15, s15
  473340:	eef74bc2 	fcvtsd	s9, d2
  473344:	ee447aa4 	fmacs	s15, s9, s9
  473348:	edcd4a07 	fsts	s9, [sp, #28]
  47334c:	ee053b06 	fmacd	d3, d5, d6
  473350:	eef76bc9 	fcvtsd	s13, d9
  473354:	ee467aa6 	fmacs	s15, s13, s13
  473358:	edcd6a09 	fsts	s13, [sp, #36]
  47335c:	eeb77bc3 	fcvtsd	s14, d3
  473360:	ee477a07 	fmacs	s15, s14, s14
  473364:	ed8d7a0a 	fsts	s14, [sp, #40]
  473368:	eef57a40 	fcmpzs	s15
  47336c:	eef1fa10 	fmstat
  473370:	0a00000e 	beq	4733b0 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x230>
  473374:	ee170a90 	fmrs	r0, s15
  473378:	ebfc5779 	bl	389164 <_ZN6glitch4core21reciprocal_squarerootEf>
  47337c:	ed9d7a07 	flds	s14, [sp, #28]
  473380:	eddd6a0a 	flds	s13, [sp, #40]
  473384:	ee070a90 	fmsr	s15, r0
  473388:	ee277a27 	fmuls	s14, s14, s15
  47338c:	ee666aa7 	fmuls	s13, s13, s15
  473390:	ed8d7a07 	fsts	s14, [sp, #28]
  473394:	ed9d7a08 	flds	s14, [sp, #32]
  473398:	edcd6a0a 	fsts	s13, [sp, #40]
  47339c:	ee277a27 	fmuls	s14, s14, s15
  4733a0:	eddd6a09 	flds	s13, [sp, #36]
  4733a4:	ee667aa7 	fmuls	s15, s13, s15
  4733a8:	ed8d7a08 	fsts	s14, [sp, #32]
  4733ac:	edcd7a09 	fsts	s15, [sp, #36]
  4733b0:	e1a00006 	mov	r0, r6
  4733b4:	e28d101c 	add	r1, sp, #28	; 0x1c
  4733b8:	e12fff34 	blx	r4
  4733bc:	eef77a00 	fconsts	s15, #112
  4733c0:	e5953168 	ldr	r3, [r5, #360]
  4733c4:	e28d1038 	add	r1, sp, #56	; 0x38
  4733c8:	e1a00003 	mov	r0, r3
  4733cc:	e5933000 	ldr	r3, [r3]
  4733d0:	e5933098 	ldr	r3, [r3, #152]
  4733d4:	edcd7a10 	fsts	s15, [sp, #64]
  4733d8:	edcd7a0e 	fsts	s15, [sp, #56]
  4733dc:	eef07a00 	fconsts	s15, #0
  4733e0:	edcd7a0f 	fsts	s15, [sp, #60]
  4733e4:	e12fff33 	blx	r3
  4733e8:	e1a01007 	mov	r1, r7
  4733ec:	e1a00005 	mov	r0, r5
  4733f0:	e5953000 	ldr	r3, [r5]
  4733f4:	e1a0e00f 	mov	lr, pc
  4733f8:	e593f0a8 	ldr	pc, [r3, #168]
  4733fc:	e5983000 	ldr	r3, [r8]
  473400:	e1a00008 	mov	r0, r8
  473404:	e1a0e00f 	mov	lr, pc
  473408:	e593f11c 	ldr	pc, [r3, #284]
  47340c:	e5953000 	ldr	r3, [r5]
  473410:	eddf7a6b 	flds	s15, [pc, #428]
  473414:	e28d102c 	add	r1, sp, #44	; 0x2c
  473418:	e5933098 	ldr	r3, [r3, #152]
  47341c:	edcd7a0b 	fsts	s15, [sp, #44]
  473420:	edcd7a0c 	fsts	s15, [sp, #48]
  473424:	ee070a10 	fmsr	s14, r0
  473428:	ee677a27 	fmuls	s15, s14, s15
  47342c:	e1a00005 	mov	r0, r5
  473430:	edcd7a0d 	fsts	s15, [sp, #52]
  473434:	e12fff33 	blx	r3
  473438:	e5953108 	ldr	r3, [r5, #264]
  47343c:	e3530000 	cmp	r3, #0	; 0x0
  473440:	0a000129 	beq	4738ec <_ZN21CustomSkyBoxSceneNode6renderEPv+0x76c>
  473444:	e2854f42 	add	r4, r5, #264	; 0x108
  473448:	e1a00004 	mov	r0, r4
  47344c:	eb007429 	bl	4904f8 <_ZNK5boost13intrusive_ptrI11MyBillboardEptEv>
  473450:	e1a03000 	mov	r3, r0
  473454:	e1a00004 	mov	r0, r4
  473458:	e2837004 	add	r7, r3, #4	; 0x4
  47345c:	e5933004 	ldr	r3, [r3, #4]
  473460:	e5936054 	ldr	r6, [r3, #84]
  473464:	eb007423 	bl	4904f8 <_ZNK5boost13intrusive_ptrI11MyBillboardEptEv>
  473468:	eddf7a56 	flds	s15, [pc, #344]
  47346c:	ed907a76 	flds	s14, [r0, #472]
  473470:	eeb47ae7 	fcmpes	s14, s15
  473474:	e1a00007 	mov	r0, r7
  473478:	eef1fa10 	fmstat
  47347c:	d3a01000 	movle	r1, #0	; 0x0
  473480:	c3a01001 	movgt	r1, #1	; 0x1
  473484:	e12fff36 	blx	r6
  473488:	e1a00004 	mov	r0, r4
  47348c:	eb007419 	bl	4904f8 <_ZNK5boost13intrusive_ptrI11MyBillboardEptEv>
  473490:	ebffd856 	bl	4695f0 <_ZN11MyBillboard15setPositionHackEv>
  473494:	e5953108 	ldr	r3, [r5, #264]
  473498:	e3530000 	cmp	r3, #0	; 0x0
  47349c:	0a000112 	beq	4738ec <_ZN21CustomSkyBoxSceneNode6renderEPv+0x76c>
  4734a0:	e59330fc 	ldr	r3, [r3, #252]
  4734a4:	e2033018 	and	r3, r3, #24	; 0x18
  4734a8:	e3530018 	cmp	r3, #24	; 0x18
  4734ac:	0a00001e 	beq	47352c <_ZN21CustomSkyBoxSceneNode6renderEPv+0x3ac>
  4734b0:	e595310c 	ldr	r3, [r5, #268]
  4734b4:	e3530000 	cmp	r3, #0	; 0x0
  4734b8:	0a00001b 	beq	47352c <_ZN21CustomSkyBoxSceneNode6renderEPv+0x3ac>
  4734bc:	e2854f43 	add	r4, r5, #268	; 0x10c
  4734c0:	e1a00004 	mov	r0, r4
  4734c4:	eb00740b 	bl	4904f8 <_ZNK5boost13intrusive_ptrI11MyBillboardEptEv>
  4734c8:	e3a01001 	mov	r1, #1	; 0x1
  4734cc:	e1a03000 	mov	r3, r0
  4734d0:	e2800004 	add	r0, r0, #4	; 0x4
  4734d4:	e5933004 	ldr	r3, [r3, #4]
  4734d8:	e1a0e00f 	mov	lr, pc
  4734dc:	e593f054 	ldr	pc, [r3, #84]
  4734e0:	e1a00004 	mov	r0, r4
  4734e4:	eb007403 	bl	4904f8 <_ZNK5boost13intrusive_ptrI11MyBillboardEptEv>
  4734e8:	ebffd840 	bl	4695f0 <_ZN11MyBillboard15setPositionHackEv>
  4734ec:	e1a00004 	mov	r0, r4
  4734f0:	eb007400 	bl	4904f8 <_ZNK5boost13intrusive_ptrI11MyBillboardEptEv>
  4734f4:	e1a03000 	mov	r3, r0
  4734f8:	e1a00004 	mov	r0, r4
  4734fc:	e2836004 	add	r6, r3, #4	; 0x4
  473500:	e5933004 	ldr	r3, [r3, #4]
  473504:	e5934054 	ldr	r4, [r3, #84]
  473508:	eb0073fa 	bl	4904f8 <_ZNK5boost13intrusive_ptrI11MyBillboardEptEv>
  47350c:	eddf7a2d 	flds	s15, [pc, #180]
  473510:	ed907a76 	flds	s14, [r0, #472]
  473514:	eeb47ae7 	fcmpes	s14, s15
  473518:	e1a00006 	mov	r0, r6
  47351c:	eef1fa10 	fmstat
  473520:	d3a01000 	movle	r1, #0	; 0x0
  473524:	c3a01001 	movgt	r1, #1	; 0x1
  473528:	e12fff34 	blx	r4
  47352c:	e1a00005 	mov	r0, r5
  473530:	e3a01000 	mov	r1, #0	; 0x0
  473534:	eb0895f1 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  473538:	eddf7a20 	flds	s15, [pc, #128]
  47353c:	e28d0058 	add	r0, sp, #88	; 0x58
  473540:	e1a01005 	mov	r1, r5
  473544:	ed607a01 	fstmdbs	r0!, {s15}
  473548:	eb081bdb 	bl	67a4bc <_ZN6glitch5scene42SAnimateAndUpdateAbsolutePositionTraversal8traverseEPNS0_10ISceneNodeE>
  47354c:	e5953168 	ldr	r3, [r5, #360]
  473550:	e3a01001 	mov	r1, #1	; 0x1
  473554:	e1a00003 	mov	r0, r3
  473558:	e5933000 	ldr	r3, [r3]
  47355c:	e1a0e00f 	mov	lr, pc
  473560:	e593f028 	ldr	pc, [r3, #40]
  473564:	e5953108 	ldr	r3, [r5, #264]
  473568:	e3530000 	cmp	r3, #0	; 0x0
  47356c:	0a000006 	beq	47358c <_ZN21CustomSkyBoxSceneNode6renderEPv+0x40c>
  473570:	e2854f42 	add	r4, r5, #264	; 0x108
  473574:	e1a00004 	mov	r0, r4
  473578:	eb0073de 	bl	4904f8 <_ZNK5boost13intrusive_ptrI11MyBillboardEptEv>
  47357c:	e59030fc 	ldr	r3, [r0, #252]
  473580:	e2033018 	and	r3, r3, #24	; 0x18
  473584:	e3530018 	cmp	r3, #24	; 0x18
  473588:	0a0000c9 	beq	4738b4 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x734>
  47358c:	e595310c 	ldr	r3, [r5, #268]
  473590:	e3530000 	cmp	r3, #0	; 0x0
  473594:	0a000016 	beq	4735f4 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x474>
  473598:	e2854f43 	add	r4, r5, #268	; 0x10c
  47359c:	e1a00004 	mov	r0, r4
  4735a0:	eb0073d4 	bl	4904f8 <_ZNK5boost13intrusive_ptrI11MyBillboardEptEv>
  4735a4:	e59030fc 	ldr	r3, [r0, #252]
  4735a8:	e2033018 	and	r3, r3, #24	; 0x18
  4735ac:	e3530018 	cmp	r3, #24	; 0x18
  4735b0:	0a0000c6 	beq	4738d0 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x750>
  4735b4:	ea00000e 	b	4735f4 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x474>
  4735b8:	00000000 	.word	0x00000000
  4735bc:	00000000 	.word	0x00000000
  4735c0:	00000000 	.word	0x00000000
  4735c4:	47ea6000 	.word	0x47ea6000
  4735c8:	c2480000 	.word	0xc2480000
  4735cc:	00a12310 	.word	0x00a12310
  4735d0:	000047e0 	.word	0x000047e0
  4735d4:	00003d8c 	.word	0x00003d8c
  4735d8:	008c621c 	.word	0x008c621c
  4735dc:	008b6750 	.word	0x008b6750
  4735e0:	008b6788 	.word	0x008b6788
  4735e4:	0000350c 	.word	0x0000350c
  4735e8:	008b6498 	.word	0x008b6498
  4735ec:	008c605c 	.word	0x008c605c
  4735f0:	008b64cc 	.word	0x008b64cc
  4735f4:	e59a3000 	ldr	r3, [sl]
  4735f8:	e3a02001 	mov	r2, #1	; 0x1
  4735fc:	e1a0000a 	mov	r0, sl
  473600:	e3a01002 	mov	r1, #2	; 0x2
  473604:	e1a0e00f 	mov	lr, pc
  473608:	e593f084 	ldr	pc, [r3, #132]
  47360c:	e5953174 	ldr	r3, [r5, #372]
  473610:	e5952178 	ldr	r2, [r5, #376]
  473614:	e0632002 	rsb	r2, r3, r2
  473618:	e1a02142 	asr	r2, r2, #2
  47361c:	e58d2004 	str	r2, [sp, #4]
  473620:	e3520000 	cmp	r2, #0	; 0x0
  473624:	da000031 	ble	4736f0 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x570>
  473628:	e51f2058 	ldr	r2, [pc, #-88]	; 4735d8 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x458>
  47362c:	e28d0050 	add	r0, sp, #80	; 0x50
  473630:	e51fb05c 	ldr	fp, [pc, #-92]	; 4735dc <_ZN21CustomSkyBoxSceneNode6renderEPv+0x45c>
  473634:	e3a07000 	mov	r7, #0	; 0x0
  473638:	e08f1002 	add	r1, pc, r2
  47363c:	e51f2064 	ldr	r2, [pc, #-100]	; 4735e0 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x460>
  473640:	e58d800c 	str	r8, [sp, #12]
  473644:	e08fb00b 	add	fp, pc, fp
  473648:	e08f2002 	add	r2, pc, r2
  47364c:	e58da010 	str	sl, [sp, #16]
  473650:	e58d9014 	str	r9, [sp, #20]
  473654:	e1a0a001 	mov	sl, r1
  473658:	e1a09000 	mov	r9, r0
  47365c:	e1a08002 	mov	r8, r2
  473660:	e7933107 	ldr	r3, [r3, r7, lsl #2]
  473664:	e1a00009 	mov	r0, r9
  473668:	e1a06107 	lsl	r6, r7, #2
  47366c:	e3a04000 	mov	r4, #0	; 0x0
  473670:	e1a01003 	mov	r1, r3
  473674:	e5933000 	ldr	r3, [r3]
  473678:	e1a0e00f 	mov	lr, pc
  47367c:	e593f0f8 	ldr	pc, [r3, #248]
  473680:	ea00000d 	b	4736bc <_ZN21CustomSkyBoxSceneNode6renderEPv+0x53c>
  473684:	e1a00003 	mov	r0, r3
  473688:	e5933000 	ldr	r3, [r3]
  47368c:	e1a0e00f 	mov	lr, pc
  473690:	e593f010 	ldr	pc, [r3, #16]
  473694:	e1540000 	cmp	r4, r0
  473698:	e2844001 	add	r4, r4, #1	; 0x1
  47369c:	e1a01004 	mov	r1, r4
  4736a0:	2a00006d 	bcs	47385c <_ZN21CustomSkyBoxSceneNode6renderEPv+0x6dc>
  4736a4:	e5953174 	ldr	r3, [r5, #372]
  4736a8:	e7933006 	ldr	r3, [r3, r6]
  4736ac:	e1a00003 	mov	r0, r3
  4736b0:	e5933000 	ldr	r3, [r3]
  4736b4:	e1a0e00f 	mov	lr, pc
  4736b8:	e593f028 	ldr	pc, [r3, #40]
  4736bc:	e59d3050 	ldr	r3, [sp, #80]
  4736c0:	e3530000 	cmp	r3, #0	; 0x0
  4736c4:	1affffee 	bne	473684 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x504>
  4736c8:	e1a03008 	mov	r3, r8
  4736cc:	e3a010a6 	mov	r1, #166	; 0xa6
  4736d0:	e1a0200a 	mov	r2, sl
  4736d4:	e1a0000b 	mov	r0, fp
  4736d8:	ebfbf728 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4736dc:	e59d3050 	ldr	r3, [sp, #80]
  4736e0:	eaffffe7 	b	473684 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x504>
  4736e4:	e59d800c 	ldr	r8, [sp, #12]
  4736e8:	e59da010 	ldr	sl, [sp, #16]
  4736ec:	e59d9014 	ldr	r9, [sp, #20]
  4736f0:	e59a3000 	ldr	r3, [sl]
  4736f4:	e1a0000a 	mov	r0, sl
  4736f8:	e3a01002 	mov	r1, #2	; 0x2
  4736fc:	e3a02000 	mov	r2, #0	; 0x0
  473700:	e1a0e00f 	mov	lr, pc
  473704:	e593f084 	ldr	pc, [r3, #132]
  473708:	e5953170 	ldr	r3, [r5, #368]
  47370c:	e3530000 	cmp	r3, #0	; 0x0
  473710:	0a000004 	beq	473728 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x5a8>
  473714:	e1a00003 	mov	r0, r3
  473718:	e3a01001 	mov	r1, #1	; 0x1
  47371c:	e5933000 	ldr	r3, [r3]
  473720:	e1a0e00f 	mov	lr, pc
  473724:	e593f028 	ldr	pc, [r3, #40]
  473728:	e595316c 	ldr	r3, [r5, #364]
  47372c:	e3530000 	cmp	r3, #0	; 0x0
  473730:	0a000004 	beq	473748 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x5c8>
  473734:	e1a00003 	mov	r0, r3
  473738:	e3a01001 	mov	r1, #1	; 0x1
  47373c:	e5933000 	ldr	r3, [r3]
  473740:	e1a0e00f 	mov	lr, pc
  473744:	e593f028 	ldr	pc, [r3, #40]
  473748:	e5983000 	ldr	r3, [r8]
  47374c:	e593412c 	ldr	r4, [r3, #300]
  473750:	ebfcd14d 	bl	3a7c8c <_Z24GetHiResFarPlaneDistancev>
  473754:	e1a01000 	mov	r1, r0
  473758:	e1a00008 	mov	r0, r8
  47375c:	e12fff34 	blx	r4
  473760:	e1a00008 	mov	r0, r8
  473764:	e3a01000 	mov	r1, #0	; 0x0
  473768:	e5983000 	ldr	r3, [r8]
  47376c:	e1a0e00f 	mov	lr, pc
  473770:	e593f028 	ldr	pc, [r3, #40]
  473774:	e59d3008 	ldr	r3, [sp, #8]
  473778:	e1a0000a 	mov	r0, sl
  47377c:	e3a01000 	mov	r1, #0	; 0x0
  473780:	e7992003 	ldr	r2, [r9, r3]
  473784:	e59a3000 	ldr	r3, [sl]
  473788:	e5922000 	ldr	r2, [r2]
  47378c:	e1a0e00f 	mov	lr, pc
  473790:	e593f100 	ldr	pc, [r3, #256]
  473794:	e5953000 	ldr	r3, [r5]
  473798:	e1a00005 	mov	r0, r5
  47379c:	e3a01000 	mov	r1, #0	; 0x0
  4737a0:	e1a0e00f 	mov	lr, pc
  4737a4:	e593f054 	ldr	pc, [r3, #84]
  4737a8:	e5953108 	ldr	r3, [r5, #264]
  4737ac:	e3530000 	cmp	r3, #0	; 0x0
  4737b0:	0a000007 	beq	4737d4 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x654>
  4737b4:	e2850f42 	add	r0, r5, #264	; 0x108
  4737b8:	eb00734e 	bl	4904f8 <_ZNK5boost13intrusive_ptrI11MyBillboardEptEv>
  4737bc:	e3a01000 	mov	r1, #0	; 0x0
  4737c0:	e1a03000 	mov	r3, r0
  4737c4:	e2800004 	add	r0, r0, #4	; 0x4
  4737c8:	e5933004 	ldr	r3, [r3, #4]
  4737cc:	e1a0e00f 	mov	lr, pc
  4737d0:	e593f054 	ldr	pc, [r3, #84]
  4737d4:	e595310c 	ldr	r3, [r5, #268]
  4737d8:	e3530000 	cmp	r3, #0	; 0x0
  4737dc:	0a000007 	beq	473800 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x680>
  4737e0:	e2850f43 	add	r0, r5, #268	; 0x10c
  4737e4:	eb007343 	bl	4904f8 <_ZNK5boost13intrusive_ptrI11MyBillboardEptEv>
  4737e8:	e3a01000 	mov	r1, #0	; 0x0
  4737ec:	e1a03000 	mov	r3, r0
  4737f0:	e2800004 	add	r0, r0, #4	; 0x4
  4737f4:	e5933004 	ldr	r3, [r3, #4]
  4737f8:	e1a0e00f 	mov	lr, pc
  4737fc:	e593f054 	ldr	pc, [r3, #84]
  473800:	e28dd05c 	add	sp, sp, #92	; 0x5c
  473804:	ecbd8b04 	vldmia	sp!, {d8-d9}
  473808:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  47380c:	e5983000 	ldr	r3, [r8]
  473810:	e593512c 	ldr	r5, [r3, #300]
  473814:	ebfcd11c 	bl	3a7c8c <_Z24GetHiResFarPlaneDistancev>
  473818:	e1a01000 	mov	r1, r0
  47381c:	e1a00008 	mov	r0, r8
  473820:	e12fff35 	blx	r5
  473824:	e1a00008 	mov	r0, r8
  473828:	e1a01004 	mov	r1, r4
  47382c:	e5983000 	ldr	r3, [r8]
  473830:	e1a0e00f 	mov	lr, pc
  473834:	e593f028 	ldr	pc, [r3, #40]
  473838:	e51f225c 	ldr	r2, [pc, #-604]	; 4735e4 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x464>
  47383c:	e1a0000a 	mov	r0, sl
  473840:	e59a3000 	ldr	r3, [sl]
  473844:	e3a01000 	mov	r1, #0	; 0x0
  473848:	e7992002 	ldr	r2, [r9, r2]
  47384c:	e5922000 	ldr	r2, [r2]
  473850:	e1a0e00f 	mov	lr, pc
  473854:	e593f100 	ldr	pc, [r3, #256]
  473858:	eaffffe8 	b	473800 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x680>
  47385c:	e59d4050 	ldr	r4, [sp, #80]
  473860:	e3540000 	cmp	r4, #0	; 0x0
  473864:	0a00000c 	beq	47389c <_ZN21CustomSkyBoxSceneNode6renderEPv+0x71c>
  473868:	e2840004 	add	r0, r4, #4	; 0x4
  47386c:	e3a01001 	mov	r1, #1	; 0x1
  473870:	ebfc4d00 	bl	386c78 <__aeabi_uwrite8+0x648>
  473874:	e3500000 	cmp	r0, #0	; 0x0
  473878:	1a000007 	bne	47389c <_ZN21CustomSkyBoxSceneNode6renderEPv+0x71c>
  47387c:	e1a00004 	mov	r0, r4
  473880:	e5943000 	ldr	r3, [r4]
  473884:	e1a0e00f 	mov	lr, pc
  473888:	e593f008 	ldr	pc, [r3, #8]
  47388c:	e1a00004 	mov	r0, r4
  473890:	e5943000 	ldr	r3, [r4]
  473894:	e1a0e00f 	mov	lr, pc
  473898:	e593f004 	ldr	pc, [r3, #4]
  47389c:	e59d2004 	ldr	r2, [sp, #4]
  4738a0:	e2877001 	add	r7, r7, #1	; 0x1
  4738a4:	e1570002 	cmp	r7, r2
  4738a8:	0affff8d 	beq	4736e4 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x564>
  4738ac:	e5953174 	ldr	r3, [r5, #372]
  4738b0:	eaffff6a 	b	473660 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x4e0>
  4738b4:	e1a00004 	mov	r0, r4
  4738b8:	eb00730e 	bl	4904f8 <_ZNK5boost13intrusive_ptrI11MyBillboardEptEv>
  4738bc:	e3a01001 	mov	r1, #1	; 0x1
  4738c0:	e5903000 	ldr	r3, [r0]
  4738c4:	e1a0e00f 	mov	lr, pc
  4738c8:	e593f024 	ldr	pc, [r3, #36]
  4738cc:	eaffff2e 	b	47358c <_ZN21CustomSkyBoxSceneNode6renderEPv+0x40c>
  4738d0:	e1a00004 	mov	r0, r4
  4738d4:	eb007307 	bl	4904f8 <_ZNK5boost13intrusive_ptrI11MyBillboardEptEv>
  4738d8:	e3a01001 	mov	r1, #1	; 0x1
  4738dc:	e5903000 	ldr	r3, [r0]
  4738e0:	e1a0e00f 	mov	lr, pc
  4738e4:	e593f024 	ldr	pc, [r3, #36]
  4738e8:	eaffff41 	b	4735f4 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x474>
  4738ec:	e51f030c 	ldr	r0, [pc, #-780]	; 4735e8 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x468>
  4738f0:	e3a010a6 	mov	r1, #166	; 0xa6
  4738f4:	e51f2310 	ldr	r2, [pc, #-784]	; 4735ec <_ZN21CustomSkyBoxSceneNode6renderEPv+0x46c>
  4738f8:	e51f3310 	ldr	r3, [pc, #-784]	; 4735f0 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x470>
  4738fc:	e08f0000 	add	r0, pc, r0
  473900:	e08f2002 	add	r2, pc, r2
  473904:	e08f3003 	add	r3, pc, r3
  473908:	ebfbf69c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  47390c:	e5953108 	ldr	r3, [r5, #264]
  473910:	eafffee2 	b	4734a0 <_ZN21CustomSkyBoxSceneNode6renderEPv+0x320>

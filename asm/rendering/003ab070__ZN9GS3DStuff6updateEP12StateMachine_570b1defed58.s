/* _ZN9GS3DStuff6updateEP12StateMachine
 * GS3DStuff::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8815
 * Address: 0x003ab070  Size: 0x221c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 8815
 * Status: analysis listing
 */

003ab070 <_ZN9GS3DStuff6updateEP12StateMachine>:
  3ab070:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3ab074:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  3ab078:	e24ddfad 	sub	sp, sp, #692	; 0x2b4
  3ab07c:	e59f437c 	ldr	r4, [pc, #892]	; 3ab400 <_ZN9GS3DStuff6updateEP12StateMachine+0x390>
  3ab080:	e1a06001 	mov	r6, r1
  3ab084:	e58d0028 	str	r0, [sp, #40]
  3ab088:	e59f0374 	ldr	r0, [pc, #884]	; 3ab404 <_ZN9GS3DStuff6updateEP12StateMachine+0x394>
  3ab08c:	e08f4004 	add	r4, pc, r4
  3ab090:	e7943000 	ldr	r3, [r4, r0]
  3ab094:	e58d0050 	str	r0, [sp, #80]
  3ab098:	e5933000 	ldr	r3, [r3]
  3ab09c:	e58d32ac 	str	r3, [sp, #684]
  3ab0a0:	ebff9948 	bl	3915c8 <_Z14GetVideoDriverv>
  3ab0a4:	e59030b4 	ldr	r3, [r0, #180]
  3ab0a8:	e5133004 	ldr	r3, [r3, #-4]
  3ab0ac:	e3530000 	cmp	r3, #0	; 0x0
  3ab0b0:	0a0006a6 	beq	3acb50 <_ZN9GS3DStuff6updateEP12StateMachine+0x1ae0>
  3ab0b4:	e59f134c 	ldr	r1, [pc, #844]	; 3ab408 <_ZN9GS3DStuff6updateEP12StateMachine+0x398>
  3ab0b8:	e59f334c 	ldr	r3, [pc, #844]	; 3ab40c <_ZN9GS3DStuff6updateEP12StateMachine+0x39c>
  3ab0bc:	e59f534c 	ldr	r5, [pc, #844]	; 3ab410 <_ZN9GS3DStuff6updateEP12StateMachine+0x3a0>
  3ab0c0:	e58d1060 	str	r1, [sp, #96]
  3ab0c4:	e59d2060 	ldr	r2, [sp, #96]
  3ab0c8:	e7941003 	ldr	r1, [r4, r3]
  3ab0cc:	e7940002 	ldr	r0, [r4, r2]
  3ab0d0:	e7942005 	ldr	r2, [r4, r5]
  3ab0d4:	e5911000 	ldr	r1, [r1]
  3ab0d8:	e5900000 	ldr	r0, [r0]
  3ab0dc:	e5922000 	ldr	r2, [r2]
  3ab0e0:	e3510000 	cmp	r1, #0	; 0x0
  3ab0e4:	e58d004c 	str	r0, [sp, #76]
  3ab0e8:	e58d2030 	str	r2, [sp, #48]
  3ab0ec:	da000004 	ble	3ab104 <_ZN9GS3DStuff6updateEP12StateMachine+0x94>
  3ab0f0:	e59f731c 	ldr	r7, [pc, #796]	; 3ab414 <_ZN9GS3DStuff6updateEP12StateMachine+0x3a4>
  3ab0f4:	e7942007 	ldr	r2, [r4, r7]
  3ab0f8:	e5921000 	ldr	r1, [r2]
  3ab0fc:	e2811001 	add	r1, r1, #1	; 0x1
  3ab100:	e5821000 	str	r1, [r2]
  3ab104:	e59f830c 	ldr	r8, [pc, #780]	; 3ab418 <_ZN9GS3DStuff6updateEP12StateMachine+0x3a8>
  3ab108:	e7942008 	ldr	r2, [r4, r8]
  3ab10c:	e5d22000 	ldrb	r2, [r2]
  3ab110:	e3520000 	cmp	r2, #0	; 0x0
  3ab114:	1a0003cf 	bne	3ac058 <_ZN9GS3DStuff6updateEP12StateMachine+0xfe8>
  3ab118:	e7943003 	ldr	r3, [r4, r3]
  3ab11c:	e5933000 	ldr	r3, [r3]
  3ab120:	e3530000 	cmp	r3, #0	; 0x0
  3ab124:	da000004 	ble	3ab13c <_ZN9GS3DStuff6updateEP12StateMachine+0xcc>
  3ab128:	e59f72e4 	ldr	r7, [pc, #740]	; 3ab414 <_ZN9GS3DStuff6updateEP12StateMachine+0x3a4>
  3ab12c:	e7942007 	ldr	r2, [r4, r7]
  3ab130:	e5922000 	ldr	r2, [r2]
  3ab134:	e1530002 	cmp	r3, r2
  3ab138:	da0003c7 	ble	3ac05c <_ZN9GS3DStuff6updateEP12StateMachine+0xfec>
  3ab13c:	eb06e030 	bl	563204 <_Z13trimAllInOnesv>
  3ab140:	e59f82d4 	ldr	r8, [pc, #724]	; 3ab41c <_ZN9GS3DStuff6updateEP12StateMachine+0x3ac>
  3ab144:	e59f92d4 	ldr	r9, [pc, #724]	; 3ab420 <_ZN9GS3DStuff6updateEP12StateMachine+0x3b0>
  3ab148:	e3073abc 	movw	r3, #31420	; 0x7abc
  3ab14c:	e59da04c 	ldr	sl, [sp, #76]
  3ab150:	e3403001 	movt	r3, #1	; 0x1
  3ab154:	e58d805c 	str	r8, [sp, #92]
  3ab158:	e58d9018 	str	r9, [sp, #24]
  3ab15c:	e59fb2c0 	ldr	fp, [pc, #704]	; 3ab424 <_ZN9GS3DStuff6updateEP12StateMachine+0x3b4>
  3ab160:	e79a3003 	ldr	r3, [sl, r3]
  3ab164:	e58db024 	str	fp, [sp, #36]
  3ab168:	e593301c 	ldr	r3, [r3, #28]
  3ab16c:	e1a00003 	mov	r0, r3
  3ab170:	e5933000 	ldr	r3, [r3]
  3ab174:	e1a0e00f 	mov	lr, pc
  3ab178:	e593f00c 	ldr	pc, [r3, #12]
  3ab17c:	e7943008 	ldr	r3, [r4, r8]
  3ab180:	e7942009 	ldr	r2, [r4, r9]
  3ab184:	edd27a00 	flds	s15, [r2]
  3ab188:	e794700b 	ldr	r7, [r4, fp]
  3ab18c:	e5933000 	ldr	r3, [r3]
  3ab190:	e58d0048 	str	r0, [sp, #72]
  3ab194:	e0630000 	rsb	r0, r3, r0
  3ab198:	ee070a10 	fmsr	s14, r0
  3ab19c:	eeb87a47 	fuitos	s14, s14
  3ab1a0:	e59f3280 	ldr	r3, [pc, #640]	; 3ab428 <_ZN9GS3DStuff6updateEP12StateMachine+0x3b8>
  3ab1a4:	e7943003 	ldr	r3, [r4, r3]
  3ab1a8:	eec77a27 	fdivs	s15, s14, s15
  3ab1ac:	e5931000 	ldr	r1, [r3]
  3ab1b0:	e3510000 	cmp	r1, #0	; 0x0
  3ab1b4:	edc77a00 	fsts	s15, [r7]
  3ab1b8:	da000004 	ble	3ab1d0 <_ZN9GS3DStuff6updateEP12StateMachine+0x160>
  3ab1bc:	e3a00ffa 	mov	r0, #1000	; 0x3e8
  3ab1c0:	ebff58da 	bl	381530 <__aeabi_idiv>
  3ab1c4:	ee050a10 	fmsr	s10, r0
  3ab1c8:	eef87ac5 	fsitos	s15, s10
  3ab1cc:	edc77a00 	fsts	s15, [r7]
  3ab1d0:	ebff9741 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3ab1d4:	ebffecad 	bl	3a6490 <_ZNK12StateMachine12getTimeStampEv>
  3ab1d8:	e59f324c 	ldr	r3, [pc, #588]	; 3ab42c <_ZN9GS3DStuff6updateEP12StateMachine+0x3bc>
  3ab1dc:	e7943003 	ldr	r3, [r4, r3]
  3ab1e0:	e5933000 	ldr	r3, [r3]
  3ab1e4:	e3530000 	cmp	r3, #0	; 0x0
  3ab1e8:	1a000565 	bne	3ac784 <_ZN9GS3DStuff6updateEP12StateMachine+0x1714>
  3ab1ec:	ebffed5e 	bl	3a676c <_ZN7DayTime3GetEv>
  3ab1f0:	e1a08000 	mov	r8, r0
  3ab1f4:	eb059d6e 	bl	5127b4 <_ZN19SunOcclusionManager11GetInstanceEv>
  3ab1f8:	e59d1024 	ldr	r1, [sp, #36]
  3ab1fc:	e7947001 	ldr	r7, [r4, r1]
  3ab200:	edd77a00 	flds	s15, [r7]
  3ab204:	eefd7ae7 	ftosizs	s15, s15
  3ab208:	ee171a90 	fmrs	r1, s15
  3ab20c:	eb059e61 	bl	512b98 <_ZN19SunOcclusionManager25updateInterpolationFactorEi>
  3ab210:	edd77a00 	flds	s15, [r7]
  3ab214:	eeb76ae7 	fcvtds	d6, s15
  3ab218:	e5981000 	ldr	r1, [r8]
  3ab21c:	e1a00008 	mov	r0, r8
  3ab220:	ec532b16 	vmov	r2, r3, d6
  3ab224:	e1a0e00f 	mov	lr, pc
  3ab228:	e591f008 	ldr	pc, [r1, #8]
  3ab22c:	ebff7e31 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3ab230:	e59000bc 	ldr	r0, [r0, #188]
  3ab234:	eb0233b6 	bl	438114 <_ZN9HudScreen16setupScreenZonesEv>
  3ab238:	ebff9678 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3ab23c:	eb06adb2 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  3ab240:	e3500000 	cmp	r0, #0	; 0x0
  3ab244:	0a00053a 	beq	3ac734 <_ZN9GS3DStuff6updateEP12StateMachine+0x16c4>
  3ab248:	ebff9674 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3ab24c:	eb06adae 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  3ab250:	e3500000 	cmp	r0, #0	; 0x0
  3ab254:	0a0004ff 	beq	3ac658 <_ZN9GS3DStuff6updateEP12StateMachine+0x15e8>
  3ab258:	eb00e962 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  3ab25c:	e1a07000 	mov	r7, r0
  3ab260:	e1a00006 	mov	r0, r6
  3ab264:	ebffec89 	bl	3a6490 <_ZNK12StateMachine12getTimeStampEv>
  3ab268:	ec410b16 	vmov	d6, r0, r1
  3ab26c:	eefd7bc6 	ftosizd	s15, d6
  3ab270:	e1a00007 	mov	r0, r7
  3ab274:	ee171a90 	fmrs	r1, s15
  3ab278:	eb00e98e 	bl	3e58b8 <_ZN16SceneNodeManager6updateEi>
  3ab27c:	e7943005 	ldr	r3, [r4, r5]
  3ab280:	e3a0100a 	mov	r1, #10	; 0xa
  3ab284:	e5930000 	ldr	r0, [r3]
  3ab288:	e2800a19 	add	r0, r0, #102400	; 0x19000
  3ab28c:	e2800f76 	add	r0, r0, #472	; 0x1d8
  3ab290:	eb16f246 	bl	967bb0 <_ZN13b2DynamicTree9RebalanceEi>
  3ab294:	e59f3194 	ldr	r3, [pc, #404]	; 3ab430 <_ZN9GS3DStuff6updateEP12StateMachine+0x3c0>
  3ab298:	e7943003 	ldr	r3, [r4, r3]
  3ab29c:	e5d33000 	ldrb	r3, [r3]
  3ab2a0:	e3530000 	cmp	r3, #0	; 0x0
  3ab2a4:	1a0004ce 	bne	3ac5e4 <_ZN9GS3DStuff6updateEP12StateMachine+0x1574>
  3ab2a8:	eb0558bd 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3ab2ac:	eb056341 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  3ab2b0:	eb03779c 	bl	489128 <_ZN10EnvZoneMgr3GetEv>
  3ab2b4:	e59d9024 	ldr	r9, [sp, #36]
  3ab2b8:	e7945009 	ldr	r5, [r4, r9]
  3ab2bc:	ed958a00 	flds	s16, [r5]
  3ab2c0:	eebd8ac8 	ftosizs	s16, s16
  3ab2c4:	e1a06000 	mov	r6, r0
  3ab2c8:	eb0558b5 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3ab2cc:	eb055b81 	bl	5020d8 <_ZNK13CameraManager11getPositionEv>
  3ab2d0:	ee181a10 	fmrs	r1, s16
  3ab2d4:	e1a02000 	mov	r2, r0
  3ab2d8:	e1a00006 	mov	r0, r6
  3ab2dc:	eb03784e 	bl	48941c <_ZN10EnvZoneMgr6UpdateEiRKN6glitch4core8vector3dIfEE>
  3ab2e0:	eb040113 	bl	4ab734 <_ZN20NPCRoundRobinManager11getInstanceEv>
  3ab2e4:	eb040160 	bl	4ab86c <_ZN20NPCRoundRobinManager6UpdateEv>
  3ab2e8:	e59f3144 	ldr	r3, [pc, #324]	; 3ab434 <_ZN9GS3DStuff6updateEP12StateMachine+0x3c4>
  3ab2ec:	e08f3003 	add	r3, pc, r3
  3ab2f0:	e5932000 	ldr	r2, [r3]
  3ab2f4:	e2021003 	and	r1, r2, #3	; 0x3
  3ab2f8:	e2822001 	add	r2, r2, #1	; 0x1
  3ab2fc:	e3510003 	cmp	r1, #3	; 0x3
  3ab300:	e5832000 	str	r2, [r3]
  3ab304:	0a0005b1 	beq	3ac9d0 <_ZN9GS3DStuff6updateEP12StateMachine+0x1960>
  3ab308:	e59fa128 	ldr	sl, [pc, #296]	; 3ab438 <_ZN9GS3DStuff6updateEP12StateMachine+0x3c8>
  3ab30c:	e59fb128 	ldr	fp, [pc, #296]	; 3ab43c <_ZN9GS3DStuff6updateEP12StateMachine+0x3cc>
  3ab310:	e59f5128 	ldr	r5, [pc, #296]	; 3ab440 <_ZN9GS3DStuff6updateEP12StateMachine+0x3d0>
  3ab314:	e794200a 	ldr	r2, [r4, sl]
  3ab318:	e794300b 	ldr	r3, [r4, fp]
  3ab31c:	e7941005 	ldr	r1, [r4, r5]
  3ab320:	e592c000 	ldr	ip, [r2]
  3ab324:	e5930000 	ldr	r0, [r3]
  3ab328:	e591e000 	ldr	lr, [r1]
  3ab32c:	e582c004 	str	ip, [r2, #4]
  3ab330:	e5830004 	str	r0, [r3, #4]
  3ab334:	e581e004 	str	lr, [r1, #4]
  3ab338:	e58da03c 	str	sl, [sp, #60]
  3ab33c:	e58db038 	str	fp, [sp, #56]
  3ab340:	ebff9636 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3ab344:	eb06bf93 	bl	55b198 <_ZNK13ScriptManager17isInBdaeCinematicEv>
  3ab348:	e2501000 	subs	r1, r0, #0	; 0x0
  3ab34c:	1a00005a 	bne	3ab4bc <_ZN9GS3DStuff6updateEP12StateMachine+0x44c>
  3ab350:	e59f30ec 	ldr	r3, [pc, #236]	; 3ab444 <_ZN9GS3DStuff6updateEP12StateMachine+0x3d4>
  3ab354:	e7943003 	ldr	r3, [r4, r3]
  3ab358:	e5930000 	ldr	r0, [r3]
  3ab35c:	eb08ca5f 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  3ab360:	e59f30e0 	ldr	r3, [pc, #224]	; 3ab448 <_ZN9GS3DStuff6updateEP12StateMachine+0x3d8>
  3ab364:	e08f3003 	add	r3, pc, r3
  3ab368:	e5938000 	ldr	r8, [r3]
  3ab36c:	e2882001 	add	r2, r8, #1	; 0x1
  3ab370:	e2088003 	and	r8, r8, #3	; 0x3
  3ab374:	e5832000 	str	r2, [r3]
  3ab378:	e2506000 	subs	r6, r0, #0	; 0x0
  3ab37c:	13a0a002 	movne	sl, #2	; 0x2
  3ab380:	13a0b000 	movne	fp, #0	; 0x0
  3ab384:	0a00004c 	beq	3ab4bc <_ZN9GS3DStuff6updateEP12StateMachine+0x44c>
  3ab388:	e3580003 	cmp	r8, #3	; 0x3
  3ab38c:	0a000045 	beq	3ab4a8 <_ZN9GS3DStuff6updateEP12StateMachine+0x438>
  3ab390:	e5963000 	ldr	r3, [r6]
  3ab394:	e1a00006 	mov	r0, r6
  3ab398:	e5967014 	ldr	r7, [r6, #20]
  3ab39c:	e1a0e00f 	mov	lr, pc
  3ab3a0:	e593f068 	ldr	pc, [r3, #104]
  3ab3a4:	e3500000 	cmp	r0, #0	; 0x0
  3ab3a8:	1596304c 	ldrne	r3, [r6, #76]
  3ab3ac:	0a000362 	beq	3ac13c <_ZN9GS3DStuff6updateEP12StateMachine+0x10cc>
  3ab3b0:	e5d32020 	ldrb	r2, [r3, #32]
  3ab3b4:	e3520000 	cmp	r2, #0	; 0x0
  3ab3b8:	0a000368 	beq	3ac160 <_ZN9GS3DStuff6updateEP12StateMachine+0x10f0>
  3ab3bc:	e7942005 	ldr	r2, [r4, r5]
  3ab3c0:	e5923004 	ldr	r3, [r2, #4]
  3ab3c4:	e5921008 	ldr	r1, [r2, #8]
  3ab3c8:	e1530001 	cmp	r3, r1
  3ab3cc:	0a000694 	beq	3ace24 <_ZN9GS3DStuff6updateEP12StateMachine+0x1db4>
  3ab3d0:	e3530000 	cmp	r3, #0	; 0x0
  3ab3d4:	15836000 	strne	r6, [r3]
  3ab3d8:	15923004 	ldrne	r3, [r2, #4]
  3ab3dc:	e7942005 	ldr	r2, [r4, r5]
  3ab3e0:	e2833004 	add	r3, r3, #4	; 0x4
  3ab3e4:	e5823004 	str	r3, [r2, #4]
  3ab3e8:	e3570000 	cmp	r7, #0	; 0x0
  3ab3ec:	0a000032 	beq	3ab4bc <_ZN9GS3DStuff6updateEP12StateMachine+0x44c>
  3ab3f0:	e3580003 	cmp	r8, #3	; 0x3
  3ab3f4:	e1a06007 	mov	r6, r7
  3ab3f8:	1affffe4 	bne	3ab390 <_ZN9GS3DStuff6updateEP12StateMachine+0x320>
  3ab3fc:	ea000029 	b	3ab4a8 <_ZN9GS3DStuff6updateEP12StateMachine+0x438>
  3ab400:	00ada418 	.word	0x00ada418
  3ab404:	00004038 	.word	0x00004038
  3ab408:	000047e0 	.word	0x000047e0
  3ab40c:	00004884 	.word	0x00004884
  3ab410:	0000192c 	.word	0x0000192c
  3ab414:	00004050 	.word	0x00004050
  3ab418:	00002798 	.word	0x00002798
  3ab41c:	000026d0 	.word	0x000026d0
  3ab420:	000015d8 	.word	0x000015d8
  3ab424:	00004500 	.word	0x00004500
  3ab428:	00002588 	.word	0x00002588
  3ab42c:	00000dbc 	.word	0x00000dbc
  3ab430:	00001fd0 	.word	0x00001fd0
  3ab434:	00af2f00 	.word	0x00af2f00
  3ab438:	00001284 	.word	0x00001284
  3ab43c:	00003a34 	.word	0x00003a34
  3ab440:	00003348 	.word	0x00003348
  3ab444:	00002574 	.word	0x00002574
  3ab448:	00af2e8c 	.word	0x00af2e8c
  3ab44c:	00003600 	.word	0x00003600
  3ab450:	00000db4 	.word	0x00000db4
  3ab454:	00003748 	.word	0x00003748
  3ab458:	000025b4 	.word	0x000025b4
  3ab45c:	0000094c 	.word	0x0000094c
  3ab460:	000016f8 	.word	0x000016f8
  3ab464:	00000ae4 	.word	0x00000ae4
  3ab468:	000007c0 	.word	0x000007c0
  3ab46c:	00004680 	.word	0x00004680
  3ab470:	00981648 	.word	0x00981648
  3ab474:	009815f4 	.word	0x009815f4
  3ab478:	00981660 	.word	0x00981660
  3ab47c:	000035d4 	.word	0x000035d4
  3ab480:	00002a74 	.word	0x00002a74
  3ab484:	0000083c 	.word	0x0000083c
  3ab488:	42855555 	.word	0x42855555
  3ab48c:	3c888889 	.word	0x3c888889
  3ab490:	447a0000 	.word	0x447a0000
  3ab494:	42c80000 	.word	0x42c80000
  3ab498:	00000000 	.word	0x00000000
  3ab49c:	e1560000 	cmp	r6, r0
  3ab4a0:	0affffba 	beq	3ab390 <_ZN9GS3DStuff6updateEP12StateMachine+0x320>
  3ab4a4:	e1a06000 	mov	r6, r0
  3ab4a8:	e59d0028 	ldr	r0, [sp, #40]
  3ab4ac:	e1a01006 	mov	r1, r6
  3ab4b0:	eb002123 	bl	3b3944 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject>
  3ab4b4:	e3500000 	cmp	r0, #0	; 0x0
  3ab4b8:	1afffff7 	bne	3ab49c <_ZN9GS3DStuff6updateEP12StateMachine+0x42c>
  3ab4bc:	e51f3078 	ldr	r3, [pc, #-120]	; 3ab44c <_ZN9GS3DStuff6updateEP12StateMachine+0x3dc>
  3ab4c0:	e51f2078 	ldr	r2, [pc, #-120]	; 3ab450 <_ZN9GS3DStuff6updateEP12StateMachine+0x3e0>
  3ab4c4:	e7940003 	ldr	r0, [r4, r3]
  3ab4c8:	e58d2044 	str	r2, [sp, #68]
  3ab4cc:	eb08cfb4 	bl	5df3a4 <_ZN17GameObjectManager5purgeEv>
  3ab4d0:	e59d8044 	ldr	r8, [sp, #68]
  3ab4d4:	e7943008 	ldr	r3, [r4, r8]
  3ab4d8:	e5933000 	ldr	r3, [r3]
  3ab4dc:	e3530000 	cmp	r3, #0	; 0x0
  3ab4e0:	da00054c 	ble	3aca18 <_ZN9GS3DStuff6updateEP12StateMachine+0x19a8>
  3ab4e4:	e51f9098 	ldr	r9, [pc, #-152]	; 3ab454 <_ZN9GS3DStuff6updateEP12StateMachine+0x3e4>
  3ab4e8:	e51fa098 	ldr	sl, [pc, #-152]	; 3ab458 <_ZN9GS3DStuff6updateEP12StateMachine+0x3e8>
  3ab4ec:	e1a0b009 	mov	fp, r9
  3ab4f0:	e58d9020 	str	r9, [sp, #32]
  3ab4f4:	e58da054 	str	sl, [sp, #84]
  3ab4f8:	e794300b 	ldr	r3, [r4, fp]
  3ab4fc:	e30028b8 	movw	r2, #2232	; 0x8b8
  3ab500:	e3a08c01 	mov	r8, #256	; 0x100
  3ab504:	e3a09000 	mov	r9, #0	; 0x0
  3ab508:	e5933000 	ldr	r3, [r3]
  3ab50c:	e18300d2 	ldrd	r0, [r3, r2]
  3ab510:	e0006008 	and	r6, r0, r8
  3ab514:	e0017009 	and	r7, r1, r9
  3ab518:	e3560c01 	cmp	r6, #256	; 0x100
  3ab51c:	0a000401 	beq	3ac528 <_ZN9GS3DStuff6updateEP12StateMachine+0x14b8>
  3ab520:	e59d1044 	ldr	r1, [sp, #68]
  3ab524:	e7943001 	ldr	r3, [r4, r1]
  3ab528:	e5933000 	ldr	r3, [r3]
  3ab52c:	e3530000 	cmp	r3, #0	; 0x0
  3ab530:	da000545 	ble	3aca4c <_ZN9GS3DStuff6updateEP12StateMachine+0x19dc>
  3ab534:	e59d9024 	ldr	r9, [sp, #36]
  3ab538:	ed1f7a2e 	flds	s14, [pc, #-184]
  3ab53c:	e59da018 	ldr	sl, [sp, #24]
  3ab540:	ed5f5a2f 	flds	s11, [pc, #-188]
  3ab544:	e51fb0f0 	ldr	fp, [pc, #-240]	; 3ab45c <_ZN9GS3DStuff6updateEP12StateMachine+0x3ec>
  3ab548:	e3a00000 	mov	r0, #0	; 0x0
  3ab54c:	e7943009 	ldr	r3, [r4, r9]
  3ab550:	edd37a00 	flds	s15, [r3]
  3ab554:	eef47a47 	fcmps	s15, s14
  3ab558:	e794300a 	ldr	r3, [r4, sl]
  3ab55c:	ed936a00 	flds	s12, [r3]
  3ab560:	e51f3108 	ldr	r3, [pc, #-264]	; 3ab460 <_ZN9GS3DStuff6updateEP12StateMachine+0x3f0>
  3ab564:	e51f2108 	ldr	r2, [pc, #-264]	; 3ab464 <_ZN9GS3DStuff6updateEP12StateMachine+0x3f4>
  3ab568:	e794100b 	ldr	r1, [r4, fp]
  3ab56c:	eef1fa10 	fmstat
  3ab570:	cef07a47 	fcpysgt	s15, s14
  3ab574:	ed1f7a3b 	flds	s14, [pc, #-236]
  3ab578:	e7943003 	ldr	r3, [r4, r3]
  3ab57c:	edd36a00 	flds	s13, [r3]
  3ab580:	e7942002 	ldr	r2, [r4, r2]
  3ab584:	e5810000 	str	r0, [r1]
  3ab588:	eec77a87 	fdivs	s15, s15, s14
  3ab58c:	e51f012c 	ldr	r0, [pc, #-300]	; 3ab468 <_ZN9GS3DStuff6updateEP12StateMachine+0x3f8>
  3ab590:	ed927a00 	flds	s14, [r2]
  3ab594:	e58db064 	str	fp, [sp, #100]
  3ab598:	e58d0058 	str	r0, [sp, #88]
  3ab59c:	ee855a86 	fdivs	s10, s11, s12
  3ab5a0:	ee777aa6 	fadds	s15, s15, s13
  3ab5a4:	ee159a10 	fmrs	r9, s10
  3ab5a8:	eec76a85 	fdivs	s13, s15, s10
  3ab5ac:	eefd6ae6 	ftosizs	s13, s13
  3ab5b0:	edcd6a0b 	fsts	s13, [sp, #44]
  3ab5b4:	eef86ae6 	fsitos	s13, s13
  3ab5b8:	ee268a85 	fmuls	s16, s13, s10
  3ab5bc:	ee777ac8 	fsubs	s15, s15, s16
  3ab5c0:	eef57ac0 	fcmpezs	s15
  3ab5c4:	edc37a00 	fsts	s15, [r3]
  3ab5c8:	ee377a05 	fadds	s14, s14, s10
  3ab5cc:	eef1fa10 	fmstat
  3ab5d0:	4d5f7a50 	fldsmi	s15, [pc, #-320]
  3ab5d4:	4dc37a00 	fstsmi	s15, [r3]
  3ab5d8:	e7943000 	ldr	r3, [r4, r0]
  3ab5dc:	e5d33000 	ldrb	r3, [r3]
  3ab5e0:	e3530000 	cmp	r3, #0	; 0x0
  3ab5e4:	ed827a00 	fsts	s14, [r2]
  3ab5e8:	1a0003ab 	bne	3ac49c <_ZN9GS3DStuff6updateEP12StateMachine+0x142c>
  3ab5ec:	eb0557ec 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3ab5f0:	e51f118c 	ldr	r1, [pc, #-396]	; 3ab46c <_ZN9GS3DStuff6updateEP12StateMachine+0x3fc>
  3ab5f4:	ed1f8a5a 	flds	s16, [pc, #-360]
  3ab5f8:	e58d1018 	str	r1, [sp, #24]
  3ab5fc:	e590301c 	ldr	r3, [r0, #28]
  3ab600:	e1a00003 	mov	r0, r3
  3ab604:	e5933000 	ldr	r3, [r3]
  3ab608:	e1a0e00f 	mov	lr, pc
  3ab60c:	e593f008 	ldr	pc, [r3, #8]
  3ab610:	edd09a02 	flds	s19, [r0, #8]
  3ab614:	edd08a00 	flds	s17, [r0]
  3ab618:	ed909a01 	flds	s18, [r0, #4]
  3ab61c:	eb0557e0 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3ab620:	ee799ac8 	fsubs	s19, s19, s16
  3ab624:	ee788ac8 	fsubs	s17, s17, s16
  3ab628:	ee399a48 	fsubs	s18, s18, s16
  3ab62c:	e590301c 	ldr	r3, [r0, #28]
  3ab630:	e1a00003 	mov	r0, r3
  3ab634:	e5933000 	ldr	r3, [r3]
  3ab638:	e1a0e00f 	mov	lr, pc
  3ab63c:	e593f008 	ldr	pc, [r3, #8]
  3ab640:	edd07a01 	flds	s15, [r0, #4]
  3ab644:	edd0aa02 	flds	s21, [r0, #8]
  3ab648:	ed90aa00 	flds	s20, [r0]
  3ab64c:	ee7aaa88 	fadds	s21, s21, s16
  3ab650:	ee3aaa08 	fadds	s20, s20, s16
  3ab654:	ee378a88 	fadds	s16, s15, s16
  3ab658:	eb0557d1 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3ab65c:	e590001c 	ldr	r0, [r0, #28]
  3ab660:	eb055669 	bl	50100c <_ZNK6Camera13getPhysicAttrEv>
  3ab664:	e59d2024 	ldr	r2, [sp, #36]
  3ab668:	edcd8a4f 	fsts	s17, [sp, #316]
  3ab66c:	ed8d9a50 	fsts	s18, [sp, #320]
  3ab670:	edcd9a51 	fsts	s19, [sp, #324]
  3ab674:	ed8daa52 	fsts	s20, [sp, #328]
  3ab678:	e7943002 	ldr	r3, [r4, r2]
  3ab67c:	edd37a00 	flds	s15, [r3]
  3ab680:	eefd7ae7 	ftosizs	s15, s15
  3ab684:	e28d2f4f 	add	r2, sp, #316	; 0x13c
  3ab688:	ed8d8a53 	fsts	s16, [sp, #332]
  3ab68c:	edcdaa54 	fsts	s21, [sp, #336]
  3ab690:	ee171a90 	fmrs	r1, s15
  3ab694:	eb00d439 	bl	3e0780 <_ZN16PhysicAttributes6UpdateEiN6glitch4core8aabbox3dIfEE>
  3ab698:	eb00d514 	bl	3e0af0 <_ZN16PhysicAttributes22UpdateStaticCollisionsEv>
  3ab69c:	e59d8018 	ldr	r8, [sp, #24]
  3ab6a0:	e7943008 	ldr	r3, [r4, r8]
  3ab6a4:	e5932004 	ldr	r2, [r3, #4]
  3ab6a8:	e5933000 	ldr	r3, [r3]
  3ab6ac:	e0632002 	rsb	r2, r3, r2
  3ab6b0:	e1a021c2 	asr	r2, r2, #3
  3ab6b4:	e0821102 	add	r1, r2, r2, lsl #2
  3ab6b8:	e0811201 	add	r1, r1, r1, lsl #4
  3ab6bc:	e0811401 	add	r1, r1, r1, lsl #8
  3ab6c0:	e0811801 	add	r1, r1, r1, lsl #16
  3ab6c4:	e0822081 	add	r2, r2, r1, lsl #1
  3ab6c8:	e3520000 	cmp	r2, #0	; 0x0
  3ab6cc:	0a00007c 	beq	3ab8c4 <_ZN9GS3DStuff6updateEP12StateMachine+0x854>
  3ab6d0:	e51f2268 	ldr	r2, [pc, #-616]	; 3ab470 <_ZN9GS3DStuff6updateEP12StateMachine+0x400>
  3ab6d4:	e3a08000 	mov	r8, #0	; 0x0
  3ab6d8:	e1a0a008 	mov	sl, r8
  3ab6dc:	e1a07008 	mov	r7, r8
  3ab6e0:	e08f2002 	add	r2, pc, r2
  3ab6e4:	e58d2010 	str	r2, [sp, #16]
  3ab6e8:	e51f227c 	ldr	r2, [pc, #-636]	; 3ab474 <_ZN9GS3DStuff6updateEP12StateMachine+0x404>
  3ab6ec:	e58d9068 	str	r9, [sp, #104]
  3ab6f0:	e08f2002 	add	r2, pc, r2
  3ab6f4:	e58d2040 	str	r2, [sp, #64]
  3ab6f8:	e51f2288 	ldr	r2, [pc, #-648]	; 3ab478 <_ZN9GS3DStuff6updateEP12StateMachine+0x408>
  3ab6fc:	e58d506c 	str	r5, [sp, #108]
  3ab700:	e08f2002 	add	r2, pc, r2
  3ab704:	e58d2034 	str	r2, [sp, #52]
  3ab708:	e0877087 	add	r7, r7, r7, lsl #1
  3ab70c:	e51f8298 	ldr	r8, [pc, #-664]	; 3ab47c <_ZN9GS3DStuff6updateEP12StateMachine+0x40c>
  3ab710:	e51f9298 	ldr	r9, [pc, #-664]	; 3ab480 <_ZN9GS3DStuff6updateEP12StateMachine+0x410>
  3ab714:	ed1f8aa1 	flds	s16, [pc, #-644]
  3ab718:	e7935187 	ldr	r5, [r3, r7, lsl #3]
  3ab71c:	e0837187 	add	r7, r3, r7, lsl #3
  3ab720:	e1570005 	cmp	r7, r5
  3ab724:	0a000055 	beq	3ab880 <_ZN9GS3DStuff6updateEP12StateMachine+0x810>
  3ab728:	e5953008 	ldr	r3, [r5, #8]
  3ab72c:	e1a00003 	mov	r0, r3
  3ab730:	e5933000 	ldr	r3, [r3]
  3ab734:	e1a0e00f 	mov	lr, pc
  3ab738:	e593f140 	ldr	pc, [r3, #320]
  3ab73c:	e2506000 	subs	r6, r0, #0	; 0x0
  3ab740:	05951008 	ldreq	r1, [r5, #8]
  3ab744:	0a00002c 	beq	3ab7fc <_ZN9GS3DStuff6updateEP12StateMachine+0x78c>
  3ab748:	e28d0e19 	add	r0, sp, #400	; 0x190
  3ab74c:	e1a01006 	mov	r1, r6
  3ab750:	e5963000 	ldr	r3, [r6]
  3ab754:	e1a0e00f 	mov	lr, pc
  3ab758:	e593f06c 	ldr	pc, [r3, #108]
  3ab75c:	e5963000 	ldr	r3, [r6]
  3ab760:	e1a01006 	mov	r1, r6
  3ab764:	e28d0f61 	add	r0, sp, #388	; 0x184
  3ab768:	e1a0e00f 	mov	lr, pc
  3ab76c:	e593f078 	ldr	pc, [r3, #120]
  3ab770:	edd65aca 	flds	s11, [r6, #808]
  3ab774:	ed9d3a62 	flds	s6, [sp, #392]
  3ab778:	ee253a83 	fmuls	s6, s11, s6
  3ab77c:	eddd7a65 	flds	s15, [sp, #404]
  3ab780:	eddd6a64 	flds	s13, [sp, #400]
  3ab784:	edd73a03 	flds	s7, [r7, #12]
  3ab788:	ed974a02 	flds	s8, [r7, #8]
  3ab78c:	ed9d7a66 	flds	s14, [sp, #408]
  3ab790:	edd74a04 	flds	s9, [r7, #16]
  3ab794:	e5951008 	ldr	r1, [r5, #8]
  3ab798:	ed975a05 	flds	s10, [r7, #20]
  3ab79c:	e591302c 	ldr	r3, [r1, #44]
  3ab7a0:	e5d33090 	ldrb	r3, [r3, #144]
  3ab7a4:	eeb66a00 	fconsts	s12, #96
  3ab7a8:	ee437a06 	fmacs	s15, s6, s12
  3ab7ac:	ed9d3a61 	flds	s6, [sp, #388]
  3ab7b0:	ee253a83 	fmuls	s6, s11, s6
  3ab7b4:	ee436a06 	fmacs	s13, s6, s12
  3ab7b8:	ed9d3a63 	flds	s6, [sp, #396]
  3ab7bc:	ee737ae7 	fsubs	s15, s7, s15
  3ab7c0:	ee655a83 	fmuls	s11, s11, s6
  3ab7c4:	ee677aa7 	fmuls	s15, s15, s15
  3ab7c8:	ee057a86 	fmacs	s14, s11, s12
  3ab7cc:	ee746a66 	fsubs	s13, s8, s13
  3ab7d0:	ee467aa6 	fmacs	s15, s13, s13
  3ab7d4:	ee347ac7 	fsubs	s14, s9, s14
  3ab7d8:	ee477a07 	fmacs	s15, s14, s14
  3ab7dc:	eeb45ae7 	fcmpes	s10, s15
  3ab7e0:	eef1fa10 	fmstat
  3ab7e4:	d3a02000 	movle	r2, #0	; 0x0
  3ab7e8:	c3a02001 	movgt	r2, #1	; 0x1
  3ab7ec:	e3530000 	cmp	r3, #0	; 0x0
  3ab7f0:	0a000223 	beq	3ac084 <_ZN9GS3DStuff6updateEP12StateMachine+0x1014>
  3ab7f4:	e3520000 	cmp	r2, #0	; 0x0
  3ab7f8:	1a000221 	bne	3ac084 <_ZN9GS3DStuff6updateEP12StateMachine+0x1014>
  3ab7fc:	e7943008 	ldr	r3, [r4, r8]
  3ab800:	e5d33000 	ldrb	r3, [r3]
  3ab804:	e3530000 	cmp	r3, #0	; 0x0
  3ab808:	0a00000d 	beq	3ab844 <_ZN9GS3DStuff6updateEP12StateMachine+0x7d4>
  3ab80c:	e3560000 	cmp	r6, #0	; 0x0
  3ab810:	0a000269 	beq	3ac1bc <_ZN9GS3DStuff6updateEP12StateMachine+0x114c>
  3ab814:	e28d0f69 	add	r0, sp, #420	; 0x1a4
  3ab818:	eb008900 	bl	3cdc20 <_ZNK11LevelObject11getIdStringEv>
  3ab81c:	e59d0010 	ldr	r0, [sp, #16]
  3ab820:	e59d11a4 	ldr	r1, [sp, #420]
  3ab824:	e1a0200a 	mov	r2, sl
  3ab828:	eb1565b6 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3ab82c:	e59d61a4 	ldr	r6, [sp, #420]
  3ab830:	e7943009 	ldr	r3, [r4, r9]
  3ab834:	e246600c 	sub	r6, r6, #12	; 0xc
  3ab838:	e1560003 	cmp	r6, r3
  3ab83c:	1a000269 	bne	3ac1e8 <_ZN9GS3DStuff6updateEP12StateMachine+0x1178>
  3ab840:	e5951008 	ldr	r1, [r5, #8]
  3ab844:	e591202c 	ldr	r2, [r1, #44]
  3ab848:	e3a03000 	mov	r3, #0	; 0x0
  3ab84c:	e1a00005 	mov	r0, r5
  3ab850:	e5c23090 	strb	r3, [r2, #144]
  3ab854:	e5952008 	ldr	r2, [r5, #8]
  3ab858:	e592202c 	ldr	r2, [r2, #44]
  3ab85c:	e5922094 	ldr	r2, [r2, #148]
  3ab860:	e5c2305c 	strb	r3, [r2, #92]
  3ab864:	e5956000 	ldr	r6, [r5]
  3ab868:	eb223ef2 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  3ab86c:	e1a00005 	mov	r0, r5
  3ab870:	ebff837b 	bl	38c664 <_ZdlPv>
  3ab874:	e1a05006 	mov	r5, r6
  3ab878:	e1570005 	cmp	r7, r5
  3ab87c:	1affffa9 	bne	3ab728 <_ZN9GS3DStuff6updateEP12StateMachine+0x6b8>
  3ab880:	e59d9018 	ldr	r9, [sp, #24]
  3ab884:	e28aa001 	add	sl, sl, #1	; 0x1
  3ab888:	e1a0700a 	mov	r7, sl
  3ab88c:	e7943009 	ldr	r3, [r4, r9]
  3ab890:	e5932004 	ldr	r2, [r3, #4]
  3ab894:	e5933000 	ldr	r3, [r3]
  3ab898:	e0632002 	rsb	r2, r3, r2
  3ab89c:	e1a021c2 	asr	r2, r2, #3
  3ab8a0:	e0821102 	add	r1, r2, r2, lsl #2
  3ab8a4:	e0811201 	add	r1, r1, r1, lsl #4
  3ab8a8:	e0811401 	add	r1, r1, r1, lsl #8
  3ab8ac:	e0811801 	add	r1, r1, r1, lsl #16
  3ab8b0:	e0821081 	add	r1, r2, r1, lsl #1
  3ab8b4:	e15a0001 	cmp	sl, r1
  3ab8b8:	3affff92 	bcc	3ab708 <_ZN9GS3DStuff6updateEP12StateMachine+0x698>
  3ab8bc:	e59d9068 	ldr	r9, [sp, #104]
  3ab8c0:	e59d506c 	ldr	r5, [sp, #108]
  3ab8c4:	e51f3448 	ldr	r3, [pc, #-1096]	; 3ab484 <_ZN9GS3DStuff6updateEP12StateMachine+0x414>
  3ab8c8:	e7943003 	ldr	r3, [r4, r3]
  3ab8cc:	e5d33000 	ldrb	r3, [r3]
  3ab8d0:	e3530000 	cmp	r3, #0	; 0x0
  3ab8d4:	0a000004 	beq	3ab8ec <_ZN9GS3DStuff6updateEP12StateMachine+0x87c>
  3ab8d8:	e59da044 	ldr	sl, [sp, #68]
  3ab8dc:	e794300a 	ldr	r3, [r4, sl]
  3ab8e0:	e5933000 	ldr	r3, [r3]
  3ab8e4:	e3530000 	cmp	r3, #0	; 0x0
  3ab8e8:	da0003d2 	ble	3ac838 <_ZN9GS3DStuff6updateEP12StateMachine+0x17c8>
  3ab8ec:	eb05572c 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3ab8f0:	e59d1024 	ldr	r1, [sp, #36]
  3ab8f4:	eddf7a67 	flds	s15, [pc, #412]
  3ab8f8:	e7943001 	ldr	r3, [r4, r1]
  3ab8fc:	ed937a00 	flds	s14, [r3]
  3ab900:	ee275a27 	fmuls	s10, s14, s15
  3ab904:	ee151a10 	fmrs	r1, s10
  3ab908:	eb055d20 	bl	502d90 <_ZN13CameraManager6updateEf>
  3ab90c:	e59d203c 	ldr	r2, [sp, #60]
  3ab910:	e7943002 	ldr	r3, [r4, r2]
  3ab914:	e8930006 	ldm	r3, {r1, r2}
  3ab918:	e0613002 	rsb	r3, r1, r2
  3ab91c:	e1b03123 	lsrs	r3, r3, #2
  3ab920:	0a000048 	beq	3aba48 <_ZN9GS3DStuff6updateEP12StateMachine+0x9d8>
  3ab924:	e3a07000 	mov	r7, #0	; 0x0
  3ab928:	e1a03001 	mov	r3, r1
  3ab92c:	e1a06007 	mov	r6, r7
  3ab930:	ea000009 	b	3ab95c <_ZN9GS3DStuff6updateEP12StateMachine+0x8ec>
  3ab934:	e59d303c 	ldr	r3, [sp, #60]
  3ab938:	e7942003 	ldr	r2, [r4, r3]
  3ab93c:	e5923000 	ldr	r3, [r2]
  3ab940:	e5922004 	ldr	r2, [r2, #4]
  3ab944:	e0631002 	rsb	r1, r3, r2
  3ab948:	e2866001 	add	r6, r6, #1	; 0x1
  3ab94c:	e1a07006 	mov	r7, r6
  3ab950:	e1560141 	cmp	r6, r1, asr #2
  3ab954:	2a00003b 	bcs	3aba48 <_ZN9GS3DStuff6updateEP12StateMachine+0x9d8>
  3ab958:	e1a01003 	mov	r1, r3
  3ab95c:	e7910107 	ldr	r0, [r1, r7, lsl #2]
  3ab960:	e1a07107 	lsl	r7, r7, #2
  3ab964:	e3500000 	cmp	r0, #0	; 0x0
  3ab968:	0afffff5 	beq	3ab944 <_ZN9GS3DStuff6updateEP12StateMachine+0x8d4>
  3ab96c:	eb008220 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  3ab970:	e3500000 	cmp	r0, #0	; 0x0
  3ab974:	0affffee 	beq	3ab934 <_ZN9GS3DStuff6updateEP12StateMachine+0x8c4>
  3ab978:	e59d803c 	ldr	r8, [sp, #60]
  3ab97c:	e7942008 	ldr	r2, [r4, r8]
  3ab980:	e5923000 	ldr	r3, [r2]
  3ab984:	e7930007 	ldr	r0, [r3, r7]
  3ab988:	e5901884 	ldr	r1, [r0, #2180]
  3ab98c:	e3510000 	cmp	r1, #0	; 0x0
  3ab990:	0a00024c 	beq	3ac2c8 <_ZN9GS3DStuff6updateEP12StateMachine+0x1258>
  3ab994:	e300b8b8 	movw	fp, #2232	; 0x8b8
  3ab998:	e3a08c01 	mov	r8, #256	; 0x100
  3ab99c:	e3a09000 	mov	r9, #0	; 0x0
  3ab9a0:	e18ba0d0 	ldrd	sl, [fp, r0]
  3ab9a4:	e1cda1f0 	strd	sl, [sp, #16]
  3ab9a8:	e00aa008 	and	sl, sl, r8
  3ab9ac:	e35a0c01 	cmp	sl, #256	; 0x100
  3ab9b0:	e00bb009 	and	fp, fp, r9
  3ab9b4:	e1cda1f8 	strd	sl, [sp, #24]
  3ab9b8:	0a00022e 	beq	3ac278 <_ZN9GS3DStuff6updateEP12StateMachine+0x1208>
  3ab9bc:	e1cda1d0 	ldrd	sl, [sp, #16]
  3ab9c0:	e3a08102 	mov	r8, #-2147483648	; 0x80000000
  3ab9c4:	e3a09000 	mov	r9, #0	; 0x0
  3ab9c8:	e00aa008 	and	sl, sl, r8
  3ab9cc:	e00bb009 	and	fp, fp, r9
  3ab9d0:	e35a0102 	cmp	sl, #-2147483648	; 0x80000000
  3ab9d4:	e1cda1f8 	strd	sl, [sp, #24]
  3ab9d8:	0a000230 	beq	3ac2a0 <_ZN9GS3DStuff6updateEP12StateMachine+0x1230>
  3ab9dc:	e1cda1d0 	ldrd	sl, [sp, #16]
  3ab9e0:	e3a08000 	mov	r8, #0	; 0x0
  3ab9e4:	e3a09001 	mov	r9, #1	; 0x1
  3ab9e8:	e00aa008 	and	sl, sl, r8
  3ab9ec:	e00bb009 	and	fp, fp, r9
  3ab9f0:	e35a0000 	cmp	sl, #0	; 0x0
  3ab9f4:	e1cda1f8 	strd	sl, [sp, #24]
  3ab9f8:	1a000001 	bne	3aba04 <_ZN9GS3DStuff6updateEP12StateMachine+0x994>
  3ab9fc:	e35b0001 	cmp	fp, #1	; 0x1
  3aba00:	0a000238 	beq	3ac2e8 <_ZN9GS3DStuff6updateEP12StateMachine+0x1278>
  3aba04:	e5902024 	ldr	r2, [r0, #36]
  3aba08:	e3520000 	cmp	r2, #0	; 0x0
  3aba0c:	0a00040a 	beq	3aca3c <_ZN9GS3DStuff6updateEP12StateMachine+0x19cc>
  3aba10:	eb070b24 	bl	56e6a8 <_ZN9Character15updateSceneNodeEv>
  3aba14:	e59da03c 	ldr	sl, [sp, #60]
  3aba18:	e2866001 	add	r6, r6, #1	; 0x1
  3aba1c:	e794900a 	ldr	r9, [r4, sl]
  3aba20:	e5993000 	ldr	r3, [r9]
  3aba24:	e7933007 	ldr	r3, [r3, r7]
  3aba28:	e1a07006 	mov	r7, r6
  3aba2c:	e593002c 	ldr	r0, [r3, #44]
  3aba30:	eb00af1d 	bl	3d76ac <_ZN16PhysicAttributes17ResetPlaneGroundsEv>
  3aba34:	e5993000 	ldr	r3, [r9]
  3aba38:	e5992004 	ldr	r2, [r9, #4]
  3aba3c:	e0631002 	rsb	r1, r3, r2
  3aba40:	e1560141 	cmp	r6, r1, asr #2
  3aba44:	3affffc3 	bcc	3ab958 <_ZN9GS3DStuff6updateEP12StateMachine+0x8e8>
  3aba48:	e59db038 	ldr	fp, [sp, #56]
  3aba4c:	e794300b 	ldr	r3, [r4, fp]
  3aba50:	e8930006 	ldm	r3, {r1, r2}
  3aba54:	e0613002 	rsb	r3, r1, r2
  3aba58:	e1b03123 	lsrs	r3, r3, #2
  3aba5c:	0a000055 	beq	3abbb8 <_ZN9GS3DStuff6updateEP12StateMachine+0xb48>
  3aba60:	e3a07000 	mov	r7, #0	; 0x0
  3aba64:	e1a03001 	mov	r3, r1
  3aba68:	e1a06007 	mov	r6, r7
  3aba6c:	ea000016 	b	3abacc <_ZN9GS3DStuff6updateEP12StateMachine+0xa5c>
  3aba70:	00001498 	.word	0x00001498
  3aba74:	00002c54 	.word	0x00002c54
  3aba78:	00003ca0 	.word	0x00003ca0
  3aba7c:	0000335c 	.word	0x0000335c
  3aba80:	000029f4 	.word	0x000029f4
  3aba84:	000049a4 	.word	0x000049a4
  3aba88:	00001c70 	.word	0x00001c70
  3aba8c:	00ade361 	.word	0x00ade361
  3aba90:	00004050 	.word	0x00004050
  3aba94:	00003fa0 	.word	0x00003fa0
  3aba98:	3a83126f 	.word	0x3a83126f
  3aba9c:	42700000 	.word	0x42700000
  3abaa0:	42480000 	.word	0x42480000
  3abaa4:	e59d0038 	ldr	r0, [sp, #56]
  3abaa8:	e7942000 	ldr	r2, [r4, r0]
  3abaac:	e5923000 	ldr	r3, [r2]
  3abab0:	e5922004 	ldr	r2, [r2, #4]
  3abab4:	e0631002 	rsb	r1, r3, r2
  3abab8:	e2866001 	add	r6, r6, #1	; 0x1
  3ababc:	e1a07006 	mov	r7, r6
  3abac0:	e1560141 	cmp	r6, r1, asr #2
  3abac4:	2a00003b 	bcs	3abbb8 <_ZN9GS3DStuff6updateEP12StateMachine+0xb48>
  3abac8:	e1a01003 	mov	r1, r3
  3abacc:	e7910107 	ldr	r0, [r1, r7, lsl #2]
  3abad0:	e1a07107 	lsl	r7, r7, #2
  3abad4:	e3500000 	cmp	r0, #0	; 0x0
  3abad8:	0afffff5 	beq	3abab4 <_ZN9GS3DStuff6updateEP12StateMachine+0xa44>
  3abadc:	eb0081c4 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  3abae0:	e3500000 	cmp	r0, #0	; 0x0
  3abae4:	0affffee 	beq	3abaa4 <_ZN9GS3DStuff6updateEP12StateMachine+0xa34>
  3abae8:	e59d1038 	ldr	r1, [sp, #56]
  3abaec:	e7942001 	ldr	r2, [r4, r1]
  3abaf0:	e5923000 	ldr	r3, [r2]
  3abaf4:	e7930007 	ldr	r0, [r3, r7]
  3abaf8:	e5901884 	ldr	r1, [r0, #2180]
  3abafc:	e3510000 	cmp	r1, #0	; 0x0
  3abb00:	0a0001ec 	beq	3ac2b8 <_ZN9GS3DStuff6updateEP12StateMachine+0x1248>
  3abb04:	e30098b8 	movw	r9, #2232	; 0x8b8
  3abb08:	e3a0ac01 	mov	sl, #256	; 0x100
  3abb0c:	e3a0b000 	mov	fp, #0	; 0x0
  3abb10:	e18980d0 	ldrd	r8, [r9, r0]
  3abb14:	e1cd81f0 	strd	r8, [sp, #16]
  3abb18:	e008800a 	and	r8, r8, sl
  3abb1c:	e3580c01 	cmp	r8, #256	; 0x100
  3abb20:	e009900b 	and	r9, r9, fp
  3abb24:	e1cd81f8 	strd	r8, [sp, #24]
  3abb28:	0a0001ce 	beq	3ac268 <_ZN9GS3DStuff6updateEP12StateMachine+0x11f8>
  3abb2c:	e1cda1d0 	ldrd	sl, [sp, #16]
  3abb30:	e3a08102 	mov	r8, #-2147483648	; 0x80000000
  3abb34:	e3a09000 	mov	r9, #0	; 0x0
  3abb38:	e00aa008 	and	sl, sl, r8
  3abb3c:	e00bb009 	and	fp, fp, r9
  3abb40:	e35a0102 	cmp	sl, #-2147483648	; 0x80000000
  3abb44:	e1cda1f8 	strd	sl, [sp, #24]
  3abb48:	0a0001ce 	beq	3ac288 <_ZN9GS3DStuff6updateEP12StateMachine+0x1218>
  3abb4c:	e1cd81d0 	ldrd	r8, [sp, #16]
  3abb50:	e3a0a000 	mov	sl, #0	; 0x0
  3abb54:	e3a0b001 	mov	fp, #1	; 0x1
  3abb58:	e008800a 	and	r8, r8, sl
  3abb5c:	e009900b 	and	r9, r9, fp
  3abb60:	e3580000 	cmp	r8, #0	; 0x0
  3abb64:	e1cd81f8 	strd	r8, [sp, #24]
  3abb68:	1a000001 	bne	3abb74 <_ZN9GS3DStuff6updateEP12StateMachine+0xb04>
  3abb6c:	e3590001 	cmp	r9, #1	; 0x1
  3abb70:	0a0001d8 	beq	3ac2d8 <_ZN9GS3DStuff6updateEP12StateMachine+0x1268>
  3abb74:	e5902024 	ldr	r2, [r0, #36]
  3abb78:	e3520000 	cmp	r2, #0	; 0x0
  3abb7c:	0a00038f 	beq	3ac9c0 <_ZN9GS3DStuff6updateEP12StateMachine+0x1950>
  3abb80:	eb070ac8 	bl	56e6a8 <_ZN9Character15updateSceneNodeEv>
  3abb84:	e59d0038 	ldr	r0, [sp, #56]
  3abb88:	e2866001 	add	r6, r6, #1	; 0x1
  3abb8c:	e7949000 	ldr	r9, [r4, r0]
  3abb90:	e5993000 	ldr	r3, [r9]
  3abb94:	e7933007 	ldr	r3, [r3, r7]
  3abb98:	e1a07006 	mov	r7, r6
  3abb9c:	e593002c 	ldr	r0, [r3, #44]
  3abba0:	eb00aec1 	bl	3d76ac <_ZN16PhysicAttributes17ResetPlaneGroundsEv>
  3abba4:	e5993000 	ldr	r3, [r9]
  3abba8:	e5992004 	ldr	r2, [r9, #4]
  3abbac:	e0631002 	rsb	r1, r3, r2
  3abbb0:	e1560141 	cmp	r6, r1, asr #2
  3abbb4:	3affffc3 	bcc	3abac8 <_ZN9GS3DStuff6updateEP12StateMachine+0xa58>
  3abbb8:	e59d1020 	ldr	r1, [sp, #32]
  3abbbc:	e7943001 	ldr	r3, [r4, r1]
  3abbc0:	e5930000 	ldr	r0, [r3]
  3abbc4:	e5903884 	ldr	r3, [r0, #2180]
  3abbc8:	e3530000 	cmp	r3, #0	; 0x0
  3abbcc:	0a000378 	beq	3ac9b4 <_ZN9GS3DStuff6updateEP12StateMachine+0x1944>
  3abbd0:	e30038b8 	movw	r3, #2232	; 0x8b8
  3abbd4:	e3a08c01 	mov	r8, #256	; 0x100
  3abbd8:	e3a09000 	mov	r9, #0	; 0x0
  3abbdc:	e18320d0 	ldrd	r2, [r3, r0]
  3abbe0:	e0026008 	and	r6, r2, r8
  3abbe4:	e0037009 	and	r7, r3, r9
  3abbe8:	e3560c01 	cmp	r6, #256	; 0x100
  3abbec:	0a0002fe 	beq	3ac7ec <_ZN9GS3DStuff6updateEP12StateMachine+0x177c>
  3abbf0:	e3a08102 	mov	r8, #-2147483648	; 0x80000000
  3abbf4:	e3a09000 	mov	r9, #0	; 0x0
  3abbf8:	e0026008 	and	r6, r2, r8
  3abbfc:	e0037009 	and	r7, r3, r9
  3abc00:	e3560102 	cmp	r6, #-2147483648	; 0x80000000
  3abc04:	0a000300 	beq	3ac80c <_ZN9GS3DStuff6updateEP12StateMachine+0x179c>
  3abc08:	e3a08000 	mov	r8, #0	; 0x0
  3abc0c:	e3a09001 	mov	r9, #1	; 0x1
  3abc10:	e0026008 	and	r6, r2, r8
  3abc14:	e0037009 	and	r7, r3, r9
  3abc18:	e3560000 	cmp	r6, #0	; 0x0
  3abc1c:	0a000302 	beq	3ac82c <_ZN9GS3DStuff6updateEP12StateMachine+0x17bc>
  3abc20:	eb070aa0 	bl	56e6a8 <_ZN9Character15updateSceneNodeEv>
  3abc24:	e59d2020 	ldr	r2, [sp, #32]
  3abc28:	e7943002 	ldr	r3, [r4, r2]
  3abc2c:	e5933000 	ldr	r3, [r3]
  3abc30:	e593002c 	ldr	r0, [r3, #44]
  3abc34:	eb00ae9c 	bl	3d76ac <_ZN16PhysicAttributes17ResetPlaneGroundsEv>
  3abc38:	e7942005 	ldr	r2, [r4, r5]
  3abc3c:	e892000c 	ldm	r2, {r2, r3}
  3abc40:	e0623003 	rsb	r3, r2, r3
  3abc44:	e1b03123 	lsrs	r3, r3, #2
  3abc48:	0a000011 	beq	3abc94 <_ZN9GS3DStuff6updateEP12StateMachine+0xc24>
  3abc4c:	e3a08000 	mov	r8, #0	; 0x0
  3abc50:	e1a06008 	mov	r6, r8
  3abc54:	e7923108 	ldr	r3, [r2, r8, lsl #2]
  3abc58:	e2866001 	add	r6, r6, #1	; 0x1
  3abc5c:	e1a00003 	mov	r0, r3
  3abc60:	e5933000 	ldr	r3, [r3]
  3abc64:	e1a0e00f 	mov	lr, pc
  3abc68:	e593f130 	ldr	pc, [r3, #304]
  3abc6c:	e7947005 	ldr	r7, [r4, r5]
  3abc70:	e5973000 	ldr	r3, [r7]
  3abc74:	e7933108 	ldr	r3, [r3, r8, lsl #2]
  3abc78:	e1a08006 	mov	r8, r6
  3abc7c:	e593002c 	ldr	r0, [r3, #44]
  3abc80:	eb00ae89 	bl	3d76ac <_ZN16PhysicAttributes17ResetPlaneGroundsEv>
  3abc84:	e897000c 	ldm	r7, {r2, r3}
  3abc88:	e0623003 	rsb	r3, r2, r3
  3abc8c:	e1560143 	cmp	r6, r3, asr #2
  3abc90:	3affffef 	bcc	3abc54 <_ZN9GS3DStuff6updateEP12StateMachine+0xbe4>
  3abc94:	e59d8058 	ldr	r8, [sp, #88]
  3abc98:	e7943008 	ldr	r3, [r4, r8]
  3abc9c:	e5d33000 	ldrb	r3, [r3]
  3abca0:	e3530000 	cmp	r3, #0	; 0x0
  3abca4:	1a00024b 	bne	3ac5d8 <_ZN9GS3DStuff6updateEP12StateMachine+0x1568>
  3abca8:	e59d9020 	ldr	r9, [sp, #32]
  3abcac:	e7945009 	ldr	r5, [r4, r9]
  3abcb0:	e5953000 	ldr	r3, [r5]
  3abcb4:	e1a00003 	mov	r0, r3
  3abcb8:	e5933000 	ldr	r3, [r3]
  3abcbc:	e1a0e00f 	mov	lr, pc
  3abcc0:	e593f098 	ldr	pc, [r3, #152]
  3abcc4:	e3500000 	cmp	r0, #0	; 0x0
  3abcc8:	0a00023a 	beq	3ac5b8 <_ZN9GS3DStuff6updateEP12StateMachine+0x1548>
  3abccc:	e51f3264 	ldr	r3, [pc, #-612]	; 3aba70 <_ZN9GS3DStuff6updateEP12StateMachine+0xa00>
  3abcd0:	e7943003 	ldr	r3, [r4, r3]
  3abcd4:	e5d33000 	ldrb	r3, [r3]
  3abcd8:	e3530000 	cmp	r3, #0	; 0x0
  3abcdc:	1a0001d1 	bne	3ac428 <_ZN9GS3DStuff6updateEP12StateMachine+0x13b8>
  3abce0:	ebff93ce 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3abce4:	e59db024 	ldr	fp, [sp, #36]
  3abce8:	e794300b 	ldr	r3, [r4, fp]
  3abcec:	edd37a00 	flds	s15, [r3]
  3abcf0:	eefd7ae7 	ftosizs	s15, s15
  3abcf4:	ee171a90 	fmrs	r1, s15
  3abcf8:	eb06a5c3 	bl	55540c <_ZN13ScriptManager6updateEi>
  3abcfc:	e59d0020 	ldr	r0, [sp, #32]
  3abd00:	e7943000 	ldr	r3, [r4, r0]
  3abd04:	e5933000 	ldr	r3, [r3]
  3abd08:	e5932884 	ldr	r2, [r3, #2180]
  3abd0c:	e3520000 	cmp	r2, #0	; 0x0
  3abd10:	0a000007 	beq	3abd34 <_ZN9GS3DStuff6updateEP12StateMachine+0xcc4>
  3abd14:	e30028b8 	movw	r2, #2232	; 0x8b8
  3abd18:	e3a00c01 	mov	r0, #256	; 0x100
  3abd1c:	e3a01000 	mov	r1, #0	; 0x0
  3abd20:	e18360d2 	ldrd	r6, [r3, r2]
  3abd24:	e0062000 	and	r2, r6, r0
  3abd28:	e0073001 	and	r3, r7, r1
  3abd2c:	e3520c01 	cmp	r2, #256	; 0x100
  3abd30:	0a00029c 	beq	3ac7a8 <_ZN9GS3DStuff6updateEP12StateMachine+0x1738>
  3abd34:	eb05561a 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3abd38:	e59db024 	ldr	fp, [sp, #36]
  3abd3c:	ed5f7aab 	flds	s15, [pc, #-684]
  3abd40:	e51f52d4 	ldr	r5, [pc, #-724]	; 3aba74 <_ZN9GS3DStuff6updateEP12StateMachine+0xa04>
  3abd44:	e794300b 	ldr	r3, [r4, fp]
  3abd48:	ed937a00 	flds	s14, [r3]
  3abd4c:	ee275a27 	fmuls	s10, s14, s15
  3abd50:	ee151a10 	fmrs	r1, s10
  3abd54:	eb055c0d 	bl	502d90 <_ZN13CameraManager6updateEf>
  3abd58:	e7946005 	ldr	r6, [r4, r5]
  3abd5c:	e5967000 	ldr	r7, [r6]
  3abd60:	e3570000 	cmp	r7, #0	; 0x0
  3abd64:	0a000296 	beq	3ac7c4 <_ZN9GS3DStuff6updateEP12StateMachine+0x1754>
  3abd68:	e59d1024 	ldr	r1, [sp, #36]
  3abd6c:	e1a00007 	mov	r0, r7
  3abd70:	e7943001 	ldr	r3, [r4, r1]
  3abd74:	edd37a00 	flds	s15, [r3]
  3abd78:	eeb76ae7 	fcvtds	d6, s15
  3abd7c:	e5971000 	ldr	r1, [r7]
  3abd80:	ec532b16 	vmov	r2, r3, d6
  3abd84:	e1a0e00f 	mov	lr, pc
  3abd88:	e591f008 	ldr	pc, [r1, #8]
  3abd8c:	e7946005 	ldr	r6, [r4, r5]
  3abd90:	e5967000 	ldr	r7, [r6]
  3abd94:	e3570000 	cmp	r7, #0	; 0x0
  3abd98:	0a000362 	beq	3acb28 <_ZN9GS3DStuff6updateEP12StateMachine+0x1ab8>
  3abd9c:	e51f632c 	ldr	r6, [pc, #-812]	; 3aba78 <_ZN9GS3DStuff6updateEP12StateMachine+0xa08>
  3abda0:	e5973020 	ldr	r3, [r7, #32]
  3abda4:	e7942006 	ldr	r2, [r4, r6]
  3abda8:	e5922000 	ldr	r2, [r2]
  3abdac:	e1520003 	cmp	r2, r3
  3abdb0:	da00002f 	ble	3abe74 <_ZN9GS3DStuff6updateEP12StateMachine+0xe04>
  3abdb4:	e3033a98 	movw	r3, #15000	; 0x3a98
  3abdb8:	e1520003 	cmp	r2, r3
  3abdbc:	da00002c 	ble	3abe74 <_ZN9GS3DStuff6updateEP12StateMachine+0xe04>
  3abdc0:	e304add3 	movw	sl, #19923	; 0x4dd3
  3abdc4:	e1a03fc2 	asr	r3, r2, #31
  3abdc8:	e341a062 	movt	sl, #4194	; 0x1062
  3abdcc:	ed5f7ace 	flds	s15, [pc, #-824]
  3abdd0:	e59d0020 	ldr	r0, [sp, #32]
  3abdd4:	e28d7f6b 	add	r7, sp, #428	; 0x1ac
  3abdd8:	e0ca829a 	smull	r8, sl, sl, r2
  3abddc:	e7941000 	ldr	r1, [r4, r0]
  3abde0:	e5919000 	ldr	r9, [r1]
  3abde4:	e063a34a 	rsb	sl, r3, sl, asr #6
  3abde8:	ee05aa10 	fmsr	s10, sl
  3abdec:	eeb87ac5 	fsitos	s14, s10
  3abdf0:	e1a00009 	mov	r0, r9
  3abdf4:	ee877a27 	fdivs	s14, s14, s15
  3abdf8:	ed5f7ad8 	flds	s15, [pc, #-864]
  3abdfc:	ee677a27 	fmuls	s15, s14, s15
  3abe00:	eefd7ae7 	ftosizs	s15, s15
  3abe04:	ee178a90 	fmrs	r8, s15
  3abe08:	eb042e2f 	bl	4b76cc <_ZN6Player13getReputationEv>
  3abe0c:	e0801008 	add	r1, r0, r8
  3abe10:	e1a00009 	mov	r0, r9
  3abe14:	eb042e31 	bl	4b76e0 <_ZN6Player13setReputationEi>
  3abe18:	e59d0060 	ldr	r0, [sp, #96]
  3abe1c:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  3abe20:	e3031217 	movw	r1, #12823	; 0x3217
  3abe24:	e3403001 	movt	r3, #1	; 0x1
  3abe28:	e7942000 	ldr	r2, [r4, r0]
  3abe2c:	e5922000 	ldr	r2, [r2]
  3abe30:	e7920003 	ldr	r0, [r2, r3]
  3abe34:	eb05e1c3 	bl	524548 <_ZNK13StringManager9getStringEi>
  3abe38:	e1a03008 	mov	r3, r8
  3abe3c:	e1a0200a 	mov	r2, sl
  3abe40:	e1a01000 	mov	r1, r0
  3abe44:	e1a00007 	mov	r0, r7
  3abe48:	ebff14ef 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3abe4c:	ebff92ee 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3abe50:	e5903004 	ldr	r3, [r0, #4]
  3abe54:	e3530000 	cmp	r3, #0	; 0x0
  3abe58:	0a000003 	beq	3abe6c <_ZN9GS3DStuff6updateEP12StateMachine+0xdfc>
  3abe5c:	ebff92ea 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3abe60:	e1a01007 	mov	r1, r7
  3abe64:	e5900004 	ldr	r0, [r0, #4]
  3abe68:	eb084616 	bl	5bd6c8 <_ZN16InGameTextLayout25setReputationGainTextLongEPKc>
  3abe6c:	e7943005 	ldr	r3, [r4, r5]
  3abe70:	e5937000 	ldr	r7, [r3]
  3abe74:	e3570000 	cmp	r7, #0	; 0x0
  3abe78:	0a00031f 	beq	3acafc <_ZN9GS3DStuff6updateEP12StateMachine+0x1a8c>
  3abe7c:	e51f3408 	ldr	r3, [pc, #-1032]	; 3aba7c <_ZN9GS3DStuff6updateEP12StateMachine+0xa0c>
  3abe80:	e7942006 	ldr	r2, [r4, r6]
  3abe84:	e5971020 	ldr	r1, [r7, #32]
  3abe88:	e7943003 	ldr	r3, [r4, r3]
  3abe8c:	e5821000 	str	r1, [r2]
  3abe90:	e5930000 	ldr	r0, [r3]
  3abe94:	e3500000 	cmp	r0, #0	; 0x0
  3abe98:	0a000000 	beq	3abea0 <_ZN9GS3DStuff6updateEP12StateMachine+0xe30>
  3abe9c:	eb02e82e 	bl	465f5c <_ZN8TrailMgr6UpdateEv>
  3abea0:	e59d1024 	ldr	r1, [sp, #36]
  3abea4:	e51f342c 	ldr	r3, [pc, #-1068]	; 3aba80 <_ZN9GS3DStuff6updateEP12StateMachine+0xa10>
  3abea8:	e7945001 	ldr	r5, [r4, r1]
  3abeac:	edd57a00 	flds	s15, [r5]
  3abeb0:	eefd7ae7 	ftosizs	s15, s15
  3abeb4:	e7940003 	ldr	r0, [r4, r3]
  3abeb8:	ee171a90 	fmrs	r1, s15
  3abebc:	eb044ca9 	bl	4bf168 <_ZN8SpawnMgr6UpdateEi>
  3abec0:	eb03e406 	bl	4a4ee0 <_ZN4Lock11getInstanceEv>
  3abec4:	edd57a00 	flds	s15, [r5]
  3abec8:	eefc7ae7 	ftouizs	s15, s15
  3abecc:	ee171a90 	fmrs	r1, s15
  3abed0:	eb03e9e2 	bl	4a6660 <_ZN4Lock6updateEj>
  3abed4:	edd57a00 	flds	s15, [r5]
  3abed8:	eefd7ae7 	ftosizs	s15, s15
  3abedc:	ee170a90 	fmrs	r0, s15
  3abee0:	eb008ebc 	bl	3cf9d8 <_Z19UpdateDestructiblesi>
  3abee4:	e59d2028 	ldr	r2, [sp, #40]
  3abee8:	e5d2301d 	ldrb	r3, [r2, #29]
  3abeec:	e3530000 	cmp	r3, #0	; 0x0
  3abef0:	1a00000e 	bne	3abf30 <_ZN9GS3DStuff6updateEP12StateMachine+0xec0>
  3abef4:	e5923020 	ldr	r3, [r2, #32]
  3abef8:	e3530000 	cmp	r3, #0	; 0x0
  3abefc:	da000008 	ble	3abf24 <_ZN9GS3DStuff6updateEP12StateMachine+0xeb4>
  3abf00:	e3a03001 	mov	r3, #1	; 0x1
  3abf04:	e5c2301d 	strb	r3, [r2, #29]
  3abf08:	ebff92e7 	bl	390aac <_ZN12EventManager11getInstanceEv>
  3abf0c:	e59d3028 	ldr	r3, [sp, #40]
  3abf10:	e3a01004 	mov	r1, #4	; 0x4
  3abf14:	e0832001 	add	r2, r3, r1
  3abf18:	eb0873c0 	bl	5c8e20 <_ZN12EventManager6attachEiP14IEventReceiver>
  3abf1c:	e59d8028 	ldr	r8, [sp, #40]
  3abf20:	e5983020 	ldr	r3, [r8, #32]
  3abf24:	e59d9028 	ldr	r9, [sp, #40]
  3abf28:	e2833001 	add	r3, r3, #1	; 0x1
  3abf2c:	e5893020 	str	r3, [r9, #32]
  3abf30:	e59da020 	ldr	sl, [sp, #32]
  3abf34:	e794300a 	ldr	r3, [r4, sl]
  3abf38:	e5933000 	ldr	r3, [r3]
  3abf3c:	e3530000 	cmp	r3, #0	; 0x0
  3abf40:	0a000216 	beq	3ac7a0 <_ZN9GS3DStuff6updateEP12StateMachine+0x1730>
  3abf44:	e5932884 	ldr	r2, [r3, #2180]
  3abf48:	e3520000 	cmp	r2, #0	; 0x0
  3abf4c:	0a000213 	beq	3ac7a0 <_ZN9GS3DStuff6updateEP12StateMachine+0x1730>
  3abf50:	e30028b8 	movw	r2, #2232	; 0x8b8
  3abf54:	e3a06c01 	mov	r6, #256	; 0x100
  3abf58:	e3a07000 	mov	r7, #0	; 0x0
  3abf5c:	e3a01000 	mov	r1, #0	; 0x0
  3abf60:	e18380d2 	ldrd	r8, [r3, r2]
  3abf64:	e0082006 	and	r2, r8, r6
  3abf68:	e0093007 	and	r3, r9, r7
  3abf6c:	e3520c01 	cmp	r2, #256	; 0x100
  3abf70:	0a0000e0 	beq	3ac2f8 <_ZN9GS3DStuff6updateEP12StateMachine+0x1288>
  3abf74:	e6ef1071 	uxtb	r1, r1
  3abf78:	e59db054 	ldr	fp, [sp, #84]
  3abf7c:	e794000b 	ldr	r0, [r4, fp]
  3abf80:	eb01102b 	bl	3f0034 <_ZN5World24setUseAlternateLodRangesEb>
  3abf84:	e3073abc 	movw	r3, #31420	; 0x7abc
  3abf88:	e59d004c 	ldr	r0, [sp, #76]
  3abf8c:	e3403001 	movt	r3, #1	; 0x1
  3abf90:	e7903003 	ldr	r3, [r0, r3]
  3abf94:	e5933018 	ldr	r3, [r3, #24]
  3abf98:	e59390d8 	ldr	r9, [r3, #216]
  3abf9c:	e3590000 	cmp	r9, #0	; 0x0
  3abfa0:	0a0002cc 	beq	3acad8 <_ZN9GS3DStuff6updateEP12StateMachine+0x1a68>
  3abfa4:	e5993000 	ldr	r3, [r9]
  3abfa8:	e3a01001 	mov	r1, #1	; 0x1
  3abfac:	e513000c 	ldr	r0, [r3, #-12]
  3abfb0:	e2800004 	add	r0, r0, #4	; 0x4
  3abfb4:	e0890000 	add	r0, r9, r0
  3abfb8:	ebff6b20 	bl	386c40 <__aeabi_uwrite8+0x610>
  3abfbc:	e5993000 	ldr	r3, [r9]
  3abfc0:	e1a00009 	mov	r0, r9
  3abfc4:	e1a0e00f 	mov	lr, pc
  3abfc8:	e593f13c 	ldr	pc, [r3, #316]
  3abfcc:	e51f3550 	ldr	r3, [pc, #-1360]	; 3aba84 <_ZN9GS3DStuff6updateEP12StateMachine+0xa14>
  3abfd0:	e7943003 	ldr	r3, [r4, r3]
  3abfd4:	e5d33000 	ldrb	r3, [r3]
  3abfd8:	e3530000 	cmp	r3, #0	; 0x0
  3abfdc:	1a00011c 	bne	3ac454 <_ZN9GS3DStuff6updateEP12StateMachine+0x13e4>
  3abfe0:	ebff930e 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3abfe4:	e5d03828 	ldrb	r3, [r0, #2088]
  3abfe8:	e3530000 	cmp	r3, #0	; 0x0
  3abfec:	1a000115 	bne	3ac448 <_ZN9GS3DStuff6updateEP12StateMachine+0x13d8>
  3abff0:	e51f3570 	ldr	r3, [pc, #-1392]	; 3aba88 <_ZN9GS3DStuff6updateEP12StateMachine+0xa18>
  3abff4:	e7943003 	ldr	r3, [r4, r3]
  3abff8:	e5d33000 	ldrb	r3, [r3]
  3abffc:	e3530000 	cmp	r3, #0	; 0x0
  3ac000:	1a0000bf 	bne	3ac304 <_ZN9GS3DStuff6updateEP12StateMachine+0x1294>
  3ac004:	e59d805c 	ldr	r8, [sp, #92]
  3ac008:	e51f3584 	ldr	r3, [pc, #-1412]	; 3aba8c <_ZN9GS3DStuff6updateEP12StateMachine+0xa1c>
  3ac00c:	e59da048 	ldr	sl, [sp, #72]
  3ac010:	e7942008 	ldr	r2, [r4, r8]
  3ac014:	e08f3003 	add	r3, pc, r3
  3ac018:	e582a000 	str	sl, [r2]
  3ac01c:	e3a02000 	mov	r2, #0	; 0x0
  3ac020:	e5c32000 	strb	r2, [r3]
  3ac024:	e5993000 	ldr	r3, [r9]
  3ac028:	e513000c 	ldr	r0, [r3, #-12]
  3ac02c:	e0890000 	add	r0, r9, r0
  3ac030:	ebff7569 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3ac034:	e59db050 	ldr	fp, [sp, #80]
  3ac038:	e59d22ac 	ldr	r2, [sp, #684]
  3ac03c:	e794300b 	ldr	r3, [r4, fp]
  3ac040:	e5933000 	ldr	r3, [r3]
  3ac044:	e1520003 	cmp	r2, r3
  3ac048:	1a00048e 	bne	3ad288 <_ZN9GS3DStuff6updateEP12StateMachine+0x2218>
  3ac04c:	e28ddfad 	add	sp, sp, #692	; 0x2b4
  3ac050:	ecbd8b06 	vldmia	sp!, {d8-d10}
  3ac054:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3ac058:	e51f75d0 	ldr	r7, [pc, #-1488]	; 3aba90 <_ZN9GS3DStuff6updateEP12StateMachine+0xa20>
  3ac05c:	e51f35d0 	ldr	r3, [pc, #-1488]	; 3aba94 <_ZN9GS3DStuff6updateEP12StateMachine+0xa24>
  3ac060:	e7943003 	ldr	r3, [r4, r3]
  3ac064:	e5930000 	ldr	r0, [r3]
  3ac068:	ebff81a7 	bl	38c70c <_ZN16MemoryMappedFile8flushAllEv>
  3ac06c:	e7941008 	ldr	r1, [r4, r8]
  3ac070:	e7942007 	ldr	r2, [r4, r7]
  3ac074:	e3a03000 	mov	r3, #0	; 0x0
  3ac078:	e5c13000 	strb	r3, [r1]
  3ac07c:	e5823000 	str	r3, [r2]
  3ac080:	eafffc2d 	b	3ab13c <_ZN9GS3DStuff6updateEP12StateMachine+0xcc>
  3ac084:	e7943008 	ldr	r3, [r4, r8]
  3ac088:	e5d33000 	ldrb	r3, [r3]
  3ac08c:	e3530000 	cmp	r3, #0	; 0x0
  3ac090:	0a000001 	beq	3ac09c <_ZN9GS3DStuff6updateEP12StateMachine+0x102c>
  3ac094:	e3520000 	cmp	r2, #0	; 0x0
  3ac098:	1a000002 	bne	3ac0a8 <_ZN9GS3DStuff6updateEP12StateMachine+0x1038>
  3ac09c:	e5956000 	ldr	r6, [r5]
  3ac0a0:	e1a05006 	mov	r5, r6
  3ac0a4:	eafffdf3 	b	3ab878 <_ZN9GS3DStuff6updateEP12StateMachine+0x808>
  3ac0a8:	e28d0e1a 	add	r0, sp, #416	; 0x1a0
  3ac0ac:	eb0086db 	bl	3cdc20 <_ZNK11LevelObject11getIdStringEv>
  3ac0b0:	e59d0034 	ldr	r0, [sp, #52]
  3ac0b4:	e59d11a0 	ldr	r1, [sp, #416]
  3ac0b8:	e1a0200a 	mov	r2, sl
  3ac0bc:	eb156391 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3ac0c0:	e59db1a0 	ldr	fp, [sp, #416]
  3ac0c4:	e7943009 	ldr	r3, [r4, r9]
  3ac0c8:	e24bb00c 	sub	fp, fp, #12	; 0xc
  3ac0cc:	e15b0003 	cmp	fp, r3
  3ac0d0:	1a000464 	bne	3ad268 <_ZN9GS3DStuff6updateEP12StateMachine+0x21f8>
  3ac0d4:	e1a01006 	mov	r1, r6
  3ac0d8:	e5963000 	ldr	r3, [r6]
  3ac0dc:	e28d0f5e 	add	r0, sp, #376	; 0x178
  3ac0e0:	e1a0e00f 	mov	lr, pc
  3ac0e4:	e593f06c 	ldr	pc, [r3, #108]
  3ac0e8:	eddd7a5e 	flds	s15, [sp, #376]
  3ac0ec:	ee777a88 	fadds	s15, s15, s16
  3ac0f0:	eddd6a60 	flds	s13, [sp, #384]
  3ac0f4:	ed9f7aec 	flds	s14, [pc, #944]
  3ac0f8:	e28d0f5b 	add	r0, sp, #364	; 0x16c
  3ac0fc:	e28d1f67 	add	r1, sp, #412	; 0x19c
  3ac100:	e3e03000 	mvn	r3, #0	; 0x0
  3ac104:	e3a02000 	mov	r2, #0	; 0x0
  3ac108:	e5cd319f 	strb	r3, [sp, #415]
  3ac10c:	e5cd319c 	strb	r3, [sp, #412]
  3ac110:	e5cd219e 	strb	r2, [sp, #414]
  3ac114:	e5cd319d 	strb	r3, [sp, #413]
  3ac118:	ee367a87 	fadds	s14, s13, s14
  3ac11c:	edcd7a5b 	fsts	s15, [sp, #364]
  3ac120:	eddd7a5f 	flds	s15, [sp, #380]
  3ac124:	ee777a88 	fadds	s15, s15, s16
  3ac128:	ed8d7a5d 	fsts	s14, [sp, #372]
  3ac12c:	edcd7a5c 	fsts	s15, [sp, #368]
  3ac130:	eb0004f2 	bl	3ad500 <_ZN9GS3DStuff7drawBoxEN6glitch4core8vector3dIfEERKNS0_5video6SColorE>
  3ac134:	e5956000 	ldr	r6, [r5]
  3ac138:	eaffffd8 	b	3ac0a0 <_ZN9GS3DStuff6updateEP12StateMachine+0x1030>
  3ac13c:	e596304c 	ldr	r3, [r6, #76]
  3ac140:	e1c301d8 	ldrd	r0, [r3, #24]
  3ac144:	e000000a 	and	r0, r0, sl
  3ac148:	e001100b 	and	r1, r1, fp
  3ac14c:	e1902001 	orrs	r2, r0, r1
  3ac150:	0afffca4 	beq	3ab3e8 <_ZN9GS3DStuff6updateEP12StateMachine+0x378>
  3ac154:	e5d32020 	ldrb	r2, [r3, #32]
  3ac158:	e3520000 	cmp	r2, #0	; 0x0
  3ac15c:	1afffc96 	bne	3ab3bc <_ZN9GS3DStuff6updateEP12StateMachine+0x34c>
  3ac160:	e1c301d8 	ldrd	r0, [r3, #24]
  3ac164:	e000200a 	and	r2, r0, sl
  3ac168:	e001300b 	and	r3, r1, fp
  3ac16c:	e1920003 	orrs	r0, r2, r3
  3ac170:	0a000024 	beq	3ac208 <_ZN9GS3DStuff6updateEP12StateMachine+0x1198>
  3ac174:	e1a00006 	mov	r0, r6
  3ac178:	eb06fadb 	bl	56acec <_ZNK9Character8isPlayerEv>
  3ac17c:	e3500000 	cmp	r0, #0	; 0x0
  3ac180:	1a00002a 	bne	3ac230 <_ZN9GS3DStuff6updateEP12StateMachine+0x11c0>
  3ac184:	e59d103c 	ldr	r1, [sp, #60]
  3ac188:	e7943001 	ldr	r3, [r4, r1]
  3ac18c:	e5932004 	ldr	r2, [r3, #4]
  3ac190:	e5931008 	ldr	r1, [r3, #8]
  3ac194:	e1520001 	cmp	r2, r1
  3ac198:	0a000384 	beq	3acfb0 <_ZN9GS3DStuff6updateEP12StateMachine+0x1f40>
  3ac19c:	e3520000 	cmp	r2, #0	; 0x0
  3ac1a0:	15826000 	strne	r6, [r2]
  3ac1a4:	e59d903c 	ldr	r9, [sp, #60]
  3ac1a8:	15932004 	ldrne	r2, [r3, #4]
  3ac1ac:	e7943009 	ldr	r3, [r4, r9]
  3ac1b0:	e2822004 	add	r2, r2, #4	; 0x4
  3ac1b4:	e5832004 	str	r2, [r3, #4]
  3ac1b8:	eafffc8a 	b	3ab3e8 <_ZN9GS3DStuff6updateEP12StateMachine+0x378>
  3ac1bc:	e28d0f6a 	add	r0, sp, #424	; 0x1a8
  3ac1c0:	eb008696 	bl	3cdc20 <_ZNK11LevelObject11getIdStringEv>
  3ac1c4:	e59d0040 	ldr	r0, [sp, #64]
  3ac1c8:	e59d11a8 	ldr	r1, [sp, #424]
  3ac1cc:	e1a0200a 	mov	r2, sl
  3ac1d0:	eb15634c 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3ac1d4:	e59d61a8 	ldr	r6, [sp, #424]
  3ac1d8:	e7943009 	ldr	r3, [r4, r9]
  3ac1dc:	e246600c 	sub	r6, r6, #12	; 0xc
  3ac1e0:	e1560003 	cmp	r6, r3
  3ac1e4:	0afffd95 	beq	3ab840 <_ZN9GS3DStuff6updateEP12StateMachine+0x7d0>
  3ac1e8:	e2860008 	add	r0, r6, #8	; 0x8
  3ac1ec:	e3e01000 	mvn	r1, #0	; 0x0
  3ac1f0:	eb235f3a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3ac1f4:	e3500000 	cmp	r0, #0	; 0x0
  3ac1f8:	cafffd90 	bgt	3ab840 <_ZN9GS3DStuff6updateEP12StateMachine+0x7d0>
  3ac1fc:	e1a00006 	mov	r0, r6
  3ac200:	ebff80bd 	bl	38c4fc <_Z10GlitchFreePv>
  3ac204:	eafffd8d 	b	3ab840 <_ZN9GS3DStuff6updateEP12StateMachine+0x7d0>
  3ac208:	e59d1024 	ldr	r1, [sp, #36]
  3ac20c:	e1a00006 	mov	r0, r6
  3ac210:	e7943001 	ldr	r3, [r4, r1]
  3ac214:	edd37a00 	flds	s15, [r3]
  3ac218:	eefd7ae7 	ftosizs	s15, s15
  3ac21c:	e5963000 	ldr	r3, [r6]
  3ac220:	ee171a90 	fmrs	r1, s15
  3ac224:	e1a0e00f 	mov	lr, pc
  3ac228:	e593f0c0 	ldr	pc, [r3, #192]
  3ac22c:	eafffc6d 	b	3ab3e8 <_ZN9GS3DStuff6updateEP12StateMachine+0x378>
  3ac230:	e59d1038 	ldr	r1, [sp, #56]
  3ac234:	e7943001 	ldr	r3, [r4, r1]
  3ac238:	e5932004 	ldr	r2, [r3, #4]
  3ac23c:	e5931008 	ldr	r1, [r3, #8]
  3ac240:	e1520001 	cmp	r2, r1
  3ac244:	0a0003a1 	beq	3ad0d0 <_ZN9GS3DStuff6updateEP12StateMachine+0x2060>
  3ac248:	e3520000 	cmp	r2, #0	; 0x0
  3ac24c:	15826000 	strne	r6, [r2]
  3ac250:	e59d9038 	ldr	r9, [sp, #56]
  3ac254:	15932004 	ldrne	r2, [r3, #4]
  3ac258:	e7943009 	ldr	r3, [r4, r9]
  3ac25c:	e2822004 	add	r2, r2, #4	; 0x4
  3ac260:	e5832004 	str	r2, [r3, #4]
  3ac264:	eafffc5f 	b	3ab3e8 <_ZN9GS3DStuff6updateEP12StateMachine+0x378>
  3ac268:	e3590000 	cmp	r9, #0	; 0x0
  3ac26c:	1afffe2e 	bne	3abb2c <_ZN9GS3DStuff6updateEP12StateMachine+0xabc>
  3ac270:	e5922004 	ldr	r2, [r2, #4]
  3ac274:	eafffe0e 	b	3abab4 <_ZN9GS3DStuff6updateEP12StateMachine+0xa44>
  3ac278:	e35b0000 	cmp	fp, #0	; 0x0
  3ac27c:	1afffdce 	bne	3ab9bc <_ZN9GS3DStuff6updateEP12StateMachine+0x94c>
  3ac280:	e5922004 	ldr	r2, [r2, #4]
  3ac284:	eafffdae 	b	3ab944 <_ZN9GS3DStuff6updateEP12StateMachine+0x8d4>
  3ac288:	e35b0000 	cmp	fp, #0	; 0x0
  3ac28c:	1afffe2e 	bne	3abb4c <_ZN9GS3DStuff6updateEP12StateMachine+0xadc>
  3ac290:	e59d9038 	ldr	r9, [sp, #56]
  3ac294:	e7942009 	ldr	r2, [r4, r9]
  3ac298:	e5922004 	ldr	r2, [r2, #4]
  3ac29c:	eafffe04 	b	3abab4 <_ZN9GS3DStuff6updateEP12StateMachine+0xa44>
  3ac2a0:	e35b0000 	cmp	fp, #0	; 0x0
  3ac2a4:	1afffdcc 	bne	3ab9dc <_ZN9GS3DStuff6updateEP12StateMachine+0x96c>
  3ac2a8:	e59d903c 	ldr	r9, [sp, #60]
  3ac2ac:	e7942009 	ldr	r2, [r4, r9]
  3ac2b0:	e5922004 	ldr	r2, [r2, #4]
  3ac2b4:	eafffda2 	b	3ab944 <_ZN9GS3DStuff6updateEP12StateMachine+0x8d4>
  3ac2b8:	e30098b8 	movw	r9, #2232	; 0x8b8
  3ac2bc:	e18980d0 	ldrd	r8, [r9, r0]
  3ac2c0:	e1cd81f0 	strd	r8, [sp, #16]
  3ac2c4:	eafffe18 	b	3abb2c <_ZN9GS3DStuff6updateEP12StateMachine+0xabc>
  3ac2c8:	e30098b8 	movw	r9, #2232	; 0x8b8
  3ac2cc:	e18980d0 	ldrd	r8, [r9, r0]
  3ac2d0:	e1cd81f0 	strd	r8, [sp, #16]
  3ac2d4:	eafffdb8 	b	3ab9bc <_ZN9GS3DStuff6updateEP12StateMachine+0x94c>
  3ac2d8:	e59db038 	ldr	fp, [sp, #56]
  3ac2dc:	e794200b 	ldr	r2, [r4, fp]
  3ac2e0:	e5922004 	ldr	r2, [r2, #4]
  3ac2e4:	eafffdf2 	b	3abab4 <_ZN9GS3DStuff6updateEP12StateMachine+0xa44>
  3ac2e8:	e59d903c 	ldr	r9, [sp, #60]
  3ac2ec:	e7942009 	ldr	r2, [r4, r9]
  3ac2f0:	e5922004 	ldr	r2, [r2, #4]
  3ac2f4:	eafffd92 	b	3ab944 <_ZN9GS3DStuff6updateEP12StateMachine+0x8d4>
  3ac2f8:	e3530000 	cmp	r3, #0	; 0x0
  3ac2fc:	03a01001 	moveq	r1, #1	; 0x1
  3ac300:	eaffff1b 	b	3abf74 <_ZN9GS3DStuff6updateEP12StateMachine+0xf04>
  3ac304:	e28d50f8 	add	r5, sp, #248	; 0xf8
  3ac308:	e28d60b4 	add	r6, sp, #180	; 0xb4
  3ac30c:	e1a00005 	mov	r0, r5
  3ac310:	e3a0a000 	mov	sl, #0	; 0x0
  3ac314:	e28d8070 	add	r8, sp, #112	; 0x70
  3ac318:	e5cda138 	strb	sl, [sp, #312]
  3ac31c:	eb01229b 	bl	3f4d90 <_ZN6glitch4core8CMatrix4IfE12makeIdentityEv>
  3ac320:	e1a00006 	mov	r0, r6
  3ac324:	e5cda0f4 	strb	sl, [sp, #244]
  3ac328:	eb012298 	bl	3f4d90 <_ZN6glitch4core8CMatrix4IfE12makeIdentityEv>
  3ac32c:	e59f7180 	ldr	r7, [pc, #384]	; 3ac4b4 <_ZN9GS3DStuff6updateEP12StateMachine+0x1444>
  3ac330:	e1a00008 	mov	r0, r8
  3ac334:	e5cda0b0 	strb	sl, [sp, #176]
  3ac338:	eb012294 	bl	3f4d90 <_ZN6glitch4core8CMatrix4IfE12makeIdentityEv>
  3ac33c:	e28d1e16 	add	r1, sp, #352	; 0x160
  3ac340:	e1a00005 	mov	r0, r5
  3ac344:	ed9f8a59 	flds	s16, [pc, #356]
  3ac348:	ed8d8a58 	fsts	s16, [sp, #352]
  3ac34c:	ed8d8a59 	fsts	s16, [sp, #356]
  3ac350:	ed8d8a5a 	fsts	s16, [sp, #360]
  3ac354:	eb0128e2 	bl	3f66e4 <_ZN6glitch4core8CMatrix4IfE18setRotationDegreesERKNS0_8vector3dIfEE>
  3ac358:	e1a00006 	mov	r0, r6
  3ac35c:	e28d1f55 	add	r1, sp, #340	; 0x154
  3ac360:	ed8d8a55 	fsts	s16, [sp, #340]
  3ac364:	ed8d8a56 	fsts	s16, [sp, #344]
  3ac368:	ed8d8a57 	fsts	s16, [sp, #348]
  3ac36c:	eb0128dc 	bl	3f66e4 <_ZN6glitch4core8CMatrix4IfE18setRotationDegreesERKNS0_8vector3dIfEE>
  3ac370:	e7943007 	ldr	r3, [r4, r7]
  3ac374:	ed8d8a3b 	fsts	s16, [sp, #236]
  3ac378:	e5cda138 	strb	sl, [sp, #312]
  3ac37c:	ed8d8a4a 	fsts	s16, [sp, #296]
  3ac380:	ed8d8a4b 	fsts	s16, [sp, #300]
  3ac384:	e5933000 	ldr	r3, [r3]
  3ac388:	ed8d8a4c 	fsts	s16, [sp, #304]
  3ac38c:	e5cda0f4 	strb	sl, [sp, #244]
  3ac390:	ed8d8a39 	fsts	s16, [sp, #228]
  3ac394:	e153000a 	cmp	r3, sl
  3ac398:	ed8d8a3a 	fsts	s16, [sp, #232]
  3ac39c:	daffff18 	ble	3ac004 <_ZN9GS3DStuff6updateEP12StateMachine+0xf94>
  3ac3a0:	e1a00005 	mov	r0, r5
  3ac3a4:	e1a01006 	mov	r1, r6
  3ac3a8:	e1a02008 	mov	r2, r8
  3ac3ac:	e28aa001 	add	sl, sl, #1	; 0x1
  3ac3b0:	ebffebbb 	bl	3a72a4 <_Z18multMatrixOriginalRKN6glitch4core8CMatrix4IfEES4_RS2_>
  3ac3b4:	e7943007 	ldr	r3, [r4, r7]
  3ac3b8:	e5933000 	ldr	r3, [r3]
  3ac3bc:	e153000a 	cmp	r3, sl
  3ac3c0:	cafffff6 	bgt	3ac3a0 <_ZN9GS3DStuff6updateEP12StateMachine+0x1330>
  3ac3c4:	e3530000 	cmp	r3, #0	; 0x0
  3ac3c8:	daffff0d 	ble	3ac004 <_ZN9GS3DStuff6updateEP12StateMachine+0xf94>
  3ac3cc:	e3a0a000 	mov	sl, #0	; 0x0
  3ac3d0:	e1a00005 	mov	r0, r5
  3ac3d4:	e1a01006 	mov	r1, r6
  3ac3d8:	e1a02008 	mov	r2, r8
  3ac3dc:	e28aa001 	add	sl, sl, #1	; 0x1
  3ac3e0:	ebffec82 	bl	3a75f0 <_Z17multMatrixNoIndexRKN6glitch4core8CMatrix4IfEES4_RS2_>
  3ac3e4:	e7943007 	ldr	r3, [r4, r7]
  3ac3e8:	e5933000 	ldr	r3, [r3]
  3ac3ec:	e153000a 	cmp	r3, sl
  3ac3f0:	cafffff6 	bgt	3ac3d0 <_ZN9GS3DStuff6updateEP12StateMachine+0x1360>
  3ac3f4:	e3530000 	cmp	r3, #0	; 0x0
  3ac3f8:	daffff01 	ble	3ac004 <_ZN9GS3DStuff6updateEP12StateMachine+0xf94>
  3ac3fc:	e3a0a000 	mov	sl, #0	; 0x0
  3ac400:	e1a00005 	mov	r0, r5
  3ac404:	e1a01006 	mov	r1, r6
  3ac408:	e1a02008 	mov	r2, r8
  3ac40c:	e28aa001 	add	sl, sl, #1	; 0x1
  3ac410:	ebffed02 	bl	3a7820 <_Z23multMatrixNoIndexScopedRKN6glitch4core8CMatrix4IfEES4_RS2_>
  3ac414:	e7943007 	ldr	r3, [r4, r7]
  3ac418:	e5933000 	ldr	r3, [r3]
  3ac41c:	e153000a 	cmp	r3, sl
  3ac420:	cafffff6 	bgt	3ac400 <_ZN9GS3DStuff6updateEP12StateMachine+0x1390>
  3ac424:	eafffef6 	b	3ac004 <_ZN9GS3DStuff6updateEP12StateMachine+0xf94>
  3ac428:	ebffe8f1 	bl	3a67f4 <_ZN22RandomEncounterManager11getInstanceEv>
  3ac42c:	e59da024 	ldr	sl, [sp, #36]
  3ac430:	e794300a 	ldr	r3, [r4, sl]
  3ac434:	edd37a00 	flds	s15, [r3]
  3ac438:	eefd7ae7 	ftosizs	s15, s15
  3ac43c:	ee171a90 	fmrs	r1, s15
  3ac440:	eb03566d 	bl	481dfc <_ZN22RandomEncounterManager6updateEi>
  3ac444:	eafffe25 	b	3abce0 <_ZN9GS3DStuff6updateEP12StateMachine+0xc70>
  3ac448:	ebff91f4 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3ac44c:	eb069d19 	bl	5538b8 <_ZN13ScriptManager13reinitScriptsEv>
  3ac450:	eafffee6 	b	3abff0 <_ZN9GS3DStuff6updateEP12StateMachine+0xf80>
  3ac454:	e28d50f8 	add	r5, sp, #248	; 0xf8
  3ac458:	e1a01009 	mov	r1, r9
  3ac45c:	e1a00005 	mov	r0, r5
  3ac460:	eb0bb11e 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  3ac464:	e59f304c 	ldr	r3, [pc, #76]	; 3ac4b8 <_ZN9GS3DStuff6updateEP12StateMachine+0x1448>
  3ac468:	e59d1054 	ldr	r1, [sp, #84]
  3ac46c:	e7943003 	ldr	r3, [r4, r3]
  3ac470:	e7940001 	ldr	r0, [r4, r1]
  3ac474:	e1a01005 	mov	r1, r5
  3ac478:	e5933000 	ldr	r3, [r3]
  3ac47c:	ed937a39 	flds	s14, [r3, #228]
  3ac480:	edd37a35 	flds	s15, [r3, #212]
  3ac484:	eeb87ac7 	fsitos	s14, s14
  3ac488:	eef87ae7 	fsitos	s15, s15
  3ac48c:	ee173a10 	fmrs	r3, s14
  3ac490:	ee172a90 	fmrs	r2, s15
  3ac494:	eb010aa3 	bl	3eef28 <_ZN5World15UpdateStreamingERN6glitch4core8vector3dIfEEff>
  3ac498:	eafffed0 	b	3abfe0 <_ZN9GS3DStuff6updateEP12StateMachine+0xf70>
  3ac49c:	eb054b1a 	bl	4ff10c <_ZN12TrainManager11getInstanceEv>
  3ac4a0:	ee181a10 	fmrs	r1, s16
  3ac4a4:	eb054dbb 	bl	4ffb98 <_ZN12TrainManager16updatePrePhysicsEf>
  3ac4a8:	eafffc4f 	b	3ab5ec <_ZN9GS3DStuff6updateEP12StateMachine+0x57c>
  3ac4ac:	43fa0000 	.word	0x43fa0000
  3ac4b0:	42340000 	.word	0x42340000
  3ac4b4:	00004128 	.word	0x00004128
  3ac4b8:	000019f8 	.word	0x000019f8
  3ac4bc:	009806c0 	.word	0x009806c0
  3ac4c0:	00980680 	.word	0x00980680
  3ac4c4:	00002834 	.word	0x00002834
  3ac4c8:	00002c54 	.word	0x00002c54
  3ac4cc:	0097d790 	.word	0x0097d790
  3ac4d0:	00000b0c 	.word	0x00000b0c
  3ac4d4:	00002574 	.word	0x00002574
  3ac4d8:	0097d2ac 	.word	0x0097d2ac
  3ac4dc:	009861b8 	.word	0x009861b8
  3ac4e0:	0097d2e0 	.word	0x0097d2e0
  3ac4e4:	0097d458 	.word	0x0097d458
  3ac4e8:	0097d42c 	.word	0x0097d42c
  3ac4ec:	0097d234 	.word	0x0097d234
  3ac4f0:	00989664 	.word	0x00989664
  3ac4f4:	0097d268 	.word	0x0097d268
  3ac4f8:	00003fd8 	.word	0x00003fd8
  3ac4fc:	00002b28 	.word	0x00002b28
  3ac500:	0000469c 	.word	0x0000469c
  3ac504:	00001d78 	.word	0x00001d78
  3ac508:	0000315c 	.word	0x0000315c
  3ac50c:	0097d720 	.word	0x0097d720
  3ac510:	000025b4 	.word	0x000025b4
  3ac514:	00003748 	.word	0x00003748
  3ac518:	00004760 	.word	0x00004760
  3ac51c:	0097cc88 	.word	0x0097cc88
  3ac520:	0097cc6c 	.word	0x0097cc6c
  3ac524:	0097cc3c 	.word	0x0097cc3c
  3ac528:	e3570000 	cmp	r7, #0	; 0x0
  3ac52c:	1afffbfb 	bne	3ab520 <_ZN9GS3DStuff6updateEP12StateMachine+0x4b0>
  3ac530:	e3a08502 	mov	r8, #8388608	; 0x800000
  3ac534:	e3a09000 	mov	r9, #0	; 0x0
  3ac538:	e0006008 	and	r6, r0, r8
  3ac53c:	e0017009 	and	r7, r1, r9
  3ac540:	e3560502 	cmp	r6, #8388608	; 0x800000
  3ac544:	1afffbf5 	bne	3ab520 <_ZN9GS3DStuff6updateEP12StateMachine+0x4b0>
  3ac548:	e3570000 	cmp	r7, #0	; 0x0
  3ac54c:	1afffbf3 	bne	3ab520 <_ZN9GS3DStuff6updateEP12StateMachine+0x4b0>
  3ac550:	e1a00003 	mov	r0, r3
  3ac554:	e5933000 	ldr	r3, [r3]
  3ac558:	e1a0e00f 	mov	lr, pc
  3ac55c:	e593f140 	ldr	pc, [r3, #320]
  3ac560:	e5903050 	ldr	r3, [r0, #80]
  3ac564:	e353000b 	cmp	r3, #11	; 0xb
  3ac568:	13530f65 	cmpne	r3, #404	; 0x194
  3ac56c:	0a000001 	beq	3ac578 <_ZN9GS3DStuff6updateEP12StateMachine+0x1508>
  3ac570:	e3530e1f 	cmp	r3, #496	; 0x1f0
  3ac574:	1afffbe9 	bne	3ab520 <_ZN9GS3DStuff6updateEP12StateMachine+0x4b0>
  3ac578:	ebff91a8 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3ac57c:	e5d0353c 	ldrb	r3, [r0, #1340]
  3ac580:	e3530000 	cmp	r3, #0	; 0x0
  3ac584:	1afffbe5 	bne	3ab520 <_ZN9GS3DStuff6updateEP12StateMachine+0x4b0>
  3ac588:	e51f3098 	ldr	r3, [pc, #-152]	; 3ac4f8 <_ZN9GS3DStuff6updateEP12StateMachine+0x1488>
  3ac58c:	e7943003 	ldr	r3, [r4, r3]
  3ac590:	e5d33000 	ldrb	r3, [r3]
  3ac594:	e3530000 	cmp	r3, #0	; 0x0
  3ac598:	1afffbe0 	bne	3ab520 <_ZN9GS3DStuff6updateEP12StateMachine+0x4b0>
  3ac59c:	e59d0024 	ldr	r0, [sp, #36]
  3ac5a0:	e7943000 	ldr	r3, [r4, r0]
  3ac5a4:	edd37a00 	flds	s15, [r3]
  3ac5a8:	eefc7ae7 	ftouizs	s15, s15
  3ac5ac:	ee170a90 	fmrs	r0, s15
  3ac5b0:	eb0341ea 	bl	47cd60 <_ZN18SideMissionManager6updateEj>
  3ac5b4:	eafffbd9 	b	3ab520 <_ZN9GS3DStuff6updateEP12StateMachine+0x4b0>
  3ac5b8:	e3e01000 	mvn	r1, #0	; 0x0
  3ac5bc:	e5950000 	ldr	r0, [r5]
  3ac5c0:	eb001460 	bl	3b1748 <_ZN9GS3DStuff21checkVehicleProximityEP9Characteri>
  3ac5c4:	e59d0028 	ldr	r0, [sp, #40]
  3ac5c8:	eb0014d1 	bl	3b1914 <_ZN9GS3DStuff22checkPickableProximityEv>
  3ac5cc:	e59d0028 	ldr	r0, [sp, #40]
  3ac5d0:	eb001576 	bl	3b1bb0 <_ZN9GS3DStuff25checkInteractionProximityEv>
  3ac5d4:	eafffdbc 	b	3abccc <_ZN9GS3DStuff6updateEP12StateMachine+0xc5c>
  3ac5d8:	eb054acb 	bl	4ff10c <_ZN12TrainManager11getInstanceEv>
  3ac5dc:	eb054ddb 	bl	4ffd50 <_ZN12TrainManager17updatePostPhysicsEv>
  3ac5e0:	eafffdb0 	b	3abca8 <_ZN9GS3DStuff6updateEP12StateMachine+0xc38>
  3ac5e4:	e59d2030 	ldr	r2, [sp, #48]
  3ac5e8:	e3093230 	movw	r3, #37424	; 0x9230
  3ac5ec:	e3403001 	movt	r3, #1	; 0x1
  3ac5f0:	e51f013c 	ldr	r0, [pc, #-316]	; 3ac4bc <_ZN9GS3DStuff6updateEP12StateMachine+0x144c>
  3ac5f4:	e7921003 	ldr	r1, [r2, r3]
  3ac5f8:	e08f0000 	add	r0, pc, r0
  3ac5fc:	eb156241 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3ac600:	e3093228 	movw	r3, #37416	; 0x9228
  3ac604:	e59d8030 	ldr	r8, [sp, #48]
  3ac608:	e3403001 	movt	r3, #1	; 0x1
  3ac60c:	e7982003 	ldr	r2, [r8, r3]
  3ac610:	e3520000 	cmp	r2, #0	; 0x0
  3ac614:	01a01002 	moveq	r1, r2
  3ac618:	0a00000a 	beq	3ac648 <_ZN9GS3DStuff6updateEP12StateMachine+0x15d8>
  3ac61c:	e3a01000 	mov	r1, #0	; 0x0
  3ac620:	e5923078 	ldr	r3, [r2, #120]
  3ac624:	e3530000 	cmp	r3, #0	; 0x0
  3ac628:	0a000003 	beq	3ac63c <_ZN9GS3DStuff6updateEP12StateMachine+0x15cc>
  3ac62c:	e593301c 	ldr	r3, [r3, #28]
  3ac630:	e2811001 	add	r1, r1, #1	; 0x1
  3ac634:	e3530000 	cmp	r3, #0	; 0x0
  3ac638:	1afffffb 	bne	3ac62c <_ZN9GS3DStuff6updateEP12StateMachine+0x15bc>
  3ac63c:	e5922074 	ldr	r2, [r2, #116]
  3ac640:	e3520000 	cmp	r2, #0	; 0x0
  3ac644:	1afffff5 	bne	3ac620 <_ZN9GS3DStuff6updateEP12StateMachine+0x15b0>
  3ac648:	e51f0190 	ldr	r0, [pc, #-400]	; 3ac4c0 <_ZN9GS3DStuff6updateEP12StateMachine+0x1450>
  3ac64c:	e08f0000 	add	r0, pc, r0
  3ac650:	eb15622c 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3ac654:	eafffb13 	b	3ab2a8 <_ZN9GS3DStuff6updateEP12StateMachine+0x238>
  3ac658:	eb02d20f 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3ac65c:	e5903004 	ldr	r3, [r0, #4]
  3ac660:	e5d33040 	ldrb	r3, [r3, #64]
  3ac664:	e3530000 	cmp	r3, #0	; 0x0
  3ac668:	1afffafa 	bne	3ab258 <_ZN9GS3DStuff6updateEP12StateMachine+0x1e8>
  3ac66c:	ebffee08 	bl	3a7e94 <_ZN9GS3DStuff18IsAllStreamingDoneEv>
  3ac670:	e3500000 	cmp	r0, #0	; 0x0
  3ac674:	0afffaf7 	beq	3ab258 <_ZN9GS3DStuff6updateEP12StateMachine+0x1e8>
  3ac678:	e51f016c 	ldr	r0, [pc, #-364]	; 3ac514 <_ZN9GS3DStuff6updateEP12StateMachine+0x14a4>
  3ac67c:	e794a000 	ldr	sl, [r4, r0]
  3ac680:	e59a7000 	ldr	r7, [sl]
  3ac684:	e3570000 	cmp	r7, #0	; 0x0
  3ac688:	0a0000c0 	beq	3ac990 <_ZN9GS3DStuff6updateEP12StateMachine+0x1920>
  3ac68c:	e5d73c0c 	ldrb	r3, [r7, #3084]
  3ac690:	e3530000 	cmp	r3, #0	; 0x0
  3ac694:	1a0000bd 	bne	3ac990 <_ZN9GS3DStuff6updateEP12StateMachine+0x1920>
  3ac698:	e51f91d0 	ldr	r9, [pc, #-464]	; 3ac4d0 <_ZN9GS3DStuff6updateEP12StateMachine+0x1460>
  3ac69c:	e30d28f1 	movw	r2, #55537	; 0xd8f1
  3ac6a0:	e34f2fff 	movt	r2, #65535	; 0xffff
  3ac6a4:	e7943009 	ldr	r3, [r4, r9]
  3ac6a8:	e5933000 	ldr	r3, [r3]
  3ac6ac:	e1530002 	cmp	r3, r2
  3ac6b0:	0a00017a 	beq	3acca0 <_ZN9GS3DStuff6updateEP12StateMachine+0x1c30>
  3ac6b4:	e30026a3 	movw	r2, #1699	; 0x6a3
  3ac6b8:	e1530002 	cmp	r3, r2
  3ac6bc:	ca000008 	bgt	3ac6e4 <_ZN9GS3DStuff6updateEP12StateMachine+0x1674>
  3ac6c0:	e51f31c0 	ldr	r3, [pc, #-448]	; 3ac508 <_ZN9GS3DStuff6updateEP12StateMachine+0x1498>
  3ac6c4:	e7948003 	ldr	r8, [r4, r3]
  3ac6c8:	e5d83000 	ldrb	r3, [r8]
  3ac6cc:	e3530000 	cmp	r3, #0	; 0x0
  3ac6d0:	0a00022a 	beq	3acf80 <_ZN9GS3DStuff6updateEP12StateMachine+0x1f10>
  3ac6d4:	ebff7907 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3ac6d8:	e30310ef 	movw	r1, #12527	; 0x30ef
  3ac6dc:	e3a02efa 	mov	r2, #4000	; 0xfa0
  3ac6e0:	eb01e18b 	bl	424d14 <_ZN11CHudManager10setMessageEii>
  3ac6e4:	e59d1024 	ldr	r1, [sp, #36]
  3ac6e8:	e7943009 	ldr	r3, [r4, r9]
  3ac6ec:	e7942001 	ldr	r2, [r4, r1]
  3ac6f0:	ed937a00 	flds	s14, [r3]
  3ac6f4:	eeb87ac7 	fsitos	s14, s14
  3ac6f8:	edd27a00 	flds	s15, [r2]
  3ac6fc:	ee777a67 	fsubs	s15, s14, s15
  3ac700:	eefd7ae7 	ftosizs	s15, s15
  3ac704:	ee172a90 	fmrs	r2, s15
  3ac708:	e3520000 	cmp	r2, #0	; 0x0
  3ac70c:	edc37a00 	fsts	s15, [r3]
  3ac710:	aafffad0 	bge	3ab258 <_ZN9GS3DStuff6updateEP12StateMachine+0x1e8>
  3ac714:	e30d28f1 	movw	r2, #55537	; 0xd8f1
  3ac718:	e34f2fff 	movt	r2, #65535	; 0xffff
  3ac71c:	e5832000 	str	r2, [r3]
  3ac720:	e51f3220 	ldr	r3, [pc, #-544]	; 3ac508 <_ZN9GS3DStuff6updateEP12StateMachine+0x1498>
  3ac724:	e3a02000 	mov	r2, #0	; 0x0
  3ac728:	e7943003 	ldr	r3, [r4, r3]
  3ac72c:	e5c32000 	strb	r2, [r3]
  3ac730:	eafffac8 	b	3ab258 <_ZN9GS3DStuff6updateEP12StateMachine+0x1e8>
  3ac734:	eb02d1d8 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3ac738:	e51f327c 	ldr	r3, [pc, #-636]	; 3ac4c4 <_ZN9GS3DStuff6updateEP12StateMachine+0x1454>
  3ac73c:	e30da8f1 	movw	sl, #55537	; 0xd8f1
  3ac740:	e34fafff 	movt	sl, #65535	; 0xffff
  3ac744:	e7948003 	ldr	r8, [r4, r3]
  3ac748:	e5983000 	ldr	r3, [r8]
  3ac74c:	e153000a 	cmp	r3, sl
  3ac750:	0afffabc 	beq	3ab248 <_ZN9GS3DStuff6updateEP12StateMachine+0x1d8>
  3ac754:	eb02d1d0 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3ac758:	e5983000 	ldr	r3, [r8]
  3ac75c:	e3530000 	cmp	r3, #0	; 0x0
  3ac760:	da00016e 	ble	3acd20 <_ZN9GS3DStuff6updateEP12StateMachine+0x1cb0>
  3ac764:	eb02d1cc 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3ac768:	ed987a00 	flds	s14, [r8]
  3ac76c:	eeb87ac7 	fsitos	s14, s14
  3ac770:	edd77a00 	flds	s15, [r7]
  3ac774:	ee777a67 	fsubs	s15, s14, s15
  3ac778:	eefd7ae7 	ftosizs	s15, s15
  3ac77c:	edc87a00 	fsts	s15, [r8]
  3ac780:	eafffab0 	b	3ab248 <_ZN9GS3DStuff6updateEP12StateMachine+0x1d8>
  3ac784:	e59d0024 	ldr	r0, [sp, #36]
  3ac788:	e7943000 	ldr	r3, [r4, r0]
  3ac78c:	edd37a00 	flds	s15, [r3]
  3ac790:	eefd7ae7 	ftosizs	s15, s15
  3ac794:	ee170a90 	fmrs	r0, s15
  3ac798:	eb002cd4 	bl	3b7af0 <_ZN9GS3DStuff15streamingUpdateEi>
  3ac79c:	eafffa92 	b	3ab1ec <_ZN9GS3DStuff6updateEP12StateMachine+0x17c>
  3ac7a0:	e3a01000 	mov	r1, #0	; 0x0
  3ac7a4:	eafffdf3 	b	3abf78 <_ZN9GS3DStuff6updateEP12StateMachine+0xf08>
  3ac7a8:	e3530000 	cmp	r3, #0	; 0x0
  3ac7ac:	1afffd60 	bne	3abd34 <_ZN9GS3DStuff6updateEP12StateMachine+0xcc4>
  3ac7b0:	e51f52f0 	ldr	r5, [pc, #-752]	; 3ac4c8 <_ZN9GS3DStuff6updateEP12StateMachine+0x1458>
  3ac7b4:	e7946005 	ldr	r6, [r4, r5]
  3ac7b8:	e5967000 	ldr	r7, [r6]
  3ac7bc:	e3570000 	cmp	r7, #0	; 0x0
  3ac7c0:	1afffd68 	bne	3abd68 <_ZN9GS3DStuff6updateEP12StateMachine+0xcf8>
  3ac7c4:	e51f1300 	ldr	r1, [pc, #-768]	; 3ac4cc <_ZN9GS3DStuff6updateEP12StateMachine+0x145c>
  3ac7c8:	e3a02085 	mov	r2, #133	; 0x85
  3ac7cc:	e3a03001 	mov	r3, #1	; 0x1
  3ac7d0:	e3a00080 	mov	r0, #128	; 0x80
  3ac7d4:	e08f1001 	add	r1, pc, r1
  3ac7d8:	ebff7eb3 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3ac7dc:	e1a07000 	mov	r7, r0
  3ac7e0:	eb0291aa 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  3ac7e4:	e5867000 	str	r7, [r6]
  3ac7e8:	eafffd5e 	b	3abd68 <_ZN9GS3DStuff6updateEP12StateMachine+0xcf8>
  3ac7ec:	e3570000 	cmp	r7, #0	; 0x0
  3ac7f0:	0afffd10 	beq	3abc38 <_ZN9GS3DStuff6updateEP12StateMachine+0xbc8>
  3ac7f4:	e3a08102 	mov	r8, #-2147483648	; 0x80000000
  3ac7f8:	e3a09000 	mov	r9, #0	; 0x0
  3ac7fc:	e0026008 	and	r6, r2, r8
  3ac800:	e0037009 	and	r7, r3, r9
  3ac804:	e3560102 	cmp	r6, #-2147483648	; 0x80000000
  3ac808:	1afffcfe 	bne	3abc08 <_ZN9GS3DStuff6updateEP12StateMachine+0xb98>
  3ac80c:	e3570000 	cmp	r7, #0	; 0x0
  3ac810:	0afffd08 	beq	3abc38 <_ZN9GS3DStuff6updateEP12StateMachine+0xbc8>
  3ac814:	e3a08000 	mov	r8, #0	; 0x0
  3ac818:	e3a09001 	mov	r9, #1	; 0x1
  3ac81c:	e0026008 	and	r6, r2, r8
  3ac820:	e0037009 	and	r7, r3, r9
  3ac824:	e3560000 	cmp	r6, #0	; 0x0
  3ac828:	1afffcfc 	bne	3abc20 <_ZN9GS3DStuff6updateEP12StateMachine+0xbb0>
  3ac82c:	e3570001 	cmp	r7, #1	; 0x1
  3ac830:	1afffcfa 	bne	3abc20 <_ZN9GS3DStuff6updateEP12StateMachine+0xbb0>
  3ac834:	eafffcff 	b	3abc38 <_ZN9GS3DStuff6updateEP12StateMachine+0xbc8>
  3ac838:	ebff90f8 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3ac83c:	e5d0353c 	ldrb	r3, [r0, #1340]
  3ac840:	e3530000 	cmp	r3, #0	; 0x0
  3ac844:	1afffc28 	bne	3ab8ec <_ZN9GS3DStuff6updateEP12StateMachine+0x87c>
  3ac848:	e51f3358 	ldr	r3, [pc, #-856]	; 3ac4f8 <_ZN9GS3DStuff6updateEP12StateMachine+0x1488>
  3ac84c:	e7943003 	ldr	r3, [r4, r3]
  3ac850:	e5d36000 	ldrb	r6, [r3]
  3ac854:	e3560000 	cmp	r6, #0	; 0x0
  3ac858:	1afffc23 	bne	3ab8ec <_ZN9GS3DStuff6updateEP12StateMachine+0x87c>
  3ac85c:	e59db02c 	ldr	fp, [sp, #44]
  3ac860:	e35b0000 	cmp	fp, #0	; 0x0
  3ac864:	dafffc28 	ble	3ab90c <_ZN9GS3DStuff6updateEP12StateMachine+0x89c>
  3ac868:	e7947005 	ldr	r7, [r4, r5]
  3ac86c:	e300a8b8 	movw	sl, #2232	; 0x8b8
  3ac870:	e59db064 	ldr	fp, [sp, #100]
  3ac874:	e5973000 	ldr	r3, [r7]
  3ac878:	e5972004 	ldr	r2, [r7, #4]
  3ac87c:	e0632002 	rsb	r2, r3, r2
  3ac880:	e1b02122 	lsrs	r2, r2, #2
  3ac884:	13a02000 	movne	r2, #0	; 0x0
  3ac888:	11a08002 	movne	r8, r2
  3ac88c:	0a00000d 	beq	3ac8c8 <_ZN9GS3DStuff6updateEP12StateMachine+0x1858>
  3ac890:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  3ac894:	e1a01009 	mov	r1, r9
  3ac898:	e2888001 	add	r8, r8, #1	; 0x1
  3ac89c:	e1a00003 	mov	r0, r3
  3ac8a0:	e5933000 	ldr	r3, [r3]
  3ac8a4:	e1a0e00f 	mov	lr, pc
  3ac8a8:	e593f198 	ldr	pc, [r3, #408]
  3ac8ac:	e7943005 	ldr	r3, [r4, r5]
  3ac8b0:	e1a02008 	mov	r2, r8
  3ac8b4:	e5931004 	ldr	r1, [r3, #4]
  3ac8b8:	e5933000 	ldr	r3, [r3]
  3ac8bc:	e0631001 	rsb	r1, r3, r1
  3ac8c0:	e1580141 	cmp	r8, r1, asr #2
  3ac8c4:	3afffff1 	bcc	3ac890 <_ZN9GS3DStuff6updateEP12StateMachine+0x1820>
  3ac8c8:	e3a0200a 	mov	r2, #10	; 0xa
  3ac8cc:	e59d0030 	ldr	r0, [sp, #48]
  3ac8d0:	e1a03002 	mov	r3, r2
  3ac8d4:	e1a01009 	mov	r1, r9
  3ac8d8:	eb1700fc 	bl	96ccd0 <_ZN7b2World4StepEfii>
  3ac8dc:	e7943005 	ldr	r3, [r4, r5]
  3ac8e0:	e5932004 	ldr	r2, [r3, #4]
  3ac8e4:	e5933000 	ldr	r3, [r3]
  3ac8e8:	e0632002 	rsb	r2, r3, r2
  3ac8ec:	e1b02122 	lsrs	r2, r2, #2
  3ac8f0:	0a00000e 	beq	3ac930 <_ZN9GS3DStuff6updateEP12StateMachine+0x18c0>
  3ac8f4:	e3a02000 	mov	r2, #0	; 0x0
  3ac8f8:	e1a08002 	mov	r8, r2
  3ac8fc:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  3ac900:	e2888001 	add	r8, r8, #1	; 0x1
  3ac904:	e1a00003 	mov	r0, r3
  3ac908:	e5933000 	ldr	r3, [r3]
  3ac90c:	e1a0e00f 	mov	lr, pc
  3ac910:	e593f134 	ldr	pc, [r3, #308]
  3ac914:	e7943005 	ldr	r3, [r4, r5]
  3ac918:	e1a02008 	mov	r2, r8
  3ac91c:	e5931004 	ldr	r1, [r3, #4]
  3ac920:	e5933000 	ldr	r3, [r3]
  3ac924:	e0631001 	rsb	r1, r3, r1
  3ac928:	e1580141 	cmp	r8, r1, asr #2
  3ac92c:	3afffff2 	bcc	3ac8fc <_ZN9GS3DStuff6updateEP12StateMachine+0x188c>
  3ac930:	e59d0020 	ldr	r0, [sp, #32]
  3ac934:	e7943000 	ldr	r3, [r4, r0]
  3ac938:	e5933000 	ldr	r3, [r3]
  3ac93c:	e5932884 	ldr	r2, [r3, #2180]
  3ac940:	e3520000 	cmp	r2, #0	; 0x0
  3ac944:	0a000008 	beq	3ac96c <_ZN9GS3DStuff6updateEP12StateMachine+0x18fc>
  3ac948:	e18300da 	ldrd	r0, [r3, sl]
  3ac94c:	e1a02000 	mov	r2, r0
  3ac950:	e3a00c01 	mov	r0, #256	; 0x100
  3ac954:	e0022000 	and	r2, r2, r0
  3ac958:	e1a03001 	mov	r3, r1
  3ac95c:	e3520c01 	cmp	r2, #256	; 0x100
  3ac960:	e3a01000 	mov	r1, #0	; 0x0
  3ac964:	e0033001 	and	r3, r3, r1
  3ac968:	0a000102 	beq	3acd78 <_ZN9GS3DStuff6updateEP12StateMachine+0x1d08>
  3ac96c:	e794300b 	ldr	r3, [r4, fp]
  3ac970:	e2866001 	add	r6, r6, #1	; 0x1
  3ac974:	e59d102c 	ldr	r1, [sp, #44]
  3ac978:	e5932000 	ldr	r2, [r3]
  3ac97c:	e1560001 	cmp	r6, r1
  3ac980:	e2822001 	add	r2, r2, #1	; 0x1
  3ac984:	e5832000 	str	r2, [r3]
  3ac988:	1affffb9 	bne	3ac874 <_ZN9GS3DStuff6updateEP12StateMachine+0x1804>
  3ac98c:	eafffbde 	b	3ab90c <_ZN9GS3DStuff6updateEP12StateMachine+0x89c>
  3ac990:	e51f24c8 	ldr	r2, [pc, #-1224]	; 3ac4d0 <_ZN9GS3DStuff6updateEP12StateMachine+0x1460>
  3ac994:	e30d38f1 	movw	r3, #55537	; 0xd8f1
  3ac998:	e34f3fff 	movt	r3, #65535	; 0xffff
  3ac99c:	e7941002 	ldr	r1, [r4, r2]
  3ac9a0:	e51f24a4 	ldr	r2, [pc, #-1188]	; 3ac504 <_ZN9GS3DStuff6updateEP12StateMachine+0x1494>
  3ac9a4:	e5813000 	str	r3, [r1]
  3ac9a8:	e7942002 	ldr	r2, [r4, r2]
  3ac9ac:	e5823000 	str	r3, [r2]
  3ac9b0:	eafffa28 	b	3ab258 <_ZN9GS3DStuff6updateEP12StateMachine+0x1e8>
  3ac9b4:	e30038b8 	movw	r3, #2232	; 0x8b8
  3ac9b8:	e18320d0 	ldrd	r2, [r3, r0]
  3ac9bc:	eafffc8b 	b	3abbf0 <_ZN9GS3DStuff6updateEP12StateMachine+0xb80>
  3ac9c0:	e59da038 	ldr	sl, [sp, #56]
  3ac9c4:	e794200a 	ldr	r2, [r4, sl]
  3ac9c8:	e5922004 	ldr	r2, [r2, #4]
  3ac9cc:	eafffc38 	b	3abab4 <_ZN9GS3DStuff6updateEP12StateMachine+0xa44>
  3ac9d0:	e51f3504 	ldr	r3, [pc, #-1284]	; 3ac4d4 <_ZN9GS3DStuff6updateEP12StateMachine+0x1464>
  3ac9d4:	e3a01001 	mov	r1, #1	; 0x1
  3ac9d8:	e7943003 	ldr	r3, [r4, r3]
  3ac9dc:	e5930000 	ldr	r0, [r3]
  3ac9e0:	eb08c4be 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  3ac9e4:	e2506000 	subs	r6, r0, #0	; 0x0
  3ac9e8:	0afffa46 	beq	3ab308 <_ZN9GS3DStuff6updateEP12StateMachine+0x298>
  3ac9ec:	edd57a00 	flds	s15, [r5]
  3ac9f0:	eefd7ae7 	ftosizs	s15, s15
  3ac9f4:	e5963000 	ldr	r3, [r6]
  3ac9f8:	e1a00006 	mov	r0, r6
  3ac9fc:	ee171a90 	fmrs	r1, s15
  3aca00:	e1a0e00f 	mov	lr, pc
  3aca04:	e593f0c0 	ldr	pc, [r3, #192]
  3aca08:	e5966014 	ldr	r6, [r6, #20]
  3aca0c:	e3560000 	cmp	r6, #0	; 0x0
  3aca10:	1afffff5 	bne	3ac9ec <_ZN9GS3DStuff6updateEP12StateMachine+0x197c>
  3aca14:	eafffa3b 	b	3ab308 <_ZN9GS3DStuff6updateEP12StateMachine+0x298>
  3aca18:	ebff9080 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3aca1c:	e5d0353c 	ldrb	r3, [r0, #1340]
  3aca20:	e3530000 	cmp	r3, #0	; 0x0
  3aca24:	0a000052 	beq	3acb74 <_ZN9GS3DStuff6updateEP12StateMachine+0x1b04>
  3aca28:	e51fb51c 	ldr	fp, [pc, #-1308]	; 3ac514 <_ZN9GS3DStuff6updateEP12StateMachine+0x14a4>
  3aca2c:	e51f0524 	ldr	r0, [pc, #-1316]	; 3ac510 <_ZN9GS3DStuff6updateEP12StateMachine+0x14a0>
  3aca30:	e58db020 	str	fp, [sp, #32]
  3aca34:	e58d0054 	str	r0, [sp, #84]
  3aca38:	eafffaae 	b	3ab4f8 <_ZN9GS3DStuff6updateEP12StateMachine+0x488>
  3aca3c:	e59da03c 	ldr	sl, [sp, #60]
  3aca40:	e794200a 	ldr	r2, [r4, sl]
  3aca44:	e5922004 	ldr	r2, [r2, #4]
  3aca48:	eafffbbd 	b	3ab944 <_ZN9GS3DStuff6updateEP12StateMachine+0x8d4>
  3aca4c:	ebff9073 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3aca50:	e5d0353c 	ldrb	r3, [r0, #1340]
  3aca54:	e3530000 	cmp	r3, #0	; 0x0
  3aca58:	1afffab5 	bne	3ab534 <_ZN9GS3DStuff6updateEP12StateMachine+0x4c4>
  3aca5c:	e51f356c 	ldr	r3, [pc, #-1388]	; 3ac4f8 <_ZN9GS3DStuff6updateEP12StateMachine+0x1488>
  3aca60:	e7943003 	ldr	r3, [r4, r3]
  3aca64:	e5d32000 	ldrb	r2, [r3]
  3aca68:	e3520000 	cmp	r2, #0	; 0x0
  3aca6c:	1afffab0 	bne	3ab534 <_ZN9GS3DStuff6updateEP12StateMachine+0x4c4>
  3aca70:	e7943005 	ldr	r3, [r4, r5]
  3aca74:	e5931004 	ldr	r1, [r3, #4]
  3aca78:	e5933000 	ldr	r3, [r3]
  3aca7c:	e0631001 	rsb	r1, r3, r1
  3aca80:	e1b01121 	lsrs	r1, r1, #2
  3aca84:	0afffaaa 	beq	3ab534 <_ZN9GS3DStuff6updateEP12StateMachine+0x4c4>
  3aca88:	e59d8024 	ldr	r8, [sp, #36]
  3aca8c:	e1a06002 	mov	r6, r2
  3aca90:	e7947008 	ldr	r7, [r4, r8]
  3aca94:	edd77a00 	flds	s15, [r7]
  3aca98:	eefd7ae7 	ftosizs	s15, s15
  3aca9c:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  3acaa0:	e2866001 	add	r6, r6, #1	; 0x1
  3acaa4:	e1a00003 	mov	r0, r3
  3acaa8:	e5933000 	ldr	r3, [r3]
  3acaac:	ee171a90 	fmrs	r1, s15
  3acab0:	e1a0e00f 	mov	lr, pc
  3acab4:	e593f0c0 	ldr	pc, [r3, #192]
  3acab8:	e7943005 	ldr	r3, [r4, r5]
  3acabc:	e1a02006 	mov	r2, r6
  3acac0:	e5931004 	ldr	r1, [r3, #4]
  3acac4:	e5933000 	ldr	r3, [r3]
  3acac8:	e0631001 	rsb	r1, r3, r1
  3acacc:	e1560141 	cmp	r6, r1, asr #2
  3acad0:	3affffef 	bcc	3aca94 <_ZN9GS3DStuff6updateEP12StateMachine+0x1a24>
  3acad4:	eafffa96 	b	3ab534 <_ZN9GS3DStuff6updateEP12StateMachine+0x4c4>
  3acad8:	e51f0608 	ldr	r0, [pc, #-1544]	; 3ac4d8 <_ZN9GS3DStuff6updateEP12StateMachine+0x1468>
  3acadc:	e3a010a6 	mov	r1, #166	; 0xa6
  3acae0:	e51f260c 	ldr	r2, [pc, #-1548]	; 3ac4dc <_ZN9GS3DStuff6updateEP12StateMachine+0x146c>
  3acae4:	e51f360c 	ldr	r3, [pc, #-1548]	; 3ac4e0 <_ZN9GS3DStuff6updateEP12StateMachine+0x1470>
  3acae8:	e08f0000 	add	r0, pc, r0
  3acaec:	e08f2002 	add	r2, pc, r2
  3acaf0:	e08f3003 	add	r3, pc, r3
  3acaf4:	ebff1221 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3acaf8:	eafffd2f 	b	3abfbc <_ZN9GS3DStuff6updateEP12StateMachine+0xf4c>
  3acafc:	e51f1620 	ldr	r1, [pc, #-1568]	; 3ac4e4 <_ZN9GS3DStuff6updateEP12StateMachine+0x1474>
  3acb00:	e3a03001 	mov	r3, #1	; 0x1
  3acb04:	e3a02085 	mov	r2, #133	; 0x85
  3acb08:	e3a00080 	mov	r0, #128	; 0x80
  3acb0c:	e08f1001 	add	r1, pc, r1
  3acb10:	ebff7de5 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3acb14:	e1a07000 	mov	r7, r0
  3acb18:	eb0290dc 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  3acb1c:	e7943005 	ldr	r3, [r4, r5]
  3acb20:	e5837000 	str	r7, [r3]
  3acb24:	eafffcd4 	b	3abe7c <_ZN9GS3DStuff6updateEP12StateMachine+0xe0c>
  3acb28:	e51f1648 	ldr	r1, [pc, #-1608]	; 3ac4e8 <_ZN9GS3DStuff6updateEP12StateMachine+0x1478>
  3acb2c:	e3a02085 	mov	r2, #133	; 0x85
  3acb30:	e3a03001 	mov	r3, #1	; 0x1
  3acb34:	e3a00080 	mov	r0, #128	; 0x80
  3acb38:	e08f1001 	add	r1, pc, r1
  3acb3c:	ebff7dda 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3acb40:	e1a07000 	mov	r7, r0
  3acb44:	eb0290d1 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  3acb48:	e5867000 	str	r7, [r6]
  3acb4c:	eafffc92 	b	3abd9c <_ZN9GS3DStuff6updateEP12StateMachine+0xd2c>
  3acb50:	e51f066c 	ldr	r0, [pc, #-1644]	; 3ac4ec <_ZN9GS3DStuff6updateEP12StateMachine+0x147c>
  3acb54:	e3a010a6 	mov	r1, #166	; 0xa6
  3acb58:	e51f2670 	ldr	r2, [pc, #-1648]	; 3ac4f0 <_ZN9GS3DStuff6updateEP12StateMachine+0x1480>
  3acb5c:	e51f3670 	ldr	r3, [pc, #-1648]	; 3ac4f4 <_ZN9GS3DStuff6updateEP12StateMachine+0x1484>
  3acb60:	e08f0000 	add	r0, pc, r0
  3acb64:	e08f2002 	add	r2, pc, r2
  3acb68:	e08f3003 	add	r3, pc, r3
  3acb6c:	ebff1203 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3acb70:	eafff94f 	b	3ab0b4 <_ZN9GS3DStuff6updateEP12StateMachine+0x44>
  3acb74:	e51f3684 	ldr	r3, [pc, #-1668]	; 3ac4f8 <_ZN9GS3DStuff6updateEP12StateMachine+0x1488>
  3acb78:	e7943003 	ldr	r3, [r4, r3]
  3acb7c:	e5d32000 	ldrb	r2, [r3]
  3acb80:	e3520000 	cmp	r2, #0	; 0x0
  3acb84:	1a000075 	bne	3acd60 <_ZN9GS3DStuff6updateEP12StateMachine+0x1cf0>
  3acb88:	e59d803c 	ldr	r8, [sp, #60]
  3acb8c:	e7943008 	ldr	r3, [r4, r8]
  3acb90:	e5931004 	ldr	r1, [r3, #4]
  3acb94:	e5933000 	ldr	r3, [r3]
  3acb98:	e0631001 	rsb	r1, r3, r1
  3acb9c:	e1b01121 	lsrs	r1, r1, #2
  3acba0:	0a000012 	beq	3acbf0 <_ZN9GS3DStuff6updateEP12StateMachine+0x1b80>
  3acba4:	e59d9024 	ldr	r9, [sp, #36]
  3acba8:	e1a06002 	mov	r6, r2
  3acbac:	e7947009 	ldr	r7, [r4, r9]
  3acbb0:	edd77a00 	flds	s15, [r7]
  3acbb4:	eefd7ae7 	ftosizs	s15, s15
  3acbb8:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  3acbbc:	e2866001 	add	r6, r6, #1	; 0x1
  3acbc0:	e1a00003 	mov	r0, r3
  3acbc4:	e5933000 	ldr	r3, [r3]
  3acbc8:	ee171a90 	fmrs	r1, s15
  3acbcc:	e1a0e00f 	mov	lr, pc
  3acbd0:	e593f0c0 	ldr	pc, [r3, #192]
  3acbd4:	e7943008 	ldr	r3, [r4, r8]
  3acbd8:	e1a02006 	mov	r2, r6
  3acbdc:	e5931004 	ldr	r1, [r3, #4]
  3acbe0:	e5933000 	ldr	r3, [r3]
  3acbe4:	e0631001 	rsb	r1, r3, r1
  3acbe8:	e1560141 	cmp	r6, r1, asr #2
  3acbec:	3affffef 	bcc	3acbb0 <_ZN9GS3DStuff6updateEP12StateMachine+0x1b40>
  3acbf0:	e59da038 	ldr	sl, [sp, #56]
  3acbf4:	e3a00000 	mov	r0, #0	; 0x0
  3acbf8:	e51f2704 	ldr	r2, [pc, #-1796]	; 3ac4fc <_ZN9GS3DStuff6updateEP12StateMachine+0x148c>
  3acbfc:	e794300a 	ldr	r3, [r4, sl]
  3acc00:	e7942002 	ldr	r2, [r4, r2]
  3acc04:	e5931004 	ldr	r1, [r3, #4]
  3acc08:	e5933000 	ldr	r3, [r3]
  3acc0c:	e0631001 	rsb	r1, r3, r1
  3acc10:	e1b01121 	lsrs	r1, r1, #2
  3acc14:	e3a01000 	mov	r1, #0	; 0x0
  3acc18:	e1c200f0 	strd	r0, [r2]
  3acc1c:	0a000014 	beq	3acc74 <_ZN9GS3DStuff6updateEP12StateMachine+0x1c04>
  3acc20:	e59db024 	ldr	fp, [sp, #36]
  3acc24:	e3a02000 	mov	r2, #0	; 0x0
  3acc28:	e1a06002 	mov	r6, r2
  3acc2c:	e1a0800a 	mov	r8, sl
  3acc30:	e794700b 	ldr	r7, [r4, fp]
  3acc34:	edd77a00 	flds	s15, [r7]
  3acc38:	eefd7ae7 	ftosizs	s15, s15
  3acc3c:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  3acc40:	e2866001 	add	r6, r6, #1	; 0x1
  3acc44:	e1a00003 	mov	r0, r3
  3acc48:	e5933000 	ldr	r3, [r3]
  3acc4c:	ee171a90 	fmrs	r1, s15
  3acc50:	e1a0e00f 	mov	lr, pc
  3acc54:	e593f0c0 	ldr	pc, [r3, #192]
  3acc58:	e7943008 	ldr	r3, [r4, r8]
  3acc5c:	e1a02006 	mov	r2, r6
  3acc60:	e5931004 	ldr	r1, [r3, #4]
  3acc64:	e5933000 	ldr	r3, [r3]
  3acc68:	e0631001 	rsb	r1, r3, r1
  3acc6c:	e1560141 	cmp	r6, r1, asr #2
  3acc70:	3affffef 	bcc	3acc34 <_ZN9GS3DStuff6updateEP12StateMachine+0x1bc4>
  3acc74:	e51f377c 	ldr	r3, [pc, #-1916]	; 3ac500 <_ZN9GS3DStuff6updateEP12StateMachine+0x1490>
  3acc78:	e7943003 	ldr	r3, [r4, r3]
  3acc7c:	e5d33000 	ldrb	r3, [r3]
  3acc80:	e3530000 	cmp	r3, #0	; 0x0
  3acc84:	0a000041 	beq	3acd90 <_ZN9GS3DStuff6updateEP12StateMachine+0x1d20>
  3acc88:	e51f077c 	ldr	r0, [pc, #-1916]	; 3ac514 <_ZN9GS3DStuff6updateEP12StateMachine+0x14a4>
  3acc8c:	e51f1784 	ldr	r1, [pc, #-1924]	; 3ac510 <_ZN9GS3DStuff6updateEP12StateMachine+0x14a0>
  3acc90:	e1a0b000 	mov	fp, r0
  3acc94:	e58d0020 	str	r0, [sp, #32]
  3acc98:	e58d1054 	str	r1, [sp, #84]
  3acc9c:	eafffa15 	b	3ab4f8 <_ZN9GS3DStuff6updateEP12StateMachine+0x488>
  3acca0:	e51fa7a4 	ldr	sl, [pc, #-1956]	; 3ac504 <_ZN9GS3DStuff6updateEP12StateMachine+0x1494>
  3acca4:	e794200a 	ldr	r2, [r4, sl]
  3acca8:	e5922000 	ldr	r2, [r2]
  3accac:	e1520003 	cmp	r2, r3
  3accb0:	0afff968 	beq	3ab258 <_ZN9GS3DStuff6updateEP12StateMachine+0x1e8>
  3accb4:	e30036a3 	movw	r3, #1699	; 0x6a3
  3accb8:	e1520003 	cmp	r2, r3
  3accbc:	ca000013 	bgt	3acd10 <_ZN9GS3DStuff6updateEP12StateMachine+0x1ca0>
  3accc0:	e51f37c0 	ldr	r3, [pc, #-1984]	; 3ac508 <_ZN9GS3DStuff6updateEP12StateMachine+0x1498>
  3accc4:	e7948003 	ldr	r8, [r4, r3]
  3accc8:	e5d83000 	ldrb	r3, [r8]
  3acccc:	e3530000 	cmp	r3, #0	; 0x0
  3accd0:	1a000006 	bne	3accf0 <_ZN9GS3DStuff6updateEP12StateMachine+0x1c80>
  3accd4:	e51f37c4 	ldr	r3, [pc, #-1988]	; 3ac518 <_ZN9GS3DStuff6updateEP12StateMachine+0x14a8>
  3accd8:	e1a00007 	mov	r0, r7
  3accdc:	e7943003 	ldr	r3, [r4, r3]
  3acce0:	e5931000 	ldr	r1, [r3]
  3acce4:	eb042153 	bl	4b5238 <_ZN6Player7subCashEi>
  3acce8:	e3a03001 	mov	r3, #1	; 0x1
  3accec:	e5c83000 	strb	r3, [r8]
  3accf0:	ebff8f45 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3accf4:	e5903004 	ldr	r3, [r0, #4]
  3accf8:	e3530000 	cmp	r3, #0	; 0x0
  3accfc:	0a000003 	beq	3acd10 <_ZN9GS3DStuff6updateEP12StateMachine+0x1ca0>
  3acd00:	ebff777c 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3acd04:	e30310ed 	movw	r1, #12525	; 0x30ed
  3acd08:	e3a02efa 	mov	r2, #4000	; 0xfa0
  3acd0c:	eb01e000 	bl	424d14 <_ZN11CHudManager10setMessageEii>
  3acd10:	e59d8024 	ldr	r8, [sp, #36]
  3acd14:	e794300a 	ldr	r3, [r4, sl]
  3acd18:	e7942008 	ldr	r2, [r4, r8]
  3acd1c:	eafffe73 	b	3ac6f0 <_ZN9GS3DStuff6updateEP12StateMachine+0x1680>
  3acd20:	ebff906d 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  3acd24:	e51f1820 	ldr	r1, [pc, #-2080]	; 3ac50c <_ZN9GS3DStuff6updateEP12StateMachine+0x149c>
  3acd28:	e3a0205f 	mov	r2, #95	; 0x5f
  3acd2c:	e3a03001 	mov	r3, #1	; 0x1
  3acd30:	e08f1001 	add	r1, pc, r1
  3acd34:	e1a09000 	mov	r9, r0
  3acd38:	e3a00004 	mov	r0, #4	; 0x4
  3acd3c:	ebff7d5a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3acd40:	e1a07000 	mov	r7, r0
  3acd44:	eb00336d 	bl	3b9b00 <_ZN12GSBustedMenuC1Ev>
  3acd48:	e1a00009 	mov	r0, r9
  3acd4c:	e1a01007 	mov	r1, r7
  3acd50:	ebffe52b 	bl	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  3acd54:	eb02d050 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3acd58:	e588a000 	str	sl, [r8]
  3acd5c:	eafff939 	b	3ab248 <_ZN9GS3DStuff6updateEP12StateMachine+0x1d8>
  3acd60:	e51f1854 	ldr	r1, [pc, #-2132]	; 3ac514 <_ZN9GS3DStuff6updateEP12StateMachine+0x14a4>
  3acd64:	e51f285c 	ldr	r2, [pc, #-2140]	; 3ac510 <_ZN9GS3DStuff6updateEP12StateMachine+0x14a0>
  3acd68:	e1a0b001 	mov	fp, r1
  3acd6c:	e58d1020 	str	r1, [sp, #32]
  3acd70:	e58d2054 	str	r2, [sp, #84]
  3acd74:	eafff9df 	b	3ab4f8 <_ZN9GS3DStuff6updateEP12StateMachine+0x488>
  3acd78:	e3530000 	cmp	r3, #0	; 0x0
  3acd7c:	1afffefa 	bne	3ac96c <_ZN9GS3DStuff6updateEP12StateMachine+0x18fc>
  3acd80:	eb055207 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3acd84:	e1a01009 	mov	r1, r9
  3acd88:	eb055800 	bl	502d90 <_ZN13CameraManager6updateEf>
  3acd8c:	eafffef6 	b	3ac96c <_ZN9GS3DStuff6updateEP12StateMachine+0x18fc>
  3acd90:	e59d3060 	ldr	r3, [sp, #96]
  3acd94:	e51f888c 	ldr	r8, [pc, #-2188]	; 3ac510 <_ZN9GS3DStuff6updateEP12StateMachine+0x14a0>
  3acd98:	e7942003 	ldr	r2, [r4, r3]
  3acd9c:	e3073af4 	movw	r3, #31476	; 0x7af4
  3acda0:	e3403001 	movt	r3, #1	; 0x1
  3acda4:	e58d8054 	str	r8, [sp, #84]
  3acda8:	e5922000 	ldr	r2, [r2]
  3acdac:	e7920003 	ldr	r0, [r2, r3]
  3acdb0:	eb0245cb 	bl	43e4e4 <_ZN15CControlManager6updateEv>
  3acdb4:	e7943008 	ldr	r3, [r4, r8]
  3acdb8:	e5d330c0 	ldrb	r3, [r3, #192]
  3acdbc:	e3530000 	cmp	r3, #0	; 0x0
  3acdc0:	1a00000e 	bne	3ace00 <_ZN9GS3DStuff6updateEP12StateMachine+0x1d90>
  3acdc4:	e59da024 	ldr	sl, [sp, #36]
  3acdc8:	e51f98bc 	ldr	r9, [pc, #-2236]	; 3ac514 <_ZN9GS3DStuff6updateEP12StateMachine+0x14a4>
  3acdcc:	e794300a 	ldr	r3, [r4, sl]
  3acdd0:	edd37a00 	flds	s15, [r3]
  3acdd4:	eefd7ae7 	ftosizs	s15, s15
  3acdd8:	e7943009 	ldr	r3, [r4, r9]
  3acddc:	e58d9020 	str	r9, [sp, #32]
  3acde0:	e5933000 	ldr	r3, [r3]
  3acde4:	e1a00003 	mov	r0, r3
  3acde8:	e5933000 	ldr	r3, [r3]
  3acdec:	ee171a90 	fmrs	r1, s15
  3acdf0:	e1a0e00f 	mov	lr, pc
  3acdf4:	e593f0c0 	ldr	pc, [r3, #192]
  3acdf8:	e59db020 	ldr	fp, [sp, #32]
  3acdfc:	eafff9bd 	b	3ab4f8 <_ZN9GS3DStuff6updateEP12StateMachine+0x488>
  3ace00:	eb002daa 	bl	3b84b0 <_ZN9GS3DStuff18GetCurrentLocationEv>
  3ace04:	e3500002 	cmp	r0, #2	; 0x2
  3ace08:	0affffed 	beq	3acdc4 <_ZN9GS3DStuff6updateEP12StateMachine+0x1d54>
  3ace0c:	eb0031ea 	bl	3b95bc <_ZN9GS3DStuff8isInGameEv>
  3ace10:	e3500000 	cmp	r0, #0	; 0x0
  3ace14:	0affffea 	beq	3acdc4 <_ZN9GS3DStuff6updateEP12StateMachine+0x1d54>
  3ace18:	e3a00002 	mov	r0, #2	; 0x2
  3ace1c:	eb002d32 	bl	3b82ec <_ZN9GS3DStuff14SwitchLocationEi>
  3ace20:	eaffffe7 	b	3acdc4 <_ZN9GS3DStuff6updateEP12StateMachine+0x1d54>
  3ace24:	e58d3008 	str	r3, [sp, #8]
  3ace28:	eb01b90b 	bl	41b25c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x2a44>
  3ace2c:	e59d3008 	ldr	r3, [sp, #8]
  3ace30:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  3ace34:	0a000108 	beq	3ad25c <_ZN9GS3DStuff6updateEP12StateMachine+0x21ec>
  3ace38:	e3500000 	cmp	r0, #0	; 0x0
  3ace3c:	03a02001 	moveq	r2, #1	; 0x1
  3ace40:	0a00004a 	beq	3acf70 <_ZN9GS3DStuff6updateEP12StateMachine+0x1f00>
  3ace44:	e1a02080 	lsl	r2, r0, #1
  3ace48:	e1500002 	cmp	r0, r2
  3ace4c:	83e02103 	mvnhi	r2, #-1073741824	; 0xc0000000
  3ace50:	9a000046 	bls	3acf70 <_ZN9GS3DStuff6updateEP12StateMachine+0x1f00>
  3ace54:	e7941005 	ldr	r1, [r4, r5]
  3ace58:	e3520000 	cmp	r2, #0	; 0x0
  3ace5c:	01a09002 	moveq	r9, r2
  3ace60:	01a02009 	moveq	r2, r9
  3ace64:	e5911000 	ldr	r1, [r1]
  3ace68:	e0611003 	rsb	r1, r1, r3
  3ace6c:	e1a01141 	asr	r1, r1, #2
  3ace70:	0a000007 	beq	3ace94 <_ZN9GS3DStuff6updateEP12StateMachine+0x1e24>
  3ace74:	e1a02102 	lsl	r2, r2, #2
  3ace78:	e58d100c 	str	r1, [sp, #12]
  3ace7c:	e1a00002 	mov	r0, r2
  3ace80:	e98d000c 	stmib	sp, {r2, r3}
  3ace84:	ebff7d37 	bl	38c368 <_Z11CustomAllocj>
  3ace88:	e99d000c 	ldmib	sp, {r2, r3}
  3ace8c:	e59d100c 	ldr	r1, [sp, #12]
  3ace90:	e1a09000 	mov	r9, r0
  3ace94:	e0890101 	add	r0, r9, r1, lsl #2
  3ace98:	e3500000 	cmp	r0, #0	; 0x0
  3ace9c:	17896101 	strne	r6, [r9, r1, lsl #2]
  3acea0:	e7941005 	ldr	r1, [r4, r5]
  3acea4:	e5910000 	ldr	r0, [r1]
  3acea8:	e1530000 	cmp	r3, r0
  3aceac:	01a01009 	moveq	r1, r9
  3aceb0:	0a00000d 	beq	3aceec <_ZN9GS3DStuff6updateEP12StateMachine+0x1e7c>
  3aceb4:	e280c004 	add	ip, r0, #4	; 0x4
  3aceb8:	e3a01000 	mov	r1, #0	; 0x0
  3acebc:	e06cc003 	rsb	ip, ip, r3
  3acec0:	e3ccc003 	bic	ip, ip, #3	; 0x3
  3acec4:	e28cc004 	add	ip, ip, #4	; 0x4
  3acec8:	e0893001 	add	r3, r9, r1
  3acecc:	e3530000 	cmp	r3, #0	; 0x0
  3aced0:	17903001 	ldrne	r3, [r0, r1]
  3aced4:	17893001 	strne	r3, [r9, r1]
  3aced8:	e2811004 	add	r1, r1, #4	; 0x4
  3acedc:	e151000c 	cmp	r1, ip
  3acee0:	1afffff8 	bne	3acec8 <_ZN9GS3DStuff6updateEP12StateMachine+0x1e58>
  3acee4:	e0803001 	add	r3, r0, r1
  3acee8:	e0891001 	add	r1, r9, r1
  3aceec:	e7940005 	ldr	r0, [r4, r5]
  3acef0:	e2816004 	add	r6, r1, #4	; 0x4
  3acef4:	e590c004 	ldr	ip, [r0, #4]
  3acef8:	e15c0003 	cmp	ip, r3
  3acefc:	0a00000d 	beq	3acf38 <_ZN9GS3DStuff6updateEP12StateMachine+0x1ec8>
  3acf00:	e1a00003 	mov	r0, r3
  3acf04:	e1a01006 	mov	r1, r6
  3acf08:	e3510000 	cmp	r1, #0	; 0x0
  3acf0c:	1590e000 	ldrne	lr, [r0]
  3acf10:	e2800004 	add	r0, r0, #4	; 0x4
  3acf14:	1581e000 	strne	lr, [r1]
  3acf18:	e15c0000 	cmp	ip, r0
  3acf1c:	e2811004 	add	r1, r1, #4	; 0x4
  3acf20:	1afffff8 	bne	3acf08 <_ZN9GS3DStuff6updateEP12StateMachine+0x1e98>
  3acf24:	e2833004 	add	r3, r3, #4	; 0x4
  3acf28:	e063300c 	rsb	r3, r3, ip
  3acf2c:	e3c33003 	bic	r3, r3, #3	; 0x3
  3acf30:	e2833004 	add	r3, r3, #4	; 0x4
  3acf34:	e0866003 	add	r6, r6, r3
  3acf38:	e7943005 	ldr	r3, [r4, r5]
  3acf3c:	e5930000 	ldr	r0, [r3]
  3acf40:	e3500000 	cmp	r0, #0	; 0x0
  3acf44:	0a000003 	beq	3acf58 <_ZN9GS3DStuff6updateEP12StateMachine+0x1ee8>
  3acf48:	e3a01000 	mov	r1, #0	; 0x0
  3acf4c:	e58d2004 	str	r2, [sp, #4]
  3acf50:	ebff7d0a 	bl	38c380 <_Z10CustomFreePvi>
  3acf54:	e59d2004 	ldr	r2, [sp, #4]
  3acf58:	e7943005 	ldr	r3, [r4, r5]
  3acf5c:	e0892002 	add	r2, r9, r2
  3acf60:	e5836004 	str	r6, [r3, #4]
  3acf64:	e5832008 	str	r2, [r3, #8]
  3acf68:	e5839000 	str	r9, [r3]
  3acf6c:	eafff91d 	b	3ab3e8 <_ZN9GS3DStuff6updateEP12StateMachine+0x378>
  3acf70:	e3e09103 	mvn	r9, #-1073741824	; 0xc0000000
  3acf74:	e1520009 	cmp	r2, r9
  3acf78:	21a02009 	movcs	r2, r9
  3acf7c:	eaffffb4 	b	3ace54 <_ZN9GS3DStuff6updateEP12StateMachine+0x1de4>
  3acf80:	ebff8fa7 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  3acf84:	e59a1000 	ldr	r1, [sl]
  3acf88:	eb027cbb 	bl	44c27c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player>
  3acf8c:	e51f3a7c 	ldr	r3, [pc, #-2684]	; 3ac518 <_ZN9GS3DStuff6updateEP12StateMachine+0x14a8>
  3acf90:	e7943003 	ldr	r3, [r4, r3]
  3acf94:	e5931000 	ldr	r1, [r3]
  3acf98:	e0801001 	add	r1, r0, r1
  3acf9c:	e1a00007 	mov	r0, r7
  3acfa0:	eb0420a4 	bl	4b5238 <_ZN6Player7subCashEi>
  3acfa4:	e3a03001 	mov	r3, #1	; 0x1
  3acfa8:	e5c83000 	strb	r3, [r8]
  3acfac:	eafffdc8 	b	3ac6d4 <_ZN9GS3DStuff6updateEP12StateMachine+0x1664>
  3acfb0:	e58d2004 	str	r2, [sp, #4]
  3acfb4:	eb01b8d5 	bl	41b310 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x2af8>
  3acfb8:	e59d2004 	ldr	r2, [sp, #4]
  3acfbc:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  3acfc0:	0a000099 	beq	3ad22c <_ZN9GS3DStuff6updateEP12StateMachine+0x21bc>
  3acfc4:	e3500000 	cmp	r0, #0	; 0x0
  3acfc8:	03a03001 	moveq	r3, #1	; 0x1
  3acfcc:	0a000092 	beq	3ad21c <_ZN9GS3DStuff6updateEP12StateMachine+0x21ac>
  3acfd0:	e1a03080 	lsl	r3, r0, #1
  3acfd4:	e1500003 	cmp	r0, r3
  3acfd8:	83e03103 	mvnhi	r3, #-1073741824	; 0xc0000000
  3acfdc:	9a00008e 	bls	3ad21c <_ZN9GS3DStuff6updateEP12StateMachine+0x21ac>
  3acfe0:	e59d903c 	ldr	r9, [sp, #60]
  3acfe4:	e3530000 	cmp	r3, #0	; 0x0
  3acfe8:	e7941009 	ldr	r1, [r4, r9]
  3acfec:	01a09003 	moveq	r9, r3
  3acff0:	01a03009 	moveq	r3, r9
  3acff4:	e5911000 	ldr	r1, [r1]
  3acff8:	e0611002 	rsb	r1, r1, r2
  3acffc:	e1a01141 	asr	r1, r1, #2
  3ad000:	1a00008c 	bne	3ad238 <_ZN9GS3DStuff6updateEP12StateMachine+0x21c8>
  3ad004:	e0890101 	add	r0, r9, r1, lsl #2
  3ad008:	e1a0e002 	mov	lr, r2
  3ad00c:	e3500000 	cmp	r0, #0	; 0x0
  3ad010:	17896101 	strne	r6, [r9, r1, lsl #2]
  3ad014:	e59d103c 	ldr	r1, [sp, #60]
  3ad018:	e7940001 	ldr	r0, [r4, r1]
  3ad01c:	e3a01000 	mov	r1, #0	; 0x0
  3ad020:	e5900000 	ldr	r0, [r0]
  3ad024:	e060c002 	rsb	ip, r0, r2
  3ad028:	e3ccc003 	bic	ip, ip, #3	; 0x3
  3ad02c:	ea000004 	b	3ad044 <_ZN9GS3DStuff6updateEP12StateMachine+0x1fd4>
  3ad030:	e0896001 	add	r6, r9, r1
  3ad034:	e3560000 	cmp	r6, #0	; 0x0
  3ad038:	17906001 	ldrne	r6, [r0, r1]
  3ad03c:	17896001 	strne	r6, [r9, r1]
  3ad040:	e2811004 	add	r1, r1, #4	; 0x4
  3ad044:	e151000c 	cmp	r1, ip
  3ad048:	1afffff8 	bne	3ad030 <_ZN9GS3DStuff6updateEP12StateMachine+0x1fc0>
  3ad04c:	e59d003c 	ldr	r0, [sp, #60]
  3ad050:	e0891001 	add	r1, r9, r1
  3ad054:	e794c000 	ldr	ip, [r4, r0]
  3ad058:	e2810004 	add	r0, r1, #4	; 0x4
  3ad05c:	e1a01000 	mov	r1, r0
  3ad060:	e59cc004 	ldr	ip, [ip, #4]
  3ad064:	ea000004 	b	3ad07c <_ZN9GS3DStuff6updateEP12StateMachine+0x200c>
  3ad068:	e3510000 	cmp	r1, #0	; 0x0
  3ad06c:	15926000 	ldrne	r6, [r2]
  3ad070:	e2822004 	add	r2, r2, #4	; 0x4
  3ad074:	15816000 	strne	r6, [r1]
  3ad078:	e2811004 	add	r1, r1, #4	; 0x4
  3ad07c:	e15c0002 	cmp	ip, r2
  3ad080:	1afffff8 	bne	3ad068 <_ZN9GS3DStuff6updateEP12StateMachine+0x1ff8>
  3ad084:	e59d103c 	ldr	r1, [sp, #60]
  3ad088:	e06ec00c 	rsb	ip, lr, ip
  3ad08c:	e3cc6003 	bic	r6, ip, #3	; 0x3
  3ad090:	e0806006 	add	r6, r0, r6
  3ad094:	e7942001 	ldr	r2, [r4, r1]
  3ad098:	e5920000 	ldr	r0, [r2]
  3ad09c:	e3500000 	cmp	r0, #0	; 0x0
  3ad0a0:	0a000003 	beq	3ad0b4 <_ZN9GS3DStuff6updateEP12StateMachine+0x2044>
  3ad0a4:	e3a01000 	mov	r1, #0	; 0x0
  3ad0a8:	e58d3008 	str	r3, [sp, #8]
  3ad0ac:	ebff7cb3 	bl	38c380 <_Z10CustomFreePvi>
  3ad0b0:	e59d3008 	ldr	r3, [sp, #8]
  3ad0b4:	e59d003c 	ldr	r0, [sp, #60]
  3ad0b8:	e7942000 	ldr	r2, [r4, r0]
  3ad0bc:	e0893003 	add	r3, r9, r3
  3ad0c0:	e5826004 	str	r6, [r2, #4]
  3ad0c4:	e5823008 	str	r3, [r2, #8]
  3ad0c8:	e5829000 	str	r9, [r2]
  3ad0cc:	eafff8c5 	b	3ab3e8 <_ZN9GS3DStuff6updateEP12StateMachine+0x378>
  3ad0d0:	e58d2004 	str	r2, [sp, #4]
  3ad0d4:	eb01b895 	bl	41b330 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x2b18>
  3ad0d8:	e59d2004 	ldr	r2, [sp, #4]
  3ad0dc:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  3ad0e0:	0a00004a 	beq	3ad210 <_ZN9GS3DStuff6updateEP12StateMachine+0x21a0>
  3ad0e4:	e3500000 	cmp	r0, #0	; 0x0
  3ad0e8:	03a03001 	moveq	r3, #1	; 0x1
  3ad0ec:	0a000043 	beq	3ad200 <_ZN9GS3DStuff6updateEP12StateMachine+0x2190>
  3ad0f0:	e1a03080 	lsl	r3, r0, #1
  3ad0f4:	e1500003 	cmp	r0, r3
  3ad0f8:	83e03103 	mvnhi	r3, #-1073741824	; 0xc0000000
  3ad0fc:	9a00003f 	bls	3ad200 <_ZN9GS3DStuff6updateEP12StateMachine+0x2190>
  3ad100:	e59d9038 	ldr	r9, [sp, #56]
  3ad104:	e3530000 	cmp	r3, #0	; 0x0
  3ad108:	e7941009 	ldr	r1, [r4, r9]
  3ad10c:	01a09003 	moveq	r9, r3
  3ad110:	01a03009 	moveq	r3, r9
  3ad114:	e5911000 	ldr	r1, [r1]
  3ad118:	e0611002 	rsb	r1, r1, r2
  3ad11c:	e1a01141 	asr	r1, r1, #2
  3ad120:	1a00002d 	bne	3ad1dc <_ZN9GS3DStuff6updateEP12StateMachine+0x216c>
  3ad124:	e0890101 	add	r0, r9, r1, lsl #2
  3ad128:	e1a0e002 	mov	lr, r2
  3ad12c:	e3500000 	cmp	r0, #0	; 0x0
  3ad130:	17896101 	strne	r6, [r9, r1, lsl #2]
  3ad134:	e59d1038 	ldr	r1, [sp, #56]
  3ad138:	e7940001 	ldr	r0, [r4, r1]
  3ad13c:	e3a01000 	mov	r1, #0	; 0x0
  3ad140:	e5900000 	ldr	r0, [r0]
  3ad144:	e060c002 	rsb	ip, r0, r2
  3ad148:	e3ccc003 	bic	ip, ip, #3	; 0x3
  3ad14c:	ea000004 	b	3ad164 <_ZN9GS3DStuff6updateEP12StateMachine+0x20f4>
  3ad150:	e0896001 	add	r6, r9, r1
  3ad154:	e3560000 	cmp	r6, #0	; 0x0
  3ad158:	17906001 	ldrne	r6, [r0, r1]
  3ad15c:	17896001 	strne	r6, [r9, r1]
  3ad160:	e2811004 	add	r1, r1, #4	; 0x4
  3ad164:	e151000c 	cmp	r1, ip
  3ad168:	1afffff8 	bne	3ad150 <_ZN9GS3DStuff6updateEP12StateMachine+0x20e0>
  3ad16c:	e59d0038 	ldr	r0, [sp, #56]
  3ad170:	e0891001 	add	r1, r9, r1
  3ad174:	e794c000 	ldr	ip, [r4, r0]
  3ad178:	e2810004 	add	r0, r1, #4	; 0x4
  3ad17c:	e1a01000 	mov	r1, r0
  3ad180:	e59cc004 	ldr	ip, [ip, #4]
  3ad184:	ea000004 	b	3ad19c <_ZN9GS3DStuff6updateEP12StateMachine+0x212c>
  3ad188:	e3510000 	cmp	r1, #0	; 0x0
  3ad18c:	15926000 	ldrne	r6, [r2]
  3ad190:	e2822004 	add	r2, r2, #4	; 0x4
  3ad194:	15816000 	strne	r6, [r1]
  3ad198:	e2811004 	add	r1, r1, #4	; 0x4
  3ad19c:	e15c0002 	cmp	ip, r2
  3ad1a0:	1afffff8 	bne	3ad188 <_ZN9GS3DStuff6updateEP12StateMachine+0x2118>
  3ad1a4:	e59d1038 	ldr	r1, [sp, #56]
  3ad1a8:	e06ec00c 	rsb	ip, lr, ip
  3ad1ac:	e3cc6003 	bic	r6, ip, #3	; 0x3
  3ad1b0:	e0806006 	add	r6, r0, r6
  3ad1b4:	e7942001 	ldr	r2, [r4, r1]
  3ad1b8:	e5920000 	ldr	r0, [r2]
  3ad1bc:	e3500000 	cmp	r0, #0	; 0x0
  3ad1c0:	0a000003 	beq	3ad1d4 <_ZN9GS3DStuff6updateEP12StateMachine+0x2164>
  3ad1c4:	e3a01000 	mov	r1, #0	; 0x0
  3ad1c8:	e58d3008 	str	r3, [sp, #8]
  3ad1cc:	ebff7c6b 	bl	38c380 <_Z10CustomFreePvi>
  3ad1d0:	e59d3008 	ldr	r3, [sp, #8]
  3ad1d4:	e59d0038 	ldr	r0, [sp, #56]
  3ad1d8:	eaffffb6 	b	3ad0b8 <_ZN9GS3DStuff6updateEP12StateMachine+0x2048>
  3ad1dc:	e1a03103 	lsl	r3, r3, #2
  3ad1e0:	e58d100c 	str	r1, [sp, #12]
  3ad1e4:	e1a00003 	mov	r0, r3
  3ad1e8:	e98d000c 	stmib	sp, {r2, r3}
  3ad1ec:	ebff7c5d 	bl	38c368 <_Z11CustomAllocj>
  3ad1f0:	e99d000c 	ldmib	sp, {r2, r3}
  3ad1f4:	e59d100c 	ldr	r1, [sp, #12]
  3ad1f8:	e1a09000 	mov	r9, r0
  3ad1fc:	eaffffc8 	b	3ad124 <_ZN9GS3DStuff6updateEP12StateMachine+0x20b4>
  3ad200:	e3e00103 	mvn	r0, #-1073741824	; 0xc0000000
  3ad204:	e1530000 	cmp	r3, r0
  3ad208:	21a03000 	movcs	r3, r0
  3ad20c:	eaffffbb 	b	3ad100 <_ZN9GS3DStuff6updateEP12StateMachine+0x2090>
  3ad210:	e51f0cfc 	ldr	r0, [pc, #-3324]	; 3ac51c <_ZN9GS3DStuff6updateEP12StateMachine+0x14ac>
  3ad214:	e08f0000 	add	r0, pc, r0
  3ad218:	eb2230c4 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  3ad21c:	e3e00103 	mvn	r0, #-1073741824	; 0xc0000000
  3ad220:	e1530000 	cmp	r3, r0
  3ad224:	21a03000 	movcs	r3, r0
  3ad228:	eaffff6c 	b	3acfe0 <_ZN9GS3DStuff6updateEP12StateMachine+0x1f70>
  3ad22c:	e51f0d14 	ldr	r0, [pc, #-3348]	; 3ac520 <_ZN9GS3DStuff6updateEP12StateMachine+0x14b0>
  3ad230:	e08f0000 	add	r0, pc, r0
  3ad234:	eb2230bd 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  3ad238:	e1a03103 	lsl	r3, r3, #2
  3ad23c:	e58d100c 	str	r1, [sp, #12]
  3ad240:	e1a00003 	mov	r0, r3
  3ad244:	e98d000c 	stmib	sp, {r2, r3}
  3ad248:	ebff7c46 	bl	38c368 <_Z11CustomAllocj>
  3ad24c:	e99d000c 	ldmib	sp, {r2, r3}
  3ad250:	e59d100c 	ldr	r1, [sp, #12]
  3ad254:	e1a09000 	mov	r9, r0
  3ad258:	eaffff69 	b	3ad004 <_ZN9GS3DStuff6updateEP12StateMachine+0x1f94>
  3ad25c:	e51f0d40 	ldr	r0, [pc, #-3392]	; 3ac524 <_ZN9GS3DStuff6updateEP12StateMachine+0x14b4>
  3ad260:	e08f0000 	add	r0, pc, r0
  3ad264:	eb2230b1 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  3ad268:	e28b0008 	add	r0, fp, #8	; 0x8
  3ad26c:	e3e01000 	mvn	r1, #0	; 0x0
  3ad270:	eb235b1a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3ad274:	e3500000 	cmp	r0, #0	; 0x0
  3ad278:	cafffb95 	bgt	3ac0d4 <_ZN9GS3DStuff6updateEP12StateMachine+0x1064>
  3ad27c:	e1a0000b 	mov	r0, fp
  3ad280:	ebff7c9d 	bl	38c4fc <_Z10GlitchFreePv>
  3ad284:	eafffb92 	b	3ac0d4 <_ZN9GS3DStuff6updateEP12StateMachine+0x1064>
  3ad288:	ebff0de7 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>

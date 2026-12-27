/* _ZN9Character5debugEv
 * Character::debug()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10780
 * Address: 0x005900f8  Size: 0x528
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 10780
 * Status: analysis listing
 */

005900f8 <_ZN9Character5debugEv>:
  5900f8:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5900fc:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  590100:	e5d03730 	ldrb	r3, [r0, #1840]
  590104:	e24ddf45 	sub	sp, sp, #276	; 0x114
  590108:	e1a04000 	mov	r4, r0
  59010c:	e3530000 	cmp	r3, #0	; 0x0
  590110:	1a00001f 	bne	590194 <_ZN9Character5debugEv+0x9c>
  590114:	e5d4373a 	ldrb	r3, [r4, #1850]
  590118:	e3530000 	cmp	r3, #0	; 0x0
  59011c:	1a000019 	bne	590188 <_ZN9Character5debugEv+0x90>
  590120:	e5d4373c 	ldrb	r3, [r4, #1852]
  590124:	e3530000 	cmp	r3, #0	; 0x0
  590128:	1a000013 	bne	59017c <_ZN9Character5debugEv+0x84>
  59012c:	e5d4373d 	ldrb	r3, [r4, #1853]
  590130:	e3530000 	cmp	r3, #0	; 0x0
  590134:	1a00000d 	bne	590170 <_ZN9Character5debugEv+0x78>
  590138:	e5d4373f 	ldrb	r3, [r4, #1855]
  59013c:	e3530000 	cmp	r3, #0	; 0x0
  590140:	1a000007 	bne	590164 <_ZN9Character5debugEv+0x6c>
  590144:	e5d43740 	ldrb	r3, [r4, #1856]
  590148:	e3530000 	cmp	r3, #0	; 0x0
  59014c:	0a000001 	beq	590158 <_ZN9Character5debugEv+0x60>
  590150:	e1a00004 	mov	r0, r4
  590154:	eb0002fd 	bl	590d50 <_ZN9Character16debugPathFindingEv>
  590158:	e28ddf45 	add	sp, sp, #276	; 0x114
  59015c:	ecbd8b04 	vldmia	sp!, {d8-d9}
  590160:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  590164:	e1a00004 	mov	r0, r4
  590168:	eb000256 	bl	590ac8 <_ZN9Character10debugGuardEv>
  59016c:	eafffff4 	b	590144 <_ZN9Character5debugEv+0x4c>
  590170:	e1a00004 	mov	r0, r4
  590174:	ebff676f 	bl	569f38 <_ZN9Character15debugFollowPathEv>
  590178:	eaffffee 	b	590138 <_ZN9Character5debugEv+0x40>
  59017c:	e1a00004 	mov	r0, r4
  590180:	eb0001fb 	bl	590974 <_ZN9Character14debugSweetSpotEv>
  590184:	eaffffe8 	b	59012c <_ZN9Character5debugEv+0x34>
  590188:	e1a00004 	mov	r0, r4
  59018c:	eb0001cc 	bl	5908c4 <_ZN9Character15debugWeaponDrawEv>
  590190:	eaffffe2 	b	590120 <_ZN9Character5debugEv+0x28>
  590194:	e28d0c01 	add	r0, sp, #256	; 0x100
  590198:	e1a01004 	mov	r1, r4
  59019c:	e5943000 	ldr	r3, [r4]
  5901a0:	e1a0e00f 	mov	lr, pc
  5901a4:	e593f074 	ldr	pc, [r3, #116]
  5901a8:	e5943000 	ldr	r3, [r4]
  5901ac:	e28d00f4 	add	r0, sp, #244	; 0xf4
  5901b0:	e1a01004 	mov	r1, r4
  5901b4:	e1a0e00f 	mov	lr, pc
  5901b8:	e593f078 	ldr	pc, [r3, #120]
  5901bc:	e5943024 	ldr	r3, [r4, #36]
  5901c0:	e3530000 	cmp	r3, #0	; 0x0
  5901c4:	0a00010b 	beq	5905f8 <_ZN9Character5debugEv+0x500>
  5901c8:	e1a00003 	mov	r0, r3
  5901cc:	e5933000 	ldr	r3, [r3]
  5901d0:	e1a0e00f 	mov	lr, pc
  5901d4:	e593f050 	ldr	pc, [r3, #80]
  5901d8:	e28d60e8 	add	r6, sp, #232	; 0xe8
  5901dc:	e1a01004 	mov	r1, r4
  5901e0:	ed9f8aa7 	flds	s16, [pc, #668]
  5901e4:	e28d5034 	add	r5, sp, #52	; 0x34
  5901e8:	e1a03000 	mov	r3, r0
  5901ec:	e1a00006 	mov	r0, r6
  5901f0:	ed939a0a 	flds	s18, [r3, #40]
  5901f4:	edd38a08 	flds	s17, [r3, #32]
  5901f8:	edd39a09 	flds	s19, [r3, #36]
  5901fc:	ebf8f512 	bl	3cd64c <_ZNK11LevelObject11GetPositionEv>
  590200:	eddd6a40 	flds	s13, [sp, #256]
  590204:	ed9d7a3a 	flds	s14, [sp, #232]
  590208:	ee067a88 	fmacs	s14, s13, s16
  59020c:	eddd7a3b 	flds	s15, [sp, #236]
  590210:	eddd6a41 	flds	s13, [sp, #260]
  590214:	e3a020ff 	mov	r2, #255	; 0xff
  590218:	e7cf241f 	bfc	r2, #8, #8
  59021c:	e1a00006 	mov	r0, r6
  590220:	e7d7281f 	bfc	r2, #16, #8
  590224:	e1a01005 	mov	r1, r5
  590228:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  59022c:	ee467a88 	fmacs	s15, s13, s16
  590230:	ed8d7a0d 	fsts	s14, [sp, #52]
  590234:	eddd6a3c 	flds	s13, [sp, #240]
  590238:	ed9f7a92 	flds	s14, [pc, #584]
  59023c:	ee367a87 	fadds	s14, s13, s14
  590240:	edcd7a0e 	fsts	s15, [sp, #56]
  590244:	ed8d7a0f 	fsts	s14, [sp, #60]
  590248:	ed8d7a3c 	fsts	s14, [sp, #240]
  59024c:	ebf88c6c 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  590250:	eddd6a3d 	flds	s13, [sp, #244]
  590254:	ed9d7a3a 	flds	s14, [sp, #232]
  590258:	eddd7a3b 	flds	s15, [sp, #236]
  59025c:	ee067a88 	fmacs	s14, s13, s16
  590260:	eddd6a3c 	flds	s13, [sp, #240]
  590264:	edcd6a0f 	fsts	s13, [sp, #60]
  590268:	eddd6a3e 	flds	s13, [sp, #248]
  59026c:	e3a02000 	mov	r2, #0	; 0x0
  590270:	e1a00006 	mov	r0, r6
  590274:	e7c7201f 	bfc	r2, #0, #8
  590278:	e1a01005 	mov	r1, r5
  59027c:	e3822cff 	orr	r2, r2, #65280	; 0xff00
  590280:	e7d7281f 	bfc	r2, #16, #8
  590284:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  590288:	ee467a88 	fmacs	s15, s13, s16
  59028c:	ed8d7a0d 	fsts	s14, [sp, #52]
  590290:	edcd7a0e 	fsts	s15, [sp, #56]
  590294:	ebf88c5a 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  590298:	eddd6a3a 	flds	s13, [sp, #232]
  59029c:	eddd7a3b 	flds	s15, [sp, #236]
  5902a0:	ed9d7a3c 	flds	s14, [sp, #240]
  5902a4:	ee486a88 	fmacs	s13, s17, s16
  5902a8:	e3a02000 	mov	r2, #0	; 0x0
  5902ac:	e1a00006 	mov	r0, r6
  5902b0:	e7c7201f 	bfc	r2, #0, #8
  5902b4:	e1a01005 	mov	r1, r5
  5902b8:	e7cf241f 	bfc	r2, #8, #8
  5902bc:	e38228ff 	orr	r2, r2, #16711680	; 0xff0000
  5902c0:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  5902c4:	ee097a08 	fmacs	s14, s18, s16
  5902c8:	edcd6a0d 	fsts	s13, [sp, #52]
  5902cc:	ee497a88 	fmacs	s15, s19, s16
  5902d0:	ed8d7a0f 	fsts	s14, [sp, #60]
  5902d4:	edcd7a0e 	fsts	s15, [sp, #56]
  5902d8:	ebf88c49 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  5902dc:	e5943838 	ldr	r3, [r4, #2104]
  5902e0:	e3530000 	cmp	r3, #0	; 0x0
  5902e4:	0a000022 	beq	590374 <_ZN9Character5debugEv+0x27c>
  5902e8:	e28d00dc 	add	r0, sp, #220	; 0xdc
  5902ec:	e1a01004 	mov	r1, r4
  5902f0:	e5943000 	ldr	r3, [r4]
  5902f4:	ed9f8a64 	flds	s16, [pc, #400]
  5902f8:	e1a0e00f 	mov	lr, pc
  5902fc:	e593f06c 	ldr	pc, [r3, #108]
  590300:	eddd7a37 	flds	s15, [sp, #220]
  590304:	ee777a88 	fadds	s15, s15, s16
  590308:	e5943838 	ldr	r3, [r4, #2104]
  59030c:	eddf8a5f 	flds	s17, [pc, #380]
  590310:	ed9d7a38 	flds	s14, [sp, #224]
  590314:	e1a01003 	mov	r1, r3
  590318:	e28d00d0 	add	r0, sp, #208	; 0xd0
  59031c:	ee377a08 	fadds	s14, s14, s16
  590320:	edcd7a0d 	fsts	s15, [sp, #52]
  590324:	eddd7a39 	flds	s15, [sp, #228]
  590328:	ee777aa8 	fadds	s15, s15, s17
  59032c:	ed8d7a0e 	fsts	s14, [sp, #56]
  590330:	edcd7a0f 	fsts	s15, [sp, #60]
  590334:	e5933000 	ldr	r3, [r3]
  590338:	e1a0e00f 	mov	lr, pc
  59033c:	e593f06c 	ldr	pc, [r3, #108]
  590340:	eddd7a34 	flds	s15, [sp, #208]
  590344:	ee777a88 	fadds	s15, s15, s16
  590348:	ed9d7a35 	flds	s14, [sp, #212]
  59034c:	e1a00005 	mov	r0, r5
  590350:	e28d1058 	add	r1, sp, #88	; 0x58
  590354:	e3e02000 	mvn	r2, #0	; 0x0
  590358:	ee378a08 	fadds	s16, s14, s16
  59035c:	edcd7a16 	fsts	s15, [sp, #88]
  590360:	eddd7a36 	flds	s15, [sp, #216]
  590364:	ee778aa8 	fadds	s17, s15, s17
  590368:	ed8d8a17 	fsts	s16, [sp, #92]
  59036c:	edcd8a18 	fsts	s17, [sp, #96]
  590370:	ebf88c23 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  590374:	e5943850 	ldr	r3, [r4, #2128]
  590378:	e3530000 	cmp	r3, #0	; 0x0
  59037c:	0a000022 	beq	59040c <_ZN9Character5debugEv+0x314>
  590380:	e28d00c4 	add	r0, sp, #196	; 0xc4
  590384:	e1a01004 	mov	r1, r4
  590388:	e5943000 	ldr	r3, [r4]
  59038c:	ed9f8a3e 	flds	s16, [pc, #248]
  590390:	e1a0e00f 	mov	lr, pc
  590394:	e593f06c 	ldr	pc, [r3, #108]
  590398:	eddd7a31 	flds	s15, [sp, #196]
  59039c:	ee777a88 	fadds	s15, s15, s16
  5903a0:	e5943850 	ldr	r3, [r4, #2128]
  5903a4:	eddf8a39 	flds	s17, [pc, #228]
  5903a8:	ed9d7a32 	flds	s14, [sp, #200]
  5903ac:	e1a01003 	mov	r1, r3
  5903b0:	e28d00b8 	add	r0, sp, #184	; 0xb8
  5903b4:	ee377a08 	fadds	s14, s14, s16
  5903b8:	edcd7a16 	fsts	s15, [sp, #88]
  5903bc:	eddd7a33 	flds	s15, [sp, #204]
  5903c0:	ee777aa8 	fadds	s15, s15, s17
  5903c4:	ed8d7a17 	fsts	s14, [sp, #92]
  5903c8:	edcd7a18 	fsts	s15, [sp, #96]
  5903cc:	e5933000 	ldr	r3, [r3]
  5903d0:	e1a0e00f 	mov	lr, pc
  5903d4:	e593f06c 	ldr	pc, [r3, #108]
  5903d8:	eddd7a2e 	flds	s15, [sp, #184]
  5903dc:	ee777a88 	fadds	s15, s15, s16
  5903e0:	ed9d7a2f 	flds	s14, [sp, #188]
  5903e4:	e28d0058 	add	r0, sp, #88	; 0x58
  5903e8:	e1a01005 	mov	r1, r5
  5903ec:	e3e02000 	mvn	r2, #0	; 0x0
  5903f0:	ee378a08 	fadds	s16, s14, s16
  5903f4:	edcd7a0d 	fsts	s15, [sp, #52]
  5903f8:	eddd7a30 	flds	s15, [sp, #192]
  5903fc:	ee778aa8 	fadds	s17, s15, s17
  590400:	ed8d8a0e 	fsts	s16, [sp, #56]
  590404:	edcd8a0f 	fsts	s17, [sp, #60]
  590408:	ebf88bfd 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  59040c:	e2843eaf 	add	r3, r4, #2800	; 0xaf0
  590410:	ed9f8a1d 	flds	s16, [pc, #116]
  590414:	e283300c 	add	r3, r3, #12	; 0xc
  590418:	edd36a00 	flds	s13, [r3]
  59041c:	e2843c0b 	add	r3, r4, #2816	; 0xb00
  590420:	ed937a00 	flds	s14, [r3]
  590424:	e2843c0b 	add	r3, r4, #2816	; 0xb00
  590428:	eddf8a18 	flds	s17, [pc, #96]
  59042c:	e2833004 	add	r3, r3, #4	; 0x4
  590430:	ee766a88 	fadds	s13, s13, s16
  590434:	edd37a00 	flds	s15, [r3]
  590438:	e28d00ac 	add	r0, sp, #172	; 0xac
  59043c:	e28d3f43 	add	r3, sp, #268	; 0x10c
  590440:	ee181a90 	fmrs	r1, s17
  590444:	e3a02f5a 	mov	r2, #360	; 0x168
  590448:	e3e0c000 	mvn	ip, #0	; 0x0
  59044c:	e5cdc10f 	strb	ip, [sp, #271]
  590450:	e5cdc10c 	strb	ip, [sp, #268]
  590454:	e5cdc10d 	strb	ip, [sp, #269]
  590458:	e5cdc10e 	strb	ip, [sp, #270]
  59045c:	ee377a08 	fadds	s14, s14, s16
  590460:	edcd6a2b 	fsts	s13, [sp, #172]
  590464:	ee777aa8 	fadds	s15, s15, s17
  590468:	ed8d7a2c 	fsts	s14, [sp, #176]
  59046c:	edcd7a2d 	fsts	s15, [sp, #180]
  590470:	ebf88ab1 	bl	3b2f3c <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  590474:	e59439c0 	ldr	r3, [r4, #2496]
  590478:	e3530000 	cmp	r3, #0	; 0x0
  59047c:	0affff24 	beq	590114 <_ZN9Character5debugEv+0x1c>
  590480:	ea000006 	b	5904a0 <_ZN9Character5debugEv+0x3a8>
  590484:	43960000 	.word	0x43960000
  590488:	42c80000 	.word	0x42c80000
  59048c:	00000000 	.word	0x00000000
  590490:	42480000 	.word	0x42480000
  590494:	0079978c 	.word	0x0079978c
  590498:	007bf374 	.word	0x007bf374
  59049c:	007997c0 	.word	0x007997c0
  5904a0:	e28d60a0 	add	r6, sp, #160	; 0xa0
  5904a4:	e5943000 	ldr	r3, [r4]
  5904a8:	e1a01004 	mov	r1, r4
  5904ac:	e1a00006 	mov	r0, r6
  5904b0:	e1a0e00f 	mov	lr, pc
  5904b4:	e593f06c 	ldr	pc, [r3, #108]
  5904b8:	e28da088 	add	sl, sp, #136	; 0x88
  5904bc:	e28d2094 	add	r2, sp, #148	; 0x94
  5904c0:	e1a01006 	mov	r1, r6
  5904c4:	e1a00005 	mov	r0, r5
  5904c8:	ed8d8a25 	fsts	s16, [sp, #148]
  5904cc:	ed8d8a26 	fsts	s16, [sp, #152]
  5904d0:	edcd8a27 	fsts	s17, [sp, #156]
  5904d4:	ebf990af 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  5904d8:	e5943000 	ldr	r3, [r4]
  5904dc:	e1a0000a 	mov	r0, sl
  5904e0:	e1a01004 	mov	r1, r4
  5904e4:	e1a0e00f 	mov	lr, pc
  5904e8:	e593f06c 	ldr	pc, [r3, #108]
  5904ec:	e28d807c 	add	r8, sp, #124	; 0x7c
  5904f0:	e2841d26 	add	r1, r4, #2432	; 0x980
  5904f4:	e3002000 	movw	r2, #0	; 0x0
  5904f8:	e28d7070 	add	r7, sp, #112	; 0x70
  5904fc:	e1a00008 	mov	r0, r8
  590500:	e281100c 	add	r1, r1, #12	; 0xc
  590504:	e344247a 	movt	r2, #17530	; 0x447a
  590508:	ebf990cb 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  59050c:	e28d6058 	add	r6, sp, #88	; 0x58
  590510:	e1a0100a 	mov	r1, sl
  590514:	e1a02008 	mov	r2, r8
  590518:	e1a00007 	mov	r0, r7
  59051c:	e28da028 	add	sl, sp, #40	; 0x28
  590520:	ebf9909c 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  590524:	e1a01007 	mov	r1, r7
  590528:	e28d2064 	add	r2, sp, #100	; 0x64
  59052c:	e1a00006 	mov	r0, r6
  590530:	e28d704c 	add	r7, sp, #76	; 0x4c
  590534:	ed8d8a19 	fsts	s16, [sp, #100]
  590538:	ed8d8a1a 	fsts	s16, [sp, #104]
  59053c:	edcd8a1b 	fsts	s17, [sp, #108]
  590540:	ebf99094 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  590544:	e1a00005 	mov	r0, r5
  590548:	e1a01006 	mov	r1, r6
  59054c:	e3e02000 	mvn	r2, #0	; 0x0
  590550:	ebf88bab 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  590554:	e5943000 	ldr	r3, [r4]
  590558:	e1a00007 	mov	r0, r7
  59055c:	e1a01004 	mov	r1, r4
  590560:	e1a0e00f 	mov	lr, pc
  590564:	e593f06c 	ldr	pc, [r3, #108]
  590568:	e28d2040 	add	r2, sp, #64	; 0x40
  59056c:	e1a01007 	mov	r1, r7
  590570:	e1a00006 	mov	r0, r6
  590574:	ed8d8a10 	fsts	s16, [sp, #64]
  590578:	ed8d8a11 	fsts	s16, [sp, #68]
  59057c:	edcd8a12 	fsts	s17, [sp, #72]
  590580:	ebf99084 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  590584:	e5943000 	ldr	r3, [r4]
  590588:	e1a0000a 	mov	r0, sl
  59058c:	e1a01004 	mov	r1, r4
  590590:	e28d801c 	add	r8, sp, #28	; 0x1c
  590594:	e1a0e00f 	mov	lr, pc
  590598:	e593f06c 	ldr	pc, [r3, #108]
  59059c:	e2841e99 	add	r1, r4, #2448	; 0x990
  5905a0:	e3002000 	movw	r2, #0	; 0x0
  5905a4:	e28d7010 	add	r7, sp, #16	; 0x10
  5905a8:	e1a00008 	mov	r0, r8
  5905ac:	e2811008 	add	r1, r1, #8	; 0x8
  5905b0:	e344247a 	movt	r2, #17530	; 0x447a
  5905b4:	ebf990a0 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  5905b8:	e1a0100a 	mov	r1, sl
  5905bc:	e1a02008 	mov	r2, r8
  5905c0:	e1a00007 	mov	r0, r7
  5905c4:	ebf99073 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  5905c8:	e1a01007 	mov	r1, r7
  5905cc:	e28d2004 	add	r2, sp, #4	; 0x4
  5905d0:	e1a00005 	mov	r0, r5
  5905d4:	ed8d8a02 	fsts	s16, [sp, #8]
  5905d8:	edcd8a03 	fsts	s17, [sp, #12]
  5905dc:	ed8d8a01 	fsts	s16, [sp, #4]
  5905e0:	ebf9906c 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  5905e4:	e1a00006 	mov	r0, r6
  5905e8:	e1a01005 	mov	r1, r5
  5905ec:	e3e02000 	mvn	r2, #0	; 0x0
  5905f0:	ebf88b83 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  5905f4:	eafffec6 	b	590114 <_ZN9Character5debugEv+0x1c>
  5905f8:	e51f016c 	ldr	r0, [pc, #-364]	; 590494 <_ZN9Character5debugEv+0x39c>
  5905fc:	e3a010a6 	mov	r1, #166	; 0xa6
  590600:	e51f2170 	ldr	r2, [pc, #-368]	; 590498 <_ZN9Character5debugEv+0x3a0>
  590604:	e51f3170 	ldr	r3, [pc, #-368]	; 59049c <_ZN9Character5debugEv+0x3a4>
  590608:	e08f0000 	add	r0, pc, r0
  59060c:	e08f2002 	add	r2, pc, r2
  590610:	e08f3003 	add	r3, pc, r3
  590614:	ebf78359 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  590618:	e5943024 	ldr	r3, [r4, #36]
  59061c:	eafffee9 	b	5901c8 <_ZN9Character5debugEv+0xd0>

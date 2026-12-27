/* _ZN7Vehicle10CreateBodyEv
 * Vehicle::CreateBody()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12149
 * Address: 0x0061f110  Size: 0x908
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 12149
 * Status: analysis listing
 */

0061f110 <_ZN7Vehicle10CreateBodyEv>:
  61f110:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  61f114:	ed2d8b0c 	vstmdb	sp!, {d8-d13}
  61f118:	e59f61ac 	ldr	r6, [pc, #428]	; 61f2cc <_ZN7Vehicle10CreateBodyEv+0x1bc>
  61f11c:	e59f31ac 	ldr	r3, [pc, #428]	; 61f2d0 <_ZN7Vehicle10CreateBodyEv+0x1c0>
  61f120:	e1a04000 	mov	r4, r0
  61f124:	e08f6006 	add	r6, pc, r6
  61f128:	e5900024 	ldr	r0, [r0, #36]
  61f12c:	e24ddfa7 	sub	sp, sp, #668	; 0x29c
  61f130:	e7963003 	ldr	r3, [r6, r3]
  61f134:	e3500000 	cmp	r0, #0	; 0x0
  61f138:	e5935000 	ldr	r5, [r3]
  61f13c:	0a000024 	beq	61f1d4 <_ZN7Vehicle10CreateBodyEv+0xc4>
  61f140:	e5903000 	ldr	r3, [r0]
  61f144:	eddf7a66 	flds	s15, [pc, #408]
  61f148:	e28d1fa1 	add	r1, sp, #644	; 0x284
  61f14c:	e59330a8 	ldr	r3, [r3, #168]
  61f150:	edcd7aa3 	fsts	s15, [sp, #652]
  61f154:	edcd7aa1 	fsts	s15, [sp, #644]
  61f158:	edcd7aa2 	fsts	s15, [sp, #648]
  61f15c:	e12fff33 	blx	r3
  61f160:	e5940024 	ldr	r0, [r4, #36]
  61f164:	e3500000 	cmp	r0, #0	; 0x0
  61f168:	0a0001ed 	beq	61f924 <_ZN7Vehicle10CreateBodyEv+0x814>
  61f16c:	eef77a00 	fconsts	s15, #112
  61f170:	e5903000 	ldr	r3, [r0]
  61f174:	e28d1f9e 	add	r1, sp, #632	; 0x278
  61f178:	e5933098 	ldr	r3, [r3, #152]
  61f17c:	edcd7aa0 	fsts	s15, [sp, #640]
  61f180:	edcd7a9e 	fsts	s15, [sp, #632]
  61f184:	edcd7a9f 	fsts	s15, [sp, #636]
  61f188:	e12fff33 	blx	r3
  61f18c:	e5940024 	ldr	r0, [r4, #36]
  61f190:	e3500000 	cmp	r0, #0	; 0x0
  61f194:	0a0001ec 	beq	61f94c <_ZN7Vehicle10CreateBodyEv+0x83c>
  61f198:	e5903000 	ldr	r3, [r0]
  61f19c:	eddf7a50 	flds	s15, [pc, #320]
  61f1a0:	e28d1f8e 	add	r1, sp, #568	; 0x238
  61f1a4:	e59330a0 	ldr	r3, [r3, #160]
  61f1a8:	edcd7a90 	fsts	s15, [sp, #576]
  61f1ac:	edcd7a8e 	fsts	s15, [sp, #568]
  61f1b0:	edcd7a8f 	fsts	s15, [sp, #572]
  61f1b4:	eef77a00 	fconsts	s15, #112
  61f1b8:	edcd7a91 	fsts	s15, [sp, #580]
  61f1bc:	e12fff33 	blx	r3
  61f1c0:	e5940024 	ldr	r0, [r4, #36]
  61f1c4:	e3500000 	cmp	r0, #0	; 0x0
  61f1c8:	0a0001cb 	beq	61f8fc <_ZN7Vehicle10CreateBodyEv+0x7ec>
  61f1cc:	e3a01001 	mov	r1, #1	; 0x1
  61f1d0:	eb01e6ca 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  61f1d4:	e594309c 	ldr	r3, [r4, #156]
  61f1d8:	e3a07001 	mov	r7, #1	; 0x1
  61f1dc:	e3a08000 	mov	r8, #0	; 0x0
  61f1e0:	e3530000 	cmp	r3, #0	; 0x0
  61f1e4:	059430dc 	ldreq	r3, [r4, #220]
  61f1e8:	e1a00003 	mov	r0, r3
  61f1ec:	e5933000 	ldr	r3, [r3]
  61f1f0:	e1a0e00f 	mov	lr, pc
  61f1f4:	e593f044 	ldr	pc, [r3, #68]
  61f1f8:	ed9f7a3b 	flds	s14, [pc, #236]
  61f1fc:	e28d1f41 	add	r1, sp, #260	; 0x104
  61f200:	e3a03002 	mov	r3, #2	; 0x2
  61f204:	edd06a02 	flds	s13, [r0, #8]
  61f208:	edd07a05 	flds	s15, [r0, #20]
  61f20c:	eec69a87 	fdivs	s19, s13, s14
  61f210:	ed90ca00 	flds	s24, [r0]
  61f214:	edd0ba01 	flds	s23, [r0, #4]
  61f218:	ed908a03 	flds	s16, [r0, #12]
  61f21c:	ed90ba04 	flds	s22, [r0, #16]
  61f220:	e1a00005 	mov	r0, r5
  61f224:	e58d3104 	str	r3, [sp, #260]
  61f228:	e58d8130 	str	r8, [sp, #304]
  61f22c:	e5cd7128 	strb	r7, [sp, #296]
  61f230:	e5cd7129 	strb	r7, [sp, #297]
  61f234:	e5cd812a 	strb	r8, [sp, #298]
  61f238:	e5cd712c 	strb	r7, [sp, #300]
  61f23c:	e5cd712b 	strb	r7, [sp, #299]
  61f240:	ee879a87 	fdivs	s18, s15, s14
  61f244:	eddf7a26 	flds	s15, [pc, #152]
  61f248:	edcd7a49 	fsts	s15, [sp, #292]
  61f24c:	edcd7a42 	fsts	s15, [sp, #264]
  61f250:	edcd7a43 	fsts	s15, [sp, #268]
  61f254:	edcd7a44 	fsts	s15, [sp, #272]
  61f258:	edcd7a45 	fsts	s15, [sp, #276]
  61f25c:	edcd7a46 	fsts	s15, [sp, #280]
  61f260:	edcd7a47 	fsts	s15, [sp, #284]
  61f264:	edcd7a48 	fsts	s15, [sp, #288]
  61f268:	edcd9a4e 	fsts	s19, [sp, #312]
  61f26c:	eef77a00 	fconsts	s15, #112
  61f270:	ed8d9a4f 	fsts	s18, [sp, #316]
  61f274:	edcd7a4d 	fsts	s15, [sp, #308]
  61f278:	eb0d329f 	bl	96bcfc <_ZN7b2World10CreateBodyEPK9b2BodyDef>
  61f27c:	e59f1050 	ldr	r1, [pc, #80]	; 61f2d4 <_ZN7Vehicle10CreateBodyEv+0x1c4>
  61f280:	e30028e8 	movw	r2, #2280	; 0x8e8
  61f284:	e1a03007 	mov	r3, r7
  61f288:	e08f1001 	add	r1, pc, r1
  61f28c:	e5840184 	str	r0, [r4, #388]
  61f290:	e58080a4 	str	r8, [r0, #164]
  61f294:	e3a000a0 	mov	r0, #160	; 0xa0
  61f298:	ebf5b403 	bl	38c2ac <_Z11CustomAllocjPKcii>
  61f29c:	e59412dc 	ldr	r1, [r4, #732]
  61f2a0:	e1a03007 	mov	r3, r7
  61f2a4:	e5942184 	ldr	r2, [r4, #388]
  61f2a8:	e0811007 	add	r1, r1, r7
  61f2ac:	e1a05000 	mov	r5, r0
  61f2b0:	ebf6de23 	bl	3d6b44 <_ZN16PhysicAttributesC1EiP6b2Bodyb>
  61f2b4:	e59432dc 	ldr	r3, [r4, #732]
  61f2b8:	e584502c 	str	r5, [r4, #44]
  61f2bc:	e1530008 	cmp	r3, r8
  61f2c0:	da000014 	ble	61f318 <_ZN7Vehicle10CreateBodyEv+0x208>
  61f2c4:	e1a00005 	mov	r0, r5
  61f2c8:	ea00000b 	b	61f2fc <_ZN7Vehicle10CreateBodyEv+0x1ec>
  61f2cc:	00866380 	.word	0x00866380
  61f2d0:	0000192c 	.word	0x0000192c
  61f2d4:	00735fc0 	.word	0x00735fc0
  61f2d8:	00001828 	.word	0x00001828
  61f2dc:	000026a0 	.word	0x000026a0
  61f2e0:	0000084c 	.word	0x0000084c
  61f2e4:	00000000 	.word	0x00000000
  61f2e8:	3e4ccccd 	.word	0x3e4ccccd
  61f2ec:	42c80000 	.word	0x42c80000
  61f2f0:	43480000 	.word	0x43480000
  61f2f4:	3c23d70a 	.word	0x3c23d70a
  61f2f8:	e594002c 	ldr	r0, [r4, #44]
  61f2fc:	e2888001 	add	r8, r8, #1	; 0x1
  61f300:	e3a02001 	mov	r2, #1	; 0x1
  61f304:	e1a01008 	mov	r1, r8
  61f308:	ebf7076a 	bl	3e10b8 <_ZN16PhysicAttributes13SetIsOnGroundEib>
  61f30c:	e59432dc 	ldr	r3, [r4, #732]
  61f310:	e1530008 	cmp	r3, r8
  61f314:	cafffff7 	bgt	61f2f8 <_ZN7Vehicle10CreateBodyEv+0x1e8>
  61f318:	ed5f7a0d 	flds	s15, [pc, #-52]
  61f31c:	eec88a27 	fdivs	s17, s16, s15
  61f320:	e51f1050 	ldr	r1, [pc, #-80]	; 61f2d8 <_ZN7Vehicle10CreateBodyEv+0x1c8>
  61f324:	e28d2d07 	add	r2, sp, #448	; 0x1c0
  61f328:	e51f7054 	ldr	r7, [pc, #-84]	; 61f2dc <_ZN7Vehicle10CreateBodyEv+0x1cc>
  61f32c:	e28dbc01 	add	fp, sp, #256	; 0x100
  61f330:	e28d508c 	add	r5, sp, #140	; 0x8c
  61f334:	e28d3e1a 	add	r3, sp, #416	; 0x1a0
  61f338:	e7968001 	ldr	r8, [r6, r1]
  61f33c:	e1a00005 	mov	r0, r5
  61f340:	e796e007 	ldr	lr, [r6, r7]
  61f344:	e3a0c000 	mov	ip, #0	; 0x0
  61f348:	e2888008 	add	r8, r8, #8	; 0x8
  61f34c:	ed1f7a1b 	flds	s14, [pc, #-108]
  61f350:	e28ee008 	add	lr, lr, #8	; 0x8
  61f354:	ee8baa27 	fdivs	s20, s22, s15
  61f358:	eecbaaa7 	fdivs	s21, s23, s15
  61f35c:	ee3aaa68 	fsubs	s20, s20, s17
  61f360:	ee78aaaa 	fadds	s21, s17, s21
  61f364:	eef4aaca 	fcmpes	s21, s20
  61f368:	eef1fa10 	fmstat
  61f36c:	cef07a6a 	fcpysgt	s15, s21
  61f370:	cef0aa4a 	fcpysgt	s21, s20
  61f374:	ceb0aa67 	fcpysgt	s20, s15
  61f378:	ee388a4c 	fsubs	s16, s16, s24
  61f37c:	ee3bda6b 	fsubs	s26, s22, s23
  61f380:	ed848acb 	fsts	s16, [r4, #812]
  61f384:	ed1f8a2a 	flds	s16, [pc, #-168]
  61f388:	ee7ada6a 	fsubs	s27, s20, s21
  61f38c:	ed84daca 	fsts	s26, [r4, #808]
  61f390:	e58d1004 	str	r1, [sp, #4]
  61f394:	e1a01002 	mov	r1, r2
  61f398:	e58d200c 	str	r2, [sp, #12]
  61f39c:	e3a02004 	mov	r2, #4	; 0x4
  61f3a0:	e1cbcfbe 	strh	ip, [fp, #254]
  61f3a4:	ed8d7a7b 	fsts	s14, [sp, #492]
  61f3a8:	e58d3008 	str	r3, [sp, #8]
  61f3ac:	ed1f7a30 	flds	s14, [pc, #-192]
  61f3b0:	e58dc100 	str	ip, [sp, #256]
  61f3b4:	ed8d7a25 	fsts	s14, [sp, #148]
  61f3b8:	e58dc1e4 	str	ip, [sp, #484]
  61f3bc:	ed8d8a7c 	fsts	s16, [sp, #496]
  61f3c0:	e58dc1e8 	str	ip, [sp, #488]
  61f3c4:	ed8d8a7d 	fsts	s16, [sp, #500]
  61f3c8:	e5cdc1f8 	strb	ip, [sp, #504]
  61f3cc:	ed8d8a26 	fsts	s16, [sp, #152]
  61f3d0:	e58de1e0 	str	lr, [sp, #480]
  61f3d4:	ed8d8a27 	fsts	s16, [sp, #156]
  61f3d8:	eef17a68 	fnegs	s15, s17
  61f3dc:	e3a0e001 	mov	lr, #1	; 0x1
  61f3e0:	e58d808c 	str	r8, [sp, #140]
  61f3e4:	ed8d9a68 	fsts	s18, [sp, #416]
  61f3e8:	e58de090 	str	lr, [sp, #144]
  61f3ec:	e3e08000 	mvn	r8, #0	; 0x0
  61f3f0:	ed8d9a69 	fsts	s18, [sp, #420]
  61f3f4:	e1cb8fbc 	strh	r8, [fp, #252]
  61f3f8:	edcd7a76 	fsts	s15, [sp, #472]
  61f3fc:	edcdaa71 	fsts	s21, [sp, #452]
  61f400:	e1cbefba 	strh	lr, [fp, #250]
  61f404:	edcd7a70 	fsts	s15, [sp, #448]
  61f408:	edcd8a72 	fsts	s17, [sp, #456]
  61f40c:	edcdaa73 	fsts	s21, [sp, #460]
  61f410:	edcd8a74 	fsts	s17, [sp, #464]
  61f414:	ed8daa75 	fsts	s20, [sp, #468]
  61f418:	ed8daa77 	fsts	s20, [sp, #476]
  61f41c:	ed8d9a6a 	fsts	s18, [sp, #424]
  61f420:	ed8d9a6b 	fsts	s18, [sp, #428]
  61f424:	edcd9a6c 	fsts	s19, [sp, #432]
  61f428:	edcd9a6d 	fsts	s19, [sp, #436]
  61f42c:	edcd9a6e 	fsts	s19, [sp, #440]
  61f430:	edcd9a6f 	fsts	s19, [sp, #444]
  61f434:	eb0d23e9 	bl	9683e0 <_ZN14b2PolygonShape3SetEPK6b2Vec2iPKf>
  61f438:	ee887aad 	fdivs	s14, s17, s27
  61f43c:	e594302c 	ldr	r3, [r4, #44]
  61f440:	e28dec01 	add	lr, sp, #256	; 0x100
  61f444:	e3a0c008 	mov	ip, #8	; 0x8
  61f448:	ed8d8a7c 	fsts	s16, [sp, #496]
  61f44c:	e1cecfba 	strh	ip, [lr, #250]
  61f450:	e1ce8fbc 	strh	r8, [lr, #252]
  61f454:	eef67a00 	fconsts	s15, #96
  61f458:	ee677a27 	fmuls	s15, s14, s15
  61f45c:	eeb77a00 	fconsts	s14, #112
  61f460:	eef47ac7 	fcmpes	s15, s14
  61f464:	ed8d7a7d 	fsts	s14, [sp, #500]
  61f468:	e5933000 	ldr	r3, [r3]
  61f46c:	e58d51e4 	str	r5, [sp, #484]
  61f470:	e2833001 	add	r3, r3, #1	; 0x1
  61f474:	e1ce3fbe 	strh	r3, [lr, #254]
  61f478:	eef1fa10 	fmstat
  61f47c:	cef07a47 	fcpysgt	s15, s14
  61f480:	ca000003 	bgt	61f494 <_ZN7Vehicle10CreateBodyEv+0x384>
  61f484:	eebf7a00 	fconsts	s14, #240
  61f488:	eef47a47 	fcmps	s15, s14
  61f48c:	eef1fa10 	fmstat
  61f490:	4ef07a47 	fcpysmi	s15, s14
  61f494:	eeb76ae7 	fcvtds	d6, s15
  61f498:	e51f91c0 	ldr	r9, [pc, #-448]	; 61f2e0 <_ZN7Vehicle10CreateBodyEv+0x1d0>
  61f49c:	e28dbf7e 	add	fp, sp, #504	; 0x1f8
  61f4a0:	e3a05000 	mov	r5, #0	; 0x0
  61f4a4:	e28bb002 	add	fp, fp, #2	; 0x2
  61f4a8:	ed1f8a73 	flds	s16, [pc, #-460]
  61f4ac:	ed1fba73 	flds	s22, [pc, #-460]
  61f4b0:	ed5fca73 	flds	s25, [pc, #-460]
  61f4b4:	e1a0a005 	mov	sl, r5
  61f4b8:	ec510b16 	vmov	r0, r1, d6
  61f4bc:	ebf545c9 	bl	370be8 <_ZN3glf11GlobalsBaseD1Ev-0x960>
  61f4c0:	e28dcc01 	add	ip, sp, #256	; 0x100
  61f4c4:	e7968007 	ldr	r8, [r6, r7]
  61f4c8:	edddba7d 	flds	s23, [sp, #500]
  61f4cc:	e7969009 	ldr	r9, [r6, r9]
  61f4d0:	ed9dca7c 	flds	s24, [sp, #496]
  61f4d4:	e3a07001 	mov	r7, #1	; 0x1
  61f4d8:	e1cc59be 	strh	r5, [ip, #158]
  61f4dc:	e2888008 	add	r8, r8, #8	; 0x8
  61f4e0:	e58d5184 	str	r5, [sp, #388]
  61f4e4:	e2899008 	add	r9, r9, #8	; 0x8
  61f4e8:	e58d5188 	str	r5, [sp, #392]
  61f4ec:	e1cc79ba 	strh	r7, [ip, #154]
  61f4f0:	e28de014 	add	lr, sp, #20	; 0x14
  61f4f4:	e5cd5198 	strb	r5, [sp, #408]
  61f4f8:	ed8d8a89 	fsts	s16, [sp, #548]
  61f4fc:	e58de000 	str	lr, [sp]
  61f500:	ed8d8a8a 	fsts	s16, [sp, #552]
  61f504:	e58d921c 	str	r9, [sp, #540]
  61f508:	ed8d8a8b 	fsts	s16, [sp, #556]
  61f50c:	e58d5220 	str	r5, [sp, #544]
  61f510:	edcdba65 	fsts	s23, [sp, #404]
  61f514:	e3a02006 	mov	r2, #6	; 0x6
  61f518:	e3e03000 	mvn	r3, #0	; 0x0
  61f51c:	e58d8180 	str	r8, [sp, #384]
  61f520:	ed8dba63 	fsts	s22, [sp, #396]
  61f524:	e1cc39bc 	strh	r3, [ip, #156]
  61f528:	ed8dca64 	fsts	s24, [sp, #400]
  61f52c:	ec410b16 	vmov	d6, r0, r1
  61f530:	eef77bc6 	fcvtsd	s15, d6
  61f534:	e28d0f66 	add	r0, sp, #408	; 0x198
  61f538:	e1a0100b 	mov	r1, fp
  61f53c:	e2800002 	add	r0, r0, #2	; 0x2
  61f540:	ee173a90 	fmrs	r3, s15
  61f544:	e58436fc 	str	r3, [r4, #1788]
  61f548:	ebf54699 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  61f54c:	e30feee2 	movw	lr, #65250	; 0xfee2
  61f550:	e30f3ee6 	movw	r3, #65254	; 0xfee6
  61f554:	e30fcee4 	movw	ip, #65252	; 0xfee4
  61f558:	e34fcfff 	movt	ip, #65535	; 0xffff
  61f55c:	e1a0100b 	mov	r1, fp
  61f560:	e34fefff 	movt	lr, #65535	; 0xffff
  61f564:	e28dbfa6 	add	fp, sp, #664	; 0x298
  61f568:	e34f3fff 	movt	r3, #65535	; 0xffff
  61f56c:	e28d0f5f 	add	r0, sp, #380	; 0x17c
  61f570:	e18b70be 	strh	r7, [fp, lr]
  61f574:	e3a02006 	mov	r2, #6	; 0x6
  61f578:	e18b50b3 	strh	r5, [fp, r3]
  61f57c:	e3e0e000 	mvn	lr, #0	; 0x0
  61f580:	e2400002 	sub	r0, r0, #2	; 0x2
  61f584:	e18be0bc 	strh	lr, [fp, ip]
  61f588:	e28d3f87 	add	r3, sp, #540	; 0x21c
  61f58c:	e58d9200 	str	r9, [sp, #512]
  61f590:	e58d3184 	str	r3, [sp, #388]
  61f594:	edcdba5d 	fsts	s23, [sp, #372]
  61f598:	ed8d8a8a 	fsts	s16, [sp, #552]
  61f59c:	e58d5164 	str	r5, [sp, #356]
  61f5a0:	e58d5168 	str	r5, [sp, #360]
  61f5a4:	ed8d8a82 	fsts	s16, [sp, #520]
  61f5a8:	e5cd5178 	strb	r5, [sp, #376]
  61f5ac:	ed8d8a83 	fsts	s16, [sp, #524]
  61f5b0:	e58d5204 	str	r5, [sp, #516]
  61f5b4:	ed8d8a84 	fsts	s16, [sp, #528]
  61f5b8:	ed8daa8b 	fsts	s20, [sp, #556]
  61f5bc:	ed8dca5c 	fsts	s24, [sp, #368]
  61f5c0:	edcd8a89 	fsts	s17, [sp, #548]
  61f5c4:	edcd9a8c 	fsts	s19, [sp, #560]
  61f5c8:	ed8d9a8d 	fsts	s18, [sp, #564]
  61f5cc:	e58d8160 	str	r8, [sp, #352]
  61f5d0:	ed8dba5b 	fsts	s22, [sp, #364]
  61f5d4:	ed5fbabb 	flds	s23, [pc, #-748]
  61f5d8:	ebf54675 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  61f5dc:	ee3dda2b 	fadds	s26, s26, s23
  61f5e0:	ed5f7abd 	flds	s15, [pc, #-756]
  61f5e4:	edcd7a07 	fsts	s15, [sp, #28]
  61f5e8:	e59d1004 	ldr	r1, [sp, #4]
  61f5ec:	e30feec2 	movw	lr, #65218	; 0xfec2
  61f5f0:	e30fcec6 	movw	ip, #65222	; 0xfec6
  61f5f4:	e28dbfa6 	add	fp, sp, #664	; 0x298
  61f5f8:	e34fefff 	movt	lr, #65535	; 0xffff
  61f5fc:	e34fcfff 	movt	ip, #65535	; 0xffff
  61f600:	e7969001 	ldr	r9, [r6, r1]
  61f604:	e30f6ec4 	movw	r6, #65220	; 0xfec4
  61f608:	e34f6fff 	movt	r6, #65535	; 0xffff
  61f60c:	e18b50bc 	strh	r5, [fp, ip]
  61f610:	e18b70be 	strh	r7, [fp, lr]
  61f614:	e3e0e000 	mvn	lr, #0	; 0x0
  61f618:	e18be0b6 	strh	lr, [fp, r6]
  61f61c:	e3a02004 	mov	r2, #4	; 0x4
  61f620:	e59d3008 	ldr	r3, [sp, #8]
  61f624:	e28dcc02 	add	ip, sp, #512	; 0x200
  61f628:	eefe7a00 	fconsts	s15, #224
  61f62c:	e59d100c 	ldr	r1, [sp, #12]
  61f630:	e59d0000 	ldr	r0, [sp]
  61f634:	ed8d8a83 	fsts	s16, [sp, #524]
  61f638:	e58dc164 	str	ip, [sp, #356]
  61f63c:	ed8d8a54 	fsts	s16, [sp, #336]
  61f640:	e5cd5158 	strb	r5, [sp, #344]
  61f644:	ed8d8a55 	fsts	s16, [sp, #340]
  61f648:	e58d5088 	str	r5, [sp, #136]
  61f64c:	ed8d8a08 	fsts	s16, [sp, #32]
  61f650:	e58d5144 	str	r5, [sp, #324]
  61f654:	ed8d8a09 	fsts	s16, [sp, #36]
  61f658:	e58d5148 	str	r5, [sp, #328]
  61f65c:	edcdaa84 	fsts	s21, [sp, #528]
  61f660:	e2899008 	add	r9, r9, #8	; 0x8
  61f664:	e58d8140 	str	r8, [sp, #320]
  61f668:	e58d9014 	str	r9, [sp, #20]
  61f66c:	ed8dba53 	fsts	s22, [sp, #332]
  61f670:	e58d7018 	str	r7, [sp, #24]
  61f674:	edcd8a82 	fsts	s17, [sp, #520]
  61f678:	ee6d7a27 	fmuls	s15, s26, s15
  61f67c:	edcd9a85 	fsts	s19, [sp, #532]
  61f680:	ed8d9a86 	fsts	s18, [sp, #536]
  61f684:	ed8d9a68 	fsts	s18, [sp, #416]
  61f688:	ed8d9a69 	fsts	s18, [sp, #420]
  61f68c:	eec76aac 	fdivs	s13, s15, s25
  61f690:	eef07a00 	fconsts	s15, #0
  61f694:	ee367aa7 	fadds	s14, s13, s15
  61f698:	ee767ae7 	fsubs	s15, s13, s15
  61f69c:	ed8d7a77 	fsts	s14, [sp, #476]
  61f6a0:	ed8d7a75 	fsts	s14, [sp, #468]
  61f6a4:	edcd7a73 	fsts	s15, [sp, #460]
  61f6a8:	ee387a68 	fsubs	s14, s16, s17
  61f6ac:	edcd7a71 	fsts	s15, [sp, #452]
  61f6b0:	ee787a88 	fadds	s15, s17, s16
  61f6b4:	ed8d7a76 	fsts	s14, [sp, #472]
  61f6b8:	ed8d7a70 	fsts	s14, [sp, #448]
  61f6bc:	ed8d9a6a 	fsts	s18, [sp, #424]
  61f6c0:	ed8d9a6b 	fsts	s18, [sp, #428]
  61f6c4:	edcd9a6f 	fsts	s19, [sp, #444]
  61f6c8:	edcd9a6c 	fsts	s19, [sp, #432]
  61f6cc:	edcd9a6d 	fsts	s19, [sp, #436]
  61f6d0:	edcd9a6e 	fsts	s19, [sp, #440]
  61f6d4:	edcd7a74 	fsts	s15, [sp, #464]
  61f6d8:	edcd7a72 	fsts	s15, [sp, #456]
  61f6dc:	eb0d233f 	bl	9683e0 <_ZN14b2PolygonShape3SetEPK6b2Vec2iPKf>
  61f6e0:	e59d3000 	ldr	r3, [sp]
  61f6e4:	e5940184 	ldr	r0, [r4, #388]
  61f6e8:	e28d1d06 	add	r1, sp, #384	; 0x180
  61f6ec:	e3a02001 	mov	r2, #1	; 0x1
  61f6f0:	ed8d8a55 	fsts	s16, [sp, #340]
  61f6f4:	e5cd2158 	strb	r2, [sp, #344]
  61f6f8:	e58d3144 	str	r3, [sp, #324]
  61f6fc:	eb0d2878 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  61f700:	e28d1e16 	add	r1, sp, #352	; 0x160
  61f704:	e5940184 	ldr	r0, [r4, #388]
  61f708:	eb0d2875 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  61f70c:	e28d1d05 	add	r1, sp, #320	; 0x140
  61f710:	e5940184 	ldr	r0, [r4, #388]
  61f714:	eb0d2872 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  61f718:	e5943000 	ldr	r3, [r4]
  61f71c:	e28d0f9b 	add	r0, sp, #620	; 0x26c
  61f720:	e1a01004 	mov	r1, r4
  61f724:	e5945184 	ldr	r5, [r4, #388]
  61f728:	e1a0e00f 	mov	lr, pc
  61f72c:	e593f06c 	ldr	pc, [r3, #108]
  61f730:	e5943024 	ldr	r3, [r4, #36]
  61f734:	eddd7a9d 	flds	s15, [sp, #628]
  61f738:	ee878aac 	fdivs	s16, s15, s25
  61f73c:	e3530000 	cmp	r3, #0	; 0x0
  61f740:	0a000099 	beq	61f9ac <_ZN7Vehicle10CreateBodyEv+0x89c>
  61f744:	e1a00003 	mov	r0, r3
  61f748:	e5933000 	ldr	r3, [r3]
  61f74c:	e1a0e00f 	mov	lr, pc
  61f750:	e593f050 	ldr	pc, [r3, #80]
  61f754:	e28d2e26 	add	r2, sp, #608	; 0x260
  61f758:	ee181a10 	fmrs	r1, s16
  61f75c:	eddf9a9c 	flds	s19, [pc, #624]
  61f760:	ed9f9a9c 	flds	s18, [pc, #624]
  61f764:	e1a03000 	mov	r3, r0
  61f768:	e1a00005 	mov	r0, r5
  61f76c:	edd36a08 	flds	s13, [r3, #32]
  61f770:	ed937a09 	flds	s14, [r3, #36]
  61f774:	edd37a0a 	flds	s15, [r3, #40]
  61f778:	edcd6a98 	fsts	s13, [sp, #608]
  61f77c:	ed8d7a99 	fsts	s14, [sp, #612]
  61f780:	edcd7a9a 	fsts	s15, [sp, #616]
  61f784:	eb0d29d7 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  61f788:	e28d0f95 	add	r0, sp, #596	; 0x254
  61f78c:	e1a01004 	mov	r1, r4
  61f790:	e5943000 	ldr	r3, [r4]
  61f794:	e5945184 	ldr	r5, [r4, #388]
  61f798:	e1a0e00f 	mov	lr, pc
  61f79c:	e593f06c 	ldr	pc, [r3, #108]
  61f7a0:	e5943000 	ldr	r3, [r4]
  61f7a4:	e28d0f92 	add	r0, sp, #584	; 0x248
  61f7a8:	e1a01004 	mov	r1, r4
  61f7ac:	eddd7a95 	flds	s15, [sp, #596]
  61f7b0:	ee878aa9 	fdivs	s16, s15, s19
  61f7b4:	e1a0e00f 	mov	lr, pc
  61f7b8:	e593f06c 	ldr	pc, [r3, #108]
  61f7bc:	eddd7a93 	flds	s15, [sp, #588]
  61f7c0:	edd46ab4 	flds	s13, [r4, #720]
  61f7c4:	ed9f7a84 	flds	s14, [pc, #528]
  61f7c8:	e1a00005 	mov	r0, r5
  61f7cc:	e28d1e29 	add	r1, sp, #656	; 0x290
  61f7d0:	eec77aa9 	fdivs	s15, s15, s19
  61f7d4:	ed8d8aa4 	fsts	s16, [sp, #656]
  61f7d8:	ee266a87 	fmuls	s12, s13, s14
  61f7dc:	edcd7aa5 	fsts	s15, [sp, #660]
  61f7e0:	ee162a10 	fmrs	r2, s12
  61f7e4:	eb0d2a1d 	bl	96a060 <_ZN6b2Body12SetTransformERK6b2Vec2f>
  61f7e8:	e28d1e1e 	add	r1, sp, #480	; 0x1e0
  61f7ec:	e5940184 	ldr	r0, [r4, #388]
  61f7f0:	eb0d283b 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  61f7f4:	e5940184 	ldr	r0, [r4, #388]
  61f7f8:	eb0d28d2 	bl	969b48 <_ZN6b2Body13ResetMassDataEv>
  61f7fc:	ee786aa8 	fadds	s13, s17, s17
  61f800:	ed947abc 	flds	s14, [r4, #752]
  61f804:	ed849a63 	fsts	s18, [r4, #396]
  61f808:	ed849a64 	fsts	s18, [r4, #400]
  61f80c:	e5940184 	ldr	r0, [r4, #388]
  61f810:	e2841f62 	add	r1, r4, #392	; 0x188
  61f814:	ee667aa8 	fmuls	s15, s13, s17
  61f818:	ee7ddaa6 	fadds	s27, s27, s13
  61f81c:	ee777aa7 	fadds	s15, s15, s15
  61f820:	ee4d7aad 	fmacs	s15, s27, s27
  61f824:	eeb87a47 	fuitos	s14, s14
  61f828:	ee676a27 	fmuls	s13, s14, s15
  61f82c:	ed847a62 	fsts	s14, [r4, #392]
  61f830:	eef27a08 	fconsts	s15, #40
  61f834:	eec67aa7 	fdivs	s15, s13, s15
  61f838:	edc47a65 	fsts	s15, [r4, #404]
  61f83c:	eb0d2941 	bl	969d48 <_ZN6b2Body11SetMassDataEPK10b2MassData>
  61f840:	e5945150 	ldr	r5, [r4, #336]
  61f844:	e3550000 	cmp	r5, #0	; 0x0
  61f848:	0a000049 	beq	61f974 <_ZN7Vehicle10CreateBodyEv+0x864>
  61f84c:	e59f118c 	ldr	r1, [pc, #396]	; 61f9e0 <_ZN7Vehicle10CreateBodyEv+0x8d0>
  61f850:	e3a03001 	mov	r3, #1	; 0x1
  61f854:	e3a00014 	mov	r0, #20	; 0x14
  61f858:	e300295b 	movw	r2, #2395	; 0x95b
  61f85c:	e08f1001 	add	r1, pc, r1
  61f860:	e5945184 	ldr	r5, [r4, #388]
  61f864:	ebf5b290 	bl	38c2ac <_Z11CustomAllocjPKcii>
  61f868:	e3a03000 	mov	r3, #0	; 0x0
  61f86c:	ed809a02 	fsts	s18, [r0, #8]
  61f870:	ed809a01 	fsts	s18, [r0, #4]
  61f874:	e5804000 	str	r4, [r0]
  61f878:	e5803010 	str	r3, [r0, #16]
  61f87c:	e580300c 	str	r3, [r0, #12]
  61f880:	e58500a4 	str	r0, [r5, #164]
  61f884:	e5942184 	ldr	r2, [r4, #388]
  61f888:	e1a00004 	mov	r0, r4
  61f88c:	e5943000 	ldr	r3, [r4]
  61f890:	e59210a4 	ldr	r1, [r2, #164]
  61f894:	e1a0e00f 	mov	lr, pc
  61f898:	e593f13c 	ldr	pc, [r3, #316]
  61f89c:	e59432dc 	ldr	r3, [r4, #732]
  61f8a0:	e3530000 	cmp	r3, #0	; 0x0
  61f8a4:	da000011 	ble	61f8f0 <_ZN7Vehicle10CreateBodyEv+0x7e0>
  61f8a8:	eef56a00 	fconsts	s13, #80
  61f8ac:	e3a03000 	mov	r3, #0	; 0x0
  61f8b0:	e1a02003 	mov	r2, r3
  61f8b4:	ed9f7a47 	flds	s14, [pc, #284]
  61f8b8:	edd47abc 	flds	s15, [r4, #752]
  61f8bc:	eef87a67 	fuitos	s15, s15
  61f8c0:	e59412e0 	ldr	r1, [r4, #736]
  61f8c4:	e2822001 	add	r2, r2, #1	; 0x1
  61f8c8:	e0811003 	add	r1, r1, r3
  61f8cc:	ee677aa6 	fmuls	s15, s15, s13
  61f8d0:	edc17a0e 	fsts	s15, [r1, #56]
  61f8d4:	e59412e0 	ldr	r1, [r4, #736]
  61f8d8:	e0811003 	add	r1, r1, r3
  61f8dc:	ed817a0f 	fsts	s14, [r1, #60]
  61f8e0:	e59412dc 	ldr	r1, [r4, #732]
  61f8e4:	e2833050 	add	r3, r3, #80	; 0x50
  61f8e8:	e1510002 	cmp	r1, r2
  61f8ec:	cafffff1 	bgt	61f8b8 <_ZN7Vehicle10CreateBodyEv+0x7a8>
  61f8f0:	e28ddfa7 	add	sp, sp, #668	; 0x29c
  61f8f4:	ecbd8b0c 	vldmia	sp!, {d8-d13}
  61f8f8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  61f8fc:	e59f00e0 	ldr	r0, [pc, #224]	; 61f9e4 <_ZN7Vehicle10CreateBodyEv+0x8d4>
  61f900:	e3a010a6 	mov	r1, #166	; 0xa6
  61f904:	e59f20dc 	ldr	r2, [pc, #220]	; 61f9e8 <_ZN7Vehicle10CreateBodyEv+0x8d8>
  61f908:	e59f30dc 	ldr	r3, [pc, #220]	; 61f9ec <_ZN7Vehicle10CreateBodyEv+0x8dc>
  61f90c:	e08f0000 	add	r0, pc, r0
  61f910:	e08f2002 	add	r2, pc, r2
  61f914:	e08f3003 	add	r3, pc, r3
  61f918:	ebf54698 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  61f91c:	e5940024 	ldr	r0, [r4, #36]
  61f920:	eafffe29 	b	61f1cc <_ZN7Vehicle10CreateBodyEv+0xbc>
  61f924:	e59f00c4 	ldr	r0, [pc, #196]	; 61f9f0 <_ZN7Vehicle10CreateBodyEv+0x8e0>
  61f928:	e3a010a6 	mov	r1, #166	; 0xa6
  61f92c:	e59f20c0 	ldr	r2, [pc, #192]	; 61f9f4 <_ZN7Vehicle10CreateBodyEv+0x8e4>
  61f930:	e59f30c0 	ldr	r3, [pc, #192]	; 61f9f8 <_ZN7Vehicle10CreateBodyEv+0x8e8>
  61f934:	e08f0000 	add	r0, pc, r0
  61f938:	e08f2002 	add	r2, pc, r2
  61f93c:	e08f3003 	add	r3, pc, r3
  61f940:	ebf5468e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  61f944:	e5940024 	ldr	r0, [r4, #36]
  61f948:	eafffe07 	b	61f16c <_ZN7Vehicle10CreateBodyEv+0x5c>
  61f94c:	e59f00a8 	ldr	r0, [pc, #168]	; 61f9fc <_ZN7Vehicle10CreateBodyEv+0x8ec>
  61f950:	e3a010a6 	mov	r1, #166	; 0xa6
  61f954:	e59f20a4 	ldr	r2, [pc, #164]	; 61fa00 <_ZN7Vehicle10CreateBodyEv+0x8f0>
  61f958:	e59f30a4 	ldr	r3, [pc, #164]	; 61fa04 <_ZN7Vehicle10CreateBodyEv+0x8f4>
  61f95c:	e08f0000 	add	r0, pc, r0
  61f960:	e08f2002 	add	r2, pc, r2
  61f964:	e08f3003 	add	r3, pc, r3
  61f968:	ebf54684 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  61f96c:	e5940024 	ldr	r0, [r4, #36]
  61f970:	eafffe08 	b	61f198 <_ZN7Vehicle10CreateBodyEv+0x88>
  61f974:	e59f108c 	ldr	r1, [pc, #140]	; 61fa08 <_ZN7Vehicle10CreateBodyEv+0x8f8>
  61f978:	e3a00014 	mov	r0, #20	; 0x14
  61f97c:	e300295d 	movw	r2, #2397	; 0x95d
  61f980:	e3a03001 	mov	r3, #1	; 0x1
  61f984:	e08f1001 	add	r1, pc, r1
  61f988:	e5946184 	ldr	r6, [r4, #388]
  61f98c:	ebf5b246 	bl	38c2ac <_Z11CustomAllocjPKcii>
  61f990:	ed809a02 	fsts	s18, [r0, #8]
  61f994:	ed809a01 	fsts	s18, [r0, #4]
  61f998:	e5805010 	str	r5, [r0, #16]
  61f99c:	e5804000 	str	r4, [r0]
  61f9a0:	e580500c 	str	r5, [r0, #12]
  61f9a4:	e58600a4 	str	r0, [r6, #164]
  61f9a8:	eaffffb5 	b	61f884 <_ZN7Vehicle10CreateBodyEv+0x774>
  61f9ac:	e59f0058 	ldr	r0, [pc, #88]	; 61fa0c <_ZN7Vehicle10CreateBodyEv+0x8fc>
  61f9b0:	e3a010a6 	mov	r1, #166	; 0xa6
  61f9b4:	e59f2054 	ldr	r2, [pc, #84]	; 61fa10 <_ZN7Vehicle10CreateBodyEv+0x900>
  61f9b8:	e59f3054 	ldr	r3, [pc, #84]	; 61fa14 <_ZN7Vehicle10CreateBodyEv+0x904>
  61f9bc:	e08f0000 	add	r0, pc, r0
  61f9c0:	e08f2002 	add	r2, pc, r2
  61f9c4:	e08f3003 	add	r3, pc, r3
  61f9c8:	ebf5466c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  61f9cc:	e5943024 	ldr	r3, [r4, #36]
  61f9d0:	eaffff5b 	b	61f744 <_ZN7Vehicle10CreateBodyEv+0x634>
  61f9d4:	42c80000 	.word	0x42c80000
  61f9d8:	00000000 	.word	0x00000000
  61f9dc:	3c8efa35 	.word	0x3c8efa35
  61f9e0:	007359ec 	.word	0x007359ec
  61f9e4:	0070a488 	.word	0x0070a488
  61f9e8:	007363c0 	.word	0x007363c0
  61f9ec:	0070a4bc 	.word	0x0070a4bc
  61f9f0:	0070a460 	.word	0x0070a460
  61f9f4:	00736398 	.word	0x00736398
  61f9f8:	0070a494 	.word	0x0070a494
  61f9fc:	0070a438 	.word	0x0070a438
  61fa00:	00736370 	.word	0x00736370
  61fa04:	0070a46c 	.word	0x0070a46c
  61fa08:	007358c4 	.word	0x007358c4
  61fa0c:	0070a3d8 	.word	0x0070a3d8
  61fa10:	00736310 	.word	0x00736310
  61fa14:	0070a40c 	.word	0x0070a40c

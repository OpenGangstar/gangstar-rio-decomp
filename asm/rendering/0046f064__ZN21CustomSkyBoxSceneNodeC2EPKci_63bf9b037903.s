/* _ZN21CustomSkyBoxSceneNodeC2EPKci
 * CustomSkyBoxSceneNode::CustomSkyBoxSceneNode(char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22766
 * Address: 0x0046f064  Size: 0x1acc
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode; source candidate from embedded path
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Alias symbol indices: 22766
 * Status: analysis listing
 */

0046f064 <_ZN21CustomSkyBoxSceneNodeC2EPKci>:
  46f064:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  46f068:	ed2d8b02 	vstmdb	sp!, {d8}
  46f06c:	eeb77a00 	fconsts	s14, #112
  46f070:	eddf7af2 	flds	s15, [pc, #968]
  46f074:	e59fa3d0 	ldr	sl, [pc, #976]	; 46f44c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x3e8>
  46f078:	e24ddf61 	sub	sp, sp, #388	; 0x184
  46f07c:	e59fc3cc 	ldr	ip, [pc, #972]	; 46f450 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x3ec>
  46f080:	e1a06001 	mov	r6, r1
  46f084:	e08fa00a 	add	sl, pc, sl
  46f088:	e2811004 	add	r1, r1, #4	; 0x4
  46f08c:	e1a09002 	mov	r9, r2
  46f090:	e1a02003 	mov	r2, r3
  46f094:	e58dc038 	str	ip, [sp, #56]
  46f098:	e28d3090 	add	r3, sp, #144	; 0x90
  46f09c:	e79ac00c 	ldr	ip, [sl, ip]
  46f0a0:	e1a04000 	mov	r4, r0
  46f0a4:	e58da020 	str	sl, [sp, #32]
  46f0a8:	edcd7a1c 	fsts	s15, [sp, #112]
  46f0ac:	e28de068 	add	lr, sp, #104	; 0x68
  46f0b0:	e2808f61 	add	r8, r0, #388	; 0x184
  46f0b4:	e59cc000 	ldr	ip, [ip]
  46f0b8:	edcd7a24 	fsts	s15, [sp, #144]
  46f0bc:	e58de000 	str	lr, [sp]
  46f0c0:	ed8d7a23 	fsts	s14, [sp, #140]
  46f0c4:	e28de084 	add	lr, sp, #132	; 0x84
  46f0c8:	edcd7a25 	fsts	s15, [sp, #148]
  46f0cc:	e58de004 	str	lr, [sp, #4]
  46f0d0:	edcd7a26 	fsts	s15, [sp, #152]
  46f0d4:	e58dc17c 	str	ip, [sp, #380]
  46f0d8:	edcd7a1a 	fsts	s15, [sp, #104]
  46f0dc:	edcd7a1b 	fsts	s15, [sp, #108]
  46f0e0:	ed8d7a1d 	fsts	s14, [sp, #116]
  46f0e4:	ed8d7a21 	fsts	s14, [sp, #132]
  46f0e8:	ed8d7a22 	fsts	s14, [sp, #136]
  46f0ec:	eb08a018 	bl	697154 <_ZN6glitch5scene10ISceneNodeC2EiRKNS_4core8vector3dIfEERKNS2_10quaternionES6_>
  46f0f0:	e5961000 	ldr	r1, [r6]
  46f0f4:	e59f2358 	ldr	r2, [pc, #856]	; 46f454 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x3f0>
  46f0f8:	e3a05000 	mov	r5, #0	; 0x0
  46f0fc:	ed9f7ad0 	flds	s14, [pc, #832]
  46f100:	eddf7ad0 	flds	s15, [pc, #832]
  46f104:	e5841000 	str	r1, [r4]
  46f108:	e3073abc 	movw	r3, #31420	; 0x7abc
  46f10c:	e511c01c 	ldr	ip, [r1, #-28]
  46f110:	e3403001 	movt	r3, #1	; 0x1
  46f114:	e596e010 	ldr	lr, [r6, #16]
  46f118:	e1a00004 	mov	r0, r4
  46f11c:	e79a2002 	ldr	r2, [sl, r2]
  46f120:	e1a01005 	mov	r1, r5
  46f124:	e28d70f8 	add	r7, sp, #248	; 0xf8
  46f128:	e784e00c 	str	lr, [r4, ip]
  46f12c:	e282200c 	add	r2, r2, #12	; 0xc
  46f130:	e594c000 	ldr	ip, [r4]
  46f134:	e596e014 	ldr	lr, [r6, #20]
  46f138:	e51cc00c 	ldr	ip, [ip, #-12]
  46f13c:	e784e00c 	str	lr, [r4, ip]
  46f140:	ed847a54 	fsts	s14, [r4, #336]
  46f144:	edc47a57 	fsts	s15, [r4, #348]
  46f148:	ed847a52 	fsts	s14, [r4, #328]
  46f14c:	ed847a53 	fsts	s14, [r4, #332]
  46f150:	edc47a55 	fsts	s15, [r4, #340]
  46f154:	edc47a56 	fsts	s15, [r4, #344]
  46f158:	e5845108 	str	r5, [r4, #264]
  46f15c:	e584510c 	str	r5, [r4, #268]
  46f160:	e5845130 	str	r5, [r4, #304]
  46f164:	e5845134 	str	r5, [r4, #308]
  46f168:	e5845138 	str	r5, [r4, #312]
  46f16c:	e584513c 	str	r5, [r4, #316]
  46f170:	e5845140 	str	r5, [r4, #320]
  46f174:	e5845144 	str	r5, [r4, #324]
  46f178:	e5845160 	str	r5, [r4, #352]
  46f17c:	e5845164 	str	r5, [r4, #356]
  46f180:	e5845168 	str	r5, [r4, #360]
  46f184:	e584516c 	str	r5, [r4, #364]
  46f188:	e5845170 	str	r5, [r4, #368]
  46f18c:	e5845174 	str	r5, [r4, #372]
  46f190:	e5845178 	str	r5, [r4, #376]
  46f194:	e584517c 	str	r5, [r4, #380]
  46f198:	e5845184 	str	r5, [r4, #388]
  46f19c:	e5842198 	str	r2, [r4, #408]
  46f1a0:	e59f22b0 	ldr	r2, [pc, #688]	; 46f458 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x3f4>
  46f1a4:	e79a2002 	ldr	r2, [sl, r2]
  46f1a8:	e5922000 	ldr	r2, [r2]
  46f1ac:	e7923003 	ldr	r3, [r2, r3]
  46f1b0:	e593b008 	ldr	fp, [r3, #8]
  46f1b4:	e5c45194 	strb	r5, [r4, #404]
  46f1b8:	eb08a5cf 	bl	6988fc <_ZN6glitch5scene10ISceneNode19setAutomaticCullingENS0_14E_CULLING_TYPEE>
  46f1bc:	e59f1298 	ldr	r1, [pc, #664]	; 46f45c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x3f8>
  46f1c0:	e1a02005 	mov	r2, r5
  46f1c4:	e1a00007 	mov	r0, r7
  46f1c8:	e08f1001 	add	r1, pc, r1
  46f1cc:	ebfc8845 	bl	3912e8 <_Z14ConstructScenePKcPN6glitch7collada15CColladaFactoryE>
  46f1d0:	e1a00008 	mov	r0, r8
  46f1d4:	e1a01007 	mov	r1, r7
  46f1d8:	ebfe1cfd 	bl	3f65d4 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSERKS4_>
  46f1dc:	e59d30f8 	ldr	r3, [sp, #248]
  46f1e0:	e1530005 	cmp	r3, r5
  46f1e4:	0a000003 	beq	46f1f8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x194>
  46f1e8:	e5932000 	ldr	r2, [r3]
  46f1ec:	e512000c 	ldr	r0, [r2, #-12]
  46f1f0:	e0830000 	add	r0, r3, r0
  46f1f4:	ebfc68f8 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46f1f8:	e1a01008 	mov	r1, r8
  46f1fc:	e1a00004 	mov	r0, r4
  46f200:	eb08a393 	bl	698054 <_ZN6glitch5scene10ISceneNode8addChildERKN5boost13intrusive_ptrIS1_EE>
  46f204:	e59f3254 	ldr	r3, [pc, #596]	; 46f460 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x3fc>
  46f208:	e59de020 	ldr	lr, [sp, #32]
  46f20c:	e79e3003 	ldr	r3, [lr, r3]
  46f210:	e5d33000 	ldrb	r3, [r3]
  46f214:	e3530000 	cmp	r3, #0	; 0x0
  46f218:	1a000383 	bne	47002c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xfc8>
  46f21c:	e5941184 	ldr	r1, [r4, #388]
  46f220:	e3510000 	cmp	r1, #0	; 0x0
  46f224:	0a0003fd 	beq	470220 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x11bc>
  46f228:	e59f2234 	ldr	r2, [pc, #564]	; 46f464 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x400>
  46f22c:	e28d00e0 	add	r0, sp, #224	; 0xe0
  46f230:	e08f2002 	add	r2, pc, r2
  46f234:	eb08a5e1 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  46f238:	e59d30e0 	ldr	r3, [sp, #224]
  46f23c:	e3530000 	cmp	r3, #0	; 0x0
  46f240:	e5843168 	str	r3, [r4, #360]
  46f244:	0a000003 	beq	46f258 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1f4>
  46f248:	e5932000 	ldr	r2, [r3]
  46f24c:	e512000c 	ldr	r0, [r2, #-12]
  46f250:	e0830000 	add	r0, r3, r0
  46f254:	ebfc68e0 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46f258:	e3a01000 	mov	r1, #0	; 0x0
  46f25c:	e5940168 	ldr	r0, [r4, #360]
  46f260:	e1a02001 	mov	r2, r1
  46f264:	e2843f43 	add	r3, r4, #268	; 0x10c
  46f268:	e58d3018 	str	r3, [sp, #24]
  46f26c:	ebfce5ef 	bl	3a8a30 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij>
  46f270:	e3a01000 	mov	r1, #0	; 0x0
  46f274:	e59d0018 	ldr	r0, [sp, #24]
  46f278:	eb00848a 	bl	4904a8 <_ZN5boost13intrusive_ptrI11MyBillboardEaSEPS1_>
  46f27c:	e5943168 	ldr	r3, [r4, #360]
  46f280:	e28d00dc 	add	r0, sp, #220	; 0xdc
  46f284:	e1a01003 	mov	r1, r3
  46f288:	e5933000 	ldr	r3, [r3]
  46f28c:	e1a0e00f 	mov	lr, pc
  46f290:	e593f0f8 	ldr	pc, [r3, #248]
  46f294:	e59d30dc 	ldr	r3, [sp, #220]
  46f298:	e3530000 	cmp	r3, #0	; 0x0
  46f29c:	0a000488 	beq	4704c4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1460>
  46f2a0:	e1a01003 	mov	r1, r3
  46f2a4:	e28d00d8 	add	r0, sp, #216	; 0xd8
  46f2a8:	e5933000 	ldr	r3, [r3]
  46f2ac:	e3a02000 	mov	r2, #0	; 0x0
  46f2b0:	e1a0e00f 	mov	lr, pc
  46f2b4:	e593f014 	ldr	pc, [r3, #20]
  46f2b8:	e59d30d8 	ldr	r3, [sp, #216]
  46f2bc:	e3530000 	cmp	r3, #0	; 0x0
  46f2c0:	0a000489 	beq	4704ec <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1488>
  46f2c4:	e3a02001 	mov	r2, #1	; 0x1
  46f2c8:	e5c32029 	strb	r2, [r3, #41]
  46f2cc:	e59d00d8 	ldr	r0, [sp, #216]
  46f2d0:	e3500000 	cmp	r0, #0	; 0x0
  46f2d4:	0a000000 	beq	46f2dc <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x278>
  46f2d8:	ebfc68bf 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46f2dc:	e59d00dc 	ldr	r0, [sp, #220]
  46f2e0:	e3500000 	cmp	r0, #0	; 0x0
  46f2e4:	0a000000 	beq	46f2ec <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x288>
  46f2e8:	ebfc68bb 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46f2ec:	e2845f42 	add	r5, r4, #264	; 0x108
  46f2f0:	eddf7a52 	flds	s15, [pc, #328]
  46f2f4:	e1a00005 	mov	r0, r5
  46f2f8:	edc47a63 	fsts	s15, [r4, #396]
  46f2fc:	edc47a55 	fsts	s15, [r4, #340]
  46f300:	edc47a56 	fsts	s15, [r4, #344]
  46f304:	edc47a57 	fsts	s15, [r4, #348]
  46f308:	edc47a52 	fsts	s15, [r4, #328]
  46f30c:	edc47a53 	fsts	s15, [r4, #332]
  46f310:	edc47a54 	fsts	s15, [r4, #336]
  46f314:	edc47a64 	fsts	s15, [r4, #400]
  46f318:	e3a01000 	mov	r1, #0	; 0x0
  46f31c:	eb008461 	bl	4904a8 <_ZN5boost13intrusive_ptrI11MyBillboardEaSEPS1_>
  46f320:	e3590000 	cmp	r9, #0	; 0x0
  46f324:	0a000005 	beq	46f340 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x2dc>
  46f328:	e594316c 	ldr	r3, [r4, #364]
  46f32c:	e3530000 	cmp	r3, #0	; 0x0
  46f330:	0a000002 	beq	46f340 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x2dc>
  46f334:	e1a01009 	mov	r1, r9
  46f338:	e1a00004 	mov	r0, r4
  46f33c:	eb000e33 	bl	472c10 <_ZN21CustomSkyBoxSceneNode6setTexEPKc>
  46f340:	e59f3120 	ldr	r3, [pc, #288]	; 46f468 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x404>
  46f344:	e59da020 	ldr	sl, [sp, #32]
  46f348:	e79a3003 	ldr	r3, [sl, r3]
  46f34c:	e5d33000 	ldrb	r3, [r3]
  46f350:	e3530000 	cmp	r3, #0	; 0x0
  46f354:	1a00032a 	bne	470004 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xfa0>
  46f358:	e59f310c 	ldr	r3, [pc, #268]	; 46f46c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x408>
  46f35c:	e59dc020 	ldr	ip, [sp, #32]
  46f360:	e79c3003 	ldr	r3, [ip, r3]
  46f364:	e5d33000 	ldrb	r3, [r3]
  46f368:	e3530000 	cmp	r3, #0	; 0x0
  46f36c:	1a00031a 	bne	46ffdc <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xf78>
  46f370:	e5942168 	ldr	r2, [r4, #360]
  46f374:	e3a03000 	mov	r3, #0	; 0x0
  46f378:	e28d00d4 	add	r0, sp, #212	; 0xd4
  46f37c:	e584312c 	str	r3, [r4, #300]
  46f380:	e5843110 	str	r3, [r4, #272]
  46f384:	e1a01002 	mov	r1, r2
  46f388:	e5843114 	str	r3, [r4, #276]
  46f38c:	e5843118 	str	r3, [r4, #280]
  46f390:	e584311c 	str	r3, [r4, #284]
  46f394:	e5843120 	str	r3, [r4, #288]
  46f398:	e5843124 	str	r3, [r4, #292]
  46f39c:	e5843128 	str	r3, [r4, #296]
  46f3a0:	e5923000 	ldr	r3, [r2]
  46f3a4:	e1a0e00f 	mov	lr, pc
  46f3a8:	e593f0f8 	ldr	pc, [r3, #248]
  46f3ac:	e59d30d4 	ldr	r3, [sp, #212]
  46f3b0:	e3530000 	cmp	r3, #0	; 0x0
  46f3b4:	0a00042e 	beq	470474 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1410>
  46f3b8:	e1a01003 	mov	r1, r3
  46f3bc:	e28d00d0 	add	r0, sp, #208	; 0xd0
  46f3c0:	e5933000 	ldr	r3, [r3]
  46f3c4:	e3a02000 	mov	r2, #0	; 0x0
  46f3c8:	e1a0e00f 	mov	lr, pc
  46f3cc:	e593f014 	ldr	pc, [r3, #20]
  46f3d0:	e59d30d0 	ldr	r3, [sp, #208]
  46f3d4:	e3530000 	cmp	r3, #0	; 0x0
  46f3d8:	0a00042f 	beq	47049c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1438>
  46f3dc:	e5930008 	ldr	r0, [r3, #8]
  46f3e0:	e3500000 	cmp	r0, #0	; 0x0
  46f3e4:	e58d00cc 	str	r0, [sp, #204]
  46f3e8:	0a000402 	beq	4703f8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1394>
  46f3ec:	e3a01001 	mov	r1, #1	; 0x1
  46f3f0:	ebfc5e12 	bl	386c40 <__aeabi_uwrite8+0x610>
  46f3f4:	e59d00cc 	ldr	r0, [sp, #204]
  46f3f8:	e3500000 	cmp	r0, #0	; 0x0
  46f3fc:	0a0003fd 	beq	4703f8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1394>
  46f400:	e5903010 	ldr	r3, [r0, #16]
  46f404:	e3a01012 	mov	r1, #18	; 0x12
  46f408:	e2802014 	add	r2, r0, #20	; 0x14
  46f40c:	e28d6040 	add	r6, sp, #64	; 0x40
  46f410:	eb0b3fe1 	bl	73f39c <_ZN6glitch5video14CVertexStreams9getStreamENS0_18E_VERTEX_ATTRIBUTEEPNS0_13SVertexStreamES4_>
  46f414:	e59d00cc 	ldr	r0, [sp, #204]
  46f418:	e3a03000 	mov	r3, #0	; 0x0
  46f41c:	e58d3054 	str	r3, [sp, #84]
  46f420:	e1500003 	cmp	r0, r3
  46f424:	e58d3044 	str	r3, [sp, #68]
  46f428:	e58d3048 	str	r3, [sp, #72]
  46f42c:	e2863004 	add	r3, r6, #4	; 0x4
  46f430:	e58d3050 	str	r3, [sp, #80]
  46f434:	e58d304c 	str	r3, [sp, #76]
  46f438:	0a0003f8 	beq	470420 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x13bc>
  46f43c:	ea000048 	b	46f564 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x500>
  46f440:	00000000 	.word	0x00000000
  46f444:	7f7fffff 	.word	0x7f7fffff
  46f448:	ff7fffff 	.word	0xff7fffff
  46f44c:	00a16420 	.word	0x00a16420
  46f450:	00004038 	.word	0x00004038
  46f454:	000041b8 	.word	0x000041b8
  46f458:	000047e0 	.word	0x000047e0
  46f45c:	008c8fb8 	.word	0x008c8fb8
  46f460:	0000304c 	.word	0x0000304c
  46f464:	008c8f88 	.word	0x008c8f88
  46f468:	00000ae0 	.word	0x00000ae0
  46f46c:	00002880 	.word	0x00002880
  46f470:	008ba7e4 	.word	0x008ba7e4
  46f474:	008ca068 	.word	0x008ca068
  46f478:	008ba800 	.word	0x008ba800
  46f47c:	008c8954 	.word	0x008c8954
  46f480:	008ba3d8 	.word	0x008ba3d8
  46f484:	008c9ed8 	.word	0x008c9ed8
  46f488:	008ba3f4 	.word	0x008ba3f4
  46f48c:	008c9e34 	.word	0x008c9e34
  46f490:	008ba3ac 	.word	0x008ba3ac
  46f494:	008ba304 	.word	0x008ba304
  46f498:	008ba200 	.word	0x008ba200
  46f49c:	008c9aec 	.word	0x008c9aec
  46f4a0:	008ba234 	.word	0x008ba234
  46f4a4:	008ba0a0 	.word	0x008ba0a0
  46f4a8:	008c9ba0 	.word	0x008c9ba0
  46f4ac:	008ba0bc 	.word	0x008ba0bc
  46f4b0:	008c9afc 	.word	0x008c9afc
  46f4b4:	008ba074 	.word	0x008ba074
  46f4b8:	008b9fcc 	.word	0x008b9fcc
  46f4bc:	008b9f60 	.word	0x008b9f60
  46f4c0:	008c984c 	.word	0x008c984c
  46f4c4:	008b9f94 	.word	0x008b9f94
  46f4c8:	008c81e8 	.word	0x008c81e8
  46f4cc:	008c81b0 	.word	0x008c81b0
  46f4d0:	008c8158 	.word	0x008c8158
  46f4d4:	008c812c 	.word	0x008c812c
  46f4d8:	008b9ce0 	.word	0x008b9ce0
  46f4dc:	008c91bc 	.word	0x008c91bc
  46f4e0:	008c9434 	.word	0x008c9434
  46f4e4:	008b9cf0 	.word	0x008b9cf0
  46f4e8:	008c91a4 	.word	0x008c91a4
  46f4ec:	437f0000 	.word	0x437f0000
  46f4f0:	008b9b64 	.word	0x008b9b64
  46f4f4:	008c92cc 	.word	0x008c92cc
  46f4f8:	008b9b98 	.word	0x008b9b98
  46f4fc:	008b9b20 	.word	0x008b9b20
  46f500:	008c940c 	.word	0x008c940c
  46f504:	008b9b54 	.word	0x008b9b54
  46f508:	008b998c 	.word	0x008b998c
  46f50c:	008c9220 	.word	0x008c9220
  46f510:	008b99c0 	.word	0x008b99c0
  46f514:	008b9964 	.word	0x008b9964
  46f518:	008c91f8 	.word	0x008c91f8
  46f51c:	008b9998 	.word	0x008b9998
  46f520:	008b993c 	.word	0x008b993c
  46f524:	008c9228 	.word	0x008c9228
  46f528:	008b9970 	.word	0x008b9970
  46f52c:	008b9910 	.word	0x008b9910
  46f530:	008c93cc 	.word	0x008c93cc
  46f534:	008b9944 	.word	0x008b9944
  46f538:	008b98e8 	.word	0x008b98e8
  46f53c:	008c93f4 	.word	0x008c93f4
  46f540:	008b991c 	.word	0x008b991c
  46f544:	008b98c0 	.word	0x008b98c0
  46f548:	008c937c 	.word	0x008c937c
  46f54c:	008b98f4 	.word	0x008b98f4
  46f550:	008b9898 	.word	0x008b9898
  46f554:	008c93a4 	.word	0x008c93a4
  46f558:	008b98cc 	.word	0x008b98cc
  46f55c:	008b9870 	.word	0x008b9870
  46f560:	008c915c 	.word	0x008c915c
  46f564:	e3a01000 	mov	r1, #0	; 0x0
  46f568:	e2802014 	add	r2, r0, #20	; 0x14
  46f56c:	e5903010 	ldr	r3, [r0, #16]
  46f570:	eb0b3f89 	bl	73f39c <_ZN6glitch5video14CVertexStreams9getStreamENS0_18E_VERTEX_ATTRIBUTEEPNS0_13SVertexStreamES4_>
  46f574:	e58d0030 	str	r0, [sp, #48]
  46f578:	e5900000 	ldr	r0, [r0]
  46f57c:	e3500000 	cmp	r0, #0	; 0x0
  46f580:	0a0003b0 	beq	470448 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x13e4>
  46f584:	e3a01005 	mov	r1, #5	; 0x5
  46f588:	e3a02000 	mov	r2, #0	; 0x0
  46f58c:	e3e03000 	mvn	r3, #0	; 0x0
  46f590:	e28d8058 	add	r8, sp, #88	; 0x58
  46f594:	eb0b46fa 	bl	741184 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSEjj>
  46f598:	e59d1030 	ldr	r1, [sp, #48]
  46f59c:	e51f2134 	ldr	r2, [pc, #-308]	; 46f470 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x40c>
  46f5a0:	e3a05000 	mov	r5, #0	; 0x0
  46f5a4:	ed1f8a30 	flds	s16, [pc, #-192]
  46f5a8:	e2887004 	add	r7, r8, #4	; 0x4
  46f5ac:	e5913004 	ldr	r3, [r1, #4]
  46f5b0:	e08f2002 	add	r2, pc, r2
  46f5b4:	e58d2024 	str	r2, [sp, #36]
  46f5b8:	e51f214c 	ldr	r2, [pc, #-332]	; 46f474 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x410>
  46f5bc:	e58d4034 	str	r4, [sp, #52]
  46f5c0:	e1a04001 	mov	r4, r1
  46f5c4:	e08f2002 	add	r2, pc, r2
  46f5c8:	e58d2028 	str	r2, [sp, #40]
  46f5cc:	e51f215c 	ldr	r2, [pc, #-348]	; 46f478 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x414>
  46f5d0:	e08f2002 	add	r2, pc, r2
  46f5d4:	e58d202c 	str	r2, [sp, #44]
  46f5d8:	e0803003 	add	r3, r0, r3
  46f5dc:	e58d301c 	str	r3, [sp, #28]
  46f5e0:	e59d30cc 	ldr	r3, [sp, #204]
  46f5e4:	e3530000 	cmp	r3, #0	; 0x0
  46f5e8:	0a000053 	beq	46f73c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x6d8>
  46f5ec:	e5933008 	ldr	r3, [r3, #8]
  46f5f0:	e1530005 	cmp	r3, r5
  46f5f4:	9a000059 	bls	46f760 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x6fc>
  46f5f8:	e1d430be 	ldrh	r3, [r4, #14]
  46f5fc:	e286a004 	add	sl, r6, #4	; 0x4
  46f600:	e59dc01c 	ldr	ip, [sp, #28]
  46f604:	e59d2048 	ldr	r2, [sp, #72]
  46f608:	e023c593 	mla	r3, r3, r5, ip
  46f60c:	edd37a02 	flds	s15, [r3, #8]
  46f610:	ee677a88 	fmuls	s15, s15, s16
  46f614:	e3520000 	cmp	r2, #0	; 0x0
  46f618:	eefc7ae7 	ftouizs	s15, s15
  46f61c:	ee173a90 	fmrs	r3, s15
  46f620:	0a000006 	beq	46f640 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x5dc>
  46f624:	e5921010 	ldr	r1, [r2, #16]
  46f628:	e1530001 	cmp	r3, r1
  46f62c:	91a0a002 	movls	sl, r2
  46f630:	8592200c 	ldrhi	r2, [r2, #12]
  46f634:	95922008 	ldrls	r2, [r2, #8]
  46f638:	e3520000 	cmp	r2, #0	; 0x0
  46f63c:	1afffff8 	bne	46f624 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x5c0>
  46f640:	e2862004 	add	r2, r6, #4	; 0x4
  46f644:	e1a0900a 	mov	r9, sl
  46f648:	e15a0002 	cmp	sl, r2
  46f64c:	0a000002 	beq	46f65c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x5f8>
  46f650:	e59a2010 	ldr	r2, [sl, #16]
  46f654:	e1530002 	cmp	r3, r2
  46f658:	2a00002a 	bcs	46f708 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x6a4>
  46f65c:	e1a00007 	mov	r0, r7
  46f660:	e28d1078 	add	r1, sp, #120	; 0x78
  46f664:	e3a0b000 	mov	fp, #0	; 0x0
  46f668:	e58d3058 	str	r3, [sp, #88]
  46f66c:	e58db078 	str	fp, [sp, #120]
  46f670:	e58db07c 	str	fp, [sp, #124]
  46f674:	e58db080 	str	fp, [sp, #128]
  46f678:	eb0091ee 	bl	493e38 <_ZNSt6vectorIj13GameAllocatorIjEEC1ERKS2_>
  46f67c:	e2863004 	add	r3, r6, #4	; 0x4
  46f680:	e15a0003 	cmp	sl, r3
  46f684:	0a000212 	beq	46fed4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xe70>
  46f688:	e59a3010 	ldr	r3, [sl, #16]
  46f68c:	e59d2058 	ldr	r2, [sp, #88]
  46f690:	e1520003 	cmp	r2, r3
  46f694:	2a00010f 	bcs	46fad8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xa74>
  46f698:	e59d304c 	ldr	r3, [sp, #76]
  46f69c:	e15a0003 	cmp	sl, r3
  46f6a0:	0a000008 	beq	46f6c8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x664>
  46f6a4:	e1a0000a 	mov	r0, sl
  46f6a8:	eb1f3f24 	bl	c3f340 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x7204>
  46f6ac:	e59d3058 	ldr	r3, [sp, #88]
  46f6b0:	e5902010 	ldr	r2, [r0, #16]
  46f6b4:	e1520003 	cmp	r2, r3
  46f6b8:	2a000219 	bcs	46ff24 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xec0>
  46f6bc:	e590100c 	ldr	r1, [r0, #12]
  46f6c0:	e3510000 	cmp	r1, #0	; 0x0
  46f6c4:	0a000238 	beq	46ffac <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xf48>
  46f6c8:	e1a0100a 	mov	r1, sl
  46f6cc:	e1a00006 	mov	r0, r6
  46f6d0:	e1a02001 	mov	r2, r1
  46f6d4:	e1a03008 	mov	r3, r8
  46f6d8:	eb0095fb 	bl	494ecc <_ZNSt8_Rb_treeIjSt4pairIKjSt6vectorIj13GameAllocatorIjEEESt10_Select1stIS6_ESt4lessIjESaIS6_EE10_M_insert_EPKSt18_Rb_tree_node_baseSF_RKS6_>
  46f6dc:	e1a09000 	mov	r9, r0
  46f6e0:	e59d005c 	ldr	r0, [sp, #92]
  46f6e4:	e3500000 	cmp	r0, #0	; 0x0
  46f6e8:	0a000001 	beq	46f6f4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x690>
  46f6ec:	e3a01000 	mov	r1, #0	; 0x0
  46f6f0:	ebfc7322 	bl	38c380 <_Z10CustomFreePvi>
  46f6f4:	e59d0078 	ldr	r0, [sp, #120]
  46f6f8:	e3500000 	cmp	r0, #0	; 0x0
  46f6fc:	0a000001 	beq	46f708 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x6a4>
  46f700:	e3a01000 	mov	r1, #0	; 0x0
  46f704:	ebfc731d 	bl	38c380 <_Z10CustomFreePvi>
  46f708:	e599b018 	ldr	fp, [r9, #24]
  46f70c:	e599301c 	ldr	r3, [r9, #28]
  46f710:	e15b0003 	cmp	fp, r3
  46f714:	0a0002dd 	beq	470290 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x122c>
  46f718:	e35b0000 	cmp	fp, #0	; 0x0
  46f71c:	158b5000 	strne	r5, [fp]
  46f720:	e2855001 	add	r5, r5, #1	; 0x1
  46f724:	1599b018 	ldrne	fp, [r9, #24]
  46f728:	e28bb004 	add	fp, fp, #4	; 0x4
  46f72c:	e589b018 	str	fp, [r9, #24]
  46f730:	e59d30cc 	ldr	r3, [sp, #204]
  46f734:	e3530000 	cmp	r3, #0	; 0x0
  46f738:	1affffab 	bne	46f5ec <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x588>
  46f73c:	e59d302c 	ldr	r3, [sp, #44]
  46f740:	e3a010a6 	mov	r1, #166	; 0xa6
  46f744:	e59d0024 	ldr	r0, [sp, #36]
  46f748:	e59d2028 	ldr	r2, [sp, #40]
  46f74c:	ebfc070b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46f750:	e59d30cc 	ldr	r3, [sp, #204]
  46f754:	e5933008 	ldr	r3, [r3, #8]
  46f758:	e1530005 	cmp	r3, r5
  46f75c:	8affffa5 	bhi	46f5f8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x594>
  46f760:	e59d4034 	ldr	r4, [sp, #52]
  46f764:	e2862004 	add	r2, r6, #4	; 0x4
  46f768:	e59d504c 	ldr	r5, [sp, #76]
  46f76c:	e3a07000 	mov	r7, #0	; 0x0
  46f770:	e51f32fc 	ldr	r3, [pc, #-764]	; 46f47c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x418>
  46f774:	e58d4024 	str	r4, [sp, #36]
  46f778:	e1a04002 	mov	r4, r2
  46f77c:	e1550004 	cmp	r5, r4
  46f780:	e59d9018 	ldr	r9, [sp, #24]
  46f784:	e08f3003 	add	r3, pc, r3
  46f788:	e58d6028 	str	r6, [sp, #40]
  46f78c:	e58d3018 	str	r3, [sp, #24]
  46f790:	0a000035 	beq	46f86c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x808>
  46f794:	e3a03001 	mov	r3, #1	; 0x1
  46f798:	e3a0000c 	mov	r0, #12	; 0xc
  46f79c:	e59d1018 	ldr	r1, [sp, #24]
  46f7a0:	e300213d 	movw	r2, #317	; 0x13d
  46f7a4:	ebfc72c0 	bl	38c2ac <_Z11CustomAllocjPKcii>
  46f7a8:	e2853014 	add	r3, r5, #20	; 0x14
  46f7ac:	e1500003 	cmp	r0, r3
  46f7b0:	e5807000 	str	r7, [r0]
  46f7b4:	e5807004 	str	r7, [r0, #4]
  46f7b8:	e1a06000 	mov	r6, r0
  46f7bc:	e5807008 	str	r7, [r0, #8]
  46f7c0:	e5a90004 	str	r0, [r9, #4]!
  46f7c4:	0a000023 	beq	46f858 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x7f4>
  46f7c8:	e5953018 	ldr	r3, [r5, #24]
  46f7cc:	e595b014 	ldr	fp, [r5, #20]
  46f7d0:	e5901008 	ldr	r1, [r0, #8]
  46f7d4:	e5902000 	ldr	r2, [r0]
  46f7d8:	e06b8003 	rsb	r8, fp, r3
  46f7dc:	e0622001 	rsb	r2, r2, r1
  46f7e0:	e1a08148 	asr	r8, r8, #2
  46f7e4:	e1580142 	cmp	r8, r2, asr #2
  46f7e8:	9a0000cf 	bls	46fb2c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xac8>
  46f7ec:	e3580000 	cmp	r8, #0	; 0x0
  46f7f0:	01a08007 	moveq	r8, r7
  46f7f4:	01a0a007 	moveq	sl, r7
  46f7f8:	1a0000d5 	bne	46fb54 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xaf0>
  46f7fc:	e153000b 	cmp	r3, fp
  46f800:	0a00000b 	beq	46f834 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x7d0>
  46f804:	e28b1004 	add	r1, fp, #4	; 0x4
  46f808:	e3a02000 	mov	r2, #0	; 0x0
  46f80c:	e0611003 	rsb	r1, r1, r3
  46f810:	e3c11003 	bic	r1, r1, #3	; 0x3
  46f814:	e2811004 	add	r1, r1, #4	; 0x4
  46f818:	e08a3002 	add	r3, sl, r2
  46f81c:	e3530000 	cmp	r3, #0	; 0x0
  46f820:	179b3002 	ldrne	r3, [fp, r2]
  46f824:	178a3002 	strne	r3, [sl, r2]
  46f828:	e2822004 	add	r2, r2, #4	; 0x4
  46f82c:	e1520001 	cmp	r2, r1
  46f830:	1afffff8 	bne	46f818 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x7b4>
  46f834:	e5960000 	ldr	r0, [r6]
  46f838:	e3500000 	cmp	r0, #0	; 0x0
  46f83c:	0a000001 	beq	46f848 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x7e4>
  46f840:	e3a01000 	mov	r1, #0	; 0x0
  46f844:	ebfc72cd 	bl	38c380 <_Z10CustomFreePvi>
  46f848:	e08a8008 	add	r8, sl, r8
  46f84c:	e586a000 	str	sl, [r6]
  46f850:	e5868008 	str	r8, [r6, #8]
  46f854:	e5868004 	str	r8, [r6, #4]
  46f858:	e1a00005 	mov	r0, r5
  46f85c:	eb1f3e7f 	bl	c3f260 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x7124>
  46f860:	e1a05000 	mov	r5, r0
  46f864:	e1550004 	cmp	r5, r4
  46f868:	1affffc9 	bne	46f794 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x730>
  46f86c:	e59d4024 	ldr	r4, [sp, #36]
  46f870:	e59d6028 	ldr	r6, [sp, #40]
  46f874:	e594316c 	ldr	r3, [r4, #364]
  46f878:	e3530000 	cmp	r3, #0	; 0x0
  46f87c:	0a0000ca 	beq	46fbac <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xb48>
  46f880:	e1a01003 	mov	r1, r3
  46f884:	e28d00c8 	add	r0, sp, #200	; 0xc8
  46f888:	e5933000 	ldr	r3, [r3]
  46f88c:	e1a0e00f 	mov	lr, pc
  46f890:	e593f0f8 	ldr	pc, [r3, #248]
  46f894:	e59d50c8 	ldr	r5, [sp, #200]
  46f898:	e3550000 	cmp	r5, #0	; 0x0
  46f89c:	0a000002 	beq	46f8ac <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x848>
  46f8a0:	e2850004 	add	r0, r5, #4	; 0x4
  46f8a4:	e3a01001 	mov	r1, #1	; 0x1
  46f8a8:	ebfc5ce4 	bl	386c40 <__aeabi_uwrite8+0x610>
  46f8ac:	e59d00d4 	ldr	r0, [sp, #212]
  46f8b0:	e58d50d4 	str	r5, [sp, #212]
  46f8b4:	e3500000 	cmp	r0, #0	; 0x0
  46f8b8:	0a000000 	beq	46f8c0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x85c>
  46f8bc:	ebfc6746 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46f8c0:	e59d00c8 	ldr	r0, [sp, #200]
  46f8c4:	e3500000 	cmp	r0, #0	; 0x0
  46f8c8:	0a000000 	beq	46f8d0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x86c>
  46f8cc:	ebfc6742 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46f8d0:	e59d30d4 	ldr	r3, [sp, #212]
  46f8d4:	e3530000 	cmp	r3, #0	; 0x0
  46f8d8:	0a0003a1 	beq	470764 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1700>
  46f8dc:	e1a01003 	mov	r1, r3
  46f8e0:	e28d00c4 	add	r0, sp, #196	; 0xc4
  46f8e4:	e5933000 	ldr	r3, [r3]
  46f8e8:	e3a02000 	mov	r2, #0	; 0x0
  46f8ec:	e1a0e00f 	mov	lr, pc
  46f8f0:	e593f014 	ldr	pc, [r3, #20]
  46f8f4:	e59d50c4 	ldr	r5, [sp, #196]
  46f8f8:	e3550000 	cmp	r5, #0	; 0x0
  46f8fc:	0a000002 	beq	46f90c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x8a8>
  46f900:	e2850004 	add	r0, r5, #4	; 0x4
  46f904:	e3a01001 	mov	r1, #1	; 0x1
  46f908:	ebfc5ccc 	bl	386c40 <__aeabi_uwrite8+0x610>
  46f90c:	e59d00d0 	ldr	r0, [sp, #208]
  46f910:	e58d50d0 	str	r5, [sp, #208]
  46f914:	e3500000 	cmp	r0, #0	; 0x0
  46f918:	0a000000 	beq	46f920 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x8bc>
  46f91c:	ebfc672e 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46f920:	e59d00c4 	ldr	r0, [sp, #196]
  46f924:	e3500000 	cmp	r0, #0	; 0x0
  46f928:	0a000000 	beq	46f930 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x8cc>
  46f92c:	ebfc672a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46f930:	e59d30d0 	ldr	r3, [sp, #208]
  46f934:	e3530000 	cmp	r3, #0	; 0x0
  46f938:	0a0003ff 	beq	47093c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x18d8>
  46f93c:	e5930008 	ldr	r0, [r3, #8]
  46f940:	e3500000 	cmp	r0, #0	; 0x0
  46f944:	e58d00b8 	str	r0, [sp, #184]
  46f948:	01a02000 	moveq	r2, r0
  46f94c:	0a000002 	beq	46f95c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x8f8>
  46f950:	e3a01001 	mov	r1, #1	; 0x1
  46f954:	ebfc5cb9 	bl	386c40 <__aeabi_uwrite8+0x610>
  46f958:	e59d20b8 	ldr	r2, [sp, #184]
  46f95c:	e59d30cc 	ldr	r3, [sp, #204]
  46f960:	e28d00b8 	add	r0, sp, #184	; 0xb8
  46f964:	e58d20cc 	str	r2, [sp, #204]
  46f968:	e58d30b8 	str	r3, [sp, #184]
  46f96c:	ebfe1454 	bl	3f4ac4 <_ZN5boost13intrusive_ptrIN6glitch5video14CVertexStreamsEED1Ev>
  46f970:	e59d00cc 	ldr	r0, [sp, #204]
  46f974:	e3500000 	cmp	r0, #0	; 0x0
  46f978:	0a0003f9 	beq	470964 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1900>
  46f97c:	e3a01001 	mov	r1, #1	; 0x1
  46f980:	e2802014 	add	r2, r0, #20	; 0x14
  46f984:	e5903010 	ldr	r3, [r0, #16]
  46f988:	eb0b3e83 	bl	73f39c <_ZN6glitch5video14CVertexStreams9getStreamENS0_18E_VERTEX_ATTRIBUTEEPNS0_13SVertexStreamES4_>
  46f98c:	e1a0a000 	mov	sl, r0
  46f990:	e5900000 	ldr	r0, [r0]
  46f994:	e3500000 	cmp	r0, #0	; 0x0
  46f998:	0a0002e7 	beq	47053c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x14d8>
  46f99c:	e3a01005 	mov	r1, #5	; 0x5
  46f9a0:	e3e03000 	mvn	r3, #0	; 0x0
  46f9a4:	e3a02000 	mov	r2, #0	; 0x0
  46f9a8:	e3a07000 	mov	r7, #0	; 0x0
  46f9ac:	eb0b45f4 	bl	741184 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSEjj>
  46f9b0:	e51f3538 	ldr	r3, [pc, #-1336]	; 46f480 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x41c>
  46f9b4:	e59a8004 	ldr	r8, [sl, #4]
  46f9b8:	e2841e13 	add	r1, r4, #304	; 0x130
  46f9bc:	e08f3003 	add	r3, pc, r3
  46f9c0:	e58d3024 	str	r3, [sp, #36]
  46f9c4:	e51f3548 	ldr	r3, [pc, #-1352]	; 46f484 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x420>
  46f9c8:	e58d1034 	str	r1, [sp, #52]
  46f9cc:	e08f3003 	add	r3, pc, r3
  46f9d0:	e58d3028 	str	r3, [sp, #40]
  46f9d4:	e51f3554 	ldr	r3, [pc, #-1364]	; 46f488 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x424>
  46f9d8:	e51f9554 	ldr	r9, [pc, #-1364]	; 46f48c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x428>
  46f9dc:	e08f3003 	add	r3, pc, r3
  46f9e0:	e58d302c 	str	r3, [sp, #44]
  46f9e4:	e51f355c 	ldr	r3, [pc, #-1372]	; 46f490 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x42c>
  46f9e8:	e08f3003 	add	r3, pc, r3
  46f9ec:	e58d3018 	str	r3, [sp, #24]
  46f9f0:	e59d30d0 	ldr	r3, [sp, #208]
  46f9f4:	e3530000 	cmp	r3, #0	; 0x0
  46f9f8:	e0808008 	add	r8, r0, r8
  46f9fc:	0a000025 	beq	46fa98 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xa34>
  46fa00:	e5935008 	ldr	r5, [r3, #8]
  46fa04:	e3550000 	cmp	r5, #0	; 0x0
  46fa08:	0a00002b 	beq	46fabc <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xa58>
  46fa0c:	e1a00005 	mov	r0, r5
  46fa10:	e3a01001 	mov	r1, #1	; 0x1
  46fa14:	ebfc5c89 	bl	386c40 <__aeabi_uwrite8+0x610>
  46fa18:	e1a00005 	mov	r0, r5
  46fa1c:	e3a01001 	mov	r1, #1	; 0x1
  46fa20:	e595b008 	ldr	fp, [r5, #8]
  46fa24:	ebfc5c93 	bl	386c78 <__aeabi_uwrite8+0x648>
  46fa28:	e3500000 	cmp	r0, #0	; 0x0
  46fa2c:	1a000003 	bne	46fa40 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x9dc>
  46fa30:	e1a00005 	mov	r0, r5
  46fa34:	eb0b3d77 	bl	73f018 <_ZN6glitch5video14CVertexStreamsD1Ev>
  46fa38:	e1a00005 	mov	r0, r5
  46fa3c:	ebfc7308 	bl	38c664 <_ZdlPv>
  46fa40:	e157000b 	cmp	r7, fp
  46fa44:	2a000049 	bcs	46fb70 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xb0c>
  46fa48:	e1da30be 	ldrh	r3, [sl, #14]
  46fa4c:	e5942138 	ldr	r2, [r4, #312]
  46fa50:	e594b134 	ldr	fp, [r4, #308]
  46fa54:	e0030793 	mul	r3, r3, r7
  46fa58:	e15b0002 	cmp	fp, r2
  46fa5c:	e0882003 	add	r2, r8, r3
  46fa60:	0a0002bf 	beq	470564 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1500>
  46fa64:	e35b0000 	cmp	fp, #0	; 0x0
  46fa68:	0a000004 	beq	46fa80 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xa1c>
  46fa6c:	edd27a00 	flds	s15, [r2]
  46fa70:	edcb7a00 	fsts	s15, [fp]
  46fa74:	edd27a01 	flds	s15, [r2, #4]
  46fa78:	edcb7a01 	fsts	s15, [fp, #4]
  46fa7c:	e594b134 	ldr	fp, [r4, #308]
  46fa80:	e2877001 	add	r7, r7, #1	; 0x1
  46fa84:	e28bb008 	add	fp, fp, #8	; 0x8
  46fa88:	e584b134 	str	fp, [r4, #308]
  46fa8c:	e59d30d0 	ldr	r3, [sp, #208]
  46fa90:	e3530000 	cmp	r3, #0	; 0x0
  46fa94:	1affffd9 	bne	46fa00 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x99c>
  46fa98:	e59d302c 	ldr	r3, [sp, #44]
  46fa9c:	e3a010a6 	mov	r1, #166	; 0xa6
  46faa0:	e59d0024 	ldr	r0, [sp, #36]
  46faa4:	e59d2028 	ldr	r2, [sp, #40]
  46faa8:	ebfc0634 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46faac:	e59d30d0 	ldr	r3, [sp, #208]
  46fab0:	e5935008 	ldr	r5, [r3, #8]
  46fab4:	e3550000 	cmp	r5, #0	; 0x0
  46fab8:	1affffd3 	bne	46fa0c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x9a8>
  46fabc:	e51f3630 	ldr	r3, [pc, #-1584]	; 46f494 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x430>
  46fac0:	e3a010a6 	mov	r1, #166	; 0xa6
  46fac4:	e59d0018 	ldr	r0, [sp, #24]
  46fac8:	e08f2009 	add	r2, pc, r9
  46facc:	e08f3003 	add	r3, pc, r3
  46fad0:	ebfc062a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46fad4:	eaffffcf 	b	46fa18 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x9b4>
  46fad8:	9affff00 	bls	46f6e0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x67c>
  46fadc:	e59d3050 	ldr	r3, [sp, #80]
  46fae0:	e15a0003 	cmp	sl, r3
  46fae4:	01a0100b 	moveq	r1, fp
  46fae8:	0a000009 	beq	46fb14 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xab0>
  46faec:	e1a0000a 	mov	r0, sl
  46faf0:	eb1f3df3 	bl	c3f2c4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x7188>
  46faf4:	e59d2058 	ldr	r2, [sp, #88]
  46faf8:	e5903010 	ldr	r3, [r0, #16]
  46fafc:	e1520003 	cmp	r2, r3
  46fb00:	2a00012f 	bcs	46ffc4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xf60>
  46fb04:	e59a100c 	ldr	r1, [sl, #12]
  46fb08:	e3510000 	cmp	r1, #0	; 0x0
  46fb0c:	11a01000 	movne	r1, r0
  46fb10:	1afffeed 	bne	46f6cc <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x668>
  46fb14:	e1a0200a 	mov	r2, sl
  46fb18:	e1a00006 	mov	r0, r6
  46fb1c:	e1a03008 	mov	r3, r8
  46fb20:	eb0094e9 	bl	494ecc <_ZNSt8_Rb_treeIjSt4pairIKjSt6vectorIj13GameAllocatorIjEEESt10_Select1stIS6_ESt4lessIjESaIS6_EE10_M_insert_EPKSt18_Rb_tree_node_baseSF_RKS6_>
  46fb24:	e1a09000 	mov	r9, r0
  46fb28:	eafffeec 	b	46f6e0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x67c>
  46fb2c:	eb008288 	bl	490554 <_ZNKSt6vectorIj13GameAllocatorIjEE4sizeEv>
  46fb30:	e1500008 	cmp	r0, r8
  46fb34:	3a000100 	bcc	46ff3c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xed8>
  46fb38:	e5950014 	ldr	r0, [r5, #20]
  46fb3c:	e5951018 	ldr	r1, [r5, #24]
  46fb40:	e5962000 	ldr	r2, [r6]
  46fb44:	eb00959d 	bl	4951c0 <_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mIjEEPT_PKS3_S6_S4_>
  46fb48:	e5963000 	ldr	r3, [r6]
  46fb4c:	e0838108 	add	r8, r3, r8, lsl #2
  46fb50:	eaffff3f 	b	46f854 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x7f0>
  46fb54:	e1a08108 	lsl	r8, r8, #2
  46fb58:	e58d3008 	str	r3, [sp, #8]
  46fb5c:	e1a00008 	mov	r0, r8
  46fb60:	ebfc7200 	bl	38c368 <_Z11CustomAllocj>
  46fb64:	e59d3008 	ldr	r3, [sp, #8]
  46fb68:	e1a0a000 	mov	sl, r0
  46fb6c:	eaffff22 	b	46f7fc <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x798>
  46fb70:	e3580000 	cmp	r8, #0	; 0x0
  46fb74:	0a00000c 	beq	46fbac <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xb48>
  46fb78:	e59a0000 	ldr	r0, [sl]
  46fb7c:	e3500000 	cmp	r0, #0	; 0x0
  46fb80:	1a000008 	bne	46fba8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xb44>
  46fb84:	e51f06f4 	ldr	r0, [pc, #-1780]	; 46f498 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x434>
  46fb88:	e3a010a6 	mov	r1, #166	; 0xa6
  46fb8c:	e51f26f8 	ldr	r2, [pc, #-1784]	; 46f49c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x438>
  46fb90:	e51f36f8 	ldr	r3, [pc, #-1784]	; 46f4a0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x43c>
  46fb94:	e08f0000 	add	r0, pc, r0
  46fb98:	e08f2002 	add	r2, pc, r2
  46fb9c:	e08f3003 	add	r3, pc, r3
  46fba0:	ebfc05f6 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46fba4:	e59a0000 	ldr	r0, [sl]
  46fba8:	ebfc669b 	bl	38961c <_ZNK6glitch5video7IBuffer5unmapEv>
  46fbac:	e5943170 	ldr	r3, [r4, #368]
  46fbb0:	e3530000 	cmp	r3, #0	; 0x0
  46fbb4:	0a0000a4 	beq	46fe4c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xde8>
  46fbb8:	e1a01003 	mov	r1, r3
  46fbbc:	e28d00c0 	add	r0, sp, #192	; 0xc0
  46fbc0:	e5933000 	ldr	r3, [r3]
  46fbc4:	e1a0e00f 	mov	lr, pc
  46fbc8:	e593f0f8 	ldr	pc, [r3, #248]
  46fbcc:	e59d50c0 	ldr	r5, [sp, #192]
  46fbd0:	e3550000 	cmp	r5, #0	; 0x0
  46fbd4:	0a000002 	beq	46fbe4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xb80>
  46fbd8:	e2850004 	add	r0, r5, #4	; 0x4
  46fbdc:	e3a01001 	mov	r1, #1	; 0x1
  46fbe0:	ebfc5c16 	bl	386c40 <__aeabi_uwrite8+0x610>
  46fbe4:	e59d00d4 	ldr	r0, [sp, #212]
  46fbe8:	e58d50d4 	str	r5, [sp, #212]
  46fbec:	e3500000 	cmp	r0, #0	; 0x0
  46fbf0:	0a000000 	beq	46fbf8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xb94>
  46fbf4:	ebfc6678 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46fbf8:	e59d00c0 	ldr	r0, [sp, #192]
  46fbfc:	e3500000 	cmp	r0, #0	; 0x0
  46fc00:	0a000000 	beq	46fc08 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xba4>
  46fc04:	ebfc6674 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46fc08:	e59d30d4 	ldr	r3, [sp, #212]
  46fc0c:	e3530000 	cmp	r3, #0	; 0x0
  46fc10:	0a0002bf 	beq	470714 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x16b0>
  46fc14:	e1a01003 	mov	r1, r3
  46fc18:	e28d00bc 	add	r0, sp, #188	; 0xbc
  46fc1c:	e5933000 	ldr	r3, [r3]
  46fc20:	e3a02000 	mov	r2, #0	; 0x0
  46fc24:	e1a0e00f 	mov	lr, pc
  46fc28:	e593f014 	ldr	pc, [r3, #20]
  46fc2c:	e59d50bc 	ldr	r5, [sp, #188]
  46fc30:	e3550000 	cmp	r5, #0	; 0x0
  46fc34:	0a000002 	beq	46fc44 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xbe0>
  46fc38:	e2850004 	add	r0, r5, #4	; 0x4
  46fc3c:	e3a01001 	mov	r1, #1	; 0x1
  46fc40:	ebfc5bfe 	bl	386c40 <__aeabi_uwrite8+0x610>
  46fc44:	e59d00d0 	ldr	r0, [sp, #208]
  46fc48:	e58d50d0 	str	r5, [sp, #208]
  46fc4c:	e3500000 	cmp	r0, #0	; 0x0
  46fc50:	0a000000 	beq	46fc58 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xbf4>
  46fc54:	ebfc6660 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46fc58:	e59d00bc 	ldr	r0, [sp, #188]
  46fc5c:	e3500000 	cmp	r0, #0	; 0x0
  46fc60:	0a000000 	beq	46fc68 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xc04>
  46fc64:	ebfc665c 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46fc68:	e59d30d0 	ldr	r3, [sp, #208]
  46fc6c:	e3530000 	cmp	r3, #0	; 0x0
  46fc70:	0a0002b1 	beq	47073c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x16d8>
  46fc74:	e5930008 	ldr	r0, [r3, #8]
  46fc78:	e3500000 	cmp	r0, #0	; 0x0
  46fc7c:	e58d00b4 	str	r0, [sp, #180]
  46fc80:	01a02000 	moveq	r2, r0
  46fc84:	0a000002 	beq	46fc94 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xc30>
  46fc88:	e3a01001 	mov	r1, #1	; 0x1
  46fc8c:	ebfc5beb 	bl	386c40 <__aeabi_uwrite8+0x610>
  46fc90:	e59d20b4 	ldr	r2, [sp, #180]
  46fc94:	e59d30cc 	ldr	r3, [sp, #204]
  46fc98:	e28d00b4 	add	r0, sp, #180	; 0xb4
  46fc9c:	e58d20cc 	str	r2, [sp, #204]
  46fca0:	e58d30b4 	str	r3, [sp, #180]
  46fca4:	ebfe1386 	bl	3f4ac4 <_ZN5boost13intrusive_ptrIN6glitch5video14CVertexStreamsEED1Ev>
  46fca8:	e59d00cc 	ldr	r0, [sp, #204]
  46fcac:	e3500000 	cmp	r0, #0	; 0x0
  46fcb0:	0a000335 	beq	47098c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1928>
  46fcb4:	e3a01001 	mov	r1, #1	; 0x1
  46fcb8:	e2802014 	add	r2, r0, #20	; 0x14
  46fcbc:	e5903010 	ldr	r3, [r0, #16]
  46fcc0:	eb0b3db5 	bl	73f39c <_ZN6glitch5video14CVertexStreams9getStreamENS0_18E_VERTEX_ATTRIBUTEEPNS0_13SVertexStreamES4_>
  46fcc4:	e1a0a000 	mov	sl, r0
  46fcc8:	e5900000 	ldr	r0, [r0]
  46fccc:	e3500000 	cmp	r0, #0	; 0x0
  46fcd0:	0a00020f 	beq	470514 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x14b0>
  46fcd4:	e3e03000 	mvn	r3, #0	; 0x0
  46fcd8:	e3a01005 	mov	r1, #5	; 0x5
  46fcdc:	e3a02000 	mov	r2, #0	; 0x0
  46fce0:	e3a07000 	mov	r7, #0	; 0x0
  46fce4:	eb0b4526 	bl	741184 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSEjj>
  46fce8:	e51f384c 	ldr	r3, [pc, #-2124]	; 46f4a4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x440>
  46fcec:	e59a8004 	ldr	r8, [sl, #4]
  46fcf0:	e284cf4f 	add	ip, r4, #316	; 0x13c
  46fcf4:	e08f3003 	add	r3, pc, r3
  46fcf8:	e58d3024 	str	r3, [sp, #36]
  46fcfc:	e51f385c 	ldr	r3, [pc, #-2140]	; 46f4a8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x444>
  46fd00:	e58dc034 	str	ip, [sp, #52]
  46fd04:	e08f3003 	add	r3, pc, r3
  46fd08:	e58d3028 	str	r3, [sp, #40]
  46fd0c:	e51f3868 	ldr	r3, [pc, #-2152]	; 46f4ac <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x448>
  46fd10:	e51f9868 	ldr	r9, [pc, #-2152]	; 46f4b0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x44c>
  46fd14:	e08f3003 	add	r3, pc, r3
  46fd18:	e58d302c 	str	r3, [sp, #44]
  46fd1c:	e51f3870 	ldr	r3, [pc, #-2160]	; 46f4b4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x450>
  46fd20:	e08f3003 	add	r3, pc, r3
  46fd24:	e58d3018 	str	r3, [sp, #24]
  46fd28:	e59d30d0 	ldr	r3, [sp, #208]
  46fd2c:	e3530000 	cmp	r3, #0	; 0x0
  46fd30:	e0808008 	add	r8, r0, r8
  46fd34:	0a000025 	beq	46fdd0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xd6c>
  46fd38:	e5935008 	ldr	r5, [r3, #8]
  46fd3c:	e3550000 	cmp	r5, #0	; 0x0
  46fd40:	0a00002b 	beq	46fdf4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xd90>
  46fd44:	e1a00005 	mov	r0, r5
  46fd48:	e3a01001 	mov	r1, #1	; 0x1
  46fd4c:	ebfc5bbb 	bl	386c40 <__aeabi_uwrite8+0x610>
  46fd50:	e1a00005 	mov	r0, r5
  46fd54:	e3a01001 	mov	r1, #1	; 0x1
  46fd58:	e595b008 	ldr	fp, [r5, #8]
  46fd5c:	ebfc5bc5 	bl	386c78 <__aeabi_uwrite8+0x648>
  46fd60:	e3500000 	cmp	r0, #0	; 0x0
  46fd64:	1a000003 	bne	46fd78 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xd14>
  46fd68:	e1a00005 	mov	r0, r5
  46fd6c:	eb0b3ca9 	bl	73f018 <_ZN6glitch5video14CVertexStreamsD1Ev>
  46fd70:	e1a00005 	mov	r0, r5
  46fd74:	ebfc723a 	bl	38c664 <_ZdlPv>
  46fd78:	e157000b 	cmp	r7, fp
  46fd7c:	2a000023 	bcs	46fe10 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xdac>
  46fd80:	e1da30be 	ldrh	r3, [sl, #14]
  46fd84:	e5942144 	ldr	r2, [r4, #324]
  46fd88:	e594b140 	ldr	fp, [r4, #320]
  46fd8c:	e0030793 	mul	r3, r3, r7
  46fd90:	e15b0002 	cmp	fp, r2
  46fd94:	e0882003 	add	r2, r8, r3
  46fd98:	0a00027b 	beq	47078c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1728>
  46fd9c:	e35b0000 	cmp	fp, #0	; 0x0
  46fda0:	0a000004 	beq	46fdb8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xd54>
  46fda4:	edd27a00 	flds	s15, [r2]
  46fda8:	edcb7a00 	fsts	s15, [fp]
  46fdac:	edd27a01 	flds	s15, [r2, #4]
  46fdb0:	edcb7a01 	fsts	s15, [fp, #4]
  46fdb4:	e594b140 	ldr	fp, [r4, #320]
  46fdb8:	e2877001 	add	r7, r7, #1	; 0x1
  46fdbc:	e28bb008 	add	fp, fp, #8	; 0x8
  46fdc0:	e584b140 	str	fp, [r4, #320]
  46fdc4:	e59d30d0 	ldr	r3, [sp, #208]
  46fdc8:	e3530000 	cmp	r3, #0	; 0x0
  46fdcc:	1affffd9 	bne	46fd38 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xcd4>
  46fdd0:	e59d302c 	ldr	r3, [sp, #44]
  46fdd4:	e3a010a6 	mov	r1, #166	; 0xa6
  46fdd8:	e59d0024 	ldr	r0, [sp, #36]
  46fddc:	e59d2028 	ldr	r2, [sp, #40]
  46fde0:	ebfc0566 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46fde4:	e59d30d0 	ldr	r3, [sp, #208]
  46fde8:	e5935008 	ldr	r5, [r3, #8]
  46fdec:	e3550000 	cmp	r5, #0	; 0x0
  46fdf0:	1affffd3 	bne	46fd44 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xce0>
  46fdf4:	e51f3944 	ldr	r3, [pc, #-2372]	; 46f4b8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x454>
  46fdf8:	e3a010a6 	mov	r1, #166	; 0xa6
  46fdfc:	e59d0018 	ldr	r0, [sp, #24]
  46fe00:	e08f2009 	add	r2, pc, r9
  46fe04:	e08f3003 	add	r3, pc, r3
  46fe08:	ebfc055c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46fe0c:	eaffffcf 	b	46fd50 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xcec>
  46fe10:	e3580000 	cmp	r8, #0	; 0x0
  46fe14:	0a00000c 	beq	46fe4c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xde8>
  46fe18:	e59a0000 	ldr	r0, [sl]
  46fe1c:	e3500000 	cmp	r0, #0	; 0x0
  46fe20:	1a000008 	bne	46fe48 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xde4>
  46fe24:	e51f0970 	ldr	r0, [pc, #-2416]	; 46f4bc <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x458>
  46fe28:	e3a010a6 	mov	r1, #166	; 0xa6
  46fe2c:	e51f2974 	ldr	r2, [pc, #-2420]	; 46f4c0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x45c>
  46fe30:	e51f3974 	ldr	r3, [pc, #-2420]	; 46f4c4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x460>
  46fe34:	e08f0000 	add	r0, pc, r0
  46fe38:	e08f2002 	add	r2, pc, r2
  46fe3c:	e08f3003 	add	r3, pc, r3
  46fe40:	ebfc054e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46fe44:	e59a0000 	ldr	r0, [sl]
  46fe48:	ebfc65f3 	bl	38961c <_ZNK6glitch5video7IBuffer5unmapEv>
  46fe4c:	e1a00004 	mov	r0, r4
  46fe50:	ebfffb43 	bl	46eb64 <_ZN21CustomSkyBoxSceneNode20UpdateSkyboxLightingEv>
  46fe54:	e59d101c 	ldr	r1, [sp, #28]
  46fe58:	e3510000 	cmp	r1, #0	; 0x0
  46fe5c:	0a000004 	beq	46fe74 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xe10>
  46fe60:	e59d2030 	ldr	r2, [sp, #48]
  46fe64:	e5920000 	ldr	r0, [r2]
  46fe68:	e3500000 	cmp	r0, #0	; 0x0
  46fe6c:	0a0000fc 	beq	470264 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1200>
  46fe70:	ebfc65e9 	bl	38961c <_ZNK6glitch5video7IBuffer5unmapEv>
  46fe74:	e1a00006 	mov	r0, r6
  46fe78:	e59d1048 	ldr	r1, [sp, #72]
  46fe7c:	eb0088b7 	bl	492160 <_ZNSt8_Rb_treeIjSt4pairIKjSt6vectorIj13GameAllocatorIjEEESt10_Select1stIS6_ESt4lessIjESaIS6_EE8_M_eraseEPSt13_Rb_tree_nodeIS6_E>
  46fe80:	e28d00cc 	add	r0, sp, #204	; 0xcc
  46fe84:	ebfe130e 	bl	3f4ac4 <_ZN5boost13intrusive_ptrIN6glitch5video14CVertexStreamsEED1Ev>
  46fe88:	e59d00d0 	ldr	r0, [sp, #208]
  46fe8c:	e3500000 	cmp	r0, #0	; 0x0
  46fe90:	0a000000 	beq	46fe98 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xe34>
  46fe94:	ebfc65d0 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46fe98:	e59d00d4 	ldr	r0, [sp, #212]
  46fe9c:	e3500000 	cmp	r0, #0	; 0x0
  46fea0:	0a000000 	beq	46fea8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xe44>
  46fea4:	ebfc65cc 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46fea8:	e59dc020 	ldr	ip, [sp, #32]
  46feac:	e1a00004 	mov	r0, r4
  46feb0:	e59da038 	ldr	sl, [sp, #56]
  46feb4:	e59d217c 	ldr	r2, [sp, #380]
  46feb8:	e79c300a 	ldr	r3, [ip, sl]
  46febc:	e5933000 	ldr	r3, [r3]
  46fec0:	e1520003 	cmp	r2, r3
  46fec4:	1a0002ea 	bne	470a74 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1a10>
  46fec8:	e28ddf61 	add	sp, sp, #388	; 0x184
  46fecc:	ecbd8b02 	vldmia	sp!, {d8}
  46fed0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  46fed4:	e59d3054 	ldr	r3, [sp, #84]
  46fed8:	e153000b 	cmp	r3, fp
  46fedc:	0a00000a 	beq	46ff0c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xea8>
  46fee0:	e59d2050 	ldr	r2, [sp, #80]
  46fee4:	e59d3058 	ldr	r3, [sp, #88]
  46fee8:	e5921010 	ldr	r1, [r2, #16]
  46feec:	e1510003 	cmp	r1, r3
  46fef0:	2a000005 	bcs	46ff0c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xea8>
  46fef4:	e1a0100b 	mov	r1, fp
  46fef8:	e1a00006 	mov	r0, r6
  46fefc:	e1a03008 	mov	r3, r8
  46ff00:	eb0093f1 	bl	494ecc <_ZNSt8_Rb_treeIjSt4pairIKjSt6vectorIj13GameAllocatorIjEEESt10_Select1stIS6_ESt4lessIjESaIS6_EE10_M_insert_EPKSt18_Rb_tree_node_baseSF_RKS6_>
  46ff04:	e1a09000 	mov	r9, r0
  46ff08:	eafffdf4 	b	46f6e0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x67c>
  46ff0c:	e28d009c 	add	r0, sp, #156	; 0x9c
  46ff10:	e1a01006 	mov	r1, r6
  46ff14:	e1a02008 	mov	r2, r8
  46ff18:	eb009410 	bl	494f60 <_ZNSt8_Rb_treeIjSt4pairIKjSt6vectorIj13GameAllocatorIjEEESt10_Select1stIS6_ESt4lessIjESaIS6_EE16_M_insert_uniqueERKS6_>
  46ff1c:	e59d909c 	ldr	r9, [sp, #156]
  46ff20:	eafffdee 	b	46f6e0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x67c>
  46ff24:	e28d00a4 	add	r0, sp, #164	; 0xa4
  46ff28:	e1a01006 	mov	r1, r6
  46ff2c:	e1a02008 	mov	r2, r8
  46ff30:	eb00940a 	bl	494f60 <_ZNSt8_Rb_treeIjSt4pairIKjSt6vectorIj13GameAllocatorIjEEESt10_Select1stIS6_ESt4lessIjESaIS6_EE16_M_insert_uniqueERKS6_>
  46ff34:	e59d90a4 	ldr	r9, [sp, #164]
  46ff38:	eafffde8 	b	46f6e0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x67c>
  46ff3c:	e1a00006 	mov	r0, r6
  46ff40:	e595a014 	ldr	sl, [r5, #20]
  46ff44:	eb008182 	bl	490554 <_ZNKSt6vectorIj13GameAllocatorIjEE4sizeEv>
  46ff48:	e5962000 	ldr	r2, [r6]
  46ff4c:	e08a1100 	add	r1, sl, r0, lsl #2
  46ff50:	e1a0000a 	mov	r0, sl
  46ff54:	eb009499 	bl	4951c0 <_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mIjEEPT_PKS3_S6_S4_>
  46ff58:	e1a00006 	mov	r0, r6
  46ff5c:	e595a014 	ldr	sl, [r5, #20]
  46ff60:	eb00817b 	bl	490554 <_ZNKSt6vectorIj13GameAllocatorIjEE4sizeEv>
  46ff64:	e5952018 	ldr	r2, [r5, #24]
  46ff68:	e5963004 	ldr	r3, [r6, #4]
  46ff6c:	e08a0100 	add	r0, sl, r0, lsl #2
  46ff70:	e1500002 	cmp	r0, r2
  46ff74:	0afffef3 	beq	46fb48 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xae4>
  46ff78:	e280c004 	add	ip, r0, #4	; 0x4
  46ff7c:	e1a01007 	mov	r1, r7
  46ff80:	e06cc002 	rsb	ip, ip, r2
  46ff84:	e3ccc003 	bic	ip, ip, #3	; 0x3
  46ff88:	e28cc004 	add	ip, ip, #4	; 0x4
  46ff8c:	e0832001 	add	r2, r3, r1
  46ff90:	e3520000 	cmp	r2, #0	; 0x0
  46ff94:	17902001 	ldrne	r2, [r0, r1]
  46ff98:	17832001 	strne	r2, [r3, r1]
  46ff9c:	e2811004 	add	r1, r1, #4	; 0x4
  46ffa0:	e151000c 	cmp	r1, ip
  46ffa4:	1afffff8 	bne	46ff8c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xf28>
  46ffa8:	eafffee6 	b	46fb48 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xae4>
  46ffac:	e1a02000 	mov	r2, r0
  46ffb0:	e1a03008 	mov	r3, r8
  46ffb4:	e1a00006 	mov	r0, r6
  46ffb8:	eb0093c3 	bl	494ecc <_ZNSt8_Rb_treeIjSt4pairIKjSt6vectorIj13GameAllocatorIjEEESt10_Select1stIS6_ESt4lessIjESaIS6_EE10_M_insert_EPKSt18_Rb_tree_node_baseSF_RKS6_>
  46ffbc:	e1a09000 	mov	r9, r0
  46ffc0:	eafffdc6 	b	46f6e0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x67c>
  46ffc4:	e28d00ac 	add	r0, sp, #172	; 0xac
  46ffc8:	e1a01006 	mov	r1, r6
  46ffcc:	e1a02008 	mov	r2, r8
  46ffd0:	eb0093e2 	bl	494f60 <_ZNSt8_Rb_treeIjSt4pairIKjSt6vectorIj13GameAllocatorIjEEESt10_Select1stIS6_ESt4lessIjESaIS6_EE16_M_insert_uniqueERKS6_>
  46ffd4:	e59d90ac 	ldr	r9, [sp, #172]
  46ffd8:	eafffdc0 	b	46f6e0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x67c>
  46ffdc:	e51f2b1c 	ldr	r2, [pc, #-2844]	; 46f4c8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x464>
  46ffe0:	e1a01004 	mov	r1, r4
  46ffe4:	e1a0000b 	mov	r0, fp
  46ffe8:	e3a03001 	mov	r3, #1	; 0x1
  46ffec:	e08f2002 	add	r2, pc, r2
  46fff0:	ebfff881 	bl	46e1fc <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb>
  46fff4:	e1a01000 	mov	r1, r0
  46fff8:	e59d0018 	ldr	r0, [sp, #24]
  46fffc:	eb008129 	bl	4904a8 <_ZN5boost13intrusive_ptrI11MyBillboardEaSEPS1_>
  470000:	eafffcda 	b	46f370 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x30c>
  470004:	e51f2b40 	ldr	r2, [pc, #-2880]	; 46f4cc <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x468>
  470008:	e1a01004 	mov	r1, r4
  47000c:	e1a0000b 	mov	r0, fp
  470010:	e3a03000 	mov	r3, #0	; 0x0
  470014:	e08f2002 	add	r2, pc, r2
  470018:	ebfff877 	bl	46e1fc <_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKcb>
  47001c:	e1a01000 	mov	r1, r0
  470020:	e1a00005 	mov	r0, r5
  470024:	eb00811f 	bl	4904a8 <_ZN5boost13intrusive_ptrI11MyBillboardEaSEPS1_>
  470028:	eafffcca 	b	46f358 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x2f4>
  47002c:	e5941184 	ldr	r1, [r4, #388]
  470030:	e3510000 	cmp	r1, #0	; 0x0
  470034:	0a000266 	beq	4709d4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1970>
  470038:	e51f2b70 	ldr	r2, [pc, #-2928]	; 46f4d0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x46c>
  47003c:	e28d00f4 	add	r0, sp, #244	; 0xf4
  470040:	e08f2002 	add	r2, pc, r2
  470044:	eb08a25d 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  470048:	e59d30f4 	ldr	r3, [sp, #244]
  47004c:	e3530000 	cmp	r3, #0	; 0x0
  470050:	e584316c 	str	r3, [r4, #364]
  470054:	0a000003 	beq	470068 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1004>
  470058:	e5932000 	ldr	r2, [r3]
  47005c:	e512000c 	ldr	r0, [r2, #-12]
  470060:	e0830000 	add	r0, r3, r0
  470064:	ebfc655c 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  470068:	e5941184 	ldr	r1, [r4, #388]
  47006c:	e3510000 	cmp	r1, #0	; 0x0
  470070:	0a000261 	beq	4709fc <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1998>
  470074:	e51f2ba8 	ldr	r2, [pc, #-2984]	; 46f4d4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x470>
  470078:	e28d00f0 	add	r0, sp, #240	; 0xf0
  47007c:	e08f2002 	add	r2, pc, r2
  470080:	eb08a24e 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  470084:	e59d30f0 	ldr	r3, [sp, #240]
  470088:	e3530000 	cmp	r3, #0	; 0x0
  47008c:	e5843170 	str	r3, [r4, #368]
  470090:	0a000003 	beq	4700a4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1040>
  470094:	e5932000 	ldr	r2, [r3]
  470098:	e512000c 	ldr	r0, [r2, #-12]
  47009c:	e0830000 	add	r0, r3, r0
  4700a0:	ebfc654d 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4700a4:	e51f2bd4 	ldr	r2, [pc, #-3028]	; 46f4d8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x474>
  4700a8:	e3a03000 	mov	r3, #0	; 0x0
  4700ac:	e51f7bd8 	ldr	r7, [pc, #-3032]	; 46f4dc <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x478>
  4700b0:	e1a05003 	mov	r5, r3
  4700b4:	e08f2002 	add	r2, pc, r2
  4700b8:	e58d2018 	str	r2, [sp, #24]
  4700bc:	e51f2be4 	ldr	r2, [pc, #-3044]	; 46f4e0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x47c>
  4700c0:	e08f7007 	add	r7, pc, r7
  4700c4:	e284af5d 	add	sl, r4, #372	; 0x174
  4700c8:	e28d60fc 	add	r6, sp, #252	; 0xfc
  4700cc:	e08f2002 	add	r2, pc, r2
  4700d0:	e58d2030 	str	r2, [sp, #48]
  4700d4:	e51f2bf8 	ldr	r2, [pc, #-3064]	; 46f4e4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x480>
  4700d8:	e28d80e8 	add	r8, sp, #232	; 0xe8
  4700dc:	e58d30ec 	str	r3, [sp, #236]
  4700e0:	e08f2002 	add	r2, pc, r2
  4700e4:	e58d2024 	str	r2, [sp, #36]
  4700e8:	e51f2c08 	ldr	r2, [pc, #-3080]	; 46f4e8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x484>
  4700ec:	e08f2002 	add	r2, pc, r2
  4700f0:	e58d201c 	str	r2, [sp, #28]
  4700f4:	ea000006 	b	470114 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x10b0>
  4700f8:	e1a0000a 	mov	r0, sl
  4700fc:	e28d10ec 	add	r1, sp, #236	; 0xec
  470100:	eb00809b 	bl	490374 <_ZNSt6vectorIPN6glitch7collada14CMeshSceneNodeESaIS3_EE9push_backERKS3_>
  470104:	e59d30ec 	ldr	r3, [sp, #236]
  470108:	e3530000 	cmp	r3, #0	; 0x0
  47010c:	0a00002a 	beq	4701bc <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1158>
  470110:	e2855001 	add	r5, r5, #1	; 0x1
  470114:	e1a01007 	mov	r1, r7
  470118:	e1a00006 	mov	r0, r6
  47011c:	e1a02005 	mov	r2, r5
  470120:	ebfc0439 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  470124:	e5941184 	ldr	r1, [r4, #388]
  470128:	e3510000 	cmp	r1, #0	; 0x0
  47012c:	0a000045 	beq	470248 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x11e4>
  470130:	e1a00008 	mov	r0, r8
  470134:	e1a02006 	mov	r2, r6
  470138:	eb08a220 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  47013c:	e59d30e8 	ldr	r3, [sp, #232]
  470140:	e3530000 	cmp	r3, #0	; 0x0
  470144:	e58d30ec 	str	r3, [sp, #236]
  470148:	0a000004 	beq	470160 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x10fc>
  47014c:	e5932000 	ldr	r2, [r3]
  470150:	e512000c 	ldr	r0, [r2, #-12]
  470154:	e0830000 	add	r0, r3, r0
  470158:	ebfc651f 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  47015c:	e59d30ec 	ldr	r3, [sp, #236]
  470160:	e3530000 	cmp	r3, #0	; 0x0
  470164:	1affffe3 	bne	4700f8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1094>
  470168:	e59d101c 	ldr	r1, [sp, #28]
  47016c:	e1a00006 	mov	r0, r6
  470170:	e1a02005 	mov	r2, r5
  470174:	ebfc0424 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  470178:	e5941184 	ldr	r1, [r4, #388]
  47017c:	e3510000 	cmp	r1, #0	; 0x0
  470180:	0a000227 	beq	470a24 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x19c0>
  470184:	e28d00e4 	add	r0, sp, #228	; 0xe4
  470188:	e1a02006 	mov	r2, r6
  47018c:	eb08a20b 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  470190:	e59d30e4 	ldr	r3, [sp, #228]
  470194:	e3530000 	cmp	r3, #0	; 0x0
  470198:	e58d30ec 	str	r3, [sp, #236]
  47019c:	0a000004 	beq	4701b4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1150>
  4701a0:	e5932000 	ldr	r2, [r3]
  4701a4:	e512000c 	ldr	r0, [r2, #-12]
  4701a8:	e0830000 	add	r0, r3, r0
  4701ac:	ebfc650a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4701b0:	e59d30ec 	ldr	r3, [sp, #236]
  4701b4:	e3530000 	cmp	r3, #0	; 0x0
  4701b8:	1affffce 	bne	4700f8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1094>
  4701bc:	e5940174 	ldr	r0, [r4, #372]
  4701c0:	e5941178 	ldr	r1, [r4, #376]
  4701c4:	eb00c4f1 	bl	4a1590 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x3af0>
  4701c8:	e5940184 	ldr	r0, [r4, #388]
  4701cc:	e3500000 	cmp	r0, #0	; 0x0
  4701d0:	0a00021d 	beq	470a4c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x19e8>
  4701d4:	eb08a12c 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4701d8:	e3a01000 	mov	r1, #0	; 0x0
  4701dc:	e5903000 	ldr	r3, [r0]
  4701e0:	e5933008 	ldr	r3, [r3, #8]
  4701e4:	e1a00003 	mov	r0, r3
  4701e8:	e5843180 	str	r3, [r4, #384]
  4701ec:	e5933000 	ldr	r3, [r3]
  4701f0:	e1a0e00f 	mov	lr, pc
  4701f4:	e593f034 	ldr	pc, [r3, #52]
  4701f8:	e5943180 	ldr	r3, [r4, #384]
  4701fc:	e1a00003 	mov	r0, r3
  470200:	e5933000 	ldr	r3, [r3]
  470204:	e1a0e00f 	mov	lr, pc
  470208:	e593f044 	ldr	pc, [r3, #68]
  47020c:	e5941184 	ldr	r1, [r4, #388]
  470210:	e3510000 	cmp	r1, #0	; 0x0
  470214:	e5903000 	ldr	r3, [r0]
  470218:	e5843188 	str	r3, [r4, #392]
  47021c:	1afffc01 	bne	46f228 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1c4>
  470220:	e51f0d38 	ldr	r0, [pc, #-3384]	; 46f4f0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x48c>
  470224:	e28110a6 	add	r1, r1, #166	; 0xa6
  470228:	e51f2d3c 	ldr	r2, [pc, #-3388]	; 46f4f4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x490>
  47022c:	e51f3d3c 	ldr	r3, [pc, #-3388]	; 46f4f8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x494>
  470230:	e08f0000 	add	r0, pc, r0
  470234:	e08f2002 	add	r2, pc, r2
  470238:	e08f3003 	add	r3, pc, r3
  47023c:	ebfc044f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  470240:	e5941184 	ldr	r1, [r4, #388]
  470244:	eafffbf7 	b	46f228 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1c4>
  470248:	e3a010a6 	mov	r1, #166	; 0xa6
  47024c:	e59d0018 	ldr	r0, [sp, #24]
  470250:	e59d2030 	ldr	r2, [sp, #48]
  470254:	e59d3024 	ldr	r3, [sp, #36]
  470258:	ebfc0448 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  47025c:	e5941184 	ldr	r1, [r4, #388]
  470260:	eaffffb2 	b	470130 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x10cc>
  470264:	e51f0d70 	ldr	r0, [pc, #-3440]	; 46f4fc <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x498>
  470268:	e3a010a6 	mov	r1, #166	; 0xa6
  47026c:	e51f2d74 	ldr	r2, [pc, #-3444]	; 46f500 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x49c>
  470270:	e51f3d74 	ldr	r3, [pc, #-3444]	; 46f504 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4a0>
  470274:	e08f0000 	add	r0, pc, r0
  470278:	e08f2002 	add	r2, pc, r2
  47027c:	e08f3003 	add	r3, pc, r3
  470280:	ebfc043e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  470284:	e59d3030 	ldr	r3, [sp, #48]
  470288:	e5930000 	ldr	r0, [r3]
  47028c:	eafffef7 	b	46fe70 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xe0c>
  470290:	e289a014 	add	sl, r9, #20	; 0x14
  470294:	e1a0000a 	mov	r0, sl
  470298:	eb0080ad 	bl	490554 <_ZNKSt6vectorIj13GameAllocatorIjEE4sizeEv>
  47029c:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  4702a0:	0a0001fa 	beq	470a90 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1a2c>
  4702a4:	e1a0000a 	mov	r0, sl
  4702a8:	eb0080a9 	bl	490554 <_ZNKSt6vectorIj13GameAllocatorIjEE4sizeEv>
  4702ac:	e1a03000 	mov	r3, r0
  4702b0:	e1a0000a 	mov	r0, sl
  4702b4:	e58d3008 	str	r3, [sp, #8]
  4702b8:	eb0080a5 	bl	490554 <_ZNKSt6vectorIj13GameAllocatorIjEE4sizeEv>
  4702bc:	e59d3008 	ldr	r3, [sp, #8]
  4702c0:	e3500000 	cmp	r0, #0	; 0x0
  4702c4:	11a02000 	movne	r2, r0
  4702c8:	03a02001 	moveq	r2, #1	; 0x1
  4702cc:	e1a0000a 	mov	r0, sl
  4702d0:	e082a003 	add	sl, r2, r3
  4702d4:	eb00809e 	bl	490554 <_ZNKSt6vectorIj13GameAllocatorIjEE4sizeEv>
  4702d8:	e15a0000 	cmp	sl, r0
  4702dc:	33e0a103 	mvncc	sl, #-1073741824	; 0xc0000000
  4702e0:	3a000002 	bcc	4702f0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x128c>
  4702e4:	e3e03103 	mvn	r3, #-1073741824	; 0xc0000000
  4702e8:	e15a0003 	cmp	sl, r3
  4702ec:	21a0a003 	movcs	sl, r3
  4702f0:	e5993014 	ldr	r3, [r9, #20]
  4702f4:	e35a0000 	cmp	sl, #0	; 0x0
  4702f8:	058da03c 	streq	sl, [sp, #60]
  4702fc:	e063300b 	rsb	r3, r3, fp
  470300:	e1a03143 	asr	r3, r3, #2
  470304:	0a000006 	beq	470324 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x12c0>
  470308:	e1a0a10a 	lsl	sl, sl, #2
  47030c:	e58d3008 	str	r3, [sp, #8]
  470310:	e1a0000a 	mov	r0, sl
  470314:	e58da03c 	str	sl, [sp, #60]
  470318:	ebfc7012 	bl	38c368 <_Z11CustomAllocj>
  47031c:	e59d3008 	ldr	r3, [sp, #8]
  470320:	e1a0a000 	mov	sl, r0
  470324:	e08a2103 	add	r2, sl, r3, lsl #2
  470328:	e3520000 	cmp	r2, #0	; 0x0
  47032c:	178a5103 	strne	r5, [sl, r3, lsl #2]
  470330:	e5991014 	ldr	r1, [r9, #20]
  470334:	e15b0001 	cmp	fp, r1
  470338:	01a0300a 	moveq	r3, sl
  47033c:	0a00000d 	beq	470378 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1314>
  470340:	e2812004 	add	r2, r1, #4	; 0x4
  470344:	e3a03000 	mov	r3, #0	; 0x0
  470348:	e062200b 	rsb	r2, r2, fp
  47034c:	e3c20003 	bic	r0, r2, #3	; 0x3
  470350:	e2800004 	add	r0, r0, #4	; 0x4
  470354:	e08a2003 	add	r2, sl, r3
  470358:	e3520000 	cmp	r2, #0	; 0x0
  47035c:	17912003 	ldrne	r2, [r1, r3]
  470360:	178a2003 	strne	r2, [sl, r3]
  470364:	e2833004 	add	r3, r3, #4	; 0x4
  470368:	e1530000 	cmp	r3, r0
  47036c:	1afffff8 	bne	470354 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x12f0>
  470370:	e081b003 	add	fp, r1, r3
  470374:	e08a3003 	add	r3, sl, r3
  470378:	e5990018 	ldr	r0, [r9, #24]
  47037c:	e283c004 	add	ip, r3, #4	; 0x4
  470380:	e150000b 	cmp	r0, fp
  470384:	0a00000d 	beq	4703c0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x135c>
  470388:	e1a0200b 	mov	r2, fp
  47038c:	e1a0300c 	mov	r3, ip
  470390:	e3530000 	cmp	r3, #0	; 0x0
  470394:	15921000 	ldrne	r1, [r2]
  470398:	e2822004 	add	r2, r2, #4	; 0x4
  47039c:	15831000 	strne	r1, [r3]
  4703a0:	e1500002 	cmp	r0, r2
  4703a4:	e2833004 	add	r3, r3, #4	; 0x4
  4703a8:	1afffff8 	bne	470390 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x132c>
  4703ac:	e28bb004 	add	fp, fp, #4	; 0x4
  4703b0:	e06b3000 	rsb	r3, fp, r0
  4703b4:	e3c33003 	bic	r3, r3, #3	; 0x3
  4703b8:	e2833004 	add	r3, r3, #4	; 0x4
  4703bc:	e08cc003 	add	ip, ip, r3
  4703c0:	e5990014 	ldr	r0, [r9, #20]
  4703c4:	e3500000 	cmp	r0, #0	; 0x0
  4703c8:	0a000003 	beq	4703dc <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1378>
  4703cc:	e3a01000 	mov	r1, #0	; 0x0
  4703d0:	e58dc010 	str	ip, [sp, #16]
  4703d4:	ebfc6fe9 	bl	38c380 <_Z10CustomFreePvi>
  4703d8:	e59dc010 	ldr	ip, [sp, #16]
  4703dc:	e59de03c 	ldr	lr, [sp, #60]
  4703e0:	e2855001 	add	r5, r5, #1	; 0x1
  4703e4:	e589c018 	str	ip, [r9, #24]
  4703e8:	e08a300e 	add	r3, sl, lr
  4703ec:	e589a014 	str	sl, [r9, #20]
  4703f0:	e589301c 	str	r3, [r9, #28]
  4703f4:	eafffccd 	b	46f730 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x6cc>
  4703f8:	e51f0ef8 	ldr	r0, [pc, #-3832]	; 46f508 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4a4>
  4703fc:	e3a010a6 	mov	r1, #166	; 0xa6
  470400:	e51f2efc 	ldr	r2, [pc, #-3836]	; 46f50c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4a8>
  470404:	e51f3efc 	ldr	r3, [pc, #-3836]	; 46f510 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4ac>
  470408:	e08f0000 	add	r0, pc, r0
  47040c:	e08f2002 	add	r2, pc, r2
  470410:	e08f3003 	add	r3, pc, r3
  470414:	ebfc03d9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  470418:	e59d00cc 	ldr	r0, [sp, #204]
  47041c:	eafffbf7 	b	46f400 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x39c>
  470420:	e51f0f14 	ldr	r0, [pc, #-3860]	; 46f514 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4b0>
  470424:	e3a010a6 	mov	r1, #166	; 0xa6
  470428:	e51f2f18 	ldr	r2, [pc, #-3864]	; 46f518 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4b4>
  47042c:	e51f3f18 	ldr	r3, [pc, #-3864]	; 46f51c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4b8>
  470430:	e08f0000 	add	r0, pc, r0
  470434:	e08f2002 	add	r2, pc, r2
  470438:	e08f3003 	add	r3, pc, r3
  47043c:	ebfc03cf 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  470440:	e59d00cc 	ldr	r0, [sp, #204]
  470444:	eafffc46 	b	46f564 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x500>
  470448:	e51f0f30 	ldr	r0, [pc, #-3888]	; 46f520 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4bc>
  47044c:	e3a010a6 	mov	r1, #166	; 0xa6
  470450:	e51f2f34 	ldr	r2, [pc, #-3892]	; 46f524 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4c0>
  470454:	e51f3f34 	ldr	r3, [pc, #-3892]	; 46f528 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4c4>
  470458:	e08f0000 	add	r0, pc, r0
  47045c:	e08f2002 	add	r2, pc, r2
  470460:	e08f3003 	add	r3, pc, r3
  470464:	ebfc03c5 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  470468:	e59de030 	ldr	lr, [sp, #48]
  47046c:	e59e0000 	ldr	r0, [lr]
  470470:	eafffc43 	b	46f584 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x520>
  470474:	e51f0f50 	ldr	r0, [pc, #-3920]	; 46f52c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4c8>
  470478:	e3a010a6 	mov	r1, #166	; 0xa6
  47047c:	e51f2f54 	ldr	r2, [pc, #-3924]	; 46f530 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4cc>
  470480:	e51f3f54 	ldr	r3, [pc, #-3924]	; 46f534 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4d0>
  470484:	e08f0000 	add	r0, pc, r0
  470488:	e08f2002 	add	r2, pc, r2
  47048c:	e08f3003 	add	r3, pc, r3
  470490:	ebfc03ba 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  470494:	e59d30d4 	ldr	r3, [sp, #212]
  470498:	eafffbc6 	b	46f3b8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x354>
  47049c:	e51f0f6c 	ldr	r0, [pc, #-3948]	; 46f538 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4d4>
  4704a0:	e3a010a6 	mov	r1, #166	; 0xa6
  4704a4:	e51f2f70 	ldr	r2, [pc, #-3952]	; 46f53c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4d8>
  4704a8:	e51f3f70 	ldr	r3, [pc, #-3952]	; 46f540 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4dc>
  4704ac:	e08f0000 	add	r0, pc, r0
  4704b0:	e08f2002 	add	r2, pc, r2
  4704b4:	e08f3003 	add	r3, pc, r3
  4704b8:	ebfc03b0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4704bc:	e59d30d0 	ldr	r3, [sp, #208]
  4704c0:	eafffbc5 	b	46f3dc <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x378>
  4704c4:	e51f0f88 	ldr	r0, [pc, #-3976]	; 46f544 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4e0>
  4704c8:	e3a010a6 	mov	r1, #166	; 0xa6
  4704cc:	e51f2f8c 	ldr	r2, [pc, #-3980]	; 46f548 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4e4>
  4704d0:	e51f3f8c 	ldr	r3, [pc, #-3980]	; 46f54c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4e8>
  4704d4:	e08f0000 	add	r0, pc, r0
  4704d8:	e08f2002 	add	r2, pc, r2
  4704dc:	e08f3003 	add	r3, pc, r3
  4704e0:	ebfc03a6 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4704e4:	e59d30dc 	ldr	r3, [sp, #220]
  4704e8:	eafffb6c 	b	46f2a0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x23c>
  4704ec:	e51f0fa4 	ldr	r0, [pc, #-4004]	; 46f550 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4ec>
  4704f0:	e3a010a6 	mov	r1, #166	; 0xa6
  4704f4:	e51f2fa8 	ldr	r2, [pc, #-4008]	; 46f554 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4f0>
  4704f8:	e51f3fa8 	ldr	r3, [pc, #-4008]	; 46f558 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4f4>
  4704fc:	e08f0000 	add	r0, pc, r0
  470500:	e08f2002 	add	r2, pc, r2
  470504:	e08f3003 	add	r3, pc, r3
  470508:	ebfc039c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  47050c:	e59d30d8 	ldr	r3, [sp, #216]
  470510:	eafffb6b 	b	46f2c4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x260>
  470514:	e51f0fc0 	ldr	r0, [pc, #-4032]	; 46f55c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4f8>
  470518:	e3a010a6 	mov	r1, #166	; 0xa6
  47051c:	e51f2fc4 	ldr	r2, [pc, #-4036]	; 46f560 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x4fc>
  470520:	e59f3574 	ldr	r3, [pc, #1396]	; 470a9c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1a38>
  470524:	e08f0000 	add	r0, pc, r0
  470528:	e08f2002 	add	r2, pc, r2
  47052c:	e08f3003 	add	r3, pc, r3
  470530:	ebfc0392 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  470534:	e59a0000 	ldr	r0, [sl]
  470538:	eafffde5 	b	46fcd4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xc70>
  47053c:	e59f055c 	ldr	r0, [pc, #1372]	; 470aa0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1a3c>
  470540:	e3a010a6 	mov	r1, #166	; 0xa6
  470544:	e59f2558 	ldr	r2, [pc, #1368]	; 470aa4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1a40>
  470548:	e59f3558 	ldr	r3, [pc, #1368]	; 470aa8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1a44>
  47054c:	e08f0000 	add	r0, pc, r0
  470550:	e08f2002 	add	r2, pc, r2
  470554:	e08f3003 	add	r3, pc, r3
  470558:	ebfc0388 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  47055c:	e59a0000 	ldr	r0, [sl]
  470560:	eafffd0d 	b	46f99c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x938>
  470564:	e59d0034 	ldr	r0, [sp, #52]
  470568:	e58d200c 	str	r2, [sp, #12]
  47056c:	e58d3008 	str	r3, [sp, #8]
  470570:	eb0092a7 	bl	495014 <_ZNKSt6vectorIN6glitch4core8vector2dIfEE13GameAllocatorIS3_EE4sizeEv>
  470574:	e59d200c 	ldr	r2, [sp, #12]
  470578:	e59d3008 	ldr	r3, [sp, #8]
  47057c:	e370021e 	cmn	r0, #-536870911	; 0xe0000001
  470580:	0a00013f 	beq	470a84 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1a20>
  470584:	e59d0034 	ldr	r0, [sp, #52]
  470588:	e58d200c 	str	r2, [sp, #12]
  47058c:	e58d3008 	str	r3, [sp, #8]
  470590:	eb00929f 	bl	495014 <_ZNKSt6vectorIN6glitch4core8vector2dIfEE13GameAllocatorIS3_EE4sizeEv>
  470594:	e1a05000 	mov	r5, r0
  470598:	e59d0034 	ldr	r0, [sp, #52]
  47059c:	eb00929c 	bl	495014 <_ZNKSt6vectorIN6glitch4core8vector2dIfEE13GameAllocatorIS3_EE4sizeEv>
  4705a0:	e3500000 	cmp	r0, #0	; 0x0
  4705a4:	11a01000 	movne	r1, r0
  4705a8:	03a01001 	moveq	r1, #1	; 0x1
  4705ac:	e59d0034 	ldr	r0, [sp, #52]
  4705b0:	e0815005 	add	r5, r1, r5
  4705b4:	eb009296 	bl	495014 <_ZNKSt6vectorIN6glitch4core8vector2dIfEE13GameAllocatorIS3_EE4sizeEv>
  4705b8:	e59d200c 	ldr	r2, [sp, #12]
  4705bc:	e59d3008 	ldr	r3, [sp, #8]
  4705c0:	e1550000 	cmp	r5, r0
  4705c4:	33e0520e 	mvncc	r5, #-536870912	; 0xe0000000
  4705c8:	2a0000fd 	bcs	4709c4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1960>
  4705cc:	e5941130 	ldr	r1, [r4, #304]
  4705d0:	e3550000 	cmp	r5, #0	; 0x0
  4705d4:	01a0c005 	moveq	ip, r5
  4705d8:	e061100b 	rsb	r1, r1, fp
  4705dc:	e1a011c1 	asr	r1, r1, #3
  4705e0:	0a00000b 	beq	470614 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x15b0>
  4705e4:	e1a0c185 	lsl	ip, r5, #3
  4705e8:	e58d1014 	str	r1, [sp, #20]
  4705ec:	e1a0000c 	mov	r0, ip
  4705f0:	e58d200c 	str	r2, [sp, #12]
  4705f4:	e58d3008 	str	r3, [sp, #8]
  4705f8:	e58dc010 	str	ip, [sp, #16]
  4705fc:	ebfc6f59 	bl	38c368 <_Z11CustomAllocj>
  470600:	e59dc010 	ldr	ip, [sp, #16]
  470604:	e59d3008 	ldr	r3, [sp, #8]
  470608:	e59d200c 	ldr	r2, [sp, #12]
  47060c:	e59d1014 	ldr	r1, [sp, #20]
  470610:	e1a05000 	mov	r5, r0
  470614:	e0950181 	adds	r0, r5, r1, lsl #3
  470618:	0a000005 	beq	470634 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x15d0>
  47061c:	e0833008 	add	r3, r3, r8
  470620:	edd37a00 	flds	s15, [r3]
  470624:	ee173a90 	fmrs	r3, s15
  470628:	e7853181 	str	r3, [r5, r1, lsl #3]
  47062c:	edd27a01 	flds	s15, [r2, #4]
  470630:	edc07a01 	fsts	s15, [r0, #4]
  470634:	e5941130 	ldr	r1, [r4, #304]
  470638:	e15b0001 	cmp	fp, r1
  47063c:	01a03005 	moveq	r3, r5
  470640:	0a000010 	beq	470688 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1624>
  470644:	e1a02001 	mov	r2, r1
  470648:	e1a03005 	mov	r3, r5
  47064c:	e3530000 	cmp	r3, #0	; 0x0
  470650:	1dd27a00 	fldsne	s15, [r2]
  470654:	1dc37a00 	fstsne	s15, [r3]
  470658:	1dd27a01 	fldsne	s15, [r2, #4]
  47065c:	e2822008 	add	r2, r2, #8	; 0x8
  470660:	1dc37a01 	fstsne	s15, [r3, #4]
  470664:	e15b0002 	cmp	fp, r2
  470668:	e2833008 	add	r3, r3, #8	; 0x8
  47066c:	1afffff6 	bne	47064c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x15e8>
  470670:	e2813008 	add	r3, r1, #8	; 0x8
  470674:	e063300b 	rsb	r3, r3, fp
  470678:	e3c33007 	bic	r3, r3, #7	; 0x7
  47067c:	e2833008 	add	r3, r3, #8	; 0x8
  470680:	e081b003 	add	fp, r1, r3
  470684:	e0853003 	add	r3, r5, r3
  470688:	e5940134 	ldr	r0, [r4, #308]
  47068c:	e2833008 	add	r3, r3, #8	; 0x8
  470690:	e150000b 	cmp	r0, fp
  470694:	0a00000f 	beq	4706d8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1674>
  470698:	e1a0100b 	mov	r1, fp
  47069c:	e1a02003 	mov	r2, r3
  4706a0:	e3520000 	cmp	r2, #0	; 0x0
  4706a4:	1dd17a00 	fldsne	s15, [r1]
  4706a8:	1dc27a00 	fstsne	s15, [r2]
  4706ac:	1dd17a01 	fldsne	s15, [r1, #4]
  4706b0:	e2811008 	add	r1, r1, #8	; 0x8
  4706b4:	1dc27a01 	fstsne	s15, [r2, #4]
  4706b8:	e1500001 	cmp	r0, r1
  4706bc:	e2822008 	add	r2, r2, #8	; 0x8
  4706c0:	1afffff6 	bne	4706a0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x163c>
  4706c4:	e28bb008 	add	fp, fp, #8	; 0x8
  4706c8:	e06b2000 	rsb	r2, fp, r0
  4706cc:	e3c22007 	bic	r2, r2, #7	; 0x7
  4706d0:	e2822008 	add	r2, r2, #8	; 0x8
  4706d4:	e0833002 	add	r3, r3, r2
  4706d8:	e5940130 	ldr	r0, [r4, #304]
  4706dc:	e3500000 	cmp	r0, #0	; 0x0
  4706e0:	0a000005 	beq	4706fc <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1698>
  4706e4:	e3a01000 	mov	r1, #0	; 0x0
  4706e8:	e58d3008 	str	r3, [sp, #8]
  4706ec:	e58dc010 	str	ip, [sp, #16]
  4706f0:	ebfc6f22 	bl	38c380 <_Z10CustomFreePvi>
  4706f4:	e59dc010 	ldr	ip, [sp, #16]
  4706f8:	e59d3008 	ldr	r3, [sp, #8]
  4706fc:	e085c00c 	add	ip, r5, ip
  470700:	e5843134 	str	r3, [r4, #308]
  470704:	e584c138 	str	ip, [r4, #312]
  470708:	e2877001 	add	r7, r7, #1	; 0x1
  47070c:	e5845130 	str	r5, [r4, #304]
  470710:	eafffcdd 	b	46fa8c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xa28>
  470714:	e59f0390 	ldr	r0, [pc, #912]	; 470aac <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1a48>
  470718:	e3a010a6 	mov	r1, #166	; 0xa6
  47071c:	e59f238c 	ldr	r2, [pc, #908]	; 470ab0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1a4c>
  470720:	e59f338c 	ldr	r3, [pc, #908]	; 470ab4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1a50>
  470724:	e08f0000 	add	r0, pc, r0
  470728:	e08f2002 	add	r2, pc, r2
  47072c:	e08f3003 	add	r3, pc, r3
  470730:	ebfc0312 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  470734:	e59d30d4 	ldr	r3, [sp, #212]
  470738:	eafffd35 	b	46fc14 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xbb0>
  47073c:	e59f0374 	ldr	r0, [pc, #884]	; 470ab8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1a54>
  470740:	e3a010a6 	mov	r1, #166	; 0xa6
  470744:	e59f2370 	ldr	r2, [pc, #880]	; 470abc <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1a58>
  470748:	e59f3370 	ldr	r3, [pc, #880]	; 470ac0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1a5c>
  47074c:	e08f0000 	add	r0, pc, r0
  470750:	e08f2002 	add	r2, pc, r2
  470754:	e08f3003 	add	r3, pc, r3
  470758:	ebfc0308 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  47075c:	e59d30d0 	ldr	r3, [sp, #208]
  470760:	eafffd43 	b	46fc74 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xc10>
  470764:	e59f0358 	ldr	r0, [pc, #856]	; 470ac4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1a60>
  470768:	e3a010a6 	mov	r1, #166	; 0xa6
  47076c:	e59f2354 	ldr	r2, [pc, #852]	; 470ac8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1a64>
  470770:	e59f3354 	ldr	r3, [pc, #852]	; 470acc <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1a68>
  470774:	e08f0000 	add	r0, pc, r0
  470778:	e08f2002 	add	r2, pc, r2
  47077c:	e08f3003 	add	r3, pc, r3
  470780:	ebfc02fe 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  470784:	e59d30d4 	ldr	r3, [sp, #212]
  470788:	eafffc53 	b	46f8dc <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x878>
  47078c:	e59d0034 	ldr	r0, [sp, #52]
  470790:	e58d200c 	str	r2, [sp, #12]
  470794:	e58d3008 	str	r3, [sp, #8]
  470798:	eb00921d 	bl	495014 <_ZNKSt6vectorIN6glitch4core8vector2dIfEE13GameAllocatorIS3_EE4sizeEv>
  47079c:	e59d200c 	ldr	r2, [sp, #12]
  4707a0:	e59d3008 	ldr	r3, [sp, #8]
  4707a4:	e370021e 	cmn	r0, #-536870911	; 0xe0000001
  4707a8:	0a0000b2 	beq	470a78 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1a14>
  4707ac:	e59d0034 	ldr	r0, [sp, #52]
  4707b0:	e58d200c 	str	r2, [sp, #12]
  4707b4:	e58d3008 	str	r3, [sp, #8]
  4707b8:	eb009215 	bl	495014 <_ZNKSt6vectorIN6glitch4core8vector2dIfEE13GameAllocatorIS3_EE4sizeEv>
  4707bc:	e1a05000 	mov	r5, r0
  4707c0:	e59d0034 	ldr	r0, [sp, #52]
  4707c4:	eb009212 	bl	495014 <_ZNKSt6vectorIN6glitch4core8vector2dIfEE13GameAllocatorIS3_EE4sizeEv>
  4707c8:	e3500000 	cmp	r0, #0	; 0x0
  4707cc:	11a01000 	movne	r1, r0
  4707d0:	03a01001 	moveq	r1, #1	; 0x1
  4707d4:	e59d0034 	ldr	r0, [sp, #52]
  4707d8:	e0815005 	add	r5, r1, r5
  4707dc:	eb00920c 	bl	495014 <_ZNKSt6vectorIN6glitch4core8vector2dIfEE13GameAllocatorIS3_EE4sizeEv>
  4707e0:	e59d200c 	ldr	r2, [sp, #12]
  4707e4:	e59d3008 	ldr	r3, [sp, #8]
  4707e8:	e1550000 	cmp	r5, r0
  4707ec:	33e0520e 	mvncc	r5, #-536870912	; 0xe0000000
  4707f0:	2a00006f 	bcs	4709b4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1950>
  4707f4:	e594113c 	ldr	r1, [r4, #316]
  4707f8:	e3550000 	cmp	r5, #0	; 0x0
  4707fc:	01a0c005 	moveq	ip, r5
  470800:	e061100b 	rsb	r1, r1, fp
  470804:	e1a011c1 	asr	r1, r1, #3
  470808:	0a00000b 	beq	47083c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x17d8>
  47080c:	e1a0c185 	lsl	ip, r5, #3
  470810:	e58d1014 	str	r1, [sp, #20]
  470814:	e1a0000c 	mov	r0, ip
  470818:	e58d200c 	str	r2, [sp, #12]
  47081c:	e58d3008 	str	r3, [sp, #8]
  470820:	e58dc010 	str	ip, [sp, #16]
  470824:	ebfc6ecf 	bl	38c368 <_Z11CustomAllocj>
  470828:	e59dc010 	ldr	ip, [sp, #16]
  47082c:	e59d3008 	ldr	r3, [sp, #8]
  470830:	e59d200c 	ldr	r2, [sp, #12]
  470834:	e59d1014 	ldr	r1, [sp, #20]
  470838:	e1a05000 	mov	r5, r0
  47083c:	e0950181 	adds	r0, r5, r1, lsl #3
  470840:	0a000005 	beq	47085c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x17f8>
  470844:	e0833008 	add	r3, r3, r8
  470848:	edd37a00 	flds	s15, [r3]
  47084c:	ee17ea90 	fmrs	lr, s15
  470850:	e785e181 	str	lr, [r5, r1, lsl #3]
  470854:	edd27a01 	flds	s15, [r2, #4]
  470858:	edc07a01 	fsts	s15, [r0, #4]
  47085c:	e594113c 	ldr	r1, [r4, #316]
  470860:	e15b0001 	cmp	fp, r1
  470864:	01a03005 	moveq	r3, r5
  470868:	0a000010 	beq	4708b0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x184c>
  47086c:	e1a02001 	mov	r2, r1
  470870:	e1a03005 	mov	r3, r5
  470874:	e3530000 	cmp	r3, #0	; 0x0
  470878:	1dd27a00 	fldsne	s15, [r2]
  47087c:	1dc37a00 	fstsne	s15, [r3]
  470880:	1dd27a01 	fldsne	s15, [r2, #4]
  470884:	e2822008 	add	r2, r2, #8	; 0x8
  470888:	1dc37a01 	fstsne	s15, [r3, #4]
  47088c:	e15b0002 	cmp	fp, r2
  470890:	e2833008 	add	r3, r3, #8	; 0x8
  470894:	1afffff6 	bne	470874 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1810>
  470898:	e2813008 	add	r3, r1, #8	; 0x8
  47089c:	e063300b 	rsb	r3, r3, fp
  4708a0:	e3c33007 	bic	r3, r3, #7	; 0x7
  4708a4:	e2833008 	add	r3, r3, #8	; 0x8
  4708a8:	e081b003 	add	fp, r1, r3
  4708ac:	e0853003 	add	r3, r5, r3
  4708b0:	e5940140 	ldr	r0, [r4, #320]
  4708b4:	e2833008 	add	r3, r3, #8	; 0x8
  4708b8:	e150000b 	cmp	r0, fp
  4708bc:	0a00000f 	beq	470900 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x189c>
  4708c0:	e1a0100b 	mov	r1, fp
  4708c4:	e1a02003 	mov	r2, r3
  4708c8:	e3520000 	cmp	r2, #0	; 0x0
  4708cc:	1dd17a00 	fldsne	s15, [r1]
  4708d0:	1dc27a00 	fstsne	s15, [r2]
  4708d4:	1dd17a01 	fldsne	s15, [r1, #4]
  4708d8:	e2811008 	add	r1, r1, #8	; 0x8
  4708dc:	1dc27a01 	fstsne	s15, [r2, #4]
  4708e0:	e1500001 	cmp	r0, r1
  4708e4:	e2822008 	add	r2, r2, #8	; 0x8
  4708e8:	1afffff6 	bne	4708c8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1864>
  4708ec:	e28bb008 	add	fp, fp, #8	; 0x8
  4708f0:	e06b2000 	rsb	r2, fp, r0
  4708f4:	e3c22007 	bic	r2, r2, #7	; 0x7
  4708f8:	e2822008 	add	r2, r2, #8	; 0x8
  4708fc:	e0833002 	add	r3, r3, r2
  470900:	e594013c 	ldr	r0, [r4, #316]
  470904:	e3500000 	cmp	r0, #0	; 0x0
  470908:	0a000005 	beq	470924 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x18c0>
  47090c:	e3a01000 	mov	r1, #0	; 0x0
  470910:	e58d3008 	str	r3, [sp, #8]
  470914:	e58dc010 	str	ip, [sp, #16]
  470918:	ebfc6e98 	bl	38c380 <_Z10CustomFreePvi>
  47091c:	e59dc010 	ldr	ip, [sp, #16]
  470920:	e59d3008 	ldr	r3, [sp, #8]
  470924:	e085c00c 	add	ip, r5, ip
  470928:	e5843140 	str	r3, [r4, #320]
  47092c:	e584c144 	str	ip, [r4, #324]
  470930:	e2877001 	add	r7, r7, #1	; 0x1
  470934:	e584513c 	str	r5, [r4, #316]
  470938:	eafffd21 	b	46fdc4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xd60>
  47093c:	e59f018c 	ldr	r0, [pc, #396]	; 470ad0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1a6c>
  470940:	e3a010a6 	mov	r1, #166	; 0xa6
  470944:	e59f2188 	ldr	r2, [pc, #392]	; 470ad4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1a70>
  470948:	e59f3188 	ldr	r3, [pc, #392]	; 470ad8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1a74>
  47094c:	e08f0000 	add	r0, pc, r0
  470950:	e08f2002 	add	r2, pc, r2
  470954:	e08f3003 	add	r3, pc, r3
  470958:	ebfc0288 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  47095c:	e59d30d0 	ldr	r3, [sp, #208]
  470960:	eafffbf5 	b	46f93c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x8d8>
  470964:	e59f0170 	ldr	r0, [pc, #368]	; 470adc <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1a78>
  470968:	e3a010a6 	mov	r1, #166	; 0xa6
  47096c:	e59f216c 	ldr	r2, [pc, #364]	; 470ae0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1a7c>
  470970:	e59f316c 	ldr	r3, [pc, #364]	; 470ae4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1a80>
  470974:	e08f0000 	add	r0, pc, r0
  470978:	e08f2002 	add	r2, pc, r2
  47097c:	e08f3003 	add	r3, pc, r3
  470980:	ebfc027e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  470984:	e59d00cc 	ldr	r0, [sp, #204]
  470988:	eafffbfb 	b	46f97c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x918>
  47098c:	e59f0154 	ldr	r0, [pc, #340]	; 470ae8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1a84>
  470990:	e3a010a6 	mov	r1, #166	; 0xa6
  470994:	e59f2150 	ldr	r2, [pc, #336]	; 470aec <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1a88>
  470998:	e59f3150 	ldr	r3, [pc, #336]	; 470af0 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1a8c>
  47099c:	e08f0000 	add	r0, pc, r0
  4709a0:	e08f2002 	add	r2, pc, r2
  4709a4:	e08f3003 	add	r3, pc, r3
  4709a8:	ebfc0274 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4709ac:	e59d00cc 	ldr	r0, [sp, #204]
  4709b0:	eafffcbf 	b	46fcb4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xc50>
  4709b4:	e3e0120e 	mvn	r1, #-536870912	; 0xe0000000
  4709b8:	e1550001 	cmp	r5, r1
  4709bc:	21a05001 	movcs	r5, r1
  4709c0:	eaffff8b 	b	4707f4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1790>
  4709c4:	e3e0120e 	mvn	r1, #-536870912	; 0xe0000000
  4709c8:	e1550001 	cmp	r5, r1
  4709cc:	21a05001 	movcs	r5, r1
  4709d0:	eafffefd 	b	4705cc <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1568>
  4709d4:	e59f0118 	ldr	r0, [pc, #280]	; 470af4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1a90>
  4709d8:	e28110a6 	add	r1, r1, #166	; 0xa6
  4709dc:	e59f2114 	ldr	r2, [pc, #276]	; 470af8 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1a94>
  4709e0:	e59f3114 	ldr	r3, [pc, #276]	; 470afc <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1a98>
  4709e4:	e08f0000 	add	r0, pc, r0
  4709e8:	e08f2002 	add	r2, pc, r2
  4709ec:	e08f3003 	add	r3, pc, r3
  4709f0:	ebfc0262 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4709f4:	e5941184 	ldr	r1, [r4, #388]
  4709f8:	eafffd8e 	b	470038 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0xfd4>
  4709fc:	e59f00fc 	ldr	r0, [pc, #252]	; 470b00 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1a9c>
  470a00:	e28110a6 	add	r1, r1, #166	; 0xa6
  470a04:	e59f20f8 	ldr	r2, [pc, #248]	; 470b04 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1aa0>
  470a08:	e59f30f8 	ldr	r3, [pc, #248]	; 470b08 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1aa4>
  470a0c:	e08f0000 	add	r0, pc, r0
  470a10:	e08f2002 	add	r2, pc, r2
  470a14:	e08f3003 	add	r3, pc, r3
  470a18:	ebfc0258 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  470a1c:	e5941184 	ldr	r1, [r4, #388]
  470a20:	eafffd93 	b	470074 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1010>
  470a24:	e59f00e0 	ldr	r0, [pc, #224]	; 470b0c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1aa8>
  470a28:	e28110a6 	add	r1, r1, #166	; 0xa6
  470a2c:	e59f20dc 	ldr	r2, [pc, #220]	; 470b10 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1aac>
  470a30:	e59f30dc 	ldr	r3, [pc, #220]	; 470b14 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1ab0>
  470a34:	e08f0000 	add	r0, pc, r0
  470a38:	e08f2002 	add	r2, pc, r2
  470a3c:	e08f3003 	add	r3, pc, r3
  470a40:	ebfc024e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  470a44:	e5941184 	ldr	r1, [r4, #388]
  470a48:	eafffdcd 	b	470184 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1120>
  470a4c:	e59f00c4 	ldr	r0, [pc, #196]	; 470b18 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1ab4>
  470a50:	e3a010a6 	mov	r1, #166	; 0xa6
  470a54:	e59f20c0 	ldr	r2, [pc, #192]	; 470b1c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1ab8>
  470a58:	e59f30c0 	ldr	r3, [pc, #192]	; 470b20 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1abc>
  470a5c:	e08f0000 	add	r0, pc, r0
  470a60:	e08f2002 	add	r2, pc, r2
  470a64:	e08f3003 	add	r3, pc, r3
  470a68:	ebfc0244 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  470a6c:	e5940184 	ldr	r0, [r4, #388]
  470a70:	eafffdd7 	b	4701d4 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1170>
  470a74:	ebfbffec 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  470a78:	e59f00a4 	ldr	r0, [pc, #164]	; 470b24 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1ac0>
  470a7c:	e08f0000 	add	r0, pc, r0
  470a80:	eb1f22aa 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  470a84:	e59f009c 	ldr	r0, [pc, #156]	; 470b28 <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1ac4>
  470a88:	e08f0000 	add	r0, pc, r0
  470a8c:	eb1f22a7 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  470a90:	e59f0094 	ldr	r0, [pc, #148]	; 470b2c <_ZN21CustomSkyBoxSceneNodeC2EPKci+0x1ac8>
  470a94:	e08f0000 	add	r0, pc, r0
  470a98:	eb1f22a4 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  470a9c:	008b98a4 	.word	0x008b98a4
  470aa0:	008b9848 	.word	0x008b9848
  470aa4:	008c9134 	.word	0x008c9134
  470aa8:	008b987c 	.word	0x008b987c
  470aac:	008b9670 	.word	0x008b9670
  470ab0:	008c912c 	.word	0x008c912c
  470ab4:	008b96a4 	.word	0x008b96a4
  470ab8:	008b9648 	.word	0x008b9648
  470abc:	008c9154 	.word	0x008c9154
  470ac0:	008b967c 	.word	0x008b967c
  470ac4:	008b9620 	.word	0x008b9620
  470ac8:	008c90dc 	.word	0x008c90dc
  470acc:	008b9654 	.word	0x008b9654
  470ad0:	008b9448 	.word	0x008b9448
  470ad4:	008c8f54 	.word	0x008c8f54
  470ad8:	008b947c 	.word	0x008b947c
  470adc:	008b9420 	.word	0x008b9420
  470ae0:	008c8cb4 	.word	0x008c8cb4
  470ae4:	008b9454 	.word	0x008b9454
  470ae8:	008b93f8 	.word	0x008b93f8
  470aec:	008c8c8c 	.word	0x008c8c8c
  470af0:	008b942c 	.word	0x008b942c
  470af4:	008b93b0 	.word	0x008b93b0
  470af8:	008c8b18 	.word	0x008c8b18
  470afc:	008b93e4 	.word	0x008b93e4
  470b00:	008b9388 	.word	0x008b9388
  470b04:	008c8af0 	.word	0x008c8af0
  470b08:	008b93bc 	.word	0x008b93bc
  470b0c:	008b9360 	.word	0x008b9360
  470b10:	008c8ac8 	.word	0x008c8ac8
  470b14:	008b9394 	.word	0x008b9394
  470b18:	008b9338 	.word	0x008b9338
  470b1c:	008c8aa0 	.word	0x008c8aa0
  470b20:	008b936c 	.word	0x008b936c
  470b24:	008b9420 	.word	0x008b9420
  470b28:	008b9414 	.word	0x008b9414
  470b2c:	008b9408 	.word	0x008b9408

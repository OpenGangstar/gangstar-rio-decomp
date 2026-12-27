/* _ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE
 * JetpackingCamera::_init(LevelObject*, JetpackingCamera::eCamDirection)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6449
 * Address: 0x00508128  Size: 0x558
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackingCamera; source candidate from embedded path
 * Source file candidate: JetpackingCamera.cpp
 * Section: .text
 * Alias symbol indices: 6449
 * Status: analysis listing
 */

00508128 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE>:
  508128:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  50812c:	ed2d8b02 	vstmdb	sp!, {d8}
  508130:	e1a05000 	mov	r5, r0
  508134:	e24ddf45 	sub	sp, sp, #276	; 0x114
  508138:	e1a06002 	mov	r6, r2
  50813c:	e3a02000 	mov	r2, #0	; 0x0
  508140:	e59f4424 	ldr	r4, [pc, #1060]	; 50856c <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x444>
  508144:	ebffe3b2 	bl	501014 <_ZN6Camera4initEP11LevelObjecti>
  508148:	e5953004 	ldr	r3, [r5, #4]
  50814c:	e08f4004 	add	r4, pc, r4
  508150:	e3530000 	cmp	r3, #0	; 0x0
  508154:	0a000007 	beq	508178 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x50>
  508158:	e1a00003 	mov	r0, r3
  50815c:	e5933000 	ldr	r3, [r3]
  508160:	e1a0e00f 	mov	lr, pc
  508164:	e593f068 	ldr	pc, [r3, #104]
  508168:	e3500000 	cmp	r0, #0	; 0x0
  50816c:	03a03001 	moveq	r3, #1	; 0x1
  508170:	05c53050 	strbeq	r3, [r5, #80]
  508174:	1a000002 	bne	508184 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x5c>
  508178:	e28ddf45 	add	sp, sp, #276	; 0x114
  50817c:	ecbd8b02 	vldmia	sp!, {d8}
  508180:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  508184:	e59f33e4 	ldr	r3, [pc, #996]	; 508570 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x448>
  508188:	ed9f7af0 	flds	s14, [pc, #960]
  50818c:	e59f23e0 	ldr	r2, [pc, #992]	; 508574 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x44c>
  508190:	eddf7aef 	flds	s15, [pc, #956]
  508194:	e59fc3dc 	ldr	ip, [pc, #988]	; 508578 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x450>
  508198:	e28d8020 	add	r8, sp, #32	; 0x20
  50819c:	e794b003 	ldr	fp, [r4, r3]
  5081a0:	ed8b7a00 	fsts	s14, [fp]
  5081a4:	e59f33d0 	ldr	r3, [pc, #976]	; 50857c <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x454>
  5081a8:	ed9f7aea 	flds	s14, [pc, #936]
  5081ac:	e58d2004 	str	r2, [sp, #4]
  5081b0:	e1a00008 	mov	r0, r8
  5081b4:	e59f23c4 	ldr	r2, [pc, #964]	; 508580 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x458>
  5081b8:	e3a07000 	mov	r7, #0	; 0x0
  5081bc:	e7943003 	ldr	r3, [r4, r3]
  5081c0:	ed837a00 	fsts	s14, [r3]
  5081c4:	eebb7a04 	fconsts	s14, #180
  5081c8:	e794c00c 	ldr	ip, [r4, ip]
  5081cc:	e7942002 	ldr	r2, [r4, r2]
  5081d0:	e59da004 	ldr	sl, [sp, #4]
  5081d4:	e59f93a8 	ldr	r9, [pc, #936]	; 508584 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x45c>
  5081d8:	e5cd7060 	strb	r7, [sp, #96]
  5081dc:	ed827a00 	fsts	s14, [r2]
  5081e0:	e59f23a0 	ldr	r2, [pc, #928]	; 508588 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x460>
  5081e4:	ed9f7adc 	flds	s14, [pc, #880]
  5081e8:	e7942002 	ldr	r2, [r4, r2]
  5081ec:	ed827a00 	fsts	s14, [r2]
  5081f0:	e59f2394 	ldr	r2, [pc, #916]	; 50858c <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x464>
  5081f4:	ed9f7ad9 	flds	s14, [pc, #868]
  5081f8:	e7941002 	ldr	r1, [r4, r2]
  5081fc:	e59f238c 	ldr	r2, [pc, #908]	; 508590 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x468>
  508200:	e7942002 	ldr	r2, [r4, r2]
  508204:	ed827a00 	fsts	s14, [r2]
  508208:	ed9f7ad5 	flds	s14, [pc, #852]
  50820c:	ed8c7a00 	fsts	s14, [ip]
  508210:	eeb27a0e 	fconsts	s14, #46
  508214:	e59fc378 	ldr	ip, [pc, #888]	; 508594 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x46c>
  508218:	e59f2378 	ldr	r2, [pc, #888]	; 508598 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x470>
  50821c:	e794c00c 	ldr	ip, [r4, ip]
  508220:	edcc7a00 	fsts	s15, [ip]
  508224:	e7942002 	ldr	r2, [r4, r2]
  508228:	ed817a00 	fsts	s14, [r1]
  50822c:	e7941009 	ldr	r1, [r4, r9]
  508230:	edc17a00 	fsts	s15, [r1]
  508234:	e794100a 	ldr	r1, [r4, sl]
  508238:	eddf7aca 	flds	s15, [pc, #808]
  50823c:	edc17a00 	fsts	s15, [r1]
  508240:	eef37a09 	fconsts	s15, #57
  508244:	edc27a00 	fsts	s15, [r2]
  508248:	e58d300c 	str	r3, [sp, #12]
  50824c:	ebfbb2cf 	bl	3f4d90 <_ZN6glitch4core8CMatrix4IfE12makeIdentityEv>
  508250:	e59d300c 	ldr	r3, [sp, #12]
  508254:	edd37a00 	flds	s15, [r3]
  508258:	eef17a67 	fnegs	s15, s15
  50825c:	e5953040 	ldr	r3, [r5, #64]
  508260:	ed9b7a00 	flds	s14, [fp]
  508264:	e5cd7060 	strb	r7, [sp, #96]
  508268:	ed8d7a16 	fsts	s14, [sp, #88]
  50826c:	edcd7a15 	fsts	s15, [sp, #84]
  508270:	e5937000 	ldr	r7, [r3]
  508274:	e3570000 	cmp	r7, #0	; 0x0
  508278:	0a0000f2 	beq	508648 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x520>
  50827c:	e1a00007 	mov	r0, r7
  508280:	e1a01008 	mov	r1, r8
  508284:	eb063eee 	bl	697e44 <_ZN6glitch5scene10ISceneNode25setRelativeTransformationERKNS_4core8CMatrix4IfEE>
  508288:	e5953040 	ldr	r3, [r5, #64]
  50828c:	e3a01001 	mov	r1, #1	; 0x1
  508290:	e28d7f43 	add	r7, sp, #268	; 0x10c
  508294:	e5933000 	ldr	r3, [r3]
  508298:	e1a00003 	mov	r0, r3
  50829c:	e5933000 	ldr	r3, [r3]
  5082a0:	e1a0e00f 	mov	lr, pc
  5082a4:	e593f054 	ldr	pc, [r3, #84]
  5082a8:	e5952004 	ldr	r2, [r5, #4]
  5082ac:	e5953040 	ldr	r3, [r5, #64]
  5082b0:	e1a00007 	mov	r0, r7
  5082b4:	e5928024 	ldr	r8, [r2, #36]
  5082b8:	e5931000 	ldr	r1, [r3]
  5082bc:	e5983000 	ldr	r3, [r8]
  5082c0:	e593b070 	ldr	fp, [r3, #112]
  5082c4:	eb0054cc 	bl	51d5fc <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2740>
  5082c8:	e1a00008 	mov	r0, r8
  5082cc:	e1a01007 	mov	r1, r7
  5082d0:	e12fff3b 	blx	fp
  5082d4:	e59d310c 	ldr	r3, [sp, #268]
  5082d8:	e3530000 	cmp	r3, #0	; 0x0
  5082dc:	0a000003 	beq	5082f0 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x1c8>
  5082e0:	e5932000 	ldr	r2, [r3]
  5082e4:	e512000c 	ldr	r0, [r2, #-12]
  5082e8:	e0830000 	add	r0, r3, r0
  5082ec:	ebfa04ba 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5082f0:	e5953004 	ldr	r3, [r5, #4]
  5082f4:	e3a01001 	mov	r1, #1	; 0x1
  5082f8:	e5930024 	ldr	r0, [r3, #36]
  5082fc:	eb06427f 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  508300:	e28d0c01 	add	r0, sp, #256	; 0x100
  508304:	e5953000 	ldr	r3, [r5]
  508308:	e1a01005 	mov	r1, r5
  50830c:	e1a0e00f 	mov	lr, pc
  508310:	e593f00c 	ldr	pc, [r3, #12]
  508314:	e5950004 	ldr	r0, [r5, #4]
  508318:	eddf7a8e 	flds	s15, [pc, #568]
  50831c:	edcd7a3f 	fsts	s15, [sp, #252]
  508320:	e3500000 	cmp	r0, #0	; 0x0
  508324:	edcd7a3d 	fsts	s15, [sp, #244]
  508328:	edcd7a3e 	fsts	s15, [sp, #248]
  50832c:	eddd7a42 	flds	s15, [sp, #264]
  508330:	edc57a13 	fsts	s15, [r5, #76]
  508334:	0a000007 	beq	508358 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x230>
  508338:	e590104c 	ldr	r1, [r0, #76]
  50833c:	e3a0a002 	mov	sl, #2	; 0x2
  508340:	e3a0b000 	mov	fp, #0	; 0x0
  508344:	e1c121d8 	ldrd	r2, [r1, #24]
  508348:	e002200a 	and	r2, r2, sl
  50834c:	e003300b 	and	r3, r3, fp
  508350:	e1922003 	orrs	r2, r2, r3
  508354:	1a000008 	bne	50837c <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x254>
  508358:	e3560005 	cmp	r6, #5	; 0x5
  50835c:	908ff106 	addls	pc, pc, r6, lsl #2
  508360:	ea000028 	b	508408 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x2e0>
  508364:	ea00001c 	b	5083dc <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x2b4>
  508368:	ea000052 	b	5084b8 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x390>
  50836c:	ea000059 	b	5084d8 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x3b0>
  508370:	ea000064 	b	508508 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x3e0>
  508374:	ea00006b 	b	508528 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x400>
  508378:	ea00008a 	b	5085a8 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x480>
  50837c:	e280006c 	add	r0, r0, #108	; 0x6c
  508380:	e3a010b5 	mov	r1, #181	; 0xb5
  508384:	ebff13fd 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  508388:	e3500000 	cmp	r0, #0	; 0x0
  50838c:	0afffff1 	beq	508358 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x230>
  508390:	e595c004 	ldr	ip, [r5, #4]
  508394:	e35c0000 	cmp	ip, #0	; 0x0
  508398:	0a00005a 	beq	508508 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x3e0>
  50839c:	e59c104c 	ldr	r1, [ip, #76]
  5083a0:	e1c161d8 	ldrd	r6, [r1, #24]
  5083a4:	e006000a 	and	r0, r6, sl
  5083a8:	e007100b 	and	r1, r7, fp
  5083ac:	e190b001 	orrs	fp, r0, r1
  5083b0:	0a000054 	beq	508508 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x3e0>
  5083b4:	e30038b8 	movw	r3, #2232	; 0x8b8
  5083b8:	e3a00101 	mov	r0, #1073741824	; 0x40000000
  5083bc:	e3a01000 	mov	r1, #0	; 0x0
  5083c0:	e18c60d3 	ldrd	r6, [ip, r3]
  5083c4:	e0062000 	and	r2, r6, r0
  5083c8:	e0073001 	and	r3, r7, r1
  5083cc:	e3520101 	cmp	r2, #1073741824	; 0x40000000
  5083d0:	1a00004c 	bne	508508 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x3e0>
  5083d4:	e3530000 	cmp	r3, #0	; 0x0
  5083d8:	1a00004a 	bne	508508 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x3e0>
  5083dc:	e28d60e8 	add	r6, sp, #232	; 0xe8
  5083e0:	e5951040 	ldr	r1, [r5, #64]
  5083e4:	e1a00006 	mov	r0, r6
  5083e8:	ebfe7a09 	bl	4a6c14 <_ZNK6Camera6LookAt8getFrontEv>
  5083ec:	e1a01006 	mov	r1, r6
  5083f0:	e28d00dc 	add	r0, sp, #220	; 0xdc
  5083f4:	eb002e58 	bl	513d5c <_ZNK6glitch4core8vector3dIfEngEv>
  5083f8:	eddd7a37 	flds	s15, [sp, #220]
  5083fc:	edcd7a3d 	fsts	s15, [sp, #244]
  508400:	eddd7a38 	flds	s15, [sp, #224]
  508404:	edcd7a3e 	fsts	s15, [sp, #248]
  508408:	e28d00f4 	add	r0, sp, #244	; 0xf4
  50840c:	eddf7a51 	flds	s15, [pc, #324]
  508410:	edcd7a3f 	fsts	s15, [sp, #252]
  508414:	ebfbb0ef 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  508418:	e59da004 	ldr	sl, [sp, #4]
  50841c:	e794300a 	ldr	r3, [r4, sl]
  508420:	edd38a00 	flds	s17, [r3]
  508424:	eeb76ae8 	fcvtds	d6, s17
  508428:	e7943009 	ldr	r3, [r4, r9]
  50842c:	ed937a00 	flds	s14, [r3]
  508430:	ee266b06 	fmuld	d6, d6, d6
  508434:	eeb77ac7 	fcvtds	d7, s14
  508438:	ee176b07 	fmscd	d6, d7, d7
  50843c:	eeb17bc6 	fsqrtd	d7, d6
  508440:	eeb47b47 	fcmpd	d7, d7
  508444:	eef1fa10 	fmstat
  508448:	1a000016 	bne	5084a8 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x380>
  50844c:	eeb78bc7 	fcvtsd	s16, d7
  508450:	e28d0064 	add	r0, sp, #100	; 0x64
  508454:	e1a01005 	mov	r1, r5
  508458:	e5953000 	ldr	r3, [r5]
  50845c:	e1a0e00f 	mov	lr, pc
  508460:	e593f00c 	ldr	pc, [r3, #12]
  508464:	eddd7a3f 	flds	s15, [sp, #252]
  508468:	ed9d7a1b 	flds	s14, [sp, #108]
  50846c:	ed9d6a3d 	flds	s12, [sp, #244]
  508470:	eddd6a19 	flds	s13, [sp, #100]
  508474:	e1a00005 	mov	r0, r5
  508478:	e28d1070 	add	r1, sp, #112	; 0x70
  50847c:	ee087a67 	fnmacs	s14, s16, s15
  508480:	eddd7a1a 	flds	s15, [sp, #104]
  508484:	ee486a46 	fnmacs	s13, s16, s12
  508488:	ed9d6a3e 	flds	s12, [sp, #248]
  50848c:	ee487a46 	fnmacs	s15, s16, s12
  508490:	edcd6a1c 	fsts	s13, [sp, #112]
  508494:	ee788a87 	fadds	s17, s17, s14
  508498:	edcd7a1d 	fsts	s15, [sp, #116]
  50849c:	edcd8a1e 	fsts	s17, [sp, #120]
  5084a0:	ebffe301 	bl	5010ac <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  5084a4:	eaffff33 	b	508178 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x50>
  5084a8:	ec510b16 	vmov	r0, r1, d6
  5084ac:	ebf9a10d 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  5084b0:	ec410b17 	vmov	d7, r0, r1
  5084b4:	eaffffe4 	b	50844c <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x324>
  5084b8:	e28d00d0 	add	r0, sp, #208	; 0xd0
  5084bc:	e5951040 	ldr	r1, [r5, #64]
  5084c0:	ebfe79d3 	bl	4a6c14 <_ZNK6Camera6LookAt8getFrontEv>
  5084c4:	eddd7a34 	flds	s15, [sp, #208]
  5084c8:	edcd7a3d 	fsts	s15, [sp, #244]
  5084cc:	eddd7a35 	flds	s15, [sp, #212]
  5084d0:	edcd7a3e 	fsts	s15, [sp, #248]
  5084d4:	eaffffcb 	b	508408 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x2e0>
  5084d8:	e28d60c4 	add	r6, sp, #196	; 0xc4
  5084dc:	e5951040 	ldr	r1, [r5, #64]
  5084e0:	e1a00006 	mov	r0, r6
  5084e4:	ebfe79b6 	bl	4a6bc4 <_ZNK6Camera6LookAt8getRightEv>
  5084e8:	e1a01006 	mov	r1, r6
  5084ec:	e28d00b8 	add	r0, sp, #184	; 0xb8
  5084f0:	eb002e19 	bl	513d5c <_ZNK6glitch4core8vector3dIfEngEv>
  5084f4:	eddd7a2e 	flds	s15, [sp, #184]
  5084f8:	edcd7a3d 	fsts	s15, [sp, #244]
  5084fc:	eddd7a2f 	flds	s15, [sp, #188]
  508500:	edcd7a3e 	fsts	s15, [sp, #248]
  508504:	eaffffbf 	b	508408 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x2e0>
  508508:	e28d00ac 	add	r0, sp, #172	; 0xac
  50850c:	e5951040 	ldr	r1, [r5, #64]
  508510:	ebfe79ab 	bl	4a6bc4 <_ZNK6Camera6LookAt8getRightEv>
  508514:	eddd7a2b 	flds	s15, [sp, #172]
  508518:	edcd7a3d 	fsts	s15, [sp, #244]
  50851c:	eddd7a2c 	flds	s15, [sp, #176]
  508520:	edcd7a3e 	fsts	s15, [sp, #248]
  508524:	eaffffb7 	b	508408 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x2e0>
  508528:	e5951004 	ldr	r1, [r5, #4]
  50852c:	e28d00a0 	add	r0, sp, #160	; 0xa0
  508530:	e2811e57 	add	r1, r1, #1392	; 0x570
  508534:	e2811004 	add	r1, r1, #4	; 0x4
  508538:	eb002e07 	bl	513d5c <_ZNK6glitch4core8vector3dIfEngEv>
  50853c:	eddd7a28 	flds	s15, [sp, #160]
  508540:	edcd7a3d 	fsts	s15, [sp, #244]
  508544:	eddd7a29 	flds	s15, [sp, #164]
  508548:	edcd7a3e 	fsts	s15, [sp, #248]
  50854c:	eaffffad 	b	508408 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x2e0>
  508550:	42480000 	.word	0x42480000
  508554:	43e10000 	.word	0x43e10000
  508558:	00000000 	.word	0x00000000
  50855c:	42820000 	.word	0x42820000
  508560:	42a00000 	.word	0x42a00000
  508564:	42960000 	.word	0x42960000
  508568:	428c0000 	.word	0x428c0000
  50856c:	0097d358 	.word	0x0097d358
  508570:	000019bc 	.word	0x000019bc
  508574:	00002b4c 	.word	0x00002b4c
  508578:	00002250 	.word	0x00002250
  50857c:	0000359c 	.word	0x0000359c
  508580:	00000fc0 	.word	0x00000fc0
  508584:	00000bb0 	.word	0x00000bb0
  508588:	00002660 	.word	0x00002660
  50858c:	000040f8 	.word	0x000040f8
  508590:	00003fd4 	.word	0x00003fd4
  508594:	000041b4 	.word	0x000041b4
  508598:	00004568 	.word	0x00004568
  50859c:	0083b99c 	.word	0x0083b99c
  5085a0:	00000000 	.word	0x00000000
  5085a4:	80000000 	.word	0x80000000
  5085a8:	e5953004 	ldr	r3, [r5, #4]
  5085ac:	eeff5a00 	fconsts	s11, #240
  5085b0:	ed5f7a06 	flds	s15, [pc, #-24]
  5085b4:	edcd7a25 	fsts	s15, [sp, #148]
  5085b8:	e283ce57 	add	ip, r3, #1392	; 0x570
  5085bc:	e2832e57 	add	r2, r3, #1392	; 0x570
  5085c0:	edcd7a26 	fsts	s15, [sp, #152]
  5085c4:	edcd7a27 	fsts	s15, [sp, #156]
  5085c8:	e28cc008 	add	ip, ip, #8	; 0x8
  5085cc:	e2822004 	add	r2, r2, #4	; 0x4
  5085d0:	ed9c7a00 	flds	s14, [ip]
  5085d4:	ed8d7a25 	fsts	s14, [sp, #148]
  5085d8:	ed926a00 	flds	s12, [r2]
  5085dc:	e2831e57 	add	r1, r3, #1392	; 0x570
  5085e0:	e28d6088 	add	r6, sp, #136	; 0x88
  5085e4:	e2811004 	add	r1, r1, #4	; 0x4
  5085e8:	e1a00006 	mov	r0, r6
  5085ec:	eef76a00 	fconsts	s13, #112
  5085f0:	eeb16a46 	fnegs	s12, s12
  5085f4:	ed8d6a26 	fsts	s12, [sp, #152]
  5085f8:	e5d33556 	ldrb	r3, [r3, #1366]
  5085fc:	e3530000 	cmp	r3, #0	; 0x0
  508600:	1ef06a65 	fcpysne	s13, s11
  508604:	ee266a86 	fmuls	s12, s13, s12
  508608:	ee267a87 	fmuls	s14, s13, s14
  50860c:	ed5f6a1c 	flds	s13, [pc, #-112]
  508610:	ed8d6a26 	fsts	s12, [sp, #152]
  508614:	1ef07a66 	fcpysne	s15, s13
  508618:	ed8d7a25 	fsts	s14, [sp, #148]
  50861c:	edcd7a27 	fsts	s15, [sp, #156]
  508620:	eb002dcd 	bl	513d5c <_ZNK6glitch4core8vector3dIfEngEv>
  508624:	e1a01006 	mov	r1, r6
  508628:	e28d007c 	add	r0, sp, #124	; 0x7c
  50862c:	e28d2094 	add	r2, sp, #148	; 0x94
  508630:	ebfbb058 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  508634:	eddd7a1f 	flds	s15, [sp, #124]
  508638:	edcd7a3d 	fsts	s15, [sp, #244]
  50863c:	eddd7a20 	flds	s15, [sp, #128]
  508640:	edcd7a3e 	fsts	s15, [sp, #248]
  508644:	eaffff6f 	b	508408 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x2e0>
  508648:	e51f10b4 	ldr	r1, [pc, #-180]	; 50859c <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x474>
  50864c:	e3a03001 	mov	r3, #1	; 0x1
  508650:	e3a0204f 	mov	r2, #79	; 0x4f
  508654:	e3a00f4a 	mov	r0, #296	; 0x128
  508658:	e08f1001 	add	r1, pc, r1
  50865c:	ebfa0f12 	bl	38c2ac <_Z11CustomAllocjPKcii>
  508660:	e1a01007 	mov	r1, r7
  508664:	e1a0b000 	mov	fp, r0
  508668:	eb05e6ca 	bl	682198 <_ZN6glitch5scene15CEmptySceneNodeC1Ei>
  50866c:	e5953040 	ldr	r3, [r5, #64]
  508670:	e583b000 	str	fp, [r3]
  508674:	e5953040 	ldr	r3, [r5, #64]
  508678:	e5937000 	ldr	r7, [r3]
  50867c:	eafffefe 	b	50827c <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE+0x154>

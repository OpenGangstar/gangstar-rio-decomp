/* _ZN10GameObject4initEv
 * GameObject::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8292
 * Address: 0x004f731c  Size: 0x194
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 8292
 * Status: analysis listing
 */

004f731c <_ZN10GameObject4initEv>:
  4f731c:	e92d4030 	push	{r4, r5, lr}
  4f7320:	e5901024 	ldr	r1, [r0, #36]
  4f7324:	e24dd014 	sub	sp, sp, #20	; 0x14
  4f7328:	e1a04000 	mov	r4, r0
  4f732c:	e3510000 	cmp	r1, #0	; 0x0
  4f7330:	0a00004e 	beq	4f7470 <_ZN10GameObject4initEv+0x154>
  4f7334:	e3062164 	movw	r2, #24932	; 0x6164
  4f7338:	e28d000c 	add	r0, sp, #12	; 0xc
  4f733c:	e3472365 	movt	r2, #29541	; 0x7365
  4f7340:	eb0685ac 	bl	6989f8 <_ZN6glitch5scene10ISceneNode20getSceneNodeFromTypeENS0_17E_SCENE_NODE_TYPEE>
  4f7344:	e59d300c 	ldr	r3, [sp, #12]
  4f7348:	e3530000 	cmp	r3, #0	; 0x0
  4f734c:	e584306c 	str	r3, [r4, #108]
  4f7350:	0a000003 	beq	4f7364 <_ZN10GameObject4initEv+0x48>
  4f7354:	e5932000 	ldr	r2, [r3]
  4f7358:	e512000c 	ldr	r0, [r2, #-12]
  4f735c:	e0830000 	add	r0, r3, r0
  4f7360:	ebfa489d 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4f7364:	e5941024 	ldr	r1, [r4, #36]
  4f7368:	e3510000 	cmp	r1, #0	; 0x0
  4f736c:	0a000035 	beq	4f7448 <_ZN10GameObject4initEv+0x12c>
  4f7370:	e59f2128 	ldr	r2, [pc, #296]	; 4f74a0 <_ZN10GameObject4initEv+0x184>
  4f7374:	e28d0008 	add	r0, sp, #8	; 0x8
  4f7378:	e08f2002 	add	r2, pc, r2
  4f737c:	eb06858f 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4f7380:	e59d3008 	ldr	r3, [sp, #8]
  4f7384:	e3530000 	cmp	r3, #0	; 0x0
  4f7388:	e5843070 	str	r3, [r4, #112]
  4f738c:	0a000004 	beq	4f73a4 <_ZN10GameObject4initEv+0x88>
  4f7390:	e5932000 	ldr	r2, [r3]
  4f7394:	e512000c 	ldr	r0, [r2, #-12]
  4f7398:	e0830000 	add	r0, r3, r0
  4f739c:	ebfa488e 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4f73a0:	e5943070 	ldr	r3, [r4, #112]
  4f73a4:	e3530000 	cmp	r3, #0	; 0x0
  4f73a8:	0a000012 	beq	4f73f8 <_ZN10GameObject4initEv+0xdc>
  4f73ac:	e1a00003 	mov	r0, r3
  4f73b0:	e3a01000 	mov	r1, #0	; 0x0
  4f73b4:	e5933000 	ldr	r3, [r3]
  4f73b8:	e28d5004 	add	r5, sp, #4	; 0x4
  4f73bc:	e1a0e00f 	mov	lr, pc
  4f73c0:	e593f054 	ldr	pc, [r3, #84]
  4f73c4:	e5943070 	ldr	r3, [r4, #112]
  4f73c8:	e1a00005 	mov	r0, r5
  4f73cc:	e1a01003 	mov	r1, r3
  4f73d0:	e5933000 	ldr	r3, [r3]
  4f73d4:	e1a0e00f 	mov	lr, pc
  4f73d8:	e593f0f8 	ldr	pc, [r3, #248]
  4f73dc:	e2840074 	add	r0, r4, #116	; 0x74
  4f73e0:	e1a01005 	mov	r1, r5
  4f73e4:	ebfbb09e 	bl	3e3664 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE>
  4f73e8:	e59d0004 	ldr	r0, [sp, #4]
  4f73ec:	e3500000 	cmp	r0, #0	; 0x0
  4f73f0:	0a000000 	beq	4f73f8 <_ZN10GameObject4initEv+0xdc>
  4f73f4:	ebfa4878 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4f73f8:	e59430b0 	ldr	r3, [r4, #176]
  4f73fc:	e3530000 	cmp	r3, #0	; 0x0
  4f7400:	0a000021 	beq	4f748c <_ZN10GameObject4initEv+0x170>
  4f7404:	e5d410ee 	ldrb	r1, [r4, #238]
  4f7408:	e3510000 	cmp	r1, #0	; 0x0
  4f740c:	1a000006 	bne	4f742c <_ZN10GameObject4initEv+0x110>
  4f7410:	e59400b0 	ldr	r0, [r4, #176]
  4f7414:	e3500000 	cmp	r0, #0	; 0x0
  4f7418:	0a000003 	beq	4f742c <_ZN10GameObject4initEv+0x110>
  4f741c:	e1d030b4 	ldrh	r3, [r0, #4]
  4f7420:	e3130901 	tst	r3, #16384	; 0x4000
  4f7424:	0a000000 	beq	4f742c <_ZN10GameObject4initEv+0x110>
  4f7428:	eb11cc09 	bl	96a454 <_ZN6b2Body9SetActiveEb>
  4f742c:	e59420c4 	ldr	r2, [r4, #196]
  4f7430:	e3a03000 	mov	r3, #0	; 0x0
  4f7434:	e58430bc 	str	r3, [r4, #188]
  4f7438:	e58430b4 	str	r3, [r4, #180]
  4f743c:	e58420c0 	str	r2, [r4, #192]
  4f7440:	e28dd014 	add	sp, sp, #20	; 0x14
  4f7444:	e8bd8030 	pop	{r4, r5, pc}
  4f7448:	e59f0054 	ldr	r0, [pc, #84]	; 4f74a4 <_ZN10GameObject4initEv+0x188>
  4f744c:	e3a010a6 	mov	r1, #166	; 0xa6
  4f7450:	e59f2050 	ldr	r2, [pc, #80]	; 4f74a8 <_ZN10GameObject4initEv+0x18c>
  4f7454:	e59f3050 	ldr	r3, [pc, #80]	; 4f74ac <_ZN10GameObject4initEv+0x190>
  4f7458:	e08f0000 	add	r0, pc, r0
  4f745c:	e08f2002 	add	r2, pc, r2
  4f7460:	e08f3003 	add	r3, pc, r3
  4f7464:	ebf9e7c5 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4f7468:	e5941024 	ldr	r1, [r4, #36]
  4f746c:	eaffffbf 	b	4f7370 <_ZN10GameObject4initEv+0x54>
  4f7470:	e1a02001 	mov	r2, r1
  4f7474:	e3a03001 	mov	r3, #1	; 0x1
  4f7478:	ebfb547d 	bl	3cc674 <_ZN11LevelObject13grabSceneNodeEiPPPvb>
  4f747c:	e5941024 	ldr	r1, [r4, #36]
  4f7480:	e3510000 	cmp	r1, #0	; 0x0
  4f7484:	0affffdb 	beq	4f73f8 <_ZN10GameObject4initEv+0xdc>
  4f7488:	eaffffa9 	b	4f7334 <_ZN10GameObject4initEv+0x18>
  4f748c:	e5943000 	ldr	r3, [r4]
  4f7490:	e1a00004 	mov	r0, r4
  4f7494:	e1a0e00f 	mov	lr, pc
  4f7498:	e593f104 	ldr	pc, [r3, #260]
  4f749c:	eaffffd8 	b	4f7404 <_ZN10GameObject4initEv+0xe8>
  4f74a0:	0084c160 	.word	0x0084c160
  4f74a4:	0083293c 	.word	0x0083293c
  4f74a8:	0084d624 	.word	0x0084d624
  4f74ac:	00832970 	.word	0x00832970

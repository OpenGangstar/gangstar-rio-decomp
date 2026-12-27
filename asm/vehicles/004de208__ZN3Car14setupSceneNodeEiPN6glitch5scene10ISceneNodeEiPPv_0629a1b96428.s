/* _ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv
 * Car::setupSceneNode(int, glitch::scene::ISceneNode*, int, void**)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23476
 * Address: 0x004de208  Size: 0x3fc
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car; source candidate from embedded path
 * Source file candidate: Car.cpp
 * Section: .text
 * Alias symbol indices: 23476
 * Status: analysis listing
 */

004de208 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv>:
  4de208:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4de20c:	e24dd028 	sub	sp, sp, #40	; 0x28
  4de210:	e1a05002 	mov	r5, r2
  4de214:	e1a07000 	mov	r7, r0
  4de218:	e59d4040 	ldr	r4, [sp, #64]
  4de21c:	e58d4000 	str	r4, [sp]
  4de220:	eb04faf6 	bl	61ce00 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv>
  4de224:	e59f23ac 	ldr	r2, [pc, #940]	; 4de5d8 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x3d0>
  4de228:	e1a01005 	mov	r1, r5
  4de22c:	e08f2002 	add	r2, pc, r2
  4de230:	e1a06000 	mov	r6, r0
  4de234:	e28d0024 	add	r0, sp, #36	; 0x24
  4de238:	eb06e9e0 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4de23c:	e59d3024 	ldr	r3, [sp, #36]
  4de240:	e59f2394 	ldr	r2, [pc, #916]	; 4de5dc <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x3d4>
  4de244:	e28d0020 	add	r0, sp, #32	; 0x20
  4de248:	e1a01005 	mov	r1, r5
  4de24c:	e5843060 	str	r3, [r4, #96]
  4de250:	e08f2002 	add	r2, pc, r2
  4de254:	eb06e9d9 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4de258:	e59d8020 	ldr	r8, [sp, #32]
  4de25c:	e3580000 	cmp	r8, #0	; 0x0
  4de260:	0a000005 	beq	4de27c <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x74>
  4de264:	e5983000 	ldr	r3, [r8]
  4de268:	e3a01001 	mov	r1, #1	; 0x1
  4de26c:	e513000c 	ldr	r0, [r3, #-12]
  4de270:	e2800004 	add	r0, r0, #4	; 0x4
  4de274:	e0880000 	add	r0, r8, r0
  4de278:	ebfaa270 	bl	386c40 <__aeabi_uwrite8+0x610>
  4de27c:	e59d3024 	ldr	r3, [sp, #36]
  4de280:	e58d8024 	str	r8, [sp, #36]
  4de284:	e3530000 	cmp	r3, #0	; 0x0
  4de288:	0a000003 	beq	4de29c <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x94>
  4de28c:	e5932000 	ldr	r2, [r3]
  4de290:	e512000c 	ldr	r0, [r2, #-12]
  4de294:	e0830000 	add	r0, r3, r0
  4de298:	ebfaaccf 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4de29c:	e59d3020 	ldr	r3, [sp, #32]
  4de2a0:	e3530000 	cmp	r3, #0	; 0x0
  4de2a4:	0a000003 	beq	4de2b8 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xb0>
  4de2a8:	e5932000 	ldr	r2, [r3]
  4de2ac:	e512000c 	ldr	r0, [r2, #-12]
  4de2b0:	e0830000 	add	r0, r3, r0
  4de2b4:	ebfaacc8 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4de2b8:	e59d3024 	ldr	r3, [sp, #36]
  4de2bc:	e28d001c 	add	r0, sp, #28	; 0x1c
  4de2c0:	e59f2318 	ldr	r2, [pc, #792]	; 4de5e0 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x3d8>
  4de2c4:	e1a01005 	mov	r1, r5
  4de2c8:	e5843064 	str	r3, [r4, #100]
  4de2cc:	e08f2002 	add	r2, pc, r2
  4de2d0:	eb06e9ba 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4de2d4:	e59d801c 	ldr	r8, [sp, #28]
  4de2d8:	e3580000 	cmp	r8, #0	; 0x0
  4de2dc:	0a000005 	beq	4de2f8 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xf0>
  4de2e0:	e5983000 	ldr	r3, [r8]
  4de2e4:	e3a01001 	mov	r1, #1	; 0x1
  4de2e8:	e513000c 	ldr	r0, [r3, #-12]
  4de2ec:	e2800004 	add	r0, r0, #4	; 0x4
  4de2f0:	e0880000 	add	r0, r8, r0
  4de2f4:	ebfaa251 	bl	386c40 <__aeabi_uwrite8+0x610>
  4de2f8:	e59d3024 	ldr	r3, [sp, #36]
  4de2fc:	e58d8024 	str	r8, [sp, #36]
  4de300:	e3530000 	cmp	r3, #0	; 0x0
  4de304:	0a000003 	beq	4de318 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x110>
  4de308:	e5932000 	ldr	r2, [r3]
  4de30c:	e512000c 	ldr	r0, [r2, #-12]
  4de310:	e0830000 	add	r0, r3, r0
  4de314:	ebfaacb0 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4de318:	e59d301c 	ldr	r3, [sp, #28]
  4de31c:	e3530000 	cmp	r3, #0	; 0x0
  4de320:	0a000003 	beq	4de334 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x12c>
  4de324:	e5932000 	ldr	r2, [r3]
  4de328:	e512000c 	ldr	r0, [r2, #-12]
  4de32c:	e0830000 	add	r0, r3, r0
  4de330:	ebfaaca9 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4de334:	e59d3024 	ldr	r3, [sp, #36]
  4de338:	e28d0018 	add	r0, sp, #24	; 0x18
  4de33c:	e59f22a0 	ldr	r2, [pc, #672]	; 4de5e4 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x3dc>
  4de340:	e1a01005 	mov	r1, r5
  4de344:	e5843068 	str	r3, [r4, #104]
  4de348:	e08f2002 	add	r2, pc, r2
  4de34c:	eb06e99b 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4de350:	e59d8018 	ldr	r8, [sp, #24]
  4de354:	e3580000 	cmp	r8, #0	; 0x0
  4de358:	0a000005 	beq	4de374 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x16c>
  4de35c:	e5983000 	ldr	r3, [r8]
  4de360:	e3a01001 	mov	r1, #1	; 0x1
  4de364:	e513000c 	ldr	r0, [r3, #-12]
  4de368:	e2800004 	add	r0, r0, #4	; 0x4
  4de36c:	e0880000 	add	r0, r8, r0
  4de370:	ebfaa232 	bl	386c40 <__aeabi_uwrite8+0x610>
  4de374:	e59d3024 	ldr	r3, [sp, #36]
  4de378:	e58d8024 	str	r8, [sp, #36]
  4de37c:	e3530000 	cmp	r3, #0	; 0x0
  4de380:	0a000003 	beq	4de394 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x18c>
  4de384:	e5932000 	ldr	r2, [r3]
  4de388:	e512000c 	ldr	r0, [r2, #-12]
  4de38c:	e0830000 	add	r0, r3, r0
  4de390:	ebfaac91 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4de394:	e59d3018 	ldr	r3, [sp, #24]
  4de398:	e3530000 	cmp	r3, #0	; 0x0
  4de39c:	0a000003 	beq	4de3b0 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x1a8>
  4de3a0:	e5932000 	ldr	r2, [r3]
  4de3a4:	e512000c 	ldr	r0, [r2, #-12]
  4de3a8:	e0830000 	add	r0, r3, r0
  4de3ac:	ebfaac8a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4de3b0:	e59d3024 	ldr	r3, [sp, #36]
  4de3b4:	e28d0014 	add	r0, sp, #20	; 0x14
  4de3b8:	e59f2228 	ldr	r2, [pc, #552]	; 4de5e8 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x3e0>
  4de3bc:	e1a01005 	mov	r1, r5
  4de3c0:	e584306c 	str	r3, [r4, #108]
  4de3c4:	e08f2002 	add	r2, pc, r2
  4de3c8:	eb06e97c 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4de3cc:	e59d8014 	ldr	r8, [sp, #20]
  4de3d0:	e3580000 	cmp	r8, #0	; 0x0
  4de3d4:	0a000005 	beq	4de3f0 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x1e8>
  4de3d8:	e5983000 	ldr	r3, [r8]
  4de3dc:	e3a01001 	mov	r1, #1	; 0x1
  4de3e0:	e513000c 	ldr	r0, [r3, #-12]
  4de3e4:	e2800004 	add	r0, r0, #4	; 0x4
  4de3e8:	e0880000 	add	r0, r8, r0
  4de3ec:	ebfaa213 	bl	386c40 <__aeabi_uwrite8+0x610>
  4de3f0:	e59d3024 	ldr	r3, [sp, #36]
  4de3f4:	e58d8024 	str	r8, [sp, #36]
  4de3f8:	e3530000 	cmp	r3, #0	; 0x0
  4de3fc:	0a000003 	beq	4de410 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x208>
  4de400:	e5932000 	ldr	r2, [r3]
  4de404:	e512000c 	ldr	r0, [r2, #-12]
  4de408:	e0830000 	add	r0, r3, r0
  4de40c:	ebfaac72 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4de410:	e59d3014 	ldr	r3, [sp, #20]
  4de414:	e3530000 	cmp	r3, #0	; 0x0
  4de418:	0a000003 	beq	4de42c <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x224>
  4de41c:	e5932000 	ldr	r2, [r3]
  4de420:	e512000c 	ldr	r0, [r2, #-12]
  4de424:	e0830000 	add	r0, r3, r0
  4de428:	ebfaac6b 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4de42c:	e59d3024 	ldr	r3, [sp, #36]
  4de430:	e28d0010 	add	r0, sp, #16	; 0x10
  4de434:	e59f21b0 	ldr	r2, [pc, #432]	; 4de5ec <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x3e4>
  4de438:	e1a01005 	mov	r1, r5
  4de43c:	e5843070 	str	r3, [r4, #112]
  4de440:	e08f2002 	add	r2, pc, r2
  4de444:	eb06e95d 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4de448:	e59d3010 	ldr	r3, [sp, #16]
  4de44c:	e3530000 	cmp	r3, #0	; 0x0
  4de450:	e5843044 	str	r3, [r4, #68]
  4de454:	0a000003 	beq	4de468 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x260>
  4de458:	e5932000 	ldr	r2, [r3]
  4de45c:	e512000c 	ldr	r0, [r2, #-12]
  4de460:	e0830000 	add	r0, r3, r0
  4de464:	ebfaac5c 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4de468:	e59f2180 	ldr	r2, [pc, #384]	; 4de5f0 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x3e8>
  4de46c:	e28d000c 	add	r0, sp, #12	; 0xc
  4de470:	e1a01005 	mov	r1, r5
  4de474:	e08f2002 	add	r2, pc, r2
  4de478:	eb06e950 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4de47c:	e59d300c 	ldr	r3, [sp, #12]
  4de480:	e3530000 	cmp	r3, #0	; 0x0
  4de484:	e5843074 	str	r3, [r4, #116]
  4de488:	0a000003 	beq	4de49c <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x294>
  4de48c:	e5932000 	ldr	r2, [r3]
  4de490:	e512000c 	ldr	r0, [r2, #-12]
  4de494:	e0830000 	add	r0, r3, r0
  4de498:	ebfaac4f 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4de49c:	e59f2150 	ldr	r2, [pc, #336]	; 4de5f4 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x3ec>
  4de4a0:	e1a01005 	mov	r1, r5
  4de4a4:	e28d0008 	add	r0, sp, #8	; 0x8
  4de4a8:	e08f2002 	add	r2, pc, r2
  4de4ac:	eb06e943 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4de4b0:	e59d5008 	ldr	r5, [sp, #8]
  4de4b4:	e3550000 	cmp	r5, #0	; 0x0
  4de4b8:	0a000005 	beq	4de4d4 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x2cc>
  4de4bc:	e5953000 	ldr	r3, [r5]
  4de4c0:	e3a01001 	mov	r1, #1	; 0x1
  4de4c4:	e513000c 	ldr	r0, [r3, #-12]
  4de4c8:	e2800004 	add	r0, r0, #4	; 0x4
  4de4cc:	e0850000 	add	r0, r5, r0
  4de4d0:	ebfaa1da 	bl	386c40 <__aeabi_uwrite8+0x610>
  4de4d4:	e59d3024 	ldr	r3, [sp, #36]
  4de4d8:	e58d5024 	str	r5, [sp, #36]
  4de4dc:	e3530000 	cmp	r3, #0	; 0x0
  4de4e0:	0a000003 	beq	4de4f4 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x2ec>
  4de4e4:	e5932000 	ldr	r2, [r3]
  4de4e8:	e512000c 	ldr	r0, [r2, #-12]
  4de4ec:	e0830000 	add	r0, r3, r0
  4de4f0:	ebfaac39 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4de4f4:	e59d3008 	ldr	r3, [sp, #8]
  4de4f8:	e3530000 	cmp	r3, #0	; 0x0
  4de4fc:	0a000003 	beq	4de510 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x308>
  4de500:	e5932000 	ldr	r2, [r3]
  4de504:	e512000c 	ldr	r0, [r2, #-12]
  4de508:	e0830000 	add	r0, r3, r0
  4de50c:	ebfaac32 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4de510:	e59d3024 	ldr	r3, [sp, #36]
  4de514:	e3530000 	cmp	r3, #0	; 0x0
  4de518:	e584307c 	str	r3, [r4, #124]
  4de51c:	0a000004 	beq	4de534 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x32c>
  4de520:	e1a00003 	mov	r0, r3
  4de524:	e3a01000 	mov	r1, #0	; 0x0
  4de528:	e5933000 	ldr	r3, [r3]
  4de52c:	e1a0e00f 	mov	lr, pc
  4de530:	e593f054 	ldr	pc, [r3, #84]
  4de534:	e5973050 	ldr	r3, [r7, #80]
  4de538:	e35300a1 	cmp	r3, #161	; 0xa1
  4de53c:	0a000015 	beq	4de598 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x390>
  4de540:	e300218d 	movw	r2, #397	; 0x18d
  4de544:	e1530002 	cmp	r3, r2
  4de548:	13e03000 	mvnne	r3, #0	; 0x0
  4de54c:	15843080 	strne	r3, [r4, #128]
  4de550:	0a000018 	beq	4de5b8 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x3b0>
  4de554:	ebfc1ca3 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  4de558:	e59f1098 	ldr	r1, [pc, #152]	; 4de5f8 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x3f0>
  4de55c:	e3a02000 	mov	r2, #0	; 0x0
  4de560:	e1a03002 	mov	r3, r2
  4de564:	e08f1001 	add	r1, pc, r1
  4de568:	ebfc1d93 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  4de56c:	e59d3024 	ldr	r3, [sp, #36]
  4de570:	e3530000 	cmp	r3, #0	; 0x0
  4de574:	e5840078 	str	r0, [r4, #120]
  4de578:	0a000003 	beq	4de58c <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x384>
  4de57c:	e5932000 	ldr	r2, [r3]
  4de580:	e512000c 	ldr	r0, [r2, #-12]
  4de584:	e0830000 	add	r0, r3, r0
  4de588:	ebfaac13 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4de58c:	e1a00006 	mov	r0, r6
  4de590:	e28dd028 	add	sp, sp, #40	; 0x28
  4de594:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4de598:	ebfc1c92 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  4de59c:	e59f1058 	ldr	r1, [pc, #88]	; 4de5fc <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x3f4>
  4de5a0:	e3a02000 	mov	r2, #0	; 0x0
  4de5a4:	e08f1001 	add	r1, pc, r1
  4de5a8:	e1a03002 	mov	r3, r2
  4de5ac:	ebfc1d82 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  4de5b0:	e5840080 	str	r0, [r4, #128]
  4de5b4:	eaffffe6 	b	4de554 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x34c>
  4de5b8:	ebfc1c8a 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  4de5bc:	e59f103c 	ldr	r1, [pc, #60]	; 4de600 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x3f8>
  4de5c0:	e3a02000 	mov	r2, #0	; 0x0
  4de5c4:	e08f1001 	add	r1, pc, r1
  4de5c8:	e1a03002 	mov	r3, r2
  4de5cc:	ebfc1d7a 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  4de5d0:	e5840080 	str	r0, [r4, #128]
  4de5d4:	eaffffde 	b	4de554 <_ZN3Car14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x34c>
  4de5d8:	00865200 	.word	0x00865200
  4de5dc:	008651f4 	.word	0x008651f4
  4de5e0:	00865190 	.word	0x00865190
  4de5e4:	0086512c 	.word	0x0086512c
  4de5e8:	008650c8 	.word	0x008650c8
  4de5ec:	00865408 	.word	0x00865408
  4de5f0:	00865038 	.word	0x00865038
  4de5f4:	00865030 	.word	0x00865030
  4de5f8:	0086532c 	.word	0x0086532c
  4de5fc:	008652b0 	.word	0x008652b0
  4de600:	008652b0 	.word	0x008652b0

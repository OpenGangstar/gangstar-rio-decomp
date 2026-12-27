/* _ZN10Helicopter21loadExtraNodeElementsEv
 * Helicopter::loadExtraNodeElements()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30638
 * Address: 0x004e62a4  Size: 0x454
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 30638
 * Status: analysis listing
 */

004e62a4 <_ZN10Helicopter21loadExtraNodeElementsEv>:
  4e62a4:	e92d4030 	push	{r4, r5, lr}
  4e62a8:	e5901024 	ldr	r1, [r0, #36]
  4e62ac:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  4e62b0:	e1a04000 	mov	r4, r0
  4e62b4:	e3510000 	cmp	r1, #0	; 0x0
  4e62b8:	0a000090 	beq	4e6500 <_ZN10Helicopter21loadExtraNodeElementsEv+0x25c>
  4e62bc:	e59f23a4 	ldr	r2, [pc, #932]	; 4e6668 <_ZN10Helicopter21loadExtraNodeElementsEv+0x3c4>
  4e62c0:	e28d0024 	add	r0, sp, #36	; 0x24
  4e62c4:	e08f2002 	add	r2, pc, r2
  4e62c8:	eb06c9bc 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4e62cc:	e59d3024 	ldr	r3, [sp, #36]
  4e62d0:	e3530000 	cmp	r3, #0	; 0x0
  4e62d4:	e5843824 	str	r3, [r4, #2084]
  4e62d8:	0a000003 	beq	4e62ec <_ZN10Helicopter21loadExtraNodeElementsEv+0x48>
  4e62dc:	e5932000 	ldr	r2, [r3]
  4e62e0:	e512000c 	ldr	r0, [r2, #-12]
  4e62e4:	e0830000 	add	r0, r3, r0
  4e62e8:	ebfa8cbb 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e62ec:	e5941024 	ldr	r1, [r4, #36]
  4e62f0:	e3510000 	cmp	r1, #0	; 0x0
  4e62f4:	0a00008b 	beq	4e6528 <_ZN10Helicopter21loadExtraNodeElementsEv+0x284>
  4e62f8:	e59f236c 	ldr	r2, [pc, #876]	; 4e666c <_ZN10Helicopter21loadExtraNodeElementsEv+0x3c8>
  4e62fc:	e28d0020 	add	r0, sp, #32	; 0x20
  4e6300:	e08f2002 	add	r2, pc, r2
  4e6304:	eb06c9ad 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4e6308:	e59d3020 	ldr	r3, [sp, #32]
  4e630c:	e3530000 	cmp	r3, #0	; 0x0
  4e6310:	e5843828 	str	r3, [r4, #2088]
  4e6314:	0a000003 	beq	4e6328 <_ZN10Helicopter21loadExtraNodeElementsEv+0x84>
  4e6318:	e5932000 	ldr	r2, [r3]
  4e631c:	e512000c 	ldr	r0, [r2, #-12]
  4e6320:	e0830000 	add	r0, r3, r0
  4e6324:	ebfa8cac 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e6328:	e5941024 	ldr	r1, [r4, #36]
  4e632c:	e59452e0 	ldr	r5, [r4, #736]
  4e6330:	e3510000 	cmp	r1, #0	; 0x0
  4e6334:	0a000085 	beq	4e6550 <_ZN10Helicopter21loadExtraNodeElementsEv+0x2ac>
  4e6338:	e59f2330 	ldr	r2, [pc, #816]	; 4e6670 <_ZN10Helicopter21loadExtraNodeElementsEv+0x3cc>
  4e633c:	e28d001c 	add	r0, sp, #28	; 0x1c
  4e6340:	e08f2002 	add	r2, pc, r2
  4e6344:	eb06c99d 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4e6348:	e59d301c 	ldr	r3, [sp, #28]
  4e634c:	e5853000 	str	r3, [r5]
  4e6350:	e59d301c 	ldr	r3, [sp, #28]
  4e6354:	e3530000 	cmp	r3, #0	; 0x0
  4e6358:	0a000003 	beq	4e636c <_ZN10Helicopter21loadExtraNodeElementsEv+0xc8>
  4e635c:	e5932000 	ldr	r2, [r3]
  4e6360:	e512000c 	ldr	r0, [r2, #-12]
  4e6364:	e0830000 	add	r0, r3, r0
  4e6368:	ebfa8c9b 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e636c:	e5941024 	ldr	r1, [r4, #36]
  4e6370:	e59452e0 	ldr	r5, [r4, #736]
  4e6374:	e3510000 	cmp	r1, #0	; 0x0
  4e6378:	0a00007e 	beq	4e6578 <_ZN10Helicopter21loadExtraNodeElementsEv+0x2d4>
  4e637c:	e59f22f0 	ldr	r2, [pc, #752]	; 4e6674 <_ZN10Helicopter21loadExtraNodeElementsEv+0x3d0>
  4e6380:	e28d0018 	add	r0, sp, #24	; 0x18
  4e6384:	e08f2002 	add	r2, pc, r2
  4e6388:	eb06c98c 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4e638c:	e59d3018 	ldr	r3, [sp, #24]
  4e6390:	e5853050 	str	r3, [r5, #80]
  4e6394:	e59d3018 	ldr	r3, [sp, #24]
  4e6398:	e3530000 	cmp	r3, #0	; 0x0
  4e639c:	0a000003 	beq	4e63b0 <_ZN10Helicopter21loadExtraNodeElementsEv+0x10c>
  4e63a0:	e5932000 	ldr	r2, [r3]
  4e63a4:	e512000c 	ldr	r0, [r2, #-12]
  4e63a8:	e0830000 	add	r0, r3, r0
  4e63ac:	ebfa8c8a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e63b0:	e5941024 	ldr	r1, [r4, #36]
  4e63b4:	e59452e0 	ldr	r5, [r4, #736]
  4e63b8:	e3510000 	cmp	r1, #0	; 0x0
  4e63bc:	0a000077 	beq	4e65a0 <_ZN10Helicopter21loadExtraNodeElementsEv+0x2fc>
  4e63c0:	e59f22b0 	ldr	r2, [pc, #688]	; 4e6678 <_ZN10Helicopter21loadExtraNodeElementsEv+0x3d4>
  4e63c4:	e28d0014 	add	r0, sp, #20	; 0x14
  4e63c8:	e08f2002 	add	r2, pc, r2
  4e63cc:	eb06c97b 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4e63d0:	e59d3014 	ldr	r3, [sp, #20]
  4e63d4:	e58530a0 	str	r3, [r5, #160]
  4e63d8:	e59d3014 	ldr	r3, [sp, #20]
  4e63dc:	e3530000 	cmp	r3, #0	; 0x0
  4e63e0:	0a000003 	beq	4e63f4 <_ZN10Helicopter21loadExtraNodeElementsEv+0x150>
  4e63e4:	e5932000 	ldr	r2, [r3]
  4e63e8:	e512000c 	ldr	r0, [r2, #-12]
  4e63ec:	e0830000 	add	r0, r3, r0
  4e63f0:	ebfa8c79 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e63f4:	e5941024 	ldr	r1, [r4, #36]
  4e63f8:	e59452e0 	ldr	r5, [r4, #736]
  4e63fc:	e3510000 	cmp	r1, #0	; 0x0
  4e6400:	0a000070 	beq	4e65c8 <_ZN10Helicopter21loadExtraNodeElementsEv+0x324>
  4e6404:	e59f2270 	ldr	r2, [pc, #624]	; 4e667c <_ZN10Helicopter21loadExtraNodeElementsEv+0x3d8>
  4e6408:	e28d0010 	add	r0, sp, #16	; 0x10
  4e640c:	e08f2002 	add	r2, pc, r2
  4e6410:	eb06c96a 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4e6414:	e59d3010 	ldr	r3, [sp, #16]
  4e6418:	e58530f0 	str	r3, [r5, #240]
  4e641c:	e59d3010 	ldr	r3, [sp, #16]
  4e6420:	e3530000 	cmp	r3, #0	; 0x0
  4e6424:	0a000003 	beq	4e6438 <_ZN10Helicopter21loadExtraNodeElementsEv+0x194>
  4e6428:	e5932000 	ldr	r2, [r3]
  4e642c:	e512000c 	ldr	r0, [r2, #-12]
  4e6430:	e0830000 	add	r0, r3, r0
  4e6434:	ebfa8c68 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e6438:	e5941024 	ldr	r1, [r4, #36]
  4e643c:	e3510000 	cmp	r1, #0	; 0x0
  4e6440:	0a00006a 	beq	4e65f0 <_ZN10Helicopter21loadExtraNodeElementsEv+0x34c>
  4e6444:	e59f2234 	ldr	r2, [pc, #564]	; 4e6680 <_ZN10Helicopter21loadExtraNodeElementsEv+0x3dc>
  4e6448:	e28d000c 	add	r0, sp, #12	; 0xc
  4e644c:	e08f2002 	add	r2, pc, r2
  4e6450:	eb06c95a 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4e6454:	e59d300c 	ldr	r3, [sp, #12]
  4e6458:	e3530000 	cmp	r3, #0	; 0x0
  4e645c:	e5843154 	str	r3, [r4, #340]
  4e6460:	0a000003 	beq	4e6474 <_ZN10Helicopter21loadExtraNodeElementsEv+0x1d0>
  4e6464:	e5932000 	ldr	r2, [r3]
  4e6468:	e512000c 	ldr	r0, [r2, #-12]
  4e646c:	e0830000 	add	r0, r3, r0
  4e6470:	ebfa8c59 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e6474:	e5941024 	ldr	r1, [r4, #36]
  4e6478:	e3510000 	cmp	r1, #0	; 0x0
  4e647c:	0a000065 	beq	4e6618 <_ZN10Helicopter21loadExtraNodeElementsEv+0x374>
  4e6480:	e59f21fc 	ldr	r2, [pc, #508]	; 4e6684 <_ZN10Helicopter21loadExtraNodeElementsEv+0x3e0>
  4e6484:	e28d0008 	add	r0, sp, #8	; 0x8
  4e6488:	e08f2002 	add	r2, pc, r2
  4e648c:	eb06c94b 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4e6490:	e59d3008 	ldr	r3, [sp, #8]
  4e6494:	e3530000 	cmp	r3, #0	; 0x0
  4e6498:	e58430dc 	str	r3, [r4, #220]
  4e649c:	0a000003 	beq	4e64b0 <_ZN10Helicopter21loadExtraNodeElementsEv+0x20c>
  4e64a0:	e5932000 	ldr	r2, [r3]
  4e64a4:	e512000c 	ldr	r0, [r2, #-12]
  4e64a8:	e0830000 	add	r0, r3, r0
  4e64ac:	ebfa8c4a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e64b0:	e5941024 	ldr	r1, [r4, #36]
  4e64b4:	e3510000 	cmp	r1, #0	; 0x0
  4e64b8:	0a000060 	beq	4e6640 <_ZN10Helicopter21loadExtraNodeElementsEv+0x39c>
  4e64bc:	e59f21c4 	ldr	r2, [pc, #452]	; 4e6688 <_ZN10Helicopter21loadExtraNodeElementsEv+0x3e4>
  4e64c0:	e28d0004 	add	r0, sp, #4	; 0x4
  4e64c4:	e08f2002 	add	r2, pc, r2
  4e64c8:	eb06c93c 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4e64cc:	e59d3004 	ldr	r3, [sp, #4]
  4e64d0:	e3530000 	cmp	r3, #0	; 0x0
  4e64d4:	e5843150 	str	r3, [r4, #336]
  4e64d8:	0a000003 	beq	4e64ec <_ZN10Helicopter21loadExtraNodeElementsEv+0x248>
  4e64dc:	e5932000 	ldr	r2, [r3]
  4e64e0:	e512000c 	ldr	r0, [r2, #-12]
  4e64e4:	e0830000 	add	r0, r3, r0
  4e64e8:	ebfa8c3b 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e64ec:	e1a00004 	mov	r0, r4
  4e64f0:	e3a01000 	mov	r1, #0	; 0x0
  4e64f4:	eb04f7c3 	bl	624408 <_ZN7Vehicle14toggleInteriorEb>
  4e64f8:	e28dd02c 	add	sp, sp, #44	; 0x2c
  4e64fc:	e8bd8030 	pop	{r4, r5, pc}
  4e6500:	e59f0184 	ldr	r0, [pc, #388]	; 4e668c <_ZN10Helicopter21loadExtraNodeElementsEv+0x3e8>
  4e6504:	e3a010a6 	mov	r1, #166	; 0xa6
  4e6508:	e59f2180 	ldr	r2, [pc, #384]	; 4e6690 <_ZN10Helicopter21loadExtraNodeElementsEv+0x3ec>
  4e650c:	e59f3180 	ldr	r3, [pc, #384]	; 4e6694 <_ZN10Helicopter21loadExtraNodeElementsEv+0x3f0>
  4e6510:	e08f0000 	add	r0, pc, r0
  4e6514:	e08f2002 	add	r2, pc, r2
  4e6518:	e08f3003 	add	r3, pc, r3
  4e651c:	ebfa2b97 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e6520:	e5941024 	ldr	r1, [r4, #36]
  4e6524:	eaffff64 	b	4e62bc <_ZN10Helicopter21loadExtraNodeElementsEv+0x18>
  4e6528:	e59f0168 	ldr	r0, [pc, #360]	; 4e6698 <_ZN10Helicopter21loadExtraNodeElementsEv+0x3f4>
  4e652c:	e3a010a6 	mov	r1, #166	; 0xa6
  4e6530:	e59f2164 	ldr	r2, [pc, #356]	; 4e669c <_ZN10Helicopter21loadExtraNodeElementsEv+0x3f8>
  4e6534:	e59f3164 	ldr	r3, [pc, #356]	; 4e66a0 <_ZN10Helicopter21loadExtraNodeElementsEv+0x3fc>
  4e6538:	e08f0000 	add	r0, pc, r0
  4e653c:	e08f2002 	add	r2, pc, r2
  4e6540:	e08f3003 	add	r3, pc, r3
  4e6544:	ebfa2b8d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e6548:	e5941024 	ldr	r1, [r4, #36]
  4e654c:	eaffff69 	b	4e62f8 <_ZN10Helicopter21loadExtraNodeElementsEv+0x54>
  4e6550:	e59f014c 	ldr	r0, [pc, #332]	; 4e66a4 <_ZN10Helicopter21loadExtraNodeElementsEv+0x400>
  4e6554:	e3a010a6 	mov	r1, #166	; 0xa6
  4e6558:	e59f2148 	ldr	r2, [pc, #328]	; 4e66a8 <_ZN10Helicopter21loadExtraNodeElementsEv+0x404>
  4e655c:	e59f3148 	ldr	r3, [pc, #328]	; 4e66ac <_ZN10Helicopter21loadExtraNodeElementsEv+0x408>
  4e6560:	e08f0000 	add	r0, pc, r0
  4e6564:	e08f2002 	add	r2, pc, r2
  4e6568:	e08f3003 	add	r3, pc, r3
  4e656c:	ebfa2b83 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e6570:	e5941024 	ldr	r1, [r4, #36]
  4e6574:	eaffff6f 	b	4e6338 <_ZN10Helicopter21loadExtraNodeElementsEv+0x94>
  4e6578:	e59f0130 	ldr	r0, [pc, #304]	; 4e66b0 <_ZN10Helicopter21loadExtraNodeElementsEv+0x40c>
  4e657c:	e3a010a6 	mov	r1, #166	; 0xa6
  4e6580:	e59f212c 	ldr	r2, [pc, #300]	; 4e66b4 <_ZN10Helicopter21loadExtraNodeElementsEv+0x410>
  4e6584:	e59f312c 	ldr	r3, [pc, #300]	; 4e66b8 <_ZN10Helicopter21loadExtraNodeElementsEv+0x414>
  4e6588:	e08f0000 	add	r0, pc, r0
  4e658c:	e08f2002 	add	r2, pc, r2
  4e6590:	e08f3003 	add	r3, pc, r3
  4e6594:	ebfa2b79 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e6598:	e5941024 	ldr	r1, [r4, #36]
  4e659c:	eaffff76 	b	4e637c <_ZN10Helicopter21loadExtraNodeElementsEv+0xd8>
  4e65a0:	e59f0114 	ldr	r0, [pc, #276]	; 4e66bc <_ZN10Helicopter21loadExtraNodeElementsEv+0x418>
  4e65a4:	e3a010a6 	mov	r1, #166	; 0xa6
  4e65a8:	e59f2110 	ldr	r2, [pc, #272]	; 4e66c0 <_ZN10Helicopter21loadExtraNodeElementsEv+0x41c>
  4e65ac:	e59f3110 	ldr	r3, [pc, #272]	; 4e66c4 <_ZN10Helicopter21loadExtraNodeElementsEv+0x420>
  4e65b0:	e08f0000 	add	r0, pc, r0
  4e65b4:	e08f2002 	add	r2, pc, r2
  4e65b8:	e08f3003 	add	r3, pc, r3
  4e65bc:	ebfa2b6f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e65c0:	e5941024 	ldr	r1, [r4, #36]
  4e65c4:	eaffff7d 	b	4e63c0 <_ZN10Helicopter21loadExtraNodeElementsEv+0x11c>
  4e65c8:	e59f00f8 	ldr	r0, [pc, #248]	; 4e66c8 <_ZN10Helicopter21loadExtraNodeElementsEv+0x424>
  4e65cc:	e3a010a6 	mov	r1, #166	; 0xa6
  4e65d0:	e59f20f4 	ldr	r2, [pc, #244]	; 4e66cc <_ZN10Helicopter21loadExtraNodeElementsEv+0x428>
  4e65d4:	e59f30f4 	ldr	r3, [pc, #244]	; 4e66d0 <_ZN10Helicopter21loadExtraNodeElementsEv+0x42c>
  4e65d8:	e08f0000 	add	r0, pc, r0
  4e65dc:	e08f2002 	add	r2, pc, r2
  4e65e0:	e08f3003 	add	r3, pc, r3
  4e65e4:	ebfa2b65 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e65e8:	e5941024 	ldr	r1, [r4, #36]
  4e65ec:	eaffff84 	b	4e6404 <_ZN10Helicopter21loadExtraNodeElementsEv+0x160>
  4e65f0:	e59f00dc 	ldr	r0, [pc, #220]	; 4e66d4 <_ZN10Helicopter21loadExtraNodeElementsEv+0x430>
  4e65f4:	e3a010a6 	mov	r1, #166	; 0xa6
  4e65f8:	e59f20d8 	ldr	r2, [pc, #216]	; 4e66d8 <_ZN10Helicopter21loadExtraNodeElementsEv+0x434>
  4e65fc:	e59f30d8 	ldr	r3, [pc, #216]	; 4e66dc <_ZN10Helicopter21loadExtraNodeElementsEv+0x438>
  4e6600:	e08f0000 	add	r0, pc, r0
  4e6604:	e08f2002 	add	r2, pc, r2
  4e6608:	e08f3003 	add	r3, pc, r3
  4e660c:	ebfa2b5b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e6610:	e5941024 	ldr	r1, [r4, #36]
  4e6614:	eaffff8a 	b	4e6444 <_ZN10Helicopter21loadExtraNodeElementsEv+0x1a0>
  4e6618:	e59f00c0 	ldr	r0, [pc, #192]	; 4e66e0 <_ZN10Helicopter21loadExtraNodeElementsEv+0x43c>
  4e661c:	e3a010a6 	mov	r1, #166	; 0xa6
  4e6620:	e59f20bc 	ldr	r2, [pc, #188]	; 4e66e4 <_ZN10Helicopter21loadExtraNodeElementsEv+0x440>
  4e6624:	e59f30bc 	ldr	r3, [pc, #188]	; 4e66e8 <_ZN10Helicopter21loadExtraNodeElementsEv+0x444>
  4e6628:	e08f0000 	add	r0, pc, r0
  4e662c:	e08f2002 	add	r2, pc, r2
  4e6630:	e08f3003 	add	r3, pc, r3
  4e6634:	ebfa2b51 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e6638:	e5941024 	ldr	r1, [r4, #36]
  4e663c:	eaffff8f 	b	4e6480 <_ZN10Helicopter21loadExtraNodeElementsEv+0x1dc>
  4e6640:	e59f00a4 	ldr	r0, [pc, #164]	; 4e66ec <_ZN10Helicopter21loadExtraNodeElementsEv+0x448>
  4e6644:	e3a010a6 	mov	r1, #166	; 0xa6
  4e6648:	e59f20a0 	ldr	r2, [pc, #160]	; 4e66f0 <_ZN10Helicopter21loadExtraNodeElementsEv+0x44c>
  4e664c:	e59f30a0 	ldr	r3, [pc, #160]	; 4e66f4 <_ZN10Helicopter21loadExtraNodeElementsEv+0x450>
  4e6650:	e08f0000 	add	r0, pc, r0
  4e6654:	e08f2002 	add	r2, pc, r2
  4e6658:	e08f3003 	add	r3, pc, r3
  4e665c:	ebfa2b47 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e6660:	e5941024 	ldr	r1, [r4, #36]
  4e6664:	eaffff94 	b	4e64bc <_ZN10Helicopter21loadExtraNodeElementsEv+0x218>
  4e6668:	0085d204 	.word	0x0085d204
  4e666c:	0085d6d8 	.word	0x0085d6d8
  4e6670:	0085d0ec 	.word	0x0085d0ec
  4e6674:	0085d0c0 	.word	0x0085d0c0
  4e6678:	0085d094 	.word	0x0085d094
  4e667c:	0085d068 	.word	0x0085d068
  4e6680:	0085d040 	.word	0x0085d040
  4e6684:	0085d014 	.word	0x0085d014
  4e6688:	0085cfe8 	.word	0x0085cfe8
  4e668c:	00843884 	.word	0x00843884
  4e6690:	0085e56c 	.word	0x0085e56c
  4e6694:	008438b8 	.word	0x008438b8
  4e6698:	0084385c 	.word	0x0084385c
  4e669c:	0085e544 	.word	0x0085e544
  4e66a0:	00843890 	.word	0x00843890
  4e66a4:	00843834 	.word	0x00843834
  4e66a8:	0085e51c 	.word	0x0085e51c
  4e66ac:	00843868 	.word	0x00843868
  4e66b0:	0084380c 	.word	0x0084380c
  4e66b4:	0085e4f4 	.word	0x0085e4f4
  4e66b8:	00843840 	.word	0x00843840
  4e66bc:	008437e4 	.word	0x008437e4
  4e66c0:	0085e4cc 	.word	0x0085e4cc
  4e66c4:	00843818 	.word	0x00843818
  4e66c8:	008437bc 	.word	0x008437bc
  4e66cc:	0085e4a4 	.word	0x0085e4a4
  4e66d0:	008437f0 	.word	0x008437f0
  4e66d4:	00843794 	.word	0x00843794
  4e66d8:	0085e47c 	.word	0x0085e47c
  4e66dc:	008437c8 	.word	0x008437c8
  4e66e0:	0084376c 	.word	0x0084376c
  4e66e4:	0085e454 	.word	0x0085e454
  4e66e8:	008437a0 	.word	0x008437a0
  4e66ec:	00843744 	.word	0x00843744
  4e66f0:	0085e42c 	.word	0x0085e42c
  4e66f4:	00843778 	.word	0x00843778

/* _ZN3NPC14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv
 * NPC::setupSceneNode(int, glitch::scene::ISceneNode*, int, void**)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11470
 * Address: 0x004a748c  Size: 0x15c
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11470
 * Status: analysis listing
 */

004a748c <_ZN3NPC14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv>:
  4a748c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4a7490:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  4a7494:	e59f5138 	ldr	r5, [pc, #312]	; 4a75d4 <_ZN3NPC14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x148>
  4a7498:	e1a06002 	mov	r6, r2
  4a749c:	e59d4060 	ldr	r4, [sp, #96]
  4a74a0:	e1a07000 	mov	r7, r0
  4a74a4:	e08f5005 	add	r5, pc, r5
  4a74a8:	e58d4000 	str	r4, [sp]
  4a74ac:	ebfc951b 	bl	3cc920 <_ZN11LevelObject14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv>
  4a74b0:	e59fe120 	ldr	lr, [pc, #288]	; 4a75d8 <_ZN3NPC14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x14c>
  4a74b4:	e3a0c000 	mov	ip, #0	; 0x0
  4a74b8:	e1a0300c 	mov	r3, ip
  4a74bc:	e1a00007 	mov	r0, r7
  4a74c0:	e28d1008 	add	r1, sp, #8	; 0x8
  4a74c4:	e1a02006 	mov	r2, r6
  4a74c8:	e795e00e 	ldr	lr, [r5, lr]
  4a74cc:	e3e07000 	mvn	r7, #0	; 0x0
  4a74d0:	e58dc00c 	str	ip, [sp, #12]
  4a74d4:	e28ee008 	add	lr, lr, #8	; 0x8
  4a74d8:	e58dc014 	str	ip, [sp, #20]
  4a74dc:	e58de008 	str	lr, [sp, #8]
  4a74e0:	e58dc024 	str	ip, [sp, #36]
  4a74e4:	e58dc028 	str	ip, [sp, #40]
  4a74e8:	e58d702c 	str	r7, [sp, #44]
  4a74ec:	eb031b77 	bl	56e2d0 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb>
  4a74f0:	e3a0303f 	mov	r3, #63	; 0x3f
  4a74f4:	e3a01000 	mov	r1, #0	; 0x0
  4a74f8:	e7c71013 	bfi	r1, r3, #0, #8
  4a74fc:	e1a00006 	mov	r0, r6
  4a7500:	e7cf1413 	bfi	r1, r3, #8, #8
  4a7504:	e3a02003 	mov	r2, #3	; 0x3
  4a7508:	e7d71813 	bfi	r1, r3, #16, #8
  4a750c:	e38114ff 	orr	r1, r1, #-16777216	; 0xff000000
  4a7510:	ebfc08ab 	bl	3a97c4 <_ZN9GS3DStuff8SetColorEPN6glitch5scene10ISceneNodeENS0_5video6SColorENS_10eColorTypeE>
  4a7514:	e59d2010 	ldr	r2, [sp, #16]
  4a7518:	e59d3024 	ldr	r3, [sp, #36]
  4a751c:	e28d0034 	add	r0, sp, #52	; 0x34
  4a7520:	e59d8014 	ldr	r8, [sp, #20]
  4a7524:	e1a01006 	mov	r1, r6
  4a7528:	e59d7018 	ldr	r7, [sp, #24]
  4a752c:	e59de01c 	ldr	lr, [sp, #28]
  4a7530:	e59dc020 	ldr	ip, [sp, #32]
  4a7534:	e59da028 	ldr	sl, [sp, #40]
  4a7538:	e59d902c 	ldr	r9, [sp, #44]
  4a753c:	e59db00c 	ldr	fp, [sp, #12]
  4a7540:	e5842004 	str	r2, [r4, #4]
  4a7544:	e59f2090 	ldr	r2, [pc, #144]	; 4a75dc <_ZN3NPC14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x150>
  4a7548:	e5843018 	str	r3, [r4, #24]
  4a754c:	e584b000 	str	fp, [r4]
  4a7550:	e08f2002 	add	r2, pc, r2
  4a7554:	e5848008 	str	r8, [r4, #8]
  4a7558:	e584700c 	str	r7, [r4, #12]
  4a755c:	e584e010 	str	lr, [r4, #16]
  4a7560:	e584c014 	str	ip, [r4, #20]
  4a7564:	e584a01c 	str	sl, [r4, #28]
  4a7568:	e5849020 	str	r9, [r4, #32]
  4a756c:	eb07c513 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4a7570:	e59d3034 	ldr	r3, [sp, #52]
  4a7574:	e3530000 	cmp	r3, #0	; 0x0
  4a7578:	e5843024 	str	r3, [r4, #36]
  4a757c:	0a000003 	beq	4a7590 <_ZN3NPC14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x104>
  4a7580:	e5932000 	ldr	r2, [r3]
  4a7584:	e512000c 	ldr	r0, [r2, #-12]
  4a7588:	e0830000 	add	r0, r3, r0
  4a758c:	ebfb8812 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a7590:	e59f2048 	ldr	r2, [pc, #72]	; 4a75e0 <_ZN3NPC14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x154>
  4a7594:	e1a01006 	mov	r1, r6
  4a7598:	e28d0030 	add	r0, sp, #48	; 0x30
  4a759c:	e08f2002 	add	r2, pc, r2
  4a75a0:	eb07c506 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4a75a4:	e59d3030 	ldr	r3, [sp, #48]
  4a75a8:	e3530000 	cmp	r3, #0	; 0x0
  4a75ac:	e5843028 	str	r3, [r4, #40]
  4a75b0:	0a000003 	beq	4a75c4 <_ZN3NPC14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x138>
  4a75b4:	e5932000 	ldr	r2, [r3]
  4a75b8:	e512000c 	ldr	r0, [r2, #-12]
  4a75bc:	e0830000 	add	r0, r3, r0
  4a75c0:	ebfb8805 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a75c4:	e59f3018 	ldr	r3, [pc, #24]	; 4a75e4 <_ZN3NPC14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x158>
  4a75c8:	e7950003 	ldr	r0, [r5, r3]
  4a75cc:	e28dd03c 	add	sp, sp, #60	; 0x3c
  4a75d0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4a75d4:	009de000 	.word	0x009de000
  4a75d8:	00000d8c 	.word	0x00000d8c
  4a75dc:	00893748 	.word	0x00893748
  4a75e0:	0089370c 	.word	0x0089370c
  4a75e4:	00002524 	.word	0x00002524

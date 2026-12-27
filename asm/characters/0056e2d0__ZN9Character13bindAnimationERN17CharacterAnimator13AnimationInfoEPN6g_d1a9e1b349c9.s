/* _ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb
 * Character::bindAnimation(CharacterAnimator::AnimationInfo&, glitch::scene::ISceneNode*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28135
 * Address: 0x0056e2d0  Size: 0x3d8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 28135
 * Status: analysis listing
 */

0056e2d0 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb>:
  56e2d0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  56e2d4:	e2525000 	subs	r5, r2, #0	; 0x0
  56e2d8:	e1a06003 	mov	r6, r3
  56e2dc:	e24dd020 	sub	sp, sp, #32	; 0x20
  56e2e0:	05905024 	ldreq	r5, [r0, #36]
  56e2e4:	e1a04001 	mov	r4, r1
  56e2e8:	e59530fc 	ldr	r3, [r5, #252]
  56e2ec:	e3530000 	cmp	r3, #0	; 0x0
  56e2f0:	0a0000b6 	beq	56e5d0 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x300>
  56e2f4:	e5932004 	ldr	r2, [r3, #4]
  56e2f8:	e1a00005 	mov	r0, r5
  56e2fc:	e3a01000 	mov	r1, #0	; 0x0
  56e300:	e5842004 	str	r2, [r4, #4]
  56e304:	e5932008 	ldr	r2, [r3, #8]
  56e308:	e5842008 	str	r2, [r4, #8]
  56e30c:	e593200c 	ldr	r2, [r3, #12]
  56e310:	e584200c 	str	r2, [r4, #12]
  56e314:	e5932010 	ldr	r2, [r3, #16]
  56e318:	e5842010 	str	r2, [r4, #16]
  56e31c:	e5932014 	ldr	r2, [r3, #20]
  56e320:	e5842014 	str	r2, [r4, #20]
  56e324:	e5932018 	ldr	r2, [r3, #24]
  56e328:	e5842018 	str	r2, [r4, #24]
  56e32c:	e593201c 	ldr	r2, [r3, #28]
  56e330:	e584201c 	str	r2, [r4, #28]
  56e334:	e5932020 	ldr	r2, [r3, #32]
  56e338:	e5842020 	str	r2, [r4, #32]
  56e33c:	e5933024 	ldr	r3, [r3, #36]
  56e340:	e5843024 	str	r3, [r4, #36]
  56e344:	eb04aa6d 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  56e348:	e59f2338 	ldr	r2, [pc, #824]	; 56e688 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x3b8>
  56e34c:	e28d001c 	add	r0, sp, #28	; 0x1c
  56e350:	e1a01005 	mov	r1, r5
  56e354:	e08f2002 	add	r2, pc, r2
  56e358:	eb04a998 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  56e35c:	e59d701c 	ldr	r7, [sp, #28]
  56e360:	e3570000 	cmp	r7, #0	; 0x0
  56e364:	e5847004 	str	r7, [r4, #4]
  56e368:	0a000007 	beq	56e38c <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0xbc>
  56e36c:	e5973000 	ldr	r3, [r7]
  56e370:	e3a01001 	mov	r1, #1	; 0x1
  56e374:	e513a00c 	ldr	sl, [r3, #-12]
  56e378:	e087800a 	add	r8, r7, sl
  56e37c:	e2880004 	add	r0, r8, #4	; 0x4
  56e380:	ebf8623c 	bl	386c78 <__aeabi_uwrite8+0x648>
  56e384:	e3500000 	cmp	r0, #0	; 0x0
  56e388:	0a000087 	beq	56e5ac <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x2dc>
  56e38c:	e59f22f8 	ldr	r2, [pc, #760]	; 56e68c <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x3bc>
  56e390:	e28d0018 	add	r0, sp, #24	; 0x18
  56e394:	e1a01005 	mov	r1, r5
  56e398:	e08f2002 	add	r2, pc, r2
  56e39c:	eb04a987 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  56e3a0:	e59d7018 	ldr	r7, [sp, #24]
  56e3a4:	e3570000 	cmp	r7, #0	; 0x0
  56e3a8:	e584700c 	str	r7, [r4, #12]
  56e3ac:	0a000007 	beq	56e3d0 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x100>
  56e3b0:	e5973000 	ldr	r3, [r7]
  56e3b4:	e3a01001 	mov	r1, #1	; 0x1
  56e3b8:	e513a00c 	ldr	sl, [r3, #-12]
  56e3bc:	e087800a 	add	r8, r7, sl
  56e3c0:	e2880004 	add	r0, r8, #4	; 0x4
  56e3c4:	ebf8622b 	bl	386c78 <__aeabi_uwrite8+0x648>
  56e3c8:	e3500000 	cmp	r0, #0	; 0x0
  56e3cc:	0a00006d 	beq	56e588 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x2b8>
  56e3d0:	e59f22b8 	ldr	r2, [pc, #696]	; 56e690 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x3c0>
  56e3d4:	e28d0014 	add	r0, sp, #20	; 0x14
  56e3d8:	e1a01005 	mov	r1, r5
  56e3dc:	e08f2002 	add	r2, pc, r2
  56e3e0:	eb04a976 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  56e3e4:	e59d7014 	ldr	r7, [sp, #20]
  56e3e8:	e3570000 	cmp	r7, #0	; 0x0
  56e3ec:	e5847010 	str	r7, [r4, #16]
  56e3f0:	0a000007 	beq	56e414 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x144>
  56e3f4:	e5973000 	ldr	r3, [r7]
  56e3f8:	e3a01001 	mov	r1, #1	; 0x1
  56e3fc:	e513a00c 	ldr	sl, [r3, #-12]
  56e400:	e087800a 	add	r8, r7, sl
  56e404:	e2880004 	add	r0, r8, #4	; 0x4
  56e408:	ebf8621a 	bl	386c78 <__aeabi_uwrite8+0x648>
  56e40c:	e3500000 	cmp	r0, #0	; 0x0
  56e410:	0a000053 	beq	56e564 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x294>
  56e414:	e59f2278 	ldr	r2, [pc, #632]	; 56e694 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x3c4>
  56e418:	e28d0010 	add	r0, sp, #16	; 0x10
  56e41c:	e1a01005 	mov	r1, r5
  56e420:	e08f2002 	add	r2, pc, r2
  56e424:	eb04a965 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  56e428:	e59d7010 	ldr	r7, [sp, #16]
  56e42c:	e3570000 	cmp	r7, #0	; 0x0
  56e430:	e5847014 	str	r7, [r4, #20]
  56e434:	0a000007 	beq	56e458 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x188>
  56e438:	e5973000 	ldr	r3, [r7]
  56e43c:	e3a01001 	mov	r1, #1	; 0x1
  56e440:	e513a00c 	ldr	sl, [r3, #-12]
  56e444:	e087800a 	add	r8, r7, sl
  56e448:	e2880004 	add	r0, r8, #4	; 0x4
  56e44c:	ebf86209 	bl	386c78 <__aeabi_uwrite8+0x648>
  56e450:	e3500000 	cmp	r0, #0	; 0x0
  56e454:	0a000039 	beq	56e540 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x270>
  56e458:	e59f2238 	ldr	r2, [pc, #568]	; 56e698 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x3c8>
  56e45c:	e1a01005 	mov	r1, r5
  56e460:	e28d000c 	add	r0, sp, #12	; 0xc
  56e464:	e08f2002 	add	r2, pc, r2
  56e468:	eb04a954 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  56e46c:	e59d500c 	ldr	r5, [sp, #12]
  56e470:	e3550000 	cmp	r5, #0	; 0x0
  56e474:	e5845018 	str	r5, [r4, #24]
  56e478:	0a000007 	beq	56e49c <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x1cc>
  56e47c:	e5953000 	ldr	r3, [r5]
  56e480:	e3a01001 	mov	r1, #1	; 0x1
  56e484:	e513800c 	ldr	r8, [r3, #-12]
  56e488:	e0857008 	add	r7, r5, r8
  56e48c:	e2870004 	add	r0, r7, #4	; 0x4
  56e490:	ebf861f8 	bl	386c78 <__aeabi_uwrite8+0x648>
  56e494:	e3500000 	cmp	r0, #0	; 0x0
  56e498:	0a000003 	beq	56e4ac <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x1dc>
  56e49c:	e3560000 	cmp	r6, #0	; 0x0
  56e4a0:	1a00000b 	bne	56e4d4 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x204>
  56e4a4:	e28dd020 	add	sp, sp, #32	; 0x20
  56e4a8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  56e4ac:	e1a00007 	mov	r0, r7
  56e4b0:	e7953008 	ldr	r3, [r5, r8]
  56e4b4:	e1a0e00f 	mov	lr, pc
  56e4b8:	e593f008 	ldr	pc, [r3, #8]
  56e4bc:	e7953008 	ldr	r3, [r5, r8]
  56e4c0:	e1a00007 	mov	r0, r7
  56e4c4:	e1a0e00f 	mov	lr, pc
  56e4c8:	e593f004 	ldr	pc, [r3, #4]
  56e4cc:	e3560000 	cmp	r6, #0	; 0x0
  56e4d0:	0afffff3 	beq	56e4a4 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x1d4>
  56e4d4:	e59f31c0 	ldr	r3, [pc, #448]	; 56e69c <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x3cc>
  56e4d8:	e79f0003 	ldr	r0, [pc, r3]
  56e4dc:	ebf9ff45 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  56e4e0:	e594300c 	ldr	r3, [r4, #12]
  56e4e4:	e3530000 	cmp	r3, #0	; 0x0
  56e4e8:	e5902000 	ldr	r2, [r0]
  56e4ec:	e1a05000 	mov	r5, r0
  56e4f0:	e5924070 	ldr	r4, [r2, #112]
  56e4f4:	e58d3008 	str	r3, [sp, #8]
  56e4f8:	0a000005 	beq	56e514 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x244>
  56e4fc:	e5932000 	ldr	r2, [r3]
  56e500:	e3a01001 	mov	r1, #1	; 0x1
  56e504:	e512000c 	ldr	r0, [r2, #-12]
  56e508:	e2800004 	add	r0, r0, #4	; 0x4
  56e50c:	e0830000 	add	r0, r3, r0
  56e510:	ebf861ca 	bl	386c40 <__aeabi_uwrite8+0x610>
  56e514:	e1a00005 	mov	r0, r5
  56e518:	e28d1008 	add	r1, sp, #8	; 0x8
  56e51c:	e12fff34 	blx	r4
  56e520:	e59d3008 	ldr	r3, [sp, #8]
  56e524:	e3530000 	cmp	r3, #0	; 0x0
  56e528:	0affffdd 	beq	56e4a4 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x1d4>
  56e52c:	e5932000 	ldr	r2, [r3]
  56e530:	e512000c 	ldr	r0, [r2, #-12]
  56e534:	e0830000 	add	r0, r3, r0
  56e538:	ebf86c27 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  56e53c:	eaffffd8 	b	56e4a4 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x1d4>
  56e540:	e1a00008 	mov	r0, r8
  56e544:	e797300a 	ldr	r3, [r7, sl]
  56e548:	e1a0e00f 	mov	lr, pc
  56e54c:	e593f008 	ldr	pc, [r3, #8]
  56e550:	e797300a 	ldr	r3, [r7, sl]
  56e554:	e1a00008 	mov	r0, r8
  56e558:	e1a0e00f 	mov	lr, pc
  56e55c:	e593f004 	ldr	pc, [r3, #4]
  56e560:	eaffffbc 	b	56e458 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x188>
  56e564:	e1a00008 	mov	r0, r8
  56e568:	e797300a 	ldr	r3, [r7, sl]
  56e56c:	e1a0e00f 	mov	lr, pc
  56e570:	e593f008 	ldr	pc, [r3, #8]
  56e574:	e797300a 	ldr	r3, [r7, sl]
  56e578:	e1a00008 	mov	r0, r8
  56e57c:	e1a0e00f 	mov	lr, pc
  56e580:	e593f004 	ldr	pc, [r3, #4]
  56e584:	eaffffa2 	b	56e414 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x144>
  56e588:	e1a00008 	mov	r0, r8
  56e58c:	e797300a 	ldr	r3, [r7, sl]
  56e590:	e1a0e00f 	mov	lr, pc
  56e594:	e593f008 	ldr	pc, [r3, #8]
  56e598:	e797300a 	ldr	r3, [r7, sl]
  56e59c:	e1a00008 	mov	r0, r8
  56e5a0:	e1a0e00f 	mov	lr, pc
  56e5a4:	e593f004 	ldr	pc, [r3, #4]
  56e5a8:	eaffff88 	b	56e3d0 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x100>
  56e5ac:	e1a00008 	mov	r0, r8
  56e5b0:	e797300a 	ldr	r3, [r7, sl]
  56e5b4:	e1a0e00f 	mov	lr, pc
  56e5b8:	e593f008 	ldr	pc, [r3, #8]
  56e5bc:	e797300a 	ldr	r3, [r7, sl]
  56e5c0:	e1a00008 	mov	r0, r8
  56e5c4:	e1a0e00f 	mov	lr, pc
  56e5c8:	e593f004 	ldr	pc, [r3, #4]
  56e5cc:	eaffff6e 	b	56e38c <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0xbc>
  56e5d0:	ebffd4c9 	bl	5638fc <_ZN9Character22getAnimationDataBaseIDEv>
  56e5d4:	e59f70c4 	ldr	r7, [pc, #196]	; 56e6a0 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x3d0>
  56e5d8:	e30122d8 	movw	r2, #4824	; 0x12d8
  56e5dc:	e3a03001 	mov	r3, #1	; 0x1
  56e5e0:	e08f7007 	add	r7, pc, r7
  56e5e4:	e28d8004 	add	r8, sp, #4	; 0x4
  56e5e8:	e1a01007 	mov	r1, r7
  56e5ec:	e1a0a000 	mov	sl, r0
  56e5f0:	e3a00044 	mov	r0, #68	; 0x44
  56e5f4:	ebf8772c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  56e5f8:	e1a0100a 	mov	r1, sl
  56e5fc:	e1a09000 	mov	r9, r0
  56e600:	ebfd82b5 	bl	4cf0dc <_ZN17SceneAnimationSetC1Ei>
  56e604:	e1a01007 	mov	r1, r7
  56e608:	e3a03001 	mov	r3, #1	; 0x1
  56e60c:	e30122d9 	movw	r2, #4825	; 0x12d9
  56e610:	e584901c 	str	r9, [r4, #28]
  56e614:	e3a00010 	mov	r0, #16	; 0x10
  56e618:	ebf87723 	bl	38c2ac <_Z11CustomAllocjPKcii>
  56e61c:	e1a07000 	mov	r7, r0
  56e620:	ebfd6f35 	bl	4ca2fc <_ZN12AnimatorTreeC1Ev>
  56e624:	e1a01005 	mov	r1, r5
  56e628:	e1a00007 	mov	r0, r7
  56e62c:	e5847020 	str	r7, [r4, #32]
  56e630:	e594201c 	ldr	r2, [r4, #28]
  56e634:	ebfd6f84 	bl	4ca44c <_ZN12AnimatorTree10createTreeEPN6glitch5scene10ISceneNodeEP17SceneAnimationSet>
  56e638:	e59f3064 	ldr	r3, [pc, #100]	; 56e6a4 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x3d4>
  56e63c:	e1a00005 	mov	r0, r5
  56e640:	e79f3003 	ldr	r3, [pc, r3]
  56e644:	e5932000 	ldr	r2, [r3]
  56e648:	e2822001 	add	r2, r2, #1	; 0x1
  56e64c:	e5832000 	str	r2, [r3]
  56e650:	e5947008 	ldr	r7, [r4, #8]
  56e654:	ebf8ed2d 	bl	3a9b10 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE>
  56e658:	e1a03000 	mov	r3, r0
  56e65c:	e1a00008 	mov	r0, r8
  56e660:	e5873004 	str	r3, [r7, #4]
  56e664:	e59310d8 	ldr	r1, [r3, #216]
  56e668:	eb00aa46 	bl	598f88 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xd14>
  56e66c:	e59d3004 	ldr	r3, [sp, #4]
  56e670:	e5972000 	ldr	r2, [r7]
  56e674:	e1a00008 	mov	r0, r8
  56e678:	e58d2004 	str	r2, [sp, #4]
  56e67c:	e5873000 	str	r3, [r7]
  56e680:	ebfa198e 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  56e684:	eaffff2f 	b	56e348 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x78>
  56e688:	007c9b8c 	.word	0x007c9b8c
  56e68c:	007e024c 	.word	0x007e024c
  56e690:	007c9b10 	.word	0x007c9b10
  56e694:	007c9c30 	.word	0x007c9c30
  56e698:	007c9c00 	.word	0x007c9c00
  56e69c:	00919580 	.word	0x00919580
  56e6a0:	007e0010 	.word	0x007e0010
  56e6a4:	009196c8 	.word	0x009196c8

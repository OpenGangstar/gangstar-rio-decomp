/* _ZN6Player4LoadERKN7Structs6PlayerEPN6glitch7collada15CColladaFactoryE
 * Player::Load(Structs::Player const&, glitch::collada::CColladaFactory*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28112
 * Address: 0x004b35b8  Size: 0x1b4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 28112
 * Status: analysis listing
 */

004b35b8 <_ZN6Player4LoadERKN7Structs6PlayerEPN6glitch7collada15CColladaFactoryE>:
  4b35b8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4b35bc:	e1a05001 	mov	r5, r1
  4b35c0:	e24dd008 	sub	sp, sp, #8	; 0x8
  4b35c4:	e1a04000 	mov	r4, r0
  4b35c8:	ebfe733d 	bl	4502c4 <_ZN15BehaviorManager11getInstanceEv>
  4b35cc:	e5951070 	ldr	r1, [r5, #112]
  4b35d0:	ebfe7408 	bl	4505f8 <_ZNK15BehaviorManager11getBehaviorEi>
  4b35d4:	e3a01000 	mov	r1, #0	; 0x0
  4b35d8:	e1a03001 	mov	r3, r1
  4b35dc:	e584084c 	str	r0, [r4, #2124]
  4b35e0:	e2850028 	add	r0, r5, #40	; 0x28
  4b35e4:	e5952088 	ldr	r2, [r5, #136]
  4b35e8:	e58428c0 	str	r2, [r4, #2240]
  4b35ec:	e5952028 	ldr	r2, [r5, #40]
  4b35f0:	e512200c 	ldr	r2, [r2, #-12]
  4b35f4:	ebfe8261 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  4b35f8:	e1a00004 	mov	r0, r4
  4b35fc:	e1a01005 	mov	r1, r5
  4b3600:	e3a02000 	mov	r2, #0	; 0x0
  4b3604:	eb02cc4d 	bl	566740 <_ZN9Character4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>
  4b3608:	e59f214c 	ldr	r2, [pc, #332]	; 4b375c <_ZN6Player4LoadERKN7Structs6PlayerEPN6glitch7collada15CColladaFactoryE+0x1a4>
  4b360c:	e28d0004 	add	r0, sp, #4	; 0x4
  4b3610:	e5941024 	ldr	r1, [r4, #36]
  4b3614:	e08f2002 	add	r2, pc, r2
  4b3618:	eb0794e8 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4b361c:	e59d3004 	ldr	r3, [sp, #4]
  4b3620:	e3530000 	cmp	r3, #0	; 0x0
  4b3624:	e5843a5c 	str	r3, [r4, #2652]
  4b3628:	0a000003 	beq	4b363c <_ZN6Player4LoadERKN7Structs6PlayerEPN6glitch7collada15CColladaFactoryE+0x84>
  4b362c:	e5932000 	ldr	r2, [r3]
  4b3630:	e512000c 	ldr	r0, [r2, #-12]
  4b3634:	e0830000 	add	r0, r3, r0
  4b3638:	ebfb57e7 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4b363c:	e59f211c 	ldr	r2, [pc, #284]	; 4b3760 <_ZN6Player4LoadERKN7Structs6PlayerEPN6glitch7collada15CColladaFactoryE+0x1a8>
  4b3640:	e1a0000d 	mov	r0, sp
  4b3644:	e5941024 	ldr	r1, [r4, #36]
  4b3648:	e08f2002 	add	r2, pc, r2
  4b364c:	eb0794db 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4b3650:	e59d3000 	ldr	r3, [sp]
  4b3654:	e3530000 	cmp	r3, #0	; 0x0
  4b3658:	e5843a60 	str	r3, [r4, #2656]
  4b365c:	0a000003 	beq	4b3670 <_ZN6Player4LoadERKN7Structs6PlayerEPN6glitch7collada15CColladaFactoryE+0xb8>
  4b3660:	e5932000 	ldr	r2, [r3]
  4b3664:	e512000c 	ldr	r0, [r2, #-12]
  4b3668:	e0830000 	add	r0, r3, r0
  4b366c:	ebfb57da 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4b3670:	e5953080 	ldr	r3, [r5, #128]
  4b3674:	e2847070 	add	r7, r4, #112	; 0x70
  4b3678:	e5843674 	str	r3, [r4, #1652]
  4b367c:	e59f30e0 	ldr	r3, [pc, #224]	; 4b3764 <_ZN6Player4LoadERKN7Structs6PlayerEPN6glitch7collada15CColladaFactoryE+0x1ac>
  4b3680:	e5951068 	ldr	r1, [r5, #104]
  4b3684:	e79f6003 	ldr	r6, [pc, r3]
  4b3688:	e5841424 	str	r1, [r4, #1060]
  4b368c:	e5960000 	ldr	r0, [r6]
  4b3690:	e3500000 	cmp	r0, #0	; 0x0
  4b3694:	0a000022 	beq	4b3724 <_ZN6Player4LoadERKN7Structs6PlayerEPN6glitch7collada15CColladaFactoryE+0x16c>
  4b3698:	eb04cddf 	bl	5e6e1c <_ZNK16AnimationManager15getAnimationSetEi>
  4b369c:	e1a01000 	mov	r1, r0
  4b36a0:	e1a00007 	mov	r0, r7
  4b36a4:	ebffcfcf 	bl	4a75e8 <_ZN4Data12AnimationSetaSERKS0_>
  4b36a8:	edd57a23 	flds	s15, [r5, #140]
  4b36ac:	eef87ae7 	fsitos	s15, s15
  4b36b0:	e3a01000 	mov	r1, #0	; 0x0
  4b36b4:	e1a02001 	mov	r2, r1
  4b36b8:	e1a00004 	mov	r0, r4
  4b36bc:	ee173a90 	fmrs	r3, s15
  4b36c0:	e5843a2c 	str	r3, [r4, #2604]
  4b36c4:	edd57a21 	flds	s15, [r5, #132]
  4b36c8:	eef87ae7 	fsitos	s15, s15
  4b36cc:	ee173a90 	fmrs	r3, s15
  4b36d0:	e5843a34 	str	r3, [r4, #2612]
  4b36d4:	edd57a24 	flds	s15, [r5, #144]
  4b36d8:	eef87ae7 	fsitos	s15, s15
  4b36dc:	ee173a90 	fmrs	r3, s15
  4b36e0:	e5843a38 	str	r3, [r4, #2616]
  4b36e4:	eb000095 	bl	4b3940 <_ZN6Player13switchContextENS_8eContextEb>
  4b36e8:	e5952094 	ldr	r2, [r5, #148]
  4b36ec:	e1a00004 	mov	r0, r4
  4b36f0:	e5943000 	ldr	r3, [r4]
  4b36f4:	e58428fc 	str	r2, [r4, #2300]
  4b36f8:	e1a0e00f 	mov	lr, pc
  4b36fc:	e593f0c8 	ldr	pc, [r3, #200]
  4b3700:	e595307c 	ldr	r3, [r5, #124]
  4b3704:	e1a00004 	mov	r0, r4
  4b3708:	e3a01000 	mov	r1, #0	; 0x0
  4b370c:	e58438ec 	str	r3, [r4, #2284]
  4b3710:	eb02f0df 	bl	56fa94 <_ZN9Character16removeCollisionsEb>
  4b3714:	e1a00004 	mov	r0, r4
  4b3718:	ebfc60cd 	bl	3cba54 <_ZN11LevelObject16initSunOcclusionEv>
  4b371c:	e28dd008 	add	sp, sp, #8	; 0x8
  4b3720:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4b3724:	e59f103c 	ldr	r1, [pc, #60]	; 4b3768 <_ZN6Player4LoadERKN7Structs6PlayerEPN6glitch7collada15CColladaFactoryE+0x1b0>
  4b3728:	e3a020c0 	mov	r2, #192	; 0xc0
  4b372c:	e3a03001 	mov	r3, #1	; 0x1
  4b3730:	e3a0004c 	mov	r0, #76	; 0x4c
  4b3734:	e08f1001 	add	r1, pc, r1
  4b3738:	ebfb62db 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4b373c:	e1a08000 	mov	r8, r0
  4b3740:	eb04c85c 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  4b3744:	e1a00008 	mov	r0, r8
  4b3748:	e5868000 	str	r8, [r6]
  4b374c:	eb04c8aa 	bl	5e59fc <_ZN16AnimationManager4initEv>
  4b3750:	e5960000 	ldr	r0, [r6]
  4b3754:	e5941424 	ldr	r1, [r4, #1060]
  4b3758:	eaffffce 	b	4b3698 <_ZN6Player4LoadERKN7Structs6PlayerEPN6glitch7collada15CColladaFactoryE+0xe0>
  4b375c:	00887684 	.word	0x00887684
  4b3760:	00887660 	.word	0x00887660
  4b3764:	009d6458 	.word	0x009d6458
  4b3768:	008832c4 	.word	0x008832c4

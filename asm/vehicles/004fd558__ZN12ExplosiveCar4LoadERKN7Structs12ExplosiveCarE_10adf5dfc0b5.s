/* _ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE
 * ExplosiveCar::Load(Structs::ExplosiveCar const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5219
 * Address: 0x004fd558  Size: 0xbf0
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:ExplosiveCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5219
 * Status: analysis listing
 */

004fd558 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE>:
  4fd558:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4fd55c:	e24dd0a4 	sub	sp, sp, #164	; 0xa4
  4fd560:	e1a04000 	mov	r4, r0
  4fd564:	e58d1028 	str	r1, [sp, #40]
  4fd568:	ebfff2d5 	bl	4fa0c4 <_ZN8TrainCar4LoadERKN7Structs8TrainCarE>
  4fd56c:	e1a00004 	mov	r0, r4
  4fd570:	ebfb390f 	bl	3cb9b4 <_ZNK11LevelObject11hasNodePoolEv>
  4fd574:	e3500000 	cmp	r0, #0	; 0x0
  4fd578:	1a000176 	bne	4fdb58 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x600>
  4fd57c:	e5942024 	ldr	r2, [r4, #36]
  4fd580:	e28db030 	add	fp, sp, #48	; 0x30
  4fd584:	e58db030 	str	fp, [sp, #48]
  4fd588:	e1a06002 	mov	r6, r2
  4fd58c:	e58db034 	str	fp, [sp, #52]
  4fd590:	e58d2010 	str	r2, [sp, #16]
  4fd594:	e5b6514c 	ldr	r5, [r6, #332]!
  4fd598:	e1550006 	cmp	r5, r6
  4fd59c:	0a00000f 	beq	4fd5e0 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x88>
  4fd5a0:	e3a01000 	mov	r1, #0	; 0x0
  4fd5a4:	e3a0000c 	mov	r0, #12	; 0xc
  4fd5a8:	ebfa3bc0 	bl	38c4b0 <_Z11GlitchAllocjN6glitch6memory13E_MEMORY_HINTE>
  4fd5ac:	e1a0100b 	mov	r1, fp
  4fd5b0:	e1a03000 	mov	r3, r0
  4fd5b4:	e3730008 	cmn	r3, #8	; 0x8
  4fd5b8:	15952008 	ldrne	r2, [r5, #8]
  4fd5bc:	15832008 	strne	r2, [r3, #8]
  4fd5c0:	eb1cf796 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  4fd5c4:	e5955000 	ldr	r5, [r5]
  4fd5c8:	e1560005 	cmp	r6, r5
  4fd5cc:	1afffff3 	bne	4fd5a0 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x48>
  4fd5d0:	e59d3030 	ldr	r3, [sp, #48]
  4fd5d4:	e153000b 	cmp	r3, fp
  4fd5d8:	15933008 	ldrne	r3, [r3, #8]
  4fd5dc:	1584315c 	strne	r3, [r4, #348]
  4fd5e0:	ebfba080 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  4fd5e4:	e59f2af8 	ldr	r2, [pc, #2808]	; 4fe0e4 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xb8c>
  4fd5e8:	e59d1010 	ldr	r1, [sp, #16]
  4fd5ec:	e2845f6a 	add	r5, r4, #424	; 0x1a8
  4fd5f0:	e08f2002 	add	r2, pc, r2
  4fd5f4:	e1a08000 	mov	r8, r0
  4fd5f8:	e28d009c 	add	r0, sp, #156	; 0x9c
  4fd5fc:	eb066cef 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4fd600:	e59d309c 	ldr	r3, [sp, #156]
  4fd604:	e28d10a0 	add	r1, sp, #160	; 0xa0
  4fd608:	e1a00005 	mov	r0, r5
  4fd60c:	e5213008 	str	r3, [r1, #-8]!
  4fd610:	ebfbe387 	bl	3f6434 <_ZNSt6vectorIPN6glitch5scene10ISceneNodeE13GameAllocatorIS3_EE9push_backERKS3_>
  4fd614:	e59d309c 	ldr	r3, [sp, #156]
  4fd618:	e3530000 	cmp	r3, #0	; 0x0
  4fd61c:	0a000003 	beq	4fd630 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xd8>
  4fd620:	e5932000 	ldr	r2, [r3]
  4fd624:	e512000c 	ldr	r0, [r2, #-12]
  4fd628:	e0830000 	add	r0, r3, r0
  4fd62c:	ebfa2fea 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4fd630:	e59f2ab0 	ldr	r2, [pc, #2736]	; 4fe0e8 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xb90>
  4fd634:	e28d0094 	add	r0, sp, #148	; 0x94
  4fd638:	e59d1010 	ldr	r1, [sp, #16]
  4fd63c:	e08f2002 	add	r2, pc, r2
  4fd640:	eb066cde 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4fd644:	e59d3094 	ldr	r3, [sp, #148]
  4fd648:	e28d10a0 	add	r1, sp, #160	; 0xa0
  4fd64c:	e1a00005 	mov	r0, r5
  4fd650:	e5213010 	str	r3, [r1, #-16]!
  4fd654:	ebfbe376 	bl	3f6434 <_ZNSt6vectorIPN6glitch5scene10ISceneNodeE13GameAllocatorIS3_EE9push_backERKS3_>
  4fd658:	e59d3094 	ldr	r3, [sp, #148]
  4fd65c:	e3530000 	cmp	r3, #0	; 0x0
  4fd660:	0a000003 	beq	4fd674 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x11c>
  4fd664:	e5932000 	ldr	r2, [r3]
  4fd668:	e512000c 	ldr	r0, [r2, #-12]
  4fd66c:	e0830000 	add	r0, r3, r0
  4fd670:	ebfa2fd9 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4fd674:	e59f2a70 	ldr	r2, [pc, #2672]	; 4fe0ec <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xb94>
  4fd678:	e28d008c 	add	r0, sp, #140	; 0x8c
  4fd67c:	e59d1010 	ldr	r1, [sp, #16]
  4fd680:	e08f2002 	add	r2, pc, r2
  4fd684:	eb066ccd 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4fd688:	e59d308c 	ldr	r3, [sp, #140]
  4fd68c:	e28d10a0 	add	r1, sp, #160	; 0xa0
  4fd690:	e1a00005 	mov	r0, r5
  4fd694:	e5213018 	str	r3, [r1, #-24]!
  4fd698:	ebfbe365 	bl	3f6434 <_ZNSt6vectorIPN6glitch5scene10ISceneNodeE13GameAllocatorIS3_EE9push_backERKS3_>
  4fd69c:	e59d308c 	ldr	r3, [sp, #140]
  4fd6a0:	e3530000 	cmp	r3, #0	; 0x0
  4fd6a4:	0a000003 	beq	4fd6b8 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x160>
  4fd6a8:	e5932000 	ldr	r2, [r3]
  4fd6ac:	e512000c 	ldr	r0, [r2, #-12]
  4fd6b0:	e0830000 	add	r0, r3, r0
  4fd6b4:	ebfa2fc8 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4fd6b8:	e59f2a30 	ldr	r2, [pc, #2608]	; 4fe0f0 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xb98>
  4fd6bc:	e28d0084 	add	r0, sp, #132	; 0x84
  4fd6c0:	e59d1010 	ldr	r1, [sp, #16]
  4fd6c4:	e08f2002 	add	r2, pc, r2
  4fd6c8:	eb066cbc 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4fd6cc:	e59d3084 	ldr	r3, [sp, #132]
  4fd6d0:	e28d10a0 	add	r1, sp, #160	; 0xa0
  4fd6d4:	e1a00005 	mov	r0, r5
  4fd6d8:	e5213020 	str	r3, [r1, #-32]!
  4fd6dc:	ebfbe354 	bl	3f6434 <_ZNSt6vectorIPN6glitch5scene10ISceneNodeE13GameAllocatorIS3_EE9push_backERKS3_>
  4fd6e0:	e59d3084 	ldr	r3, [sp, #132]
  4fd6e4:	e3530000 	cmp	r3, #0	; 0x0
  4fd6e8:	0a000003 	beq	4fd6fc <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x1a4>
  4fd6ec:	e5932000 	ldr	r2, [r3]
  4fd6f0:	e512000c 	ldr	r0, [r2, #-12]
  4fd6f4:	e0830000 	add	r0, r3, r0
  4fd6f8:	ebfa2fb7 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4fd6fc:	e59f29f0 	ldr	r2, [pc, #2544]	; 4fe0f4 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xb9c>
  4fd700:	e28d007c 	add	r0, sp, #124	; 0x7c
  4fd704:	e59d1010 	ldr	r1, [sp, #16]
  4fd708:	e08f2002 	add	r2, pc, r2
  4fd70c:	eb066cab 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4fd710:	e59d307c 	ldr	r3, [sp, #124]
  4fd714:	e28d10a0 	add	r1, sp, #160	; 0xa0
  4fd718:	e1a00005 	mov	r0, r5
  4fd71c:	e5213028 	str	r3, [r1, #-40]!
  4fd720:	ebfbe343 	bl	3f6434 <_ZNSt6vectorIPN6glitch5scene10ISceneNodeE13GameAllocatorIS3_EE9push_backERKS3_>
  4fd724:	e59d307c 	ldr	r3, [sp, #124]
  4fd728:	e3530000 	cmp	r3, #0	; 0x0
  4fd72c:	0a000003 	beq	4fd740 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x1e8>
  4fd730:	e5932000 	ldr	r2, [r3]
  4fd734:	e512000c 	ldr	r0, [r2, #-12]
  4fd738:	e0830000 	add	r0, r3, r0
  4fd73c:	ebfa2fa6 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4fd740:	e59f29b0 	ldr	r2, [pc, #2480]	; 4fe0f8 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xba0>
  4fd744:	e28d0074 	add	r0, sp, #116	; 0x74
  4fd748:	e59d1010 	ldr	r1, [sp, #16]
  4fd74c:	e2845f6d 	add	r5, r4, #436	; 0x1b4
  4fd750:	e08f2002 	add	r2, pc, r2
  4fd754:	eb066c99 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4fd758:	e59d3074 	ldr	r3, [sp, #116]
  4fd75c:	e28d10a0 	add	r1, sp, #160	; 0xa0
  4fd760:	e1a00005 	mov	r0, r5
  4fd764:	e5213030 	str	r3, [r1, #-48]!
  4fd768:	ebfbe331 	bl	3f6434 <_ZNSt6vectorIPN6glitch5scene10ISceneNodeE13GameAllocatorIS3_EE9push_backERKS3_>
  4fd76c:	e59d3074 	ldr	r3, [sp, #116]
  4fd770:	e3530000 	cmp	r3, #0	; 0x0
  4fd774:	0a000003 	beq	4fd788 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x230>
  4fd778:	e5932000 	ldr	r2, [r3]
  4fd77c:	e512000c 	ldr	r0, [r2, #-12]
  4fd780:	e0830000 	add	r0, r3, r0
  4fd784:	ebfa2f94 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4fd788:	e59f296c 	ldr	r2, [pc, #2412]	; 4fe0fc <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xba4>
  4fd78c:	e28d006c 	add	r0, sp, #108	; 0x6c
  4fd790:	e59d1010 	ldr	r1, [sp, #16]
  4fd794:	e08f2002 	add	r2, pc, r2
  4fd798:	eb066c88 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4fd79c:	e59d306c 	ldr	r3, [sp, #108]
  4fd7a0:	e28d10a0 	add	r1, sp, #160	; 0xa0
  4fd7a4:	e1a00005 	mov	r0, r5
  4fd7a8:	e5213038 	str	r3, [r1, #-56]!
  4fd7ac:	ebfbe320 	bl	3f6434 <_ZNSt6vectorIPN6glitch5scene10ISceneNodeE13GameAllocatorIS3_EE9push_backERKS3_>
  4fd7b0:	e59d306c 	ldr	r3, [sp, #108]
  4fd7b4:	e3530000 	cmp	r3, #0	; 0x0
  4fd7b8:	0a000003 	beq	4fd7cc <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x274>
  4fd7bc:	e5932000 	ldr	r2, [r3]
  4fd7c0:	e512000c 	ldr	r0, [r2, #-12]
  4fd7c4:	e0830000 	add	r0, r3, r0
  4fd7c8:	ebfa2f83 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4fd7cc:	e59f292c 	ldr	r2, [pc, #2348]	; 4fe100 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xba8>
  4fd7d0:	e28d0064 	add	r0, sp, #100	; 0x64
  4fd7d4:	e59d1010 	ldr	r1, [sp, #16]
  4fd7d8:	e08f2002 	add	r2, pc, r2
  4fd7dc:	eb066c77 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4fd7e0:	e59d3064 	ldr	r3, [sp, #100]
  4fd7e4:	e28d10a0 	add	r1, sp, #160	; 0xa0
  4fd7e8:	e1a00005 	mov	r0, r5
  4fd7ec:	e5213040 	str	r3, [r1, #-64]!
  4fd7f0:	ebfbe30f 	bl	3f6434 <_ZNSt6vectorIPN6glitch5scene10ISceneNodeE13GameAllocatorIS3_EE9push_backERKS3_>
  4fd7f4:	e59d3064 	ldr	r3, [sp, #100]
  4fd7f8:	e3530000 	cmp	r3, #0	; 0x0
  4fd7fc:	0a000003 	beq	4fd810 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x2b8>
  4fd800:	e5932000 	ldr	r2, [r3]
  4fd804:	e512000c 	ldr	r0, [r2, #-12]
  4fd808:	e0830000 	add	r0, r3, r0
  4fd80c:	ebfa2f72 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4fd810:	e59f28ec 	ldr	r2, [pc, #2284]	; 4fe104 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xbac>
  4fd814:	e28d005c 	add	r0, sp, #92	; 0x5c
  4fd818:	e59d1010 	ldr	r1, [sp, #16]
  4fd81c:	e2845d07 	add	r5, r4, #448	; 0x1c0
  4fd820:	e08f2002 	add	r2, pc, r2
  4fd824:	eb066c65 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4fd828:	e59d305c 	ldr	r3, [sp, #92]
  4fd82c:	e28d10a0 	add	r1, sp, #160	; 0xa0
  4fd830:	e1a00005 	mov	r0, r5
  4fd834:	e5213048 	str	r3, [r1, #-72]!
  4fd838:	ebfbe2fd 	bl	3f6434 <_ZNSt6vectorIPN6glitch5scene10ISceneNodeE13GameAllocatorIS3_EE9push_backERKS3_>
  4fd83c:	e59d305c 	ldr	r3, [sp, #92]
  4fd840:	e3530000 	cmp	r3, #0	; 0x0
  4fd844:	0a000003 	beq	4fd858 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x300>
  4fd848:	e5932000 	ldr	r2, [r3]
  4fd84c:	e512000c 	ldr	r0, [r2, #-12]
  4fd850:	e0830000 	add	r0, r3, r0
  4fd854:	ebfa2f60 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4fd858:	e59f28a8 	ldr	r2, [pc, #2216]	; 4fe108 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xbb0>
  4fd85c:	e28d0054 	add	r0, sp, #84	; 0x54
  4fd860:	e59d1010 	ldr	r1, [sp, #16]
  4fd864:	e08f2002 	add	r2, pc, r2
  4fd868:	eb066c54 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4fd86c:	e59d3054 	ldr	r3, [sp, #84]
  4fd870:	e28d10a0 	add	r1, sp, #160	; 0xa0
  4fd874:	e1a00005 	mov	r0, r5
  4fd878:	e5213050 	str	r3, [r1, #-80]!
  4fd87c:	ebfbe2ec 	bl	3f6434 <_ZNSt6vectorIPN6glitch5scene10ISceneNodeE13GameAllocatorIS3_EE9push_backERKS3_>
  4fd880:	e59d3054 	ldr	r3, [sp, #84]
  4fd884:	e3530000 	cmp	r3, #0	; 0x0
  4fd888:	0a000003 	beq	4fd89c <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x344>
  4fd88c:	e5932000 	ldr	r2, [r3]
  4fd890:	e512000c 	ldr	r0, [r2, #-12]
  4fd894:	e0830000 	add	r0, r3, r0
  4fd898:	ebfa2f4f 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4fd89c:	e59421ac 	ldr	r2, [r4, #428]
  4fd8a0:	e59431a8 	ldr	r3, [r4, #424]
  4fd8a4:	e0632002 	rsb	r2, r3, r2
  4fd8a8:	e1b02142 	asrs	r2, r2, #2
  4fd8ac:	0a0000b2 	beq	4fdb7c <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x624>
  4fd8b0:	e2843e19 	add	r3, r4, #400	; 0x190
  4fd8b4:	e58d3014 	str	r3, [sp, #20]
  4fd8b8:	e59f384c 	ldr	r3, [pc, #2124]	; 4fe10c <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xbb4>
  4fd8bc:	e3a06000 	mov	r6, #0	; 0x0
  4fd8c0:	e28d203c 	add	r2, sp, #60	; 0x3c
  4fd8c4:	e1a05006 	mov	r5, r6
  4fd8c8:	e79f7003 	ldr	r7, [pc, r3]
  4fd8cc:	e59f383c 	ldr	r3, [pc, #2108]	; 4fe110 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xbb8>
  4fd8d0:	e3a09001 	mov	r9, #1	; 0x1
  4fd8d4:	e58d201c 	str	r2, [sp, #28]
  4fd8d8:	e08f3003 	add	r3, pc, r3
  4fd8dc:	e1a0a008 	mov	sl, r8
  4fd8e0:	e58d3018 	str	r3, [sp, #24]
  4fd8e4:	e28d3040 	add	r3, sp, #64	; 0x40
  4fd8e8:	e58db024 	str	fp, [sp, #36]
  4fd8ec:	e58d3020 	str	r3, [sp, #32]
  4fd8f0:	ea00000c 	b	4fd928 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x3d0>
  4fd8f4:	e3530000 	cmp	r3, #0	; 0x0
  4fd8f8:	15830000 	strne	r0, [r3]
  4fd8fc:	01a03005 	moveq	r3, r5
  4fd900:	15943194 	ldrne	r3, [r4, #404]
  4fd904:	e2833004 	add	r3, r3, #4	; 0x4
  4fd908:	e5843194 	str	r3, [r4, #404]
  4fd90c:	e59421ac 	ldr	r2, [r4, #428]
  4fd910:	e2866001 	add	r6, r6, #1	; 0x1
  4fd914:	e59431a8 	ldr	r3, [r4, #424]
  4fd918:	e0632002 	rsb	r2, r3, r2
  4fd91c:	e1a02142 	asr	r2, r2, #2
  4fd920:	e1560002 	cmp	r6, r2
  4fd924:	2a000092 	bcs	4fdb74 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x61c>
  4fd928:	e5971000 	ldr	r1, [r7]
  4fd92c:	e1a02005 	mov	r2, r5
  4fd930:	e1a03005 	mov	r3, r5
  4fd934:	e1a0000a 	mov	r0, sl
  4fd938:	e88d0220 	stm	sp, {r5, r9}
  4fd93c:	ebfba2b2 	bl	3e640c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb>
  4fd940:	e5943194 	ldr	r3, [r4, #404]
  4fd944:	e5942198 	ldr	r2, [r4, #408]
  4fd948:	e1530002 	cmp	r3, r2
  4fd94c:	e1a08000 	mov	r8, r0
  4fd950:	1affffe7 	bne	4fd8f4 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x39c>
  4fd954:	e1a01009 	mov	r1, r9
  4fd958:	e59d2018 	ldr	r2, [sp, #24]
  4fd95c:	e59d0014 	ldr	r0, [sp, #20]
  4fd960:	e58d303c 	str	r3, [sp, #60]
  4fd964:	eb00708c 	bl	519b9c <_ZNKSt6vectorIPN6glitch5scene10ISceneNodeE13GameAllocatorIS3_EE12_M_check_lenEjPKc>
  4fd968:	e5943190 	ldr	r3, [r4, #400]
  4fd96c:	e59d1020 	ldr	r1, [sp, #32]
  4fd970:	e58d3040 	str	r3, [sp, #64]
  4fd974:	e1a0b000 	mov	fp, r0
  4fd978:	e59d001c 	ldr	r0, [sp, #28]
  4fd97c:	eb00709b 	bl	519bf0 <_ZN9__gnu_cxxmiIPPN6glitch5scene10ISceneNodeESt6vectorIS4_13GameAllocatorIS4_EEEENS_17__normal_iteratorIT_T0_E15difference_typeERKSD_SG_>
  4fd980:	e35b0000 	cmp	fp, #0	; 0x0
  4fd984:	01a0b005 	moveq	fp, r5
  4fd988:	058d502c 	streq	r5, [sp, #44]
  4fd98c:	e1a03000 	mov	r3, r0
  4fd990:	1a0001cb 	bne	4fe0c4 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xb6c>
  4fd994:	e08b2103 	add	r2, fp, r3, lsl #2
  4fd998:	e3520000 	cmp	r2, #0	; 0x0
  4fd99c:	178b8103 	strne	r8, [fp, r3, lsl #2]
  4fd9a0:	e5941190 	ldr	r1, [r4, #400]
  4fd9a4:	e59dc03c 	ldr	ip, [sp, #60]
  4fd9a8:	e151000c 	cmp	r1, ip
  4fd9ac:	01a0300b 	moveq	r3, fp
  4fd9b0:	0a00000d 	beq	4fd9ec <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x494>
  4fd9b4:	e2812004 	add	r2, r1, #4	; 0x4
  4fd9b8:	e3a03000 	mov	r3, #0	; 0x0
  4fd9bc:	e062200c 	rsb	r2, r2, ip
  4fd9c0:	e3c20003 	bic	r0, r2, #3	; 0x3
  4fd9c4:	e2800004 	add	r0, r0, #4	; 0x4
  4fd9c8:	e08b2003 	add	r2, fp, r3
  4fd9cc:	e3520000 	cmp	r2, #0	; 0x0
  4fd9d0:	17912003 	ldrne	r2, [r1, r3]
  4fd9d4:	178b2003 	strne	r2, [fp, r3]
  4fd9d8:	e2833004 	add	r3, r3, #4	; 0x4
  4fd9dc:	e1530000 	cmp	r3, r0
  4fd9e0:	1afffff8 	bne	4fd9c8 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x470>
  4fd9e4:	e59dc03c 	ldr	ip, [sp, #60]
  4fd9e8:	e08b3003 	add	r3, fp, r3
  4fd9ec:	e5940194 	ldr	r0, [r4, #404]
  4fd9f0:	e2838004 	add	r8, r3, #4	; 0x4
  4fd9f4:	e15c0000 	cmp	ip, r0
  4fd9f8:	0a00000d 	beq	4fda34 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x4dc>
  4fd9fc:	e1a0200c 	mov	r2, ip
  4fda00:	e1a03008 	mov	r3, r8
  4fda04:	e3530000 	cmp	r3, #0	; 0x0
  4fda08:	15921000 	ldrne	r1, [r2]
  4fda0c:	e2822004 	add	r2, r2, #4	; 0x4
  4fda10:	15831000 	strne	r1, [r3]
  4fda14:	e1500002 	cmp	r0, r2
  4fda18:	e2833004 	add	r3, r3, #4	; 0x4
  4fda1c:	1afffff8 	bne	4fda04 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x4ac>
  4fda20:	e28cc004 	add	ip, ip, #4	; 0x4
  4fda24:	e06c3000 	rsb	r3, ip, r0
  4fda28:	e3c33003 	bic	r3, r3, #3	; 0x3
  4fda2c:	e2833004 	add	r3, r3, #4	; 0x4
  4fda30:	e0888003 	add	r8, r8, r3
  4fda34:	e5940190 	ldr	r0, [r4, #400]
  4fda38:	e3500000 	cmp	r0, #0	; 0x0
  4fda3c:	0a000001 	beq	4fda48 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x4f0>
  4fda40:	e3a01000 	mov	r1, #0	; 0x0
  4fda44:	ebfa3a4d 	bl	38c380 <_Z10CustomFreePvi>
  4fda48:	e59d202c 	ldr	r2, [sp, #44]
  4fda4c:	e5848194 	str	r8, [r4, #404]
  4fda50:	e08b3002 	add	r3, fp, r2
  4fda54:	e584b190 	str	fp, [r4, #400]
  4fda58:	e5843198 	str	r3, [r4, #408]
  4fda5c:	eaffffaa 	b	4fd90c <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x3b4>
  4fda60:	e3a03000 	mov	r3, #0	; 0x0
  4fda64:	e59d0010 	ldr	r0, [sp, #16]
  4fda68:	e5843100 	str	r3, [r4, #256]
  4fda6c:	eb066b06 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4fda70:	e5903000 	ldr	r3, [r0]
  4fda74:	e1530000 	cmp	r3, r0
  4fda78:	0a00001b 	beq	4fdaec <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x594>
  4fda7c:	e5933008 	ldr	r3, [r3, #8]
  4fda80:	e1a00003 	mov	r0, r3
  4fda84:	e5933000 	ldr	r3, [r3]
  4fda88:	e1a0e00f 	mov	lr, pc
  4fda8c:	e593f044 	ldr	pc, [r3, #68]
  4fda90:	e3a01000 	mov	r1, #0	; 0x0
  4fda94:	e5903000 	ldr	r3, [r0]
  4fda98:	e1a00003 	mov	r0, r3
  4fda9c:	e5843100 	str	r3, [r4, #256]
  4fdaa0:	e5933000 	ldr	r3, [r3]
  4fdaa4:	e1a0e00f 	mov	lr, pc
  4fdaa8:	e593f04c 	ldr	pc, [r3, #76]
  4fdaac:	e5943100 	ldr	r3, [r4, #256]
  4fdab0:	e59f165c 	ldr	r1, [pc, #1628]	; 4fe114 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xbbc>
  4fdab4:	e1a00003 	mov	r0, r3
  4fdab8:	e08f1001 	add	r1, pc, r1
  4fdabc:	e5933000 	ldr	r3, [r3]
  4fdac0:	e1a0e00f 	mov	lr, pc
  4fdac4:	e593f018 	ldr	pc, [r3, #24]
  4fdac8:	e5d430ec 	ldrb	r3, [r4, #236]
  4fdacc:	e3530000 	cmp	r3, #0	; 0x0
  4fdad0:	0a00015d 	beq	4fe04c <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xaf4>
  4fdad4:	e5943100 	ldr	r3, [r4, #256]
  4fdad8:	e1a00003 	mov	r0, r3
  4fdadc:	e5933000 	ldr	r3, [r3]
  4fdae0:	e5901014 	ldr	r1, [r0, #20]
  4fdae4:	e1a0e00f 	mov	lr, pc
  4fdae8:	e593f010 	ldr	pc, [r3, #16]
  4fdaec:	e5941024 	ldr	r1, [r4, #36]
  4fdaf0:	e2845f56 	add	r5, r4, #344	; 0x158
  4fdaf4:	e3510000 	cmp	r1, #0	; 0x0
  4fdaf8:	0a00015f 	beq	4fe07c <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xb24>
  4fdafc:	e59f2614 	ldr	r2, [pc, #1556]	; 4fe118 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xbc0>
  4fdb00:	e28d6044 	add	r6, sp, #68	; 0x44
  4fdb04:	e1a00006 	mov	r0, r6
  4fdb08:	e08f2002 	add	r2, pc, r2
  4fdb0c:	eb066bab 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4fdb10:	e1a00005 	mov	r0, r5
  4fdb14:	e1a01006 	mov	r1, r6
  4fdb18:	ebfbe2ad 	bl	3f65d4 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSERKS4_>
  4fdb1c:	e59d3044 	ldr	r3, [sp, #68]
  4fdb20:	e3530000 	cmp	r3, #0	; 0x0
  4fdb24:	0a000003 	beq	4fdb38 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x5e0>
  4fdb28:	e5932000 	ldr	r2, [r3]
  4fdb2c:	e512000c 	ldr	r0, [r2, #-12]
  4fdb30:	e0830000 	add	r0, r3, r0
  4fdb34:	ebfa2ea8 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4fdb38:	e59d0030 	ldr	r0, [sp, #48]
  4fdb3c:	e150000b 	cmp	r0, fp
  4fdb40:	0a000004 	beq	4fdb58 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x600>
  4fdb44:	e5905000 	ldr	r5, [r0]
  4fdb48:	ebfa3a6b 	bl	38c4fc <_Z10GlitchFreePv>
  4fdb4c:	e155000b 	cmp	r5, fp
  4fdb50:	e1a00005 	mov	r0, r5
  4fdb54:	1afffffa 	bne	4fdb44 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x5ec>
  4fdb58:	e59d2028 	ldr	r2, [sp, #40]
  4fdb5c:	e5923078 	ldr	r3, [r2, #120]
  4fdb60:	e1a00003 	mov	r0, r3
  4fdb64:	e584318c 	str	r3, [r4, #396]
  4fdb68:	ebfd13d1 	bl	442ab4 <_ZN9Explosion13loadExplosionEi>
  4fdb6c:	e28dd0a4 	add	sp, sp, #164	; 0xa4
  4fdb70:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4fdb74:	e59db024 	ldr	fp, [sp, #36]
  4fdb78:	e1a0800a 	mov	r8, sl
  4fdb7c:	e59411c4 	ldr	r1, [r4, #452]
  4fdb80:	e59431c0 	ldr	r3, [r4, #448]
  4fdb84:	e0633001 	rsb	r3, r3, r1
  4fdb88:	e1b03143 	asrs	r3, r3, #2
  4fdb8c:	0a000070 	beq	4fdd54 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x7fc>
  4fdb90:	e2843f67 	add	r3, r4, #412	; 0x19c
  4fdb94:	e58d3014 	str	r3, [sp, #20]
  4fdb98:	e59f357c 	ldr	r3, [pc, #1404]	; 4fe11c <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xbc4>
  4fdb9c:	e3a06000 	mov	r6, #0	; 0x0
  4fdba0:	e28d203c 	add	r2, sp, #60	; 0x3c
  4fdba4:	e1a05006 	mov	r5, r6
  4fdba8:	e79f7003 	ldr	r7, [pc, r3]
  4fdbac:	e59f356c 	ldr	r3, [pc, #1388]	; 4fe120 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xbc8>
  4fdbb0:	e3a09001 	mov	r9, #1	; 0x1
  4fdbb4:	e58d201c 	str	r2, [sp, #28]
  4fdbb8:	e08f3003 	add	r3, pc, r3
  4fdbbc:	e1a0a008 	mov	sl, r8
  4fdbc0:	e58d3018 	str	r3, [sp, #24]
  4fdbc4:	e28d3038 	add	r3, sp, #56	; 0x38
  4fdbc8:	e58db024 	str	fp, [sp, #36]
  4fdbcc:	e58d3020 	str	r3, [sp, #32]
  4fdbd0:	ea00000c 	b	4fdc08 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x6b0>
  4fdbd4:	e3530000 	cmp	r3, #0	; 0x0
  4fdbd8:	15830000 	strne	r0, [r3]
  4fdbdc:	01a03005 	moveq	r3, r5
  4fdbe0:	159431a0 	ldrne	r3, [r4, #416]
  4fdbe4:	e2833004 	add	r3, r3, #4	; 0x4
  4fdbe8:	e58431a0 	str	r3, [r4, #416]
  4fdbec:	e59421c4 	ldr	r2, [r4, #452]
  4fdbf0:	e2866001 	add	r6, r6, #1	; 0x1
  4fdbf4:	e59431c0 	ldr	r3, [r4, #448]
  4fdbf8:	e0633002 	rsb	r3, r3, r2
  4fdbfc:	e1a03143 	asr	r3, r3, #2
  4fdc00:	e1530006 	cmp	r3, r6
  4fdc04:	9a00004d 	bls	4fdd40 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x7e8>
  4fdc08:	e5971000 	ldr	r1, [r7]
  4fdc0c:	e1a02005 	mov	r2, r5
  4fdc10:	e1a03005 	mov	r3, r5
  4fdc14:	e1a0000a 	mov	r0, sl
  4fdc18:	e88d0220 	stm	sp, {r5, r9}
  4fdc1c:	ebfba1fa 	bl	3e640c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb>
  4fdc20:	e59431a0 	ldr	r3, [r4, #416]
  4fdc24:	e59421a4 	ldr	r2, [r4, #420]
  4fdc28:	e1530002 	cmp	r3, r2
  4fdc2c:	e1a08000 	mov	r8, r0
  4fdc30:	1affffe7 	bne	4fdbd4 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x67c>
  4fdc34:	e1a01009 	mov	r1, r9
  4fdc38:	e59d2018 	ldr	r2, [sp, #24]
  4fdc3c:	e59d0014 	ldr	r0, [sp, #20]
  4fdc40:	e58d303c 	str	r3, [sp, #60]
  4fdc44:	eb006fd4 	bl	519b9c <_ZNKSt6vectorIPN6glitch5scene10ISceneNodeE13GameAllocatorIS3_EE12_M_check_lenEjPKc>
  4fdc48:	e594319c 	ldr	r3, [r4, #412]
  4fdc4c:	e59d1020 	ldr	r1, [sp, #32]
  4fdc50:	e58d3038 	str	r3, [sp, #56]
  4fdc54:	e1a0b000 	mov	fp, r0
  4fdc58:	e59d001c 	ldr	r0, [sp, #28]
  4fdc5c:	eb006fe3 	bl	519bf0 <_ZN9__gnu_cxxmiIPPN6glitch5scene10ISceneNodeESt6vectorIS4_13GameAllocatorIS4_EEEENS_17__normal_iteratorIT_T0_E15difference_typeERKSD_SG_>
  4fdc60:	e35b0000 	cmp	fp, #0	; 0x0
  4fdc64:	01a0b005 	moveq	fp, r5
  4fdc68:	058d502c 	streq	r5, [sp, #44]
  4fdc6c:	e1a03000 	mov	r3, r0
  4fdc70:	1a00010b 	bne	4fe0a4 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xb4c>
  4fdc74:	e08b2103 	add	r2, fp, r3, lsl #2
  4fdc78:	e3520000 	cmp	r2, #0	; 0x0
  4fdc7c:	178b8103 	strne	r8, [fp, r3, lsl #2]
  4fdc80:	e594119c 	ldr	r1, [r4, #412]
  4fdc84:	e59dc03c 	ldr	ip, [sp, #60]
  4fdc88:	e151000c 	cmp	r1, ip
  4fdc8c:	01a0300b 	moveq	r3, fp
  4fdc90:	0a00000d 	beq	4fdccc <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x774>
  4fdc94:	e2812004 	add	r2, r1, #4	; 0x4
  4fdc98:	e3a03000 	mov	r3, #0	; 0x0
  4fdc9c:	e062200c 	rsb	r2, r2, ip
  4fdca0:	e3c20003 	bic	r0, r2, #3	; 0x3
  4fdca4:	e2800004 	add	r0, r0, #4	; 0x4
  4fdca8:	e08b2003 	add	r2, fp, r3
  4fdcac:	e3520000 	cmp	r2, #0	; 0x0
  4fdcb0:	17912003 	ldrne	r2, [r1, r3]
  4fdcb4:	178b2003 	strne	r2, [fp, r3]
  4fdcb8:	e2833004 	add	r3, r3, #4	; 0x4
  4fdcbc:	e1530000 	cmp	r3, r0
  4fdcc0:	1afffff8 	bne	4fdca8 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x750>
  4fdcc4:	e59dc03c 	ldr	ip, [sp, #60]
  4fdcc8:	e08b3003 	add	r3, fp, r3
  4fdccc:	e59401a0 	ldr	r0, [r4, #416]
  4fdcd0:	e2838004 	add	r8, r3, #4	; 0x4
  4fdcd4:	e15c0000 	cmp	ip, r0
  4fdcd8:	0a00000d 	beq	4fdd14 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x7bc>
  4fdcdc:	e1a0200c 	mov	r2, ip
  4fdce0:	e1a03008 	mov	r3, r8
  4fdce4:	e3530000 	cmp	r3, #0	; 0x0
  4fdce8:	15921000 	ldrne	r1, [r2]
  4fdcec:	e2822004 	add	r2, r2, #4	; 0x4
  4fdcf0:	15831000 	strne	r1, [r3]
  4fdcf4:	e1500002 	cmp	r0, r2
  4fdcf8:	e2833004 	add	r3, r3, #4	; 0x4
  4fdcfc:	1afffff8 	bne	4fdce4 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x78c>
  4fdd00:	e28cc004 	add	ip, ip, #4	; 0x4
  4fdd04:	e06c3000 	rsb	r3, ip, r0
  4fdd08:	e3c33003 	bic	r3, r3, #3	; 0x3
  4fdd0c:	e2833004 	add	r3, r3, #4	; 0x4
  4fdd10:	e0888003 	add	r8, r8, r3
  4fdd14:	e594019c 	ldr	r0, [r4, #412]
  4fdd18:	e3500000 	cmp	r0, #0	; 0x0
  4fdd1c:	0a000001 	beq	4fdd28 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x7d0>
  4fdd20:	e3a01000 	mov	r1, #0	; 0x0
  4fdd24:	ebfa3995 	bl	38c380 <_Z10CustomFreePvi>
  4fdd28:	e59d202c 	ldr	r2, [sp, #44]
  4fdd2c:	e58481a0 	str	r8, [r4, #416]
  4fdd30:	e08b3002 	add	r3, fp, r2
  4fdd34:	e584b19c 	str	fp, [r4, #412]
  4fdd38:	e58431a4 	str	r3, [r4, #420]
  4fdd3c:	eaffffaa 	b	4fdbec <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x694>
  4fdd40:	e59421a8 	ldr	r2, [r4, #424]
  4fdd44:	e59411ac 	ldr	r1, [r4, #428]
  4fdd48:	e59db024 	ldr	fp, [sp, #36]
  4fdd4c:	e0622001 	rsb	r2, r2, r1
  4fdd50:	e1a02142 	asr	r2, r2, #2
  4fdd54:	e3520000 	cmp	r2, #0	; 0x0
  4fdd58:	0a00005e 	beq	4fded8 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x980>
  4fdd5c:	e59f33c0 	ldr	r3, [pc, #960]	; 4fe124 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xbcc>
  4fdd60:	e3a05000 	mov	r5, #0	; 0x0
  4fdd64:	e1a06005 	mov	r6, r5
  4fdd68:	e28da04c 	add	sl, sp, #76	; 0x4c
  4fdd6c:	e08f3003 	add	r3, pc, r3
  4fdd70:	e58d3014 	str	r3, [sp, #20]
  4fdd74:	e59f33ac 	ldr	r3, [pc, #940]	; 4fe128 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xbd0>
  4fdd78:	e08f3003 	add	r3, pc, r3
  4fdd7c:	e58d3018 	str	r3, [sp, #24]
  4fdd80:	e59f33a4 	ldr	r3, [pc, #932]	; 4fe12c <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xbd4>
  4fdd84:	e08f3003 	add	r3, pc, r3
  4fdd88:	e58d301c 	str	r3, [sp, #28]
  4fdd8c:	ea000035 	b	4fde68 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x910>
  4fdd90:	e1a00003 	mov	r0, r3
  4fdd94:	e5933000 	ldr	r3, [r3]
  4fdd98:	e1a0e00f 	mov	lr, pc
  4fdd9c:	e593f044 	ldr	pc, [r3, #68]
  4fdda0:	e3a01000 	mov	r1, #0	; 0x0
  4fdda4:	e5903000 	ldr	r3, [r0]
  4fdda8:	e1530001 	cmp	r3, r1
  4fddac:	e1a00003 	mov	r0, r3
  4fddb0:	0a000002 	beq	4fddc0 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x868>
  4fddb4:	e5933000 	ldr	r3, [r3]
  4fddb8:	e1a0e00f 	mov	lr, pc
  4fddbc:	e593f044 	ldr	pc, [r3, #68]
  4fddc0:	e59421a8 	ldr	r2, [r4, #424]
  4fddc4:	e3a01001 	mov	r1, #1	; 0x1
  4fddc8:	e5943190 	ldr	r3, [r4, #400]
  4fddcc:	e7928007 	ldr	r8, [r2, r7]
  4fddd0:	e7933007 	ldr	r3, [r3, r7]
  4fddd4:	e5982000 	ldr	r2, [r8]
  4fddd8:	e3530000 	cmp	r3, #0	; 0x0
  4fdddc:	e5927070 	ldr	r7, [r2, #112]
  4fdde0:	e58d304c 	str	r3, [sp, #76]
  4fdde4:	0a000004 	beq	4fddfc <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x8a4>
  4fdde8:	e5932000 	ldr	r2, [r3]
  4fddec:	e512000c 	ldr	r0, [r2, #-12]
  4fddf0:	e2800004 	add	r0, r0, #4	; 0x4
  4fddf4:	e0830000 	add	r0, r3, r0
  4fddf8:	ebfa2390 	bl	386c40 <__aeabi_uwrite8+0x610>
  4fddfc:	e1a0100a 	mov	r1, sl
  4fde00:	e1a00008 	mov	r0, r8
  4fde04:	e12fff37 	blx	r7
  4fde08:	e59d704c 	ldr	r7, [sp, #76]
  4fde0c:	e3a01001 	mov	r1, #1	; 0x1
  4fde10:	e3570000 	cmp	r7, #0	; 0x0
  4fde14:	0a00000e 	beq	4fde54 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x8fc>
  4fde18:	e5973000 	ldr	r3, [r7]
  4fde1c:	e513900c 	ldr	r9, [r3, #-12]
  4fde20:	e0878009 	add	r8, r7, r9
  4fde24:	e2880004 	add	r0, r8, #4	; 0x4
  4fde28:	ebfa2392 	bl	386c78 <__aeabi_uwrite8+0x648>
  4fde2c:	e3500000 	cmp	r0, #0	; 0x0
  4fde30:	1a000007 	bne	4fde54 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x8fc>
  4fde34:	e1a00008 	mov	r0, r8
  4fde38:	e7973009 	ldr	r3, [r7, r9]
  4fde3c:	e1a0e00f 	mov	lr, pc
  4fde40:	e593f008 	ldr	pc, [r3, #8]
  4fde44:	e7973009 	ldr	r3, [r7, r9]
  4fde48:	e1a00008 	mov	r0, r8
  4fde4c:	e1a0e00f 	mov	lr, pc
  4fde50:	e593f004 	ldr	pc, [r3, #4]
  4fde54:	e59421ac 	ldr	r2, [r4, #428]
  4fde58:	e59431a8 	ldr	r3, [r4, #424]
  4fde5c:	e0633002 	rsb	r3, r3, r2
  4fde60:	e1560143 	cmp	r6, r3, asr #2
  4fde64:	2a000017 	bcs	4fdec8 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x970>
  4fde68:	e5943190 	ldr	r3, [r4, #400]
  4fde6c:	e3a01000 	mov	r1, #0	; 0x0
  4fde70:	e2866001 	add	r6, r6, #1	; 0x1
  4fde74:	e1a07105 	lsl	r7, r5, #2
  4fde78:	e7933105 	ldr	r3, [r3, r5, lsl #2]
  4fde7c:	e1a00003 	mov	r0, r3
  4fde80:	e5933000 	ldr	r3, [r3]
  4fde84:	e1a0e00f 	mov	lr, pc
  4fde88:	e593f054 	ldr	pc, [r3, #84]
  4fde8c:	e5943190 	ldr	r3, [r4, #400]
  4fde90:	e7930105 	ldr	r0, [r3, r5, lsl #2]
  4fde94:	e1a05006 	mov	r5, r6
  4fde98:	eb0669fb 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4fde9c:	e5908000 	ldr	r8, [r0]
  4fdea0:	e5983008 	ldr	r3, [r8, #8]
  4fdea4:	e3530000 	cmp	r3, #0	; 0x0
  4fdea8:	1affffb8 	bne	4fdd90 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x838>
  4fdeac:	e59d301c 	ldr	r3, [sp, #28]
  4fdeb0:	e3a010a6 	mov	r1, #166	; 0xa6
  4fdeb4:	e59d2018 	ldr	r2, [sp, #24]
  4fdeb8:	e59d0014 	ldr	r0, [sp, #20]
  4fdebc:	ebf9cd2f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4fdec0:	e5983008 	ldr	r3, [r8, #8]
  4fdec4:	eaffffb1 	b	4fdd90 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x838>
  4fdec8:	e59431c0 	ldr	r3, [r4, #448]
  4fdecc:	e59421c4 	ldr	r2, [r4, #452]
  4fded0:	e0633002 	rsb	r3, r3, r2
  4fded4:	e1a03143 	asr	r3, r3, #2
  4fded8:	e3530000 	cmp	r3, #0	; 0x0
  4fdedc:	0afffedf 	beq	4fda60 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x508>
  4fdee0:	e59f3248 	ldr	r3, [pc, #584]	; 4fe130 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xbd8>
  4fdee4:	e3a05000 	mov	r5, #0	; 0x0
  4fdee8:	e1a06005 	mov	r6, r5
  4fdeec:	e28da048 	add	sl, sp, #72	; 0x48
  4fdef0:	e08f3003 	add	r3, pc, r3
  4fdef4:	e58d3014 	str	r3, [sp, #20]
  4fdef8:	e59f3234 	ldr	r3, [pc, #564]	; 4fe134 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xbdc>
  4fdefc:	e08f3003 	add	r3, pc, r3
  4fdf00:	e58d3018 	str	r3, [sp, #24]
  4fdf04:	e59f322c 	ldr	r3, [pc, #556]	; 4fe138 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xbe0>
  4fdf08:	e08f3003 	add	r3, pc, r3
  4fdf0c:	e58d301c 	str	r3, [sp, #28]
  4fdf10:	ea000035 	b	4fdfec <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xa94>
  4fdf14:	e1a00003 	mov	r0, r3
  4fdf18:	e5933000 	ldr	r3, [r3]
  4fdf1c:	e1a0e00f 	mov	lr, pc
  4fdf20:	e593f044 	ldr	pc, [r3, #68]
  4fdf24:	e3a01000 	mov	r1, #0	; 0x0
  4fdf28:	e5903000 	ldr	r3, [r0]
  4fdf2c:	e1530001 	cmp	r3, r1
  4fdf30:	e1a00003 	mov	r0, r3
  4fdf34:	0a000002 	beq	4fdf44 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x9ec>
  4fdf38:	e5933000 	ldr	r3, [r3]
  4fdf3c:	e1a0e00f 	mov	lr, pc
  4fdf40:	e593f044 	ldr	pc, [r3, #68]
  4fdf44:	e59421c0 	ldr	r2, [r4, #448]
  4fdf48:	e3a01001 	mov	r1, #1	; 0x1
  4fdf4c:	e594319c 	ldr	r3, [r4, #412]
  4fdf50:	e7928007 	ldr	r8, [r2, r7]
  4fdf54:	e7933007 	ldr	r3, [r3, r7]
  4fdf58:	e5982000 	ldr	r2, [r8]
  4fdf5c:	e3530000 	cmp	r3, #0	; 0x0
  4fdf60:	e5927070 	ldr	r7, [r2, #112]
  4fdf64:	e58d3048 	str	r3, [sp, #72]
  4fdf68:	0a000004 	beq	4fdf80 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xa28>
  4fdf6c:	e5932000 	ldr	r2, [r3]
  4fdf70:	e512000c 	ldr	r0, [r2, #-12]
  4fdf74:	e2800004 	add	r0, r0, #4	; 0x4
  4fdf78:	e0830000 	add	r0, r3, r0
  4fdf7c:	ebfa232f 	bl	386c40 <__aeabi_uwrite8+0x610>
  4fdf80:	e1a0100a 	mov	r1, sl
  4fdf84:	e1a00008 	mov	r0, r8
  4fdf88:	e12fff37 	blx	r7
  4fdf8c:	e59d7048 	ldr	r7, [sp, #72]
  4fdf90:	e3a01001 	mov	r1, #1	; 0x1
  4fdf94:	e3570000 	cmp	r7, #0	; 0x0
  4fdf98:	0a00000e 	beq	4fdfd8 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xa80>
  4fdf9c:	e5973000 	ldr	r3, [r7]
  4fdfa0:	e513900c 	ldr	r9, [r3, #-12]
  4fdfa4:	e0878009 	add	r8, r7, r9
  4fdfa8:	e2880004 	add	r0, r8, #4	; 0x4
  4fdfac:	ebfa2331 	bl	386c78 <__aeabi_uwrite8+0x648>
  4fdfb0:	e3500000 	cmp	r0, #0	; 0x0
  4fdfb4:	1a000007 	bne	4fdfd8 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xa80>
  4fdfb8:	e1a00008 	mov	r0, r8
  4fdfbc:	e7973009 	ldr	r3, [r7, r9]
  4fdfc0:	e1a0e00f 	mov	lr, pc
  4fdfc4:	e593f008 	ldr	pc, [r3, #8]
  4fdfc8:	e7973009 	ldr	r3, [r7, r9]
  4fdfcc:	e1a00008 	mov	r0, r8
  4fdfd0:	e1a0e00f 	mov	lr, pc
  4fdfd4:	e593f004 	ldr	pc, [r3, #4]
  4fdfd8:	e59421c4 	ldr	r2, [r4, #452]
  4fdfdc:	e59431c0 	ldr	r3, [r4, #448]
  4fdfe0:	e0633002 	rsb	r3, r3, r2
  4fdfe4:	e1560143 	cmp	r6, r3, asr #2
  4fdfe8:	2afffe9c 	bcs	4fda60 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x508>
  4fdfec:	e594319c 	ldr	r3, [r4, #412]
  4fdff0:	e3a01000 	mov	r1, #0	; 0x0
  4fdff4:	e2866001 	add	r6, r6, #1	; 0x1
  4fdff8:	e1a07105 	lsl	r7, r5, #2
  4fdffc:	e7933105 	ldr	r3, [r3, r5, lsl #2]
  4fe000:	e1a00003 	mov	r0, r3
  4fe004:	e5933000 	ldr	r3, [r3]
  4fe008:	e1a0e00f 	mov	lr, pc
  4fe00c:	e593f054 	ldr	pc, [r3, #84]
  4fe010:	e594319c 	ldr	r3, [r4, #412]
  4fe014:	e7930105 	ldr	r0, [r3, r5, lsl #2]
  4fe018:	e1a05006 	mov	r5, r6
  4fe01c:	eb06699a 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4fe020:	e5908000 	ldr	r8, [r0]
  4fe024:	e5983008 	ldr	r3, [r8, #8]
  4fe028:	e3530000 	cmp	r3, #0	; 0x0
  4fe02c:	1affffb8 	bne	4fdf14 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x9bc>
  4fe030:	e59d301c 	ldr	r3, [sp, #28]
  4fe034:	e3a010a6 	mov	r1, #166	; 0xa6
  4fe038:	e59d2018 	ldr	r2, [sp, #24]
  4fe03c:	e59d0014 	ldr	r0, [sp, #20]
  4fe040:	ebf9ccce 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4fe044:	e5983008 	ldr	r3, [r8, #8]
  4fe048:	eaffffb1 	b	4fdf14 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x9bc>
  4fe04c:	e5943100 	ldr	r3, [r4, #256]
  4fe050:	edd37a05 	flds	s15, [r3, #20]
  4fe054:	ed937a04 	flds	s14, [r3, #16]
  4fe058:	ee377a27 	fadds	s14, s14, s15
  4fe05c:	e1a00003 	mov	r0, r3
  4fe060:	e5933000 	ldr	r3, [r3]
  4fe064:	eef67a00 	fconsts	s15, #96
  4fe068:	ee676a27 	fmuls	s13, s14, s15
  4fe06c:	ee161a90 	fmrs	r1, s13
  4fe070:	e1a0e00f 	mov	lr, pc
  4fe074:	e593f010 	ldr	pc, [r3, #16]
  4fe078:	eafffe9b 	b	4fdaec <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x594>
  4fe07c:	e59f00b8 	ldr	r0, [pc, #184]	; 4fe13c <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xbe4>
  4fe080:	e3a010a6 	mov	r1, #166	; 0xa6
  4fe084:	e59f20b4 	ldr	r2, [pc, #180]	; 4fe140 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xbe8>
  4fe088:	e59f30b4 	ldr	r3, [pc, #180]	; 4fe144 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0xbec>
  4fe08c:	e08f0000 	add	r0, pc, r0
  4fe090:	e08f2002 	add	r2, pc, r2
  4fe094:	e08f3003 	add	r3, pc, r3
  4fe098:	ebf9ccb8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4fe09c:	e5941024 	ldr	r1, [r4, #36]
  4fe0a0:	eafffe95 	b	4fdafc <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x5a4>
  4fe0a4:	e1a0b10b 	lsl	fp, fp, #2
  4fe0a8:	e58d300c 	str	r3, [sp, #12]
  4fe0ac:	e1a0000b 	mov	r0, fp
  4fe0b0:	e58db02c 	str	fp, [sp, #44]
  4fe0b4:	ebfa38ab 	bl	38c368 <_Z11CustomAllocj>
  4fe0b8:	e59d300c 	ldr	r3, [sp, #12]
  4fe0bc:	e1a0b000 	mov	fp, r0
  4fe0c0:	eafffeeb 	b	4fdc74 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x71c>
  4fe0c4:	e1a0b10b 	lsl	fp, fp, #2
  4fe0c8:	e58d300c 	str	r3, [sp, #12]
  4fe0cc:	e1a0000b 	mov	r0, fp
  4fe0d0:	e58db02c 	str	fp, [sp, #44]
  4fe0d4:	ebfa38a3 	bl	38c368 <_Z11CustomAllocj>
  4fe0d8:	e59d300c 	ldr	r3, [sp, #12]
  4fe0dc:	e1a0b000 	mov	fp, r0
  4fe0e0:	eafffe2b 	b	4fd994 <_ZN12ExplosiveCar4LoadERKN7Structs12ExplosiveCarE+0x43c>
  4fe0e4:	00846788 	.word	0x00846788
  4fe0e8:	00846754 	.word	0x00846754
  4fe0ec:	00846728 	.word	0x00846728
  4fe0f0:	008466fc 	.word	0x008466fc
  4fe0f4:	008466d0 	.word	0x008466d0
  4fe0f8:	008466a0 	.word	0x008466a0
  4fe0fc:	00846678 	.word	0x00846678
  4fe100:	0084664c 	.word	0x0084664c
  4fe104:	0084661c 	.word	0x0084661c
  4fe108:	008465f0 	.word	0x008465f0
  4fe10c:	0098a3bc 	.word	0x0098a3bc
  4fe110:	0082c5c4 	.word	0x0082c5c4
  4fe114:	008463b4 	.word	0x008463b4
  4fe118:	0084636c 	.word	0x0084636c
  4fe11c:	00987f68 	.word	0x00987f68
  4fe120:	0082c2e4 	.word	0x0082c2e4
  4fe124:	0082c028 	.word	0x0082c028
  4fe128:	00846f08 	.word	0x00846f08
  4fe12c:	0082c04c 	.word	0x0082c04c
  4fe130:	0082bea4 	.word	0x0082bea4
  4fe134:	00846d84 	.word	0x00846d84
  4fe138:	0082bec8 	.word	0x0082bec8
  4fe13c:	0082bd08 	.word	0x0082bd08
  4fe140:	008469f0 	.word	0x008469f0
  4fe144:	0082bd3c 	.word	0x0082bd3c

/* _ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti
 * AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSet>::AnimatorTreeNodeBlender(glitch::scene::ISceneNode*, SceneAnimationSet*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 860
 * Address: 0x005195d4  Size: 0x3ec
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeNodeBlender
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 860
 * Status: analysis listing
 */

005195d4 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti>:
  5195d4:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5195d8:	e59f5380 	ldr	r5, [pc, #896]	; 519960 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x38c>
  5195dc:	e59fc380 	ldr	ip, [pc, #896]	; 519964 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x390>
  5195e0:	e1a04000 	mov	r4, r0
  5195e4:	e08f5005 	add	r5, pc, r5
  5195e8:	e2838001 	add	r8, r3, #1	; 0x1
  5195ec:	e24dd008 	sub	sp, sp, #8	; 0x8
  5195f0:	e3a06000 	mov	r6, #0	; 0x0
  5195f4:	e795c00c 	ldr	ip, [r5, ip]
  5195f8:	e1a03008 	mov	r3, r8
  5195fc:	e5846004 	str	r6, [r4, #4]
  519600:	e1a0a001 	mov	sl, r1
  519604:	e28cc008 	add	ip, ip, #8	; 0x8
  519608:	e1a09002 	mov	r9, r2
  51960c:	e480c008 	str	ip, [r0], #8
  519610:	ebfe2976 	bl	4a3bf0 <_ZN19AnimatorTreeNodeSetC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti>
  519614:	e1a03008 	mov	r3, r8
  519618:	e1a02009 	mov	r2, r9
  51961c:	e1a0100a 	mov	r1, sl
  519620:	e2840010 	add	r0, r4, #16	; 0x10
  519624:	e59f733c 	ldr	r7, [pc, #828]	; 519968 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x394>
  519628:	ebfe2970 	bl	4a3bf0 <_ZN19AnimatorTreeNodeSetC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti>
  51962c:	e59f1338 	ldr	r1, [pc, #824]	; 51996c <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x398>
  519630:	e3a020a6 	mov	r2, #166	; 0xa6
  519634:	e3a03001 	mov	r3, #1	; 0x1
  519638:	e08f1001 	add	r1, pc, r1
  51963c:	e3a0005c 	mov	r0, #92	; 0x5c
  519640:	ebf9cb19 	bl	38c2ac <_Z11CustomAllocjPKcii>
  519644:	e59f3324 	ldr	r3, [pc, #804]	; 519970 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x39c>
  519648:	e7957007 	ldr	r7, [r5, r7]
  51964c:	e7953003 	ldr	r3, [r5, r3]
  519650:	e2871008 	add	r1, r7, #8	; 0x8
  519654:	e2833008 	add	r3, r3, #8	; 0x8
  519658:	e2802054 	add	r2, r0, #84	; 0x54
  51965c:	e1a08000 	mov	r8, r0
  519660:	e5826004 	str	r6, [r2, #4]
  519664:	e5803054 	str	r3, [r0, #84]
  519668:	eb0ba77f 	bl	80346c <_ZN6glitch7collada18ISceneNodeAnimatorC2Ev>
  51966c:	e2880028 	add	r0, r8, #40	; 0x28
  519670:	eb0b82ac 	bl	7fa128 <_ZN6glitch7collada29CSceneNodeAnimatorBlenderBaseC2Ev>
  519674:	e59f32f8 	ldr	r3, [pc, #760]	; 519974 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x3a0>
  519678:	e5972004 	ldr	r2, [r7, #4]
  51967c:	e3a01001 	mov	r1, #1	; 0x1
  519680:	e597e020 	ldr	lr, [r7, #32]
  519684:	e7953003 	ldr	r3, [r5, r3]
  519688:	e5882000 	str	r2, [r8]
  51968c:	e512c00c 	ldr	ip, [r2, #-12]
  519690:	e283200c 	add	r2, r3, #12	; 0xc
  519694:	e28300d0 	add	r0, r3, #208	; 0xd0
  519698:	e28330ec 	add	r3, r3, #236	; 0xec
  51969c:	e788e00c 	str	lr, [r8, ip]
  5196a0:	e5883054 	str	r3, [r8, #84]
  5196a4:	e5886050 	str	r6, [r8, #80]
  5196a8:	e5880004 	str	r0, [r8, #4]
  5196ac:	e5886048 	str	r6, [r8, #72]
  5196b0:	e588604c 	str	r6, [r8, #76]
  5196b4:	e5882000 	str	r2, [r8]
  5196b8:	e512000c 	ldr	r0, [r2, #-12]
  5196bc:	e2800004 	add	r0, r0, #4	; 0x4
  5196c0:	e0880000 	add	r0, r8, r0
  5196c4:	ebf9b55d 	bl	386c40 <__aeabi_uwrite8+0x610>
  5196c8:	e5943004 	ldr	r3, [r4, #4]
  5196cc:	e5848004 	str	r8, [r4, #4]
  5196d0:	e1530006 	cmp	r3, r6
  5196d4:	0a000004 	beq	5196ec <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x118>
  5196d8:	e5932000 	ldr	r2, [r3]
  5196dc:	e512000c 	ldr	r0, [r2, #-12]
  5196e0:	e0830000 	add	r0, r3, r0
  5196e4:	ebf9bfbc 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5196e8:	e5948004 	ldr	r8, [r4, #4]
  5196ec:	e3580000 	cmp	r8, #0	; 0x0
  5196f0:	0a000058 	beq	519858 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x284>
  5196f4:	e594300c 	ldr	r3, [r4, #12]
  5196f8:	e5982000 	ldr	r2, [r8]
  5196fc:	e3530000 	cmp	r3, #0	; 0x0
  519700:	e59250b0 	ldr	r5, [r2, #176]
  519704:	e58d3004 	str	r3, [sp, #4]
  519708:	0a000005 	beq	519724 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x150>
  51970c:	e5932000 	ldr	r2, [r3]
  519710:	e3a01001 	mov	r1, #1	; 0x1
  519714:	e512000c 	ldr	r0, [r2, #-12]
  519718:	e2800004 	add	r0, r0, #4	; 0x4
  51971c:	e0830000 	add	r0, r3, r0
  519720:	ebf9b546 	bl	386c40 <__aeabi_uwrite8+0x610>
  519724:	e1a00008 	mov	r0, r8
  519728:	e28d1004 	add	r1, sp, #4	; 0x4
  51972c:	e12fff35 	blx	r5
  519730:	e59d3004 	ldr	r3, [sp, #4]
  519734:	e3530000 	cmp	r3, #0	; 0x0
  519738:	0a000003 	beq	51974c <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x178>
  51973c:	e5932000 	ldr	r2, [r3]
  519740:	e512000c 	ldr	r0, [r2, #-12]
  519744:	e0830000 	add	r0, r3, r0
  519748:	ebf9bfa3 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  51974c:	e5945004 	ldr	r5, [r4, #4]
  519750:	e3550000 	cmp	r5, #0	; 0x0
  519754:	0a000049 	beq	519880 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x2ac>
  519758:	e5943014 	ldr	r3, [r4, #20]
  51975c:	e5952000 	ldr	r2, [r5]
  519760:	e3530000 	cmp	r3, #0	; 0x0
  519764:	e59260b0 	ldr	r6, [r2, #176]
  519768:	e58d3000 	str	r3, [sp]
  51976c:	0a000005 	beq	519788 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x1b4>
  519770:	e5932000 	ldr	r2, [r3]
  519774:	e3a01001 	mov	r1, #1	; 0x1
  519778:	e512000c 	ldr	r0, [r2, #-12]
  51977c:	e2800004 	add	r0, r0, #4	; 0x4
  519780:	e0830000 	add	r0, r3, r0
  519784:	ebf9b52d 	bl	386c40 <__aeabi_uwrite8+0x610>
  519788:	e1a00005 	mov	r0, r5
  51978c:	e1a0100d 	mov	r1, sp
  519790:	e12fff36 	blx	r6
  519794:	e59d3000 	ldr	r3, [sp]
  519798:	e3530000 	cmp	r3, #0	; 0x0
  51979c:	0a000003 	beq	5197b0 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x1dc>
  5197a0:	e5932000 	ldr	r2, [r3]
  5197a4:	e512000c 	ldr	r0, [r2, #-12]
  5197a8:	e0830000 	add	r0, r3, r0
  5197ac:	ebf9bf8a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5197b0:	e5943004 	ldr	r3, [r4, #4]
  5197b4:	e3530000 	cmp	r3, #0	; 0x0
  5197b8:	0a00003a 	beq	5198a8 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x2d4>
  5197bc:	e1a00003 	mov	r0, r3
  5197c0:	e5933000 	ldr	r3, [r3]
  5197c4:	e1a0e00f 	mov	lr, pc
  5197c8:	e593f0ac 	ldr	pc, [r3, #172]
  5197cc:	e5943004 	ldr	r3, [r4, #4]
  5197d0:	e3530000 	cmp	r3, #0	; 0x0
  5197d4:	0a000043 	beq	5198e8 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x314>
  5197d8:	e5932028 	ldr	r2, [r3, #40]
  5197dc:	edd27a00 	flds	s15, [r2]
  5197e0:	eef57a40 	fcmpzs	s15
  5197e4:	eef67a00 	fconsts	s15, #96
  5197e8:	eef1fa10 	fmstat
  5197ec:	edc27a00 	fsts	s15, [r2]
  5197f0:	05932040 	ldreq	r2, [r3, #64]
  5197f4:	02822001 	addeq	r2, r2, #1	; 0x1
  5197f8:	05832040 	streq	r2, [r3, #64]
  5197fc:	e5943004 	ldr	r3, [r4, #4]
  519800:	e3530000 	cmp	r3, #0	; 0x0
  519804:	0a000041 	beq	519910 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x33c>
  519808:	e5932028 	ldr	r2, [r3, #40]
  51980c:	edd27a01 	flds	s15, [r2, #4]
  519810:	eef57a40 	fcmpzs	s15
  519814:	eef67a00 	fconsts	s15, #96
  519818:	eef1fa10 	fmstat
  51981c:	edc27a01 	fsts	s15, [r2, #4]
  519820:	05932040 	ldreq	r2, [r3, #64]
  519824:	02822001 	addeq	r2, r2, #1	; 0x1
  519828:	05832040 	streq	r2, [r3, #64]
  51982c:	e5943004 	ldr	r3, [r4, #4]
  519830:	e3530000 	cmp	r3, #0	; 0x0
  519834:	0a00003f 	beq	519938 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x364>
  519838:	e1a00003 	mov	r0, r3
  51983c:	e1a0100a 	mov	r1, sl
  519840:	e5933000 	ldr	r3, [r3]
  519844:	e1a0e00f 	mov	lr, pc
  519848:	e593f02c 	ldr	pc, [r3, #44]
  51984c:	e1a00004 	mov	r0, r4
  519850:	e28dd008 	add	sp, sp, #8	; 0x8
  519854:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  519858:	e59f0118 	ldr	r0, [pc, #280]	; 519978 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x3a4>
  51985c:	e3a010a6 	mov	r1, #166	; 0xa6
  519860:	e59f2114 	ldr	r2, [pc, #276]	; 51997c <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x3a8>
  519864:	e59f3114 	ldr	r3, [pc, #276]	; 519980 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x3ac>
  519868:	e08f0000 	add	r0, pc, r0
  51986c:	e08f2002 	add	r2, pc, r2
  519870:	e08f3003 	add	r3, pc, r3
  519874:	ebf95ec1 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  519878:	e5948004 	ldr	r8, [r4, #4]
  51987c:	eaffff9c 	b	5196f4 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x120>
  519880:	e59f00fc 	ldr	r0, [pc, #252]	; 519984 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x3b0>
  519884:	e3a010a6 	mov	r1, #166	; 0xa6
  519888:	e59f20f8 	ldr	r2, [pc, #248]	; 519988 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x3b4>
  51988c:	e59f30f8 	ldr	r3, [pc, #248]	; 51998c <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x3b8>
  519890:	e08f0000 	add	r0, pc, r0
  519894:	e08f2002 	add	r2, pc, r2
  519898:	e08f3003 	add	r3, pc, r3
  51989c:	ebf95eb7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5198a0:	e5945004 	ldr	r5, [r4, #4]
  5198a4:	eaffffab 	b	519758 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x184>
  5198a8:	e59f00e0 	ldr	r0, [pc, #224]	; 519990 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x3bc>
  5198ac:	e3a010a6 	mov	r1, #166	; 0xa6
  5198b0:	e59f20dc 	ldr	r2, [pc, #220]	; 519994 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x3c0>
  5198b4:	e59f30dc 	ldr	r3, [pc, #220]	; 519998 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x3c4>
  5198b8:	e08f0000 	add	r0, pc, r0
  5198bc:	e08f2002 	add	r2, pc, r2
  5198c0:	e08f3003 	add	r3, pc, r3
  5198c4:	ebf95ead 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5198c8:	e5943004 	ldr	r3, [r4, #4]
  5198cc:	e1a00003 	mov	r0, r3
  5198d0:	e5933000 	ldr	r3, [r3]
  5198d4:	e1a0e00f 	mov	lr, pc
  5198d8:	e593f0ac 	ldr	pc, [r3, #172]
  5198dc:	e5943004 	ldr	r3, [r4, #4]
  5198e0:	e3530000 	cmp	r3, #0	; 0x0
  5198e4:	1affffbb 	bne	5197d8 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x204>
  5198e8:	e59f00ac 	ldr	r0, [pc, #172]	; 51999c <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x3c8>
  5198ec:	e3a010a6 	mov	r1, #166	; 0xa6
  5198f0:	e59f20a8 	ldr	r2, [pc, #168]	; 5199a0 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x3cc>
  5198f4:	e59f30a8 	ldr	r3, [pc, #168]	; 5199a4 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x3d0>
  5198f8:	e08f0000 	add	r0, pc, r0
  5198fc:	e08f2002 	add	r2, pc, r2
  519900:	e08f3003 	add	r3, pc, r3
  519904:	ebf95e9d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  519908:	e5943004 	ldr	r3, [r4, #4]
  51990c:	eaffffb1 	b	5197d8 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x204>
  519910:	e59f0090 	ldr	r0, [pc, #144]	; 5199a8 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x3d4>
  519914:	e3a010a6 	mov	r1, #166	; 0xa6
  519918:	e59f208c 	ldr	r2, [pc, #140]	; 5199ac <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x3d8>
  51991c:	e59f308c 	ldr	r3, [pc, #140]	; 5199b0 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x3dc>
  519920:	e08f0000 	add	r0, pc, r0
  519924:	e08f2002 	add	r2, pc, r2
  519928:	e08f3003 	add	r3, pc, r3
  51992c:	ebf95e93 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  519930:	e5943004 	ldr	r3, [r4, #4]
  519934:	eaffffb3 	b	519808 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x234>
  519938:	e59f0074 	ldr	r0, [pc, #116]	; 5199b4 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x3e0>
  51993c:	e3a010a6 	mov	r1, #166	; 0xa6
  519940:	e59f2070 	ldr	r2, [pc, #112]	; 5199b8 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x3e4>
  519944:	e59f3070 	ldr	r3, [pc, #112]	; 5199bc <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x3e8>
  519948:	e08f0000 	add	r0, pc, r0
  51994c:	e08f2002 	add	r2, pc, r2
  519950:	e08f3003 	add	r3, pc, r3
  519954:	ebf95e89 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  519958:	e5943004 	ldr	r3, [r4, #4]
  51995c:	eaffffb5 	b	519838 <_ZN23AnimatorTreeNodeBlenderI19AnimatorTreeNodeSetS0_EC1EPN6glitch5scene10ISceneNodeEP17SceneAnimationSeti+0x264>
  519960:	0096bec0 	.word	0x0096bec0
  519964:	0000275c 	.word	0x0000275c
  519968:	00004640 	.word	0x00004640
  51996c:	00821ce8 	.word	0x00821ce8
  519970:	00002b58 	.word	0x00002b58
  519974:	00001afc 	.word	0x00001afc
  519978:	0081052c 	.word	0x0081052c
  51997c:	0082b6fc 	.word	0x0082b6fc
  519980:	00810560 	.word	0x00810560
  519984:	00810504 	.word	0x00810504
  519988:	0082b6d4 	.word	0x0082b6d4
  51998c:	00810538 	.word	0x00810538
  519990:	008104dc 	.word	0x008104dc
  519994:	0082b6ac 	.word	0x0082b6ac
  519998:	00810510 	.word	0x00810510
  51999c:	0081049c 	.word	0x0081049c
  5199a0:	0082b66c 	.word	0x0082b66c
  5199a4:	008104d0 	.word	0x008104d0
  5199a8:	00810474 	.word	0x00810474
  5199ac:	0082b644 	.word	0x0082b644
  5199b0:	008104a8 	.word	0x008104a8
  5199b4:	0081044c 	.word	0x0081044c
  5199b8:	0082b61c 	.word	0x0082b61c
  5199bc:	00810480 	.word	0x00810480

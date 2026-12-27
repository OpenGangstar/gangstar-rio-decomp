/* _ZN10Projectile4LoadERKN7Structs10ProjectileE
 * Projectile::Load(Structs::Projectile const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27202
 * Address: 0x004436fc  Size: 0x34c
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Projectile; source candidate from embedded path
 * Source file candidate: Projectile.cpp
 * Section: .text
 * Alias symbol indices: 27202
 * Status: analysis listing
 */

004436fc <_ZN10Projectile4LoadERKN7Structs10ProjectileE>:
  4436fc:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  443700:	e3a02000 	mov	r2, #0	; 0x0
  443704:	e24dd00c 	sub	sp, sp, #12	; 0xc
  443708:	e1a04000 	mov	r4, r0
  44370c:	e1a05001 	mov	r5, r1
  443710:	ebfe1d80 	bl	3cad18 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>
  443714:	e59f3310 	ldr	r3, [pc, #784]	; 443a2c <_ZN10Projectile4LoadERKN7Structs10ProjectileE+0x330>
  443718:	e79f3003 	ldr	r3, [pc, r3]
  44371c:	e283200c 	add	r2, r3, #12	; 0xc
  443720:	e5931008 	ldr	r1, [r3, #8]
  443724:	e242600c 	sub	r6, r2, #12	; 0xc
  443728:	e3510000 	cmp	r1, #0	; 0x0
  44372c:	b3a01000 	movlt	r1, #0	; 0x0
  443730:	b5831008 	strlt	r1, [r3, #8]
  443734:	e5947030 	ldr	r7, [r4, #48]
  443738:	e247700c 	sub	r7, r7, #12	; 0xc
  44373c:	e5973008 	ldr	r3, [r7, #8]
  443740:	e3530000 	cmp	r3, #0	; 0x0
  443744:	b3a03000 	movlt	r3, #0	; 0x0
  443748:	b5873008 	strlt	r3, [r7, #8]
  44374c:	b5947030 	ldrlt	r7, [r4, #48]
  443750:	e5842030 	str	r2, [r4, #48]
  443754:	b247700c 	sublt	r7, r7, #12	; 0xc
  443758:	e1570006 	cmp	r7, r6
  44375c:	1a0000a9 	bne	443a08 <_ZN10Projectile4LoadERKN7Structs10ProjectileE+0x30c>
  443760:	e5953080 	ldr	r3, [r5, #128]
  443764:	e594709c 	ldr	r7, [r4, #156]
  443768:	e5843078 	str	r3, [r4, #120]
  44376c:	e5953078 	ldr	r3, [r5, #120]
  443770:	e5843090 	str	r3, [r4, #144]
  443774:	e595306c 	ldr	r3, [r5, #108]
  443778:	e584307c 	str	r3, [r4, #124]
  44377c:	e5953070 	ldr	r3, [r5, #112]
  443780:	e5843080 	str	r3, [r4, #128]
  443784:	edd57a23 	flds	s15, [r5, #140]
  443788:	eef87ae7 	fsitos	s15, s15
  44378c:	edc47a39 	fsts	s15, [r4, #228]
  443790:	e5953088 	ldr	r3, [r5, #136]
  443794:	e5843084 	str	r3, [r4, #132]
  443798:	e5953084 	ldr	r3, [r5, #132]
  44379c:	e5843088 	str	r3, [r4, #136]
  4437a0:	e5953068 	ldr	r3, [r5, #104]
  4437a4:	e584308c 	str	r3, [r4, #140]
  4437a8:	e595307c 	ldr	r3, [r5, #124]
  4437ac:	e5843094 	str	r3, [r4, #148]
  4437b0:	e5955074 	ldr	r5, [r5, #116]
  4437b4:	e1570005 	cmp	r7, r5
  4437b8:	0a00000a 	beq	4437e8 <_ZN10Projectile4LoadERKN7Structs10ProjectileE+0xec>
  4437bc:	e245500c 	sub	r5, r5, #12	; 0xc
  4437c0:	e5953008 	ldr	r3, [r5, #8]
  4437c4:	e3530000 	cmp	r3, #0	; 0x0
  4437c8:	ba000064 	blt	443960 <_ZN10Projectile4LoadERKN7Structs10ProjectileE+0x264>
  4437cc:	e1560005 	cmp	r6, r5
  4437d0:	1a000087 	bne	4439f4 <_ZN10Projectile4LoadERKN7Structs10ProjectileE+0x2f8>
  4437d4:	e285500c 	add	r5, r5, #12	; 0xc
  4437d8:	e247700c 	sub	r7, r7, #12	; 0xc
  4437dc:	e1560007 	cmp	r6, r7
  4437e0:	1a00007a 	bne	4439d0 <_ZN10Projectile4LoadERKN7Structs10ProjectileE+0x2d4>
  4437e4:	e584509c 	str	r5, [r4, #156]
  4437e8:	e59f1240 	ldr	r1, [pc, #576]	; 443a30 <_ZN10Projectile4LoadERKN7Structs10ProjectileE+0x334>
  4437ec:	e3a0204c 	mov	r2, #76	; 0x4c
  4437f0:	e3a03001 	mov	r3, #1	; 0x1
  4437f4:	e3a000a0 	mov	r0, #160	; 0xa0
  4437f8:	e08f1001 	add	r1, pc, r1
  4437fc:	ebfd22aa 	bl	38c2ac <_Z11CustomAllocjPKcii>
  443800:	e3a01001 	mov	r1, #1	; 0x1
  443804:	e1a03001 	mov	r3, r1
  443808:	e3a02000 	mov	r2, #0	; 0x0
  44380c:	e1a05000 	mov	r5, r0
  443810:	ebfe4ccb 	bl	3d6b44 <_ZN16PhysicAttributesC1EiP6b2Bodyb>
  443814:	e584502c 	str	r5, [r4, #44]
  443818:	e5940024 	ldr	r0, [r4, #36]
  44381c:	eb09539a 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  443820:	e5903000 	ldr	r3, [r0]
  443824:	e1530000 	cmp	r3, r0
  443828:	0a00000f 	beq	44386c <_ZN10Projectile4LoadERKN7Structs10ProjectileE+0x170>
  44382c:	e5933008 	ldr	r3, [r3, #8]
  443830:	e1a00003 	mov	r0, r3
  443834:	e5933000 	ldr	r3, [r3]
  443838:	e1a0e00f 	mov	lr, pc
  44383c:	e593f044 	ldr	pc, [r3, #68]
  443840:	e5905000 	ldr	r5, [r0]
  443844:	e3550000 	cmp	r5, #0	; 0x0
  443848:	0a000007 	beq	44386c <_ZN10Projectile4LoadERKN7Structs10ProjectileE+0x170>
  44384c:	e59f11e0 	ldr	r1, [pc, #480]	; 443a34 <_ZN10Projectile4LoadERKN7Structs10ProjectileE+0x338>
  443850:	e1a00005 	mov	r0, r5
  443854:	e5953000 	ldr	r3, [r5]
  443858:	e08f1001 	add	r1, pc, r1
  44385c:	e1a0e00f 	mov	lr, pc
  443860:	e593f018 	ldr	pc, [r3, #24]
  443864:	e3500000 	cmp	r0, #0	; 0x0
  443868:	ba00004d 	blt	4439a4 <_ZN10Projectile4LoadERKN7Structs10ProjectileE+0x2a8>
  44386c:	e5940090 	ldr	r0, [r4, #144]
  443870:	ebfffc8f 	bl	442ab4 <_ZN9Explosion13loadExplosionEi>
  443874:	e5941024 	ldr	r1, [r4, #36]
  443878:	e3510000 	cmp	r1, #0	; 0x0
  44387c:	0a00003e 	beq	44397c <_ZN10Projectile4LoadERKN7Structs10ProjectileE+0x280>
  443880:	e59f21b0 	ldr	r2, [pc, #432]	; 443a38 <_ZN10Projectile4LoadERKN7Structs10ProjectileE+0x33c>
  443884:	e1a0000d 	mov	r0, sp
  443888:	e08f2002 	add	r2, pc, r2
  44388c:	eb09542f 	bl	698950 <_ZN6glitch5scene10ISceneNode20getSceneNodeFromNameEPKc>
  443890:	e59d4000 	ldr	r4, [sp]
  443894:	e3540000 	cmp	r4, #0	; 0x0
  443898:	0a000025 	beq	443934 <_ZN10Projectile4LoadERKN7Structs10ProjectileE+0x238>
  44389c:	e5943000 	ldr	r3, [r4]
  4438a0:	e3a01001 	mov	r1, #1	; 0x1
  4438a4:	e513000c 	ldr	r0, [r3, #-12]
  4438a8:	e2800004 	add	r0, r0, #4	; 0x4
  4438ac:	e0840000 	add	r0, r4, r0
  4438b0:	ebfd0ce2 	bl	386c40 <__aeabi_uwrite8+0x610>
  4438b4:	e59d5000 	ldr	r5, [sp]
  4438b8:	e3550000 	cmp	r5, #0	; 0x0
  4438bc:	0a00000f 	beq	443900 <_ZN10Projectile4LoadERKN7Structs10ProjectileE+0x204>
  4438c0:	e5953000 	ldr	r3, [r5]
  4438c4:	e3a01001 	mov	r1, #1	; 0x1
  4438c8:	e513700c 	ldr	r7, [r3, #-12]
  4438cc:	e0856007 	add	r6, r5, r7
  4438d0:	e2860004 	add	r0, r6, #4	; 0x4
  4438d4:	ebfd0ce7 	bl	386c78 <__aeabi_uwrite8+0x648>
  4438d8:	e3500000 	cmp	r0, #0	; 0x0
  4438dc:	1a000007 	bne	443900 <_ZN10Projectile4LoadERKN7Structs10ProjectileE+0x204>
  4438e0:	e1a00006 	mov	r0, r6
  4438e4:	e7953007 	ldr	r3, [r5, r7]
  4438e8:	e1a0e00f 	mov	lr, pc
  4438ec:	e593f008 	ldr	pc, [r3, #8]
  4438f0:	e7953007 	ldr	r3, [r5, r7]
  4438f4:	e1a00006 	mov	r0, r6
  4438f8:	e1a0e00f 	mov	lr, pc
  4438fc:	e593f004 	ldr	pc, [r3, #4]
  443900:	e1a00004 	mov	r0, r4
  443904:	e3a01001 	mov	r1, #1	; 0x1
  443908:	e5943000 	ldr	r3, [r4]
  44390c:	e1a0e00f 	mov	lr, pc
  443910:	e593f054 	ldr	pc, [r3, #84]
  443914:	e5943000 	ldr	r3, [r4]
  443918:	e3a01001 	mov	r1, #1	; 0x1
  44391c:	e513600c 	ldr	r6, [r3, #-12]
  443920:	e0845006 	add	r5, r4, r6
  443924:	e2850004 	add	r0, r5, #4	; 0x4
  443928:	ebfd0cd2 	bl	386c78 <__aeabi_uwrite8+0x648>
  44392c:	e3500000 	cmp	r0, #0	; 0x0
  443930:	0a000001 	beq	44393c <_ZN10Projectile4LoadERKN7Structs10ProjectileE+0x240>
  443934:	e28dd00c 	add	sp, sp, #12	; 0xc
  443938:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  44393c:	e1a00005 	mov	r0, r5
  443940:	e7943006 	ldr	r3, [r4, r6]
  443944:	e1a0e00f 	mov	lr, pc
  443948:	e593f008 	ldr	pc, [r3, #8]
  44394c:	e7943006 	ldr	r3, [r4, r6]
  443950:	e1a00005 	mov	r0, r5
  443954:	e1a0e00f 	mov	lr, pc
  443958:	e593f004 	ldr	pc, [r3, #4]
  44395c:	eafffff4 	b	443934 <_ZN10Projectile4LoadERKN7Structs10ProjectileE+0x238>
  443960:	e1a00005 	mov	r0, r5
  443964:	e28d1004 	add	r1, sp, #4	; 0x4
  443968:	e3a02000 	mov	r2, #0	; 0x0
  44396c:	ebff1b13 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  443970:	e594709c 	ldr	r7, [r4, #156]
  443974:	e1a05000 	mov	r5, r0
  443978:	eaffff96 	b	4437d8 <_ZN10Projectile4LoadERKN7Structs10ProjectileE+0xdc>
  44397c:	e59f00b8 	ldr	r0, [pc, #184]	; 443a3c <_ZN10Projectile4LoadERKN7Structs10ProjectileE+0x340>
  443980:	e3a010a6 	mov	r1, #166	; 0xa6
  443984:	e59f20b4 	ldr	r2, [pc, #180]	; 443a40 <_ZN10Projectile4LoadERKN7Structs10ProjectileE+0x344>
  443988:	e59f30b4 	ldr	r3, [pc, #180]	; 443a44 <_ZN10Projectile4LoadERKN7Structs10ProjectileE+0x348>
  44398c:	e08f0000 	add	r0, pc, r0
  443990:	e08f2002 	add	r2, pc, r2
  443994:	e08f3003 	add	r3, pc, r3
  443998:	ebfcb678 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  44399c:	e5941024 	ldr	r1, [r4, #36]
  4439a0:	eaffffb6 	b	443880 <_ZN10Projectile4LoadERKN7Structs10ProjectileE+0x184>
  4439a4:	e1a00005 	mov	r0, r5
  4439a8:	e5953000 	ldr	r3, [r5]
  4439ac:	e3a01000 	mov	r1, #0	; 0x0
  4439b0:	e1a0e00f 	mov	lr, pc
  4439b4:	e593f044 	ldr	pc, [r3, #68]
  4439b8:	e1a00005 	mov	r0, r5
  4439bc:	e5953000 	ldr	r3, [r5]
  4439c0:	e5951014 	ldr	r1, [r5, #20]
  4439c4:	e1a0e00f 	mov	lr, pc
  4439c8:	e593f010 	ldr	pc, [r3, #16]
  4439cc:	eaffffa6 	b	44386c <_ZN10Projectile4LoadERKN7Structs10ProjectileE+0x170>
  4439d0:	e2870008 	add	r0, r7, #8	; 0x8
  4439d4:	e3e01000 	mvn	r1, #0	; 0x0
  4439d8:	eb210140 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4439dc:	e3500000 	cmp	r0, #0	; 0x0
  4439e0:	caffff7f 	bgt	4437e4 <_ZN10Projectile4LoadERKN7Structs10ProjectileE+0xe8>
  4439e4:	e1a00007 	mov	r0, r7
  4439e8:	e3a01000 	mov	r1, #0	; 0x0
  4439ec:	ebfd2263 	bl	38c380 <_Z10CustomFreePvi>
  4439f0:	eaffff7b 	b	4437e4 <_ZN10Projectile4LoadERKN7Structs10ProjectileE+0xe8>
  4439f4:	e2850008 	add	r0, r5, #8	; 0x8
  4439f8:	e3a01001 	mov	r1, #1	; 0x1
  4439fc:	eb210180 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  443a00:	e594709c 	ldr	r7, [r4, #156]
  443a04:	eaffff72 	b	4437d4 <_ZN10Projectile4LoadERKN7Structs10ProjectileE+0xd8>
  443a08:	e2870008 	add	r0, r7, #8	; 0x8
  443a0c:	e3e01000 	mvn	r1, #0	; 0x0
  443a10:	eb210132 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  443a14:	e3500000 	cmp	r0, #0	; 0x0
  443a18:	caffff50 	bgt	443760 <_ZN10Projectile4LoadERKN7Structs10ProjectileE+0x64>
  443a1c:	e1a00007 	mov	r0, r7
  443a20:	e3a01000 	mov	r1, #0	; 0x0
  443a24:	ebfd2255 	bl	38c380 <_Z10CustomFreePvi>
  443a28:	eaffff4c 	b	443760 <_ZN10Projectile4LoadERKN7Structs10ProjectileE+0x64>
  443a2c:	00a45f44 	.word	0x00a45f44
  443a30:	008f30b8 	.word	0x008f30b8
  443a34:	008ff0c4 	.word	0x008ff0c4
  443a38:	008f3070 	.word	0x008f3070
  443a3c:	008e6408 	.word	0x008e6408
  443a40:	008f35e0 	.word	0x008f35e0
  443a44:	008e643c 	.word	0x008e643c

/* _ZN7MenuMgrD1Ev
 * MenuMgr::~MenuMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26768
 * Address: 0x005ba4d4  Size: 0x240
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26768
 * Status: analysis listing
 */

005ba4d4 <_ZN7MenuMgrD1Ev>:
  5ba4d4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5ba4d8:	e1a06000 	mov	r6, r0
  5ba4dc:	e24dd008 	sub	sp, sp, #8	; 0x8
  5ba4e0:	eb00010f 	bl	5ba924 <_ZN7MenuMgr6UnloadEv>
  5ba4e4:	e5963004 	ldr	r3, [r6, #4]
  5ba4e8:	e3530000 	cmp	r3, #0	; 0x0
  5ba4ec:	0a000003 	beq	5ba500 <_ZN7MenuMgrD1Ev+0x2c>
  5ba4f0:	e1a00003 	mov	r0, r3
  5ba4f4:	e5933000 	ldr	r3, [r3]
  5ba4f8:	e1a0e00f 	mov	lr, pc
  5ba4fc:	e593f004 	ldr	pc, [r3, #4]
  5ba500:	e59600fc 	ldr	r0, [r6, #252]
  5ba504:	e28650fc 	add	r5, r6, #252	; 0xfc
  5ba508:	e3a03000 	mov	r3, #0	; 0x0
  5ba50c:	e5863004 	str	r3, [r6, #4]
  5ba510:	e1500005 	cmp	r0, r5
  5ba514:	0a000005 	beq	5ba530 <_ZN7MenuMgrD1Ev+0x5c>
  5ba518:	e5904000 	ldr	r4, [r0]
  5ba51c:	e3a01000 	mov	r1, #0	; 0x0
  5ba520:	ebf74796 	bl	38c380 <_Z10CustomFreePvi>
  5ba524:	e1540005 	cmp	r4, r5
  5ba528:	e1a00004 	mov	r0, r4
  5ba52c:	1afffff9 	bne	5ba518 <_ZN7MenuMgrD1Ev+0x44>
  5ba530:	e59600a4 	ldr	r0, [r6, #164]
  5ba534:	e3500000 	cmp	r0, #0	; 0x0
  5ba538:	0a000001 	beq	5ba544 <_ZN7MenuMgrD1Ev+0x70>
  5ba53c:	e3a01000 	mov	r1, #0	; 0x0
  5ba540:	ebf7478e 	bl	38c380 <_Z10CustomFreePvi>
  5ba544:	e2860098 	add	r0, r6, #152	; 0x98
  5ba548:	ebf8e917 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5ba54c:	e2860090 	add	r0, r6, #144	; 0x90
  5ba550:	ebf8e915 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5ba554:	e286008c 	add	r0, r6, #140	; 0x8c
  5ba558:	ebf8e913 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5ba55c:	e5964088 	ldr	r4, [r6, #136]
  5ba560:	e3540000 	cmp	r4, #0	; 0x0
  5ba564:	0a00000b 	beq	5ba598 <_ZN7MenuMgrD1Ev+0xc4>
  5ba568:	e5943000 	ldr	r3, [r4]
  5ba56c:	e3530002 	cmp	r3, #2	; 0x2
  5ba570:	0a00005a 	beq	5ba6e0 <_ZN7MenuMgrD1Ev+0x20c>
  5ba574:	e1a00004 	mov	r0, r4
  5ba578:	e3a01001 	mov	r1, #1	; 0x1
  5ba57c:	ebf731bd 	bl	386c78 <__aeabi_uwrite8+0x648>
  5ba580:	e3500000 	cmp	r0, #0	; 0x0
  5ba584:	1a000003 	bne	5ba598 <_ZN7MenuMgrD1Ev+0xc4>
  5ba588:	e1a00004 	mov	r0, r4
  5ba58c:	eb06438c 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  5ba590:	e1a00004 	mov	r0, r4
  5ba594:	ebf74832 	bl	38c664 <_ZdlPv>
  5ba598:	e5964084 	ldr	r4, [r6, #132]
  5ba59c:	e3540000 	cmp	r4, #0	; 0x0
  5ba5a0:	0a00000b 	beq	5ba5d4 <_ZN7MenuMgrD1Ev+0x100>
  5ba5a4:	e5943000 	ldr	r3, [r4]
  5ba5a8:	e3530002 	cmp	r3, #2	; 0x2
  5ba5ac:	0a000048 	beq	5ba6d4 <_ZN7MenuMgrD1Ev+0x200>
  5ba5b0:	e1a00004 	mov	r0, r4
  5ba5b4:	e3a01001 	mov	r1, #1	; 0x1
  5ba5b8:	ebf731ae 	bl	386c78 <__aeabi_uwrite8+0x648>
  5ba5bc:	e3500000 	cmp	r0, #0	; 0x0
  5ba5c0:	1a000003 	bne	5ba5d4 <_ZN7MenuMgrD1Ev+0x100>
  5ba5c4:	e1a00004 	mov	r0, r4
  5ba5c8:	eb06437d 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  5ba5cc:	e1a00004 	mov	r0, r4
  5ba5d0:	ebf74823 	bl	38c664 <_ZdlPv>
  5ba5d4:	e5960080 	ldr	r0, [r6, #128]
  5ba5d8:	e3500000 	cmp	r0, #0	; 0x0
  5ba5dc:	0a000000 	beq	5ba5e4 <_ZN7MenuMgrD1Ev+0x110>
  5ba5e0:	ebf73bfd 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5ba5e4:	e5965074 	ldr	r5, [r6, #116]
  5ba5e8:	e5967078 	ldr	r7, [r6, #120]
  5ba5ec:	e1550007 	cmp	r5, r7
  5ba5f0:	0a00001e 	beq	5ba670 <_ZN7MenuMgrD1Ev+0x19c>
  5ba5f4:	e28d8004 	add	r8, sp, #4	; 0x4
  5ba5f8:	ea000004 	b	5ba610 <_ZN7MenuMgrD1Ev+0x13c>
  5ba5fc:	e5943000 	ldr	r3, [r4]
  5ba600:	e1a0e00f 	mov	lr, pc
  5ba604:	e593f004 	ldr	pc, [r3, #4]
  5ba608:	e1570005 	cmp	r7, r5
  5ba60c:	0a000017 	beq	5ba670 <_ZN7MenuMgrD1Ev+0x19c>
  5ba610:	e4954004 	ldr	r4, [r5], #4
  5ba614:	e3a01001 	mov	r1, #1	; 0x1
  5ba618:	e3540000 	cmp	r4, #0	; 0x0
  5ba61c:	e2840004 	add	r0, r4, #4	; 0x4
  5ba620:	0afffff8 	beq	5ba608 <_ZN7MenuMgrD1Ev+0x134>
  5ba624:	ebf73193 	bl	386c78 <__aeabi_uwrite8+0x648>
  5ba628:	e3500000 	cmp	r0, #0	; 0x0
  5ba62c:	e1a00004 	mov	r0, r4
  5ba630:	0afffff1 	beq	5ba5fc <_ZN7MenuMgrD1Ev+0x128>
  5ba634:	e5941004 	ldr	r1, [r4, #4]
  5ba638:	e3510001 	cmp	r1, #1	; 0x1
  5ba63c:	1afffff1 	bne	5ba608 <_ZN7MenuMgrD1Ev+0x134>
  5ba640:	e5943050 	ldr	r3, [r4, #80]
  5ba644:	e3530000 	cmp	r3, #0	; 0x0
  5ba648:	e2830004 	add	r0, r3, #4	; 0x4
  5ba64c:	e58d3004 	str	r3, [sp, #4]
  5ba650:	0a000000 	beq	5ba658 <_ZN7MenuMgrD1Ev+0x184>
  5ba654:	ebf73179 	bl	386c40 <__aeabi_uwrite8+0x610>
  5ba658:	e1a00004 	mov	r0, r4
  5ba65c:	eb0694b7 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  5ba660:	e1a00008 	mov	r0, r8
  5ba664:	ebf8e8d0 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5ba668:	e1570005 	cmp	r7, r5
  5ba66c:	1affffe7 	bne	5ba610 <_ZN7MenuMgrD1Ev+0x13c>
  5ba670:	e5960074 	ldr	r0, [r6, #116]
  5ba674:	e3500000 	cmp	r0, #0	; 0x0
  5ba678:	0a000001 	beq	5ba684 <_ZN7MenuMgrD1Ev+0x1b0>
  5ba67c:	e3a01000 	mov	r1, #0	; 0x0
  5ba680:	ebf7473e 	bl	38c380 <_Z10CustomFreePvi>
  5ba684:	e5964064 	ldr	r4, [r6, #100]
  5ba688:	e5967068 	ldr	r7, [r6, #104]
  5ba68c:	e1540007 	cmp	r4, r7
  5ba690:	0a000007 	beq	5ba6b4 <_ZN7MenuMgrD1Ev+0x1e0>
  5ba694:	e59f3074 	ldr	r3, [pc, #116]	; 5ba710 <_ZN7MenuMgrD1Ev+0x23c>
  5ba698:	e79f8003 	ldr	r8, [pc, r3]
  5ba69c:	e4945004 	ldr	r5, [r4], #4
  5ba6a0:	e245500c 	sub	r5, r5, #12	; 0xc
  5ba6a4:	e1580005 	cmp	r8, r5
  5ba6a8:	1a00000f 	bne	5ba6ec <_ZN7MenuMgrD1Ev+0x218>
  5ba6ac:	e1570004 	cmp	r7, r4
  5ba6b0:	1afffff9 	bne	5ba69c <_ZN7MenuMgrD1Ev+0x1c8>
  5ba6b4:	e5960064 	ldr	r0, [r6, #100]
  5ba6b8:	e3500000 	cmp	r0, #0	; 0x0
  5ba6bc:	0a000001 	beq	5ba6c8 <_ZN7MenuMgrD1Ev+0x1f4>
  5ba6c0:	e3a01000 	mov	r1, #0	; 0x0
  5ba6c4:	ebf7472d 	bl	38c380 <_Z10CustomFreePvi>
  5ba6c8:	e1a00006 	mov	r0, r6
  5ba6cc:	e28dd008 	add	sp, sp, #8	; 0x8
  5ba6d0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5ba6d4:	e1a00004 	mov	r0, r4
  5ba6d8:	eb0649c4 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  5ba6dc:	eaffffb3 	b	5ba5b0 <_ZN7MenuMgrD1Ev+0xdc>
  5ba6e0:	e1a00004 	mov	r0, r4
  5ba6e4:	eb0649c1 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  5ba6e8:	eaffffa1 	b	5ba574 <_ZN7MenuMgrD1Ev+0xa0>
  5ba6ec:	e3e01000 	mvn	r1, #0	; 0x0
  5ba6f0:	e2850008 	add	r0, r5, #8	; 0x8
  5ba6f4:	eb1b25f9 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5ba6f8:	e3500000 	cmp	r0, #0	; 0x0
  5ba6fc:	caffffea 	bgt	5ba6ac <_ZN7MenuMgrD1Ev+0x1d8>
  5ba700:	e1a00005 	mov	r0, r5
  5ba704:	e3a01000 	mov	r1, #0	; 0x0
  5ba708:	ebf7471c 	bl	38c380 <_Z10CustomFreePvi>
  5ba70c:	eaffffe6 	b	5ba6ac <_ZN7MenuMgrD1Ev+0x1d8>
  5ba710:	008cefc4 	.word	0x008cefc4

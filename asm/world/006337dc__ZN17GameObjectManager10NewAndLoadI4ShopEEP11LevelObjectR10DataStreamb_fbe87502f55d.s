/* _ZN17GameObjectManager10NewAndLoadI4ShopEEP11LevelObjectR10DataStreamb
 * LevelObject* GameObjectManager::NewAndLoad<Shop>(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22094
 * Address: 0x006337dc  Size: 0x330
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 22094
 * Status: analysis listing
 */

006337dc <_ZN17GameObjectManager10NewAndLoadI4ShopEEP11LevelObjectR10DataStreamb>:
  6337dc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  6337e0:	e59f631c 	ldr	r6, [pc, #796]	; 633b04 <_ZN17GameObjectManager10NewAndLoadI4ShopEEP11LevelObjectR10DataStreamb+0x328>
  6337e4:	e59f731c 	ldr	r7, [pc, #796]	; 633b08 <_ZN17GameObjectManager10NewAndLoadI4ShopEEP11LevelObjectR10DataStreamb+0x32c>
  6337e8:	e24dd084 	sub	sp, sp, #132	; 0x84
  6337ec:	e08f6006 	add	r6, pc, r6
  6337f0:	e1a04000 	mov	r4, r0
  6337f4:	e3a0a000 	mov	sl, #0	; 0x0
  6337f8:	e1a08001 	mov	r8, r1
  6337fc:	e7963007 	ldr	r3, [r6, r7]
  633800:	e28d5080 	add	r5, sp, #128	; 0x80
  633804:	e58da00c 	str	sl, [sp, #12]
  633808:	e283300c 	add	r3, r3, #12	; 0xc
  63380c:	e58da010 	str	sl, [sp, #16]
  633810:	e58d3034 	str	r3, [sp, #52]
  633814:	e58d3004 	str	r3, [sp, #4]
  633818:	e58d3028 	str	r3, [sp, #40]
  63381c:	e58d3030 	str	r3, [sp, #48]
  633820:	e58da014 	str	sl, [sp, #20]
  633824:	ebfc06ef 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  633828:	e5250080 	str	r0, [r5, #-128]!
  63382c:	e1a00004 	mov	r0, r4
  633830:	e2851004 	add	r1, r5, #4	; 0x4
  633834:	ebfc0786 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  633838:	e1a00004 	mov	r0, r4
  63383c:	ebfc06e9 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  633840:	e58d0008 	str	r0, [sp, #8]
  633844:	e1a00004 	mov	r0, r4
  633848:	ebfc06e6 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  63384c:	e59d1010 	ldr	r1, [sp, #16]
  633850:	e59d900c 	ldr	r9, [sp, #12]
  633854:	e58da07c 	str	sl, [sp, #124]
  633858:	e0692001 	rsb	r2, r9, r1
  63385c:	e1a02142 	asr	r2, r2, #2
  633860:	e1500002 	cmp	r0, r2
  633864:	2a00007b 	bcs	633a58 <_ZN17GameObjectManager10NewAndLoadI4ShopEEP11LevelObjectR10DataStreamb+0x27c>
  633868:	e0890100 	add	r0, r9, r0, lsl #2
  63386c:	e58d0010 	str	r0, [sp, #16]
  633870:	e0690000 	rsb	r0, r9, r0
  633874:	e1b00120 	lsrs	r0, r0, #2
  633878:	13a0b000 	movne	fp, #0	; 0x0
  63387c:	11a0a00b 	movne	sl, fp
  633880:	0a000009 	beq	6338ac <_ZN17GameObjectManager10NewAndLoadI4ShopEEP11LevelObjectR10DataStreamb+0xd0>
  633884:	e1a00004 	mov	r0, r4
  633888:	e28aa001 	add	sl, sl, #1	; 0x1
  63388c:	ebfc06d5 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  633890:	e789010b 	str	r0, [r9, fp, lsl #2]
  633894:	e1a0b00a 	mov	fp, sl
  633898:	e59d900c 	ldr	r9, [sp, #12]
  63389c:	e59d3010 	ldr	r3, [sp, #16]
  6338a0:	e0693003 	rsb	r3, r9, r3
  6338a4:	e15a0143 	cmp	sl, r3, asr #2
  6338a8:	3afffff5 	bcc	633884 <_ZN17GameObjectManager10NewAndLoadI4ShopEEP11LevelObjectR10DataStreamb+0xa8>
  6338ac:	e1a00004 	mov	r0, r4
  6338b0:	ebfc06cc 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  6338b4:	e58d0018 	str	r0, [sp, #24]
  6338b8:	e1a00004 	mov	r0, r4
  6338bc:	ebfc06c9 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  6338c0:	e58d001c 	str	r0, [sp, #28]
  6338c4:	e1a00004 	mov	r0, r4
  6338c8:	ebfc06c6 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  6338cc:	e58d0020 	str	r0, [sp, #32]
  6338d0:	e1a00004 	mov	r0, r4
  6338d4:	ebfc069e 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  6338d8:	e2851028 	add	r1, r5, #40	; 0x28
  6338dc:	e5cd0024 	strb	r0, [sp, #36]
  6338e0:	e1a00004 	mov	r0, r4
  6338e4:	ebfc075a 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6338e8:	e1a00004 	mov	r0, r4
  6338ec:	ebfc06bd 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  6338f0:	e2851030 	add	r1, r5, #48	; 0x30
  6338f4:	e58d002c 	str	r0, [sp, #44]
  6338f8:	e1a00004 	mov	r0, r4
  6338fc:	ebfc0754 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  633900:	e2851034 	add	r1, r5, #52	; 0x34
  633904:	e1a00004 	mov	r0, r4
  633908:	ebfc0751 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  63390c:	e1a00004 	mov	r0, r4
  633910:	ebfc06b4 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  633914:	e58d0038 	str	r0, [sp, #56]
  633918:	e1a00004 	mov	r0, r4
  63391c:	ebfc06b1 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  633920:	e58d003c 	str	r0, [sp, #60]
  633924:	e1a00004 	mov	r0, r4
  633928:	ebfc06ae 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  63392c:	e58d0040 	str	r0, [sp, #64]
  633930:	e1a00004 	mov	r0, r4
  633934:	ebfc06ab 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  633938:	e58d0044 	str	r0, [sp, #68]
  63393c:	e1a00004 	mov	r0, r4
  633940:	ebfc06a8 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  633944:	e58d0048 	str	r0, [sp, #72]
  633948:	e1a00004 	mov	r0, r4
  63394c:	ebfc06a5 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  633950:	e58d004c 	str	r0, [sp, #76]
  633954:	e1a00004 	mov	r0, r4
  633958:	ebfc06a2 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  63395c:	e58d0050 	str	r0, [sp, #80]
  633960:	e1a00004 	mov	r0, r4
  633964:	ebfc069f 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  633968:	e58d0054 	str	r0, [sp, #84]
  63396c:	e1a00004 	mov	r0, r4
  633970:	ebfc069c 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  633974:	e58d0058 	str	r0, [sp, #88]
  633978:	e1a00004 	mov	r0, r4
  63397c:	ebfc0699 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  633980:	e58d005c 	str	r0, [sp, #92]
  633984:	e1a00004 	mov	r0, r4
  633988:	ebfc0696 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  63398c:	e58d0060 	str	r0, [sp, #96]
  633990:	e1a00004 	mov	r0, r4
  633994:	ebfc0693 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  633998:	e58d0064 	str	r0, [sp, #100]
  63399c:	e1a00004 	mov	r0, r4
  6339a0:	ebfc0690 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  6339a4:	e58d0068 	str	r0, [sp, #104]
  6339a8:	e1a00004 	mov	r0, r4
  6339ac:	ebfc0668 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  6339b0:	e5cd006c 	strb	r0, [sp, #108]
  6339b4:	e1a00004 	mov	r0, r4
  6339b8:	ebfc0665 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  6339bc:	e5cd006d 	strb	r0, [sp, #109]
  6339c0:	e1a00004 	mov	r0, r4
  6339c4:	ebfc0687 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  6339c8:	e58d0070 	str	r0, [sp, #112]
  6339cc:	e1a00004 	mov	r0, r4
  6339d0:	ebfc0684 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  6339d4:	e58d0074 	str	r0, [sp, #116]
  6339d8:	e1a00004 	mov	r0, r4
  6339dc:	ebfc065c 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  6339e0:	e1a01008 	mov	r1, r8
  6339e4:	e5cd0078 	strb	r0, [sp, #120]
  6339e8:	e1a0000d 	mov	r0, sp
  6339ec:	ebffefa7 	bl	62f890 <_ZN4Shop10NewAndLoadERKN7Structs14CheckpointShopEb>
  6339f0:	e59d5034 	ldr	r5, [sp, #52]
  6339f4:	e7964007 	ldr	r4, [r6, r7]
  6339f8:	e245500c 	sub	r5, r5, #12	; 0xc
  6339fc:	e1550004 	cmp	r5, r4
  633a00:	e1a08000 	mov	r8, r0
  633a04:	1a00001a 	bne	633a74 <_ZN17GameObjectManager10NewAndLoadI4ShopEEP11LevelObjectR10DataStreamb+0x298>
  633a08:	e59d5030 	ldr	r5, [sp, #48]
  633a0c:	e245500c 	sub	r5, r5, #12	; 0xc
  633a10:	e1540005 	cmp	r4, r5
  633a14:	1a000031 	bne	633ae0 <_ZN17GameObjectManager10NewAndLoadI4ShopEEP11LevelObjectR10DataStreamb+0x304>
  633a18:	e59d5028 	ldr	r5, [sp, #40]
  633a1c:	e245500c 	sub	r5, r5, #12	; 0xc
  633a20:	e1540005 	cmp	r4, r5
  633a24:	1a000024 	bne	633abc <_ZN17GameObjectManager10NewAndLoadI4ShopEEP11LevelObjectR10DataStreamb+0x2e0>
  633a28:	e59d000c 	ldr	r0, [sp, #12]
  633a2c:	e3500000 	cmp	r0, #0	; 0x0
  633a30:	0a000001 	beq	633a3c <_ZN17GameObjectManager10NewAndLoadI4ShopEEP11LevelObjectR10DataStreamb+0x260>
  633a34:	e3a01000 	mov	r1, #0	; 0x0
  633a38:	ebf56250 	bl	38c380 <_Z10CustomFreePvi>
  633a3c:	e59d5004 	ldr	r5, [sp, #4]
  633a40:	e245500c 	sub	r5, r5, #12	; 0xc
  633a44:	e1540005 	cmp	r4, r5
  633a48:	1a000012 	bne	633a98 <_ZN17GameObjectManager10NewAndLoadI4ShopEEP11LevelObjectR10DataStreamb+0x2bc>
  633a4c:	e1a00008 	mov	r0, r8
  633a50:	e28dd084 	add	sp, sp, #132	; 0x84
  633a54:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  633a58:	e0622000 	rsb	r2, r2, r0
  633a5c:	e28d307c 	add	r3, sp, #124	; 0x7c
  633a60:	e285000c 	add	r0, r5, #12	; 0xc
  633a64:	ebf8806f 	bl	453c28 <_ZNSt6vectorIi13GameAllocatorIiEE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPiS2_EEjRKi>
  633a68:	e59d0010 	ldr	r0, [sp, #16]
  633a6c:	e59d900c 	ldr	r9, [sp, #12]
  633a70:	eaffff7e 	b	633870 <_ZN17GameObjectManager10NewAndLoadI4ShopEEP11LevelObjectR10DataStreamb+0x94>
  633a74:	e2850008 	add	r0, r5, #8	; 0x8
  633a78:	e3e01000 	mvn	r1, #0	; 0x0
  633a7c:	eb194117 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  633a80:	e3500000 	cmp	r0, #0	; 0x0
  633a84:	caffffdf 	bgt	633a08 <_ZN17GameObjectManager10NewAndLoadI4ShopEEP11LevelObjectR10DataStreamb+0x22c>
  633a88:	e1a00005 	mov	r0, r5
  633a8c:	e3a01000 	mov	r1, #0	; 0x0
  633a90:	ebf5623a 	bl	38c380 <_Z10CustomFreePvi>
  633a94:	eaffffdb 	b	633a08 <_ZN17GameObjectManager10NewAndLoadI4ShopEEP11LevelObjectR10DataStreamb+0x22c>
  633a98:	e2850008 	add	r0, r5, #8	; 0x8
  633a9c:	e3e01000 	mvn	r1, #0	; 0x0
  633aa0:	eb19410e 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  633aa4:	e3500000 	cmp	r0, #0	; 0x0
  633aa8:	caffffe7 	bgt	633a4c <_ZN17GameObjectManager10NewAndLoadI4ShopEEP11LevelObjectR10DataStreamb+0x270>
  633aac:	e1a00005 	mov	r0, r5
  633ab0:	e3a01000 	mov	r1, #0	; 0x0
  633ab4:	ebf56231 	bl	38c380 <_Z10CustomFreePvi>
  633ab8:	eaffffe3 	b	633a4c <_ZN17GameObjectManager10NewAndLoadI4ShopEEP11LevelObjectR10DataStreamb+0x270>
  633abc:	e2850008 	add	r0, r5, #8	; 0x8
  633ac0:	e3e01000 	mvn	r1, #0	; 0x0
  633ac4:	eb194105 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  633ac8:	e3500000 	cmp	r0, #0	; 0x0
  633acc:	caffffd5 	bgt	633a28 <_ZN17GameObjectManager10NewAndLoadI4ShopEEP11LevelObjectR10DataStreamb+0x24c>
  633ad0:	e1a00005 	mov	r0, r5
  633ad4:	e3a01000 	mov	r1, #0	; 0x0
  633ad8:	ebf56228 	bl	38c380 <_Z10CustomFreePvi>
  633adc:	eaffffd1 	b	633a28 <_ZN17GameObjectManager10NewAndLoadI4ShopEEP11LevelObjectR10DataStreamb+0x24c>
  633ae0:	e2850008 	add	r0, r5, #8	; 0x8
  633ae4:	e3e01000 	mvn	r1, #0	; 0x0
  633ae8:	eb1940fc 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  633aec:	e3500000 	cmp	r0, #0	; 0x0
  633af0:	caffffc8 	bgt	633a18 <_ZN17GameObjectManager10NewAndLoadI4ShopEEP11LevelObjectR10DataStreamb+0x23c>
  633af4:	e1a00005 	mov	r0, r5
  633af8:	e3a01000 	mov	r1, #0	; 0x0
  633afc:	ebf5621f 	bl	38c380 <_Z10CustomFreePvi>
  633b00:	eaffffc4 	b	633a18 <_ZN17GameObjectManager10NewAndLoadI4ShopEEP11LevelObjectR10DataStreamb+0x23c>
  633b04:	00851cb8 	.word	0x00851cb8
  633b08:	000041b8 	.word	0x000041b8

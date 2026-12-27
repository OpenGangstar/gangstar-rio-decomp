/* _ZN9WorldPartD1Ev
 * WorldPart::~WorldPart()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33591
 * Address: 0x003ea820  Size: 0x310
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:WorldPart
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33591
 * Status: analysis listing
 */

003ea820 <_ZN9WorldPartD1Ev>:
  3ea820:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3ea824:	e59f52ec 	ldr	r5, [pc, #748]	; 3eab18 <_ZN9WorldPartD1Ev+0x2f8>
  3ea828:	e59f22ec 	ldr	r2, [pc, #748]	; 3eab1c <_ZN9WorldPartD1Ev+0x2fc>
  3ea82c:	e1a03000 	mov	r3, r0
  3ea830:	e08f5005 	add	r5, pc, r5
  3ea834:	e1a04000 	mov	r4, r0
  3ea838:	e7952002 	ldr	r2, [r5, r2]
  3ea83c:	e2822008 	add	r2, r2, #8	; 0x8
  3ea840:	e48320ec 	str	r2, [r3], #236
  3ea844:	e59000ec 	ldr	r0, [r0, #236]
  3ea848:	e3500000 	cmp	r0, #0	; 0x0
  3ea84c:	0a00000a 	beq	3ea87c <_ZN9WorldPartD1Ev+0x5c>
  3ea850:	e5937024 	ldr	r7, [r3, #36]
  3ea854:	e5936014 	ldr	r6, [r3, #20]
  3ea858:	e2877004 	add	r7, r7, #4	; 0x4
  3ea85c:	e1560007 	cmp	r6, r7
  3ea860:	2a000004 	bcs	3ea878 <_ZN9WorldPartD1Ev+0x58>
  3ea864:	e4960004 	ldr	r0, [r6], #4
  3ea868:	ebfe877d 	bl	38c664 <_ZdlPv>
  3ea86c:	e1570006 	cmp	r7, r6
  3ea870:	8afffffb 	bhi	3ea864 <_ZN9WorldPartD1Ev+0x44>
  3ea874:	e59400ec 	ldr	r0, [r4, #236]
  3ea878:	ebfe8779 	bl	38c664 <_ZdlPv>
  3ea87c:	e59400c4 	ldr	r0, [r4, #196]
  3ea880:	e28430c4 	add	r3, r4, #196	; 0xc4
  3ea884:	e3500000 	cmp	r0, #0	; 0x0
  3ea888:	0a00000a 	beq	3ea8b8 <_ZN9WorldPartD1Ev+0x98>
  3ea88c:	e5937024 	ldr	r7, [r3, #36]
  3ea890:	e5936014 	ldr	r6, [r3, #20]
  3ea894:	e2877004 	add	r7, r7, #4	; 0x4
  3ea898:	e1560007 	cmp	r6, r7
  3ea89c:	2a000004 	bcs	3ea8b4 <_ZN9WorldPartD1Ev+0x94>
  3ea8a0:	e4960004 	ldr	r0, [r6], #4
  3ea8a4:	ebfe876e 	bl	38c664 <_ZdlPv>
  3ea8a8:	e1570006 	cmp	r7, r6
  3ea8ac:	8afffffb 	bhi	3ea8a0 <_ZN9WorldPartD1Ev+0x80>
  3ea8b0:	e59400c4 	ldr	r0, [r4, #196]
  3ea8b4:	ebfe876a 	bl	38c664 <_ZdlPv>
  3ea8b8:	e594009c 	ldr	r0, [r4, #156]
  3ea8bc:	e284309c 	add	r3, r4, #156	; 0x9c
  3ea8c0:	e3500000 	cmp	r0, #0	; 0x0
  3ea8c4:	0a00000a 	beq	3ea8f4 <_ZN9WorldPartD1Ev+0xd4>
  3ea8c8:	e5937024 	ldr	r7, [r3, #36]
  3ea8cc:	e5936014 	ldr	r6, [r3, #20]
  3ea8d0:	e2877004 	add	r7, r7, #4	; 0x4
  3ea8d4:	e1560007 	cmp	r6, r7
  3ea8d8:	2a000004 	bcs	3ea8f0 <_ZN9WorldPartD1Ev+0xd0>
  3ea8dc:	e4960004 	ldr	r0, [r6], #4
  3ea8e0:	ebfe875f 	bl	38c664 <_ZdlPv>
  3ea8e4:	e1570006 	cmp	r7, r6
  3ea8e8:	8afffffb 	bhi	3ea8dc <_ZN9WorldPartD1Ev+0xbc>
  3ea8ec:	e594009c 	ldr	r0, [r4, #156]
  3ea8f0:	ebfe875b 	bl	38c664 <_ZdlPv>
  3ea8f4:	e5940074 	ldr	r0, [r4, #116]
  3ea8f8:	e2843074 	add	r3, r4, #116	; 0x74
  3ea8fc:	e3500000 	cmp	r0, #0	; 0x0
  3ea900:	0a00000a 	beq	3ea930 <_ZN9WorldPartD1Ev+0x110>
  3ea904:	e5937024 	ldr	r7, [r3, #36]
  3ea908:	e5936014 	ldr	r6, [r3, #20]
  3ea90c:	e2877004 	add	r7, r7, #4	; 0x4
  3ea910:	e1560007 	cmp	r6, r7
  3ea914:	2a000004 	bcs	3ea92c <_ZN9WorldPartD1Ev+0x10c>
  3ea918:	e4960004 	ldr	r0, [r6], #4
  3ea91c:	ebfe8750 	bl	38c664 <_ZdlPv>
  3ea920:	e1570006 	cmp	r7, r6
  3ea924:	8afffffb 	bhi	3ea918 <_ZN9WorldPartD1Ev+0xf8>
  3ea928:	e5940074 	ldr	r0, [r4, #116]
  3ea92c:	ebfe874c 	bl	38c664 <_ZdlPv>
  3ea930:	e284005c 	add	r0, r4, #92	; 0x5c
  3ea934:	e5941064 	ldr	r1, [r4, #100]
  3ea938:	eb007c7f 	bl	409b3c <_ZNSt8_Rb_treeIP11SSegmentExtS1_St9_IdentityIS1_ESt4lessIS1_ESaIS1_EE8_M_eraseEPSt13_Rb_tree_nodeIS1_E>
  3ea93c:	e59f31dc 	ldr	r3, [pc, #476]	; 3eab20 <_ZN9WorldPartD1Ev+0x300>
  3ea940:	e5946058 	ldr	r6, [r4, #88]
  3ea944:	e7957003 	ldr	r7, [r5, r3]
  3ea948:	e246600c 	sub	r6, r6, #12	; 0xc
  3ea94c:	e1560007 	cmp	r6, r7
  3ea950:	1a000043 	bne	3eaa64 <_ZN9WorldPartD1Ev+0x244>
  3ea954:	e59f31c8 	ldr	r3, [pc, #456]	; 3eab24 <_ZN9WorldPartD1Ev+0x304>
  3ea958:	e2840034 	add	r0, r4, #52	; 0x34
  3ea95c:	e7953003 	ldr	r3, [r5, r3]
  3ea960:	e2833008 	add	r3, r3, #8	; 0x8
  3ea964:	e5843040 	str	r3, [r4, #64]
  3ea968:	e584304c 	str	r3, [r4, #76]
  3ea96c:	eb002f2d 	bl	3f6628 <_ZNSt6vectorIN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEENS2_4core10SAllocatorIS5_LNS2_6memory13E_MEMORY_HINTE0EEEED1Ev>
  3ea970:	e59f31b0 	ldr	r3, [pc, #432]	; 3eab28 <_ZN9WorldPartD1Ev+0x308>
  3ea974:	e1a00004 	mov	r0, r4
  3ea978:	e7953003 	ldr	r3, [r5, r3]
  3ea97c:	e2833008 	add	r3, r3, #8	; 0x8
  3ea980:	e5a03030 	str	r3, [r0, #48]!
  3ea984:	eb108f74 	bl	80e75c <_ZN6glitch7collada15CColladaFactoryD2Ev>
  3ea988:	e594302c 	ldr	r3, [r4, #44]
  3ea98c:	e3530000 	cmp	r3, #0	; 0x0
  3ea990:	0a000003 	beq	3ea9a4 <_ZN9WorldPartD1Ev+0x184>
  3ea994:	e1a00003 	mov	r0, r3
  3ea998:	e5933000 	ldr	r3, [r3]
  3ea99c:	e1a0e00f 	mov	lr, pc
  3ea9a0:	e593f004 	ldr	pc, [r3, #4]
  3ea9a4:	e5943028 	ldr	r3, [r4, #40]
  3ea9a8:	e3530000 	cmp	r3, #0	; 0x0
  3ea9ac:	0a000003 	beq	3ea9c0 <_ZN9WorldPartD1Ev+0x1a0>
  3ea9b0:	e1a00003 	mov	r0, r3
  3ea9b4:	e5933000 	ldr	r3, [r3]
  3ea9b8:	e1a0e00f 	mov	lr, pc
  3ea9bc:	e593f004 	ldr	pc, [r3, #4]
  3ea9c0:	e5943024 	ldr	r3, [r4, #36]
  3ea9c4:	e3530000 	cmp	r3, #0	; 0x0
  3ea9c8:	0a000003 	beq	3ea9dc <_ZN9WorldPartD1Ev+0x1bc>
  3ea9cc:	e5932000 	ldr	r2, [r3]
  3ea9d0:	e512000c 	ldr	r0, [r2, #-12]
  3ea9d4:	e0830000 	add	r0, r3, r0
  3ea9d8:	ebfe7aff 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3ea9dc:	e5940020 	ldr	r0, [r4, #32]
  3ea9e0:	e3500000 	cmp	r0, #0	; 0x0
  3ea9e4:	0a000000 	beq	3ea9ec <_ZN9WorldPartD1Ev+0x1cc>
  3ea9e8:	ebfe7afb 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3ea9ec:	e594301c 	ldr	r3, [r4, #28]
  3ea9f0:	e3530000 	cmp	r3, #0	; 0x0
  3ea9f4:	0a000003 	beq	3eaa08 <_ZN9WorldPartD1Ev+0x1e8>
  3ea9f8:	e1a00003 	mov	r0, r3
  3ea9fc:	e5933000 	ldr	r3, [r3]
  3eaa00:	e1a0e00f 	mov	lr, pc
  3eaa04:	e593f004 	ldr	pc, [r3, #4]
  3eaa08:	e59f311c 	ldr	r3, [pc, #284]	; 3eab2c <_ZN9WorldPartD1Ev+0x30c>
  3eaa0c:	e1a06004 	mov	r6, r4
  3eaa10:	e7953003 	ldr	r3, [r5, r3]
  3eaa14:	e2833008 	add	r3, r3, #8	; 0x8
  3eaa18:	e4863004 	str	r3, [r6], #4
  3eaa1c:	e5965014 	ldr	r5, [r6, #20]
  3eaa20:	e245500c 	sub	r5, r5, #12	; 0xc
  3eaa24:	e1570005 	cmp	r7, r5
  3eaa28:	1a000031 	bne	3eaaf4 <_ZN9WorldPartD1Ev+0x2d4>
  3eaa2c:	e596500c 	ldr	r5, [r6, #12]
  3eaa30:	e245500c 	sub	r5, r5, #12	; 0xc
  3eaa34:	e1570005 	cmp	r7, r5
  3eaa38:	1a000024 	bne	3eaad0 <_ZN9WorldPartD1Ev+0x2b0>
  3eaa3c:	e5965008 	ldr	r5, [r6, #8]
  3eaa40:	e245500c 	sub	r5, r5, #12	; 0xc
  3eaa44:	e1570005 	cmp	r7, r5
  3eaa48:	1a000017 	bne	3eaaac <_ZN9WorldPartD1Ev+0x28c>
  3eaa4c:	e5965004 	ldr	r5, [r6, #4]
  3eaa50:	e245500c 	sub	r5, r5, #12	; 0xc
  3eaa54:	e1570005 	cmp	r7, r5
  3eaa58:	1a00000a 	bne	3eaa88 <_ZN9WorldPartD1Ev+0x268>
  3eaa5c:	e1a00004 	mov	r0, r4
  3eaa60:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3eaa64:	e2860008 	add	r0, r6, #8	; 0x8
  3eaa68:	e3e01000 	mvn	r1, #0	; 0x0
  3eaa6c:	eb22651b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3eaa70:	e3500000 	cmp	r0, #0	; 0x0
  3eaa74:	caffffb6 	bgt	3ea954 <_ZN9WorldPartD1Ev+0x134>
  3eaa78:	e1a00006 	mov	r0, r6
  3eaa7c:	e3a01000 	mov	r1, #0	; 0x0
  3eaa80:	ebfe863e 	bl	38c380 <_Z10CustomFreePvi>
  3eaa84:	eaffffb2 	b	3ea954 <_ZN9WorldPartD1Ev+0x134>
  3eaa88:	e2850008 	add	r0, r5, #8	; 0x8
  3eaa8c:	e3e01000 	mvn	r1, #0	; 0x0
  3eaa90:	eb226512 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3eaa94:	e3500000 	cmp	r0, #0	; 0x0
  3eaa98:	caffffef 	bgt	3eaa5c <_ZN9WorldPartD1Ev+0x23c>
  3eaa9c:	e1a00005 	mov	r0, r5
  3eaaa0:	e3a01000 	mov	r1, #0	; 0x0
  3eaaa4:	ebfe8635 	bl	38c380 <_Z10CustomFreePvi>
  3eaaa8:	eaffffeb 	b	3eaa5c <_ZN9WorldPartD1Ev+0x23c>
  3eaaac:	e2850008 	add	r0, r5, #8	; 0x8
  3eaab0:	e3e01000 	mvn	r1, #0	; 0x0
  3eaab4:	eb226509 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3eaab8:	e3500000 	cmp	r0, #0	; 0x0
  3eaabc:	caffffe2 	bgt	3eaa4c <_ZN9WorldPartD1Ev+0x22c>
  3eaac0:	e1a00005 	mov	r0, r5
  3eaac4:	e3a01000 	mov	r1, #0	; 0x0
  3eaac8:	ebfe862c 	bl	38c380 <_Z10CustomFreePvi>
  3eaacc:	eaffffde 	b	3eaa4c <_ZN9WorldPartD1Ev+0x22c>
  3eaad0:	e2850008 	add	r0, r5, #8	; 0x8
  3eaad4:	e3e01000 	mvn	r1, #0	; 0x0
  3eaad8:	eb226500 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3eaadc:	e3500000 	cmp	r0, #0	; 0x0
  3eaae0:	caffffd5 	bgt	3eaa3c <_ZN9WorldPartD1Ev+0x21c>
  3eaae4:	e1a00005 	mov	r0, r5
  3eaae8:	e3a01000 	mov	r1, #0	; 0x0
  3eaaec:	ebfe8623 	bl	38c380 <_Z10CustomFreePvi>
  3eaaf0:	eaffffd1 	b	3eaa3c <_ZN9WorldPartD1Ev+0x21c>
  3eaaf4:	e2850008 	add	r0, r5, #8	; 0x8
  3eaaf8:	e3e01000 	mvn	r1, #0	; 0x0
  3eaafc:	eb2264f7 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3eab00:	e3500000 	cmp	r0, #0	; 0x0
  3eab04:	caffffc8 	bgt	3eaa2c <_ZN9WorldPartD1Ev+0x20c>
  3eab08:	e1a00005 	mov	r0, r5
  3eab0c:	e3a01000 	mov	r1, #0	; 0x0
  3eab10:	ebfe861a 	bl	38c380 <_Z10CustomFreePvi>
  3eab14:	eaffffc4 	b	3eaa2c <_ZN9WorldPartD1Ev+0x20c>
  3eab18:	00a9ac74 	.word	0x00a9ac74
  3eab1c:	00002458 	.word	0x00002458
  3eab20:	000041b8 	.word	0x000041b8
  3eab24:	000038cc 	.word	0x000038cc
  3eab28:	000009e4 	.word	0x000009e4
  3eab2c:	00002a60 	.word	0x00002a60

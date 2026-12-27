/* _ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb
 * Lock::Lock(char const*, glitch::scene::ISceneNode*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13313
 * Address: 0x004a5754  Size: 0x754
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Lock; source candidate from embedded path
 * Source file candidate: Lock.cpp
 * Section: .text
 * Alias symbol indices: 13313
 * Status: analysis listing
 */

004a5754 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb>:
  4a5754:	eef77a00 	fconsts	s15, #112
  4a5758:	e3a03000 	mov	r3, #0	; 0x0
  4a575c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4a5760:	e1a04000 	mov	r4, r0
  4a5764:	e5803004 	str	r3, [r0, #4]
  4a5768:	e1a02003 	mov	r2, r3
  4a576c:	e5803008 	str	r3, [r0, #8]
  4a5770:	e307cabc 	movw	ip, #31420	; 0x7abc
  4a5774:	e580300c 	str	r3, [r0, #12]
  4a5778:	e24dd018 	sub	sp, sp, #24	; 0x18
  4a577c:	e5843010 	str	r3, [r4, #16]
  4a5780:	e340c001 	movt	ip, #1	; 0x1
  4a5784:	e5843014 	str	r3, [r4, #20]
  4a5788:	e28d0014 	add	r0, sp, #20	; 0x14
  4a578c:	e5843018 	str	r3, [r4, #24]
  4a5790:	e59f366c 	ldr	r3, [pc, #1644]	; 4a5e04 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x6b0>
  4a5794:	edc47a09 	fsts	s15, [r4, #36]
  4a5798:	edc47a08 	fsts	s15, [r4, #32]
  4a579c:	e79f3003 	ldr	r3, [pc, r3]
  4a57a0:	e5933000 	ldr	r3, [r3]
  4a57a4:	e793800c 	ldr	r8, [r3, ip]
  4a57a8:	ebfbaece 	bl	3912e8 <_Z14ConstructScenePKcPN6glitch7collada15CColladaFactoryE>
  4a57ac:	e59d5014 	ldr	r5, [sp, #20]
  4a57b0:	e3550000 	cmp	r5, #0	; 0x0
  4a57b4:	0a000005 	beq	4a57d0 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x7c>
  4a57b8:	e5953000 	ldr	r3, [r5]
  4a57bc:	e3a01001 	mov	r1, #1	; 0x1
  4a57c0:	e513000c 	ldr	r0, [r3, #-12]
  4a57c4:	e2800004 	add	r0, r0, #4	; 0x4
  4a57c8:	e0850000 	add	r0, r5, r0
  4a57cc:	ebfb851b 	bl	386c40 <__aeabi_uwrite8+0x610>
  4a57d0:	e5943008 	ldr	r3, [r4, #8]
  4a57d4:	e5845008 	str	r5, [r4, #8]
  4a57d8:	e3530000 	cmp	r3, #0	; 0x0
  4a57dc:	0a000003 	beq	4a57f0 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x9c>
  4a57e0:	e5932000 	ldr	r2, [r3]
  4a57e4:	e512000c 	ldr	r0, [r2, #-12]
  4a57e8:	e0830000 	add	r0, r3, r0
  4a57ec:	ebfb8f7a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a57f0:	e59d3014 	ldr	r3, [sp, #20]
  4a57f4:	e3530000 	cmp	r3, #0	; 0x0
  4a57f8:	0a000003 	beq	4a580c <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0xb8>
  4a57fc:	e5932000 	ldr	r2, [r3]
  4a5800:	e512000c 	ldr	r0, [r2, #-12]
  4a5804:	e0830000 	add	r0, r3, r0
  4a5808:	ebfb8f73 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a580c:	e5941008 	ldr	r1, [r4, #8]
  4a5810:	e3510000 	cmp	r1, #0	; 0x0
  4a5814:	0a000121 	beq	4a5ca0 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x54c>
  4a5818:	e59f25e8 	ldr	r2, [pc, #1512]	; 4a5e08 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x6b4>
  4a581c:	e28d0010 	add	r0, sp, #16	; 0x10
  4a5820:	e08f2002 	add	r2, pc, r2
  4a5824:	eb07cc49 	bl	698950 <_ZN6glitch5scene10ISceneNode20getSceneNodeFromNameEPKc>
  4a5828:	e59d5010 	ldr	r5, [sp, #16]
  4a582c:	e3550000 	cmp	r5, #0	; 0x0
  4a5830:	0a000005 	beq	4a584c <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0xf8>
  4a5834:	e5953000 	ldr	r3, [r5]
  4a5838:	e3a01001 	mov	r1, #1	; 0x1
  4a583c:	e513000c 	ldr	r0, [r3, #-12]
  4a5840:	e2800004 	add	r0, r0, #4	; 0x4
  4a5844:	e0850000 	add	r0, r5, r0
  4a5848:	ebfb84fc 	bl	386c40 <__aeabi_uwrite8+0x610>
  4a584c:	e594300c 	ldr	r3, [r4, #12]
  4a5850:	e584500c 	str	r5, [r4, #12]
  4a5854:	e3530000 	cmp	r3, #0	; 0x0
  4a5858:	0a000003 	beq	4a586c <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x118>
  4a585c:	e5932000 	ldr	r2, [r3]
  4a5860:	e512000c 	ldr	r0, [r2, #-12]
  4a5864:	e0830000 	add	r0, r3, r0
  4a5868:	ebfb8f5b 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a586c:	e59d3010 	ldr	r3, [sp, #16]
  4a5870:	e3530000 	cmp	r3, #0	; 0x0
  4a5874:	0a000003 	beq	4a5888 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x134>
  4a5878:	e5932000 	ldr	r2, [r3]
  4a587c:	e512000c 	ldr	r0, [r2, #-12]
  4a5880:	e0830000 	add	r0, r3, r0
  4a5884:	ebfb8f54 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a5888:	e5941008 	ldr	r1, [r4, #8]
  4a588c:	e3510000 	cmp	r1, #0	; 0x0
  4a5890:	0a0000da 	beq	4a5c00 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x4ac>
  4a5894:	e59f2570 	ldr	r2, [pc, #1392]	; 4a5e0c <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x6b8>
  4a5898:	e28d000c 	add	r0, sp, #12	; 0xc
  4a589c:	e08f2002 	add	r2, pc, r2
  4a58a0:	eb07cc2a 	bl	698950 <_ZN6glitch5scene10ISceneNode20getSceneNodeFromNameEPKc>
  4a58a4:	e59d500c 	ldr	r5, [sp, #12]
  4a58a8:	e3550000 	cmp	r5, #0	; 0x0
  4a58ac:	0a000005 	beq	4a58c8 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x174>
  4a58b0:	e5953000 	ldr	r3, [r5]
  4a58b4:	e3a01001 	mov	r1, #1	; 0x1
  4a58b8:	e513000c 	ldr	r0, [r3, #-12]
  4a58bc:	e2800004 	add	r0, r0, #4	; 0x4
  4a58c0:	e0850000 	add	r0, r5, r0
  4a58c4:	ebfb84dd 	bl	386c40 <__aeabi_uwrite8+0x610>
  4a58c8:	e5943010 	ldr	r3, [r4, #16]
  4a58cc:	e5845010 	str	r5, [r4, #16]
  4a58d0:	e3530000 	cmp	r3, #0	; 0x0
  4a58d4:	0a000003 	beq	4a58e8 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x194>
  4a58d8:	e5932000 	ldr	r2, [r3]
  4a58dc:	e512000c 	ldr	r0, [r2, #-12]
  4a58e0:	e0830000 	add	r0, r3, r0
  4a58e4:	ebfb8f3c 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a58e8:	e59d300c 	ldr	r3, [sp, #12]
  4a58ec:	e3530000 	cmp	r3, #0	; 0x0
  4a58f0:	0a000003 	beq	4a5904 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x1b0>
  4a58f4:	e5932000 	ldr	r2, [r3]
  4a58f8:	e512000c 	ldr	r0, [r2, #-12]
  4a58fc:	e0830000 	add	r0, r3, r0
  4a5900:	ebfb8f35 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a5904:	e5941008 	ldr	r1, [r4, #8]
  4a5908:	e3510000 	cmp	r1, #0	; 0x0
  4a590c:	0a0000c5 	beq	4a5c28 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x4d4>
  4a5910:	e59f24f8 	ldr	r2, [pc, #1272]	; 4a5e10 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x6bc>
  4a5914:	e28d0008 	add	r0, sp, #8	; 0x8
  4a5918:	e08f2002 	add	r2, pc, r2
  4a591c:	eb07cc0b 	bl	698950 <_ZN6glitch5scene10ISceneNode20getSceneNodeFromNameEPKc>
  4a5920:	e59d5008 	ldr	r5, [sp, #8]
  4a5924:	e3550000 	cmp	r5, #0	; 0x0
  4a5928:	0a000005 	beq	4a5944 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x1f0>
  4a592c:	e5953000 	ldr	r3, [r5]
  4a5930:	e3a01001 	mov	r1, #1	; 0x1
  4a5934:	e513000c 	ldr	r0, [r3, #-12]
  4a5938:	e2800004 	add	r0, r0, #4	; 0x4
  4a593c:	e0850000 	add	r0, r5, r0
  4a5940:	ebfb84be 	bl	386c40 <__aeabi_uwrite8+0x610>
  4a5944:	e5943014 	ldr	r3, [r4, #20]
  4a5948:	e5845014 	str	r5, [r4, #20]
  4a594c:	e3530000 	cmp	r3, #0	; 0x0
  4a5950:	0a000003 	beq	4a5964 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x210>
  4a5954:	e5932000 	ldr	r2, [r3]
  4a5958:	e512000c 	ldr	r0, [r2, #-12]
  4a595c:	e0830000 	add	r0, r3, r0
  4a5960:	ebfb8f1d 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a5964:	e59d3008 	ldr	r3, [sp, #8]
  4a5968:	e3530000 	cmp	r3, #0	; 0x0
  4a596c:	0a000003 	beq	4a5980 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x22c>
  4a5970:	e5932000 	ldr	r2, [r3]
  4a5974:	e512000c 	ldr	r0, [r2, #-12]
  4a5978:	e0830000 	add	r0, r3, r0
  4a597c:	ebfb8f16 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a5980:	e59f148c 	ldr	r1, [pc, #1164]	; 4a5e14 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x6c0>
  4a5984:	e5940008 	ldr	r0, [r4, #8]
  4a5988:	e08f1001 	add	r1, pc, r1
  4a598c:	ebfc10c8 	bl	3a9cb4 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc>
  4a5990:	e3e01001 	mvn	r1, #1	; 0x1
  4a5994:	e1a05000 	mov	r5, r0
  4a5998:	e5903000 	ldr	r3, [r0]
  4a599c:	e1a0e00f 	mov	lr, pc
  4a59a0:	e593f0d4 	ldr	pc, [r3, #212]
  4a59a4:	e1a01005 	mov	r1, r5
  4a59a8:	e5953000 	ldr	r3, [r5]
  4a59ac:	e28d0004 	add	r0, sp, #4	; 0x4
  4a59b0:	e1a0e00f 	mov	lr, pc
  4a59b4:	e593f0f8 	ldr	pc, [r3, #248]
  4a59b8:	e59d3004 	ldr	r3, [sp, #4]
  4a59bc:	e3530000 	cmp	r3, #0	; 0x0
  4a59c0:	0a0000a2 	beq	4a5c50 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x4fc>
  4a59c4:	e1a01003 	mov	r1, r3
  4a59c8:	e1a0000d 	mov	r0, sp
  4a59cc:	e5933000 	ldr	r3, [r3]
  4a59d0:	e3a02000 	mov	r2, #0	; 0x0
  4a59d4:	e1a0e00f 	mov	lr, pc
  4a59d8:	e593f018 	ldr	pc, [r3, #24]
  4a59dc:	e59d6000 	ldr	r6, [sp]
  4a59e0:	e3560000 	cmp	r6, #0	; 0x0
  4a59e4:	0a000002 	beq	4a59f4 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x2a0>
  4a59e8:	e1a00006 	mov	r0, r6
  4a59ec:	e3a01001 	mov	r1, #1	; 0x1
  4a59f0:	ebfb8492 	bl	386c40 <__aeabi_uwrite8+0x610>
  4a59f4:	e5945018 	ldr	r5, [r4, #24]
  4a59f8:	e5846018 	str	r6, [r4, #24]
  4a59fc:	e3550000 	cmp	r5, #0	; 0x0
  4a5a00:	0a00000b 	beq	4a5a34 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x2e0>
  4a5a04:	e5953000 	ldr	r3, [r5]
  4a5a08:	e3530002 	cmp	r3, #2	; 0x2
  4a5a0c:	0a000078 	beq	4a5bf4 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x4a0>
  4a5a10:	e1a00005 	mov	r0, r5
  4a5a14:	e3a01001 	mov	r1, #1	; 0x1
  4a5a18:	ebfb8496 	bl	386c78 <__aeabi_uwrite8+0x648>
  4a5a1c:	e3500000 	cmp	r0, #0	; 0x0
  4a5a20:	1a000003 	bne	4a5a34 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x2e0>
  4a5a24:	e1a00005 	mov	r0, r5
  4a5a28:	eb0a9665 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  4a5a2c:	e1a00005 	mov	r0, r5
  4a5a30:	ebfb9b0b 	bl	38c664 <_ZdlPv>
  4a5a34:	e59d5000 	ldr	r5, [sp]
  4a5a38:	e3550000 	cmp	r5, #0	; 0x0
  4a5a3c:	0a00000b 	beq	4a5a70 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x31c>
  4a5a40:	e5953000 	ldr	r3, [r5]
  4a5a44:	e3530002 	cmp	r3, #2	; 0x2
  4a5a48:	0a000066 	beq	4a5be8 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x494>
  4a5a4c:	e1a00005 	mov	r0, r5
  4a5a50:	e3a01001 	mov	r1, #1	; 0x1
  4a5a54:	ebfb8487 	bl	386c78 <__aeabi_uwrite8+0x648>
  4a5a58:	e3500000 	cmp	r0, #0	; 0x0
  4a5a5c:	1a000003 	bne	4a5a70 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x31c>
  4a5a60:	e1a00005 	mov	r0, r5
  4a5a64:	eb0a9656 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  4a5a68:	e1a00005 	mov	r0, r5
  4a5a6c:	ebfb9afc 	bl	38c664 <_ZdlPv>
  4a5a70:	e59d0004 	ldr	r0, [sp, #4]
  4a5a74:	e3500000 	cmp	r0, #0	; 0x0
  4a5a78:	0a000000 	beq	4a5a80 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x32c>
  4a5a7c:	ebfb8ed6 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a5a80:	e5940018 	ldr	r0, [r4, #24]
  4a5a84:	e3500000 	cmp	r0, #0	; 0x0
  4a5a88:	0a00007a 	beq	4a5c78 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x524>
  4a5a8c:	e5905004 	ldr	r5, [r0, #4]
  4a5a90:	e3550000 	cmp	r5, #0	; 0x0
  4a5a94:	0a000003 	beq	4a5aa8 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x354>
  4a5a98:	e1a00005 	mov	r0, r5
  4a5a9c:	e3a01001 	mov	r1, #1	; 0x1
  4a5aa0:	ebfb8466 	bl	386c40 <__aeabi_uwrite8+0x610>
  4a5aa4:	e5940018 	ldr	r0, [r4, #24]
  4a5aa8:	e3500000 	cmp	r0, #0	; 0x0
  4a5aac:	0a0000bc 	beq	4a5da4 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x650>
  4a5ab0:	eb0a97df 	bl	74ba34 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  4a5ab4:	e5946018 	ldr	r6, [r4, #24]
  4a5ab8:	e3560000 	cmp	r6, #0	; 0x0
  4a5abc:	e1a07000 	mov	r7, r0
  4a5ac0:	0a0000c5 	beq	4a5ddc <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x688>
  4a5ac4:	e5963004 	ldr	r3, [r6, #4]
  4a5ac8:	e3530000 	cmp	r3, #0	; 0x0
  4a5acc:	0a0000a1 	beq	4a5d58 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x604>
  4a5ad0:	e5933018 	ldr	r3, [r3, #24]
  4a5ad4:	e0877087 	add	r7, r7, r7, lsl #1
  4a5ad8:	e0837107 	add	r7, r3, r7, lsl #2
  4a5adc:	e5973008 	ldr	r3, [r7, #8]
  4a5ae0:	e5932000 	ldr	r2, [r3]
  4a5ae4:	e3520000 	cmp	r2, #0	; 0x0
  4a5ae8:	e3822102 	orr	r2, r2, #-2147483648	; 0x80000000
  4a5aec:	e5832000 	str	r2, [r3]
  4a5af0:	a3a02001 	movge	r2, #1	; 0x1
  4a5af4:	a5c32030 	strbge	r2, [r3, #48]
  4a5af8:	e3550000 	cmp	r5, #0	; 0x0
  4a5afc:	0a00009f 	beq	4a5d80 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x62c>
  4a5b00:	e5953018 	ldr	r3, [r5, #24]
  4a5b04:	e5933008 	ldr	r3, [r3, #8]
  4a5b08:	e5932000 	ldr	r2, [r3]
  4a5b0c:	e202140f 	and	r1, r2, #251658240	; 0xf000000
  4a5b10:	e382240f 	orr	r2, r2, #251658240	; 0xf000000
  4a5b14:	e351040f 	cmp	r1, #251658240	; 0xf000000
  4a5b18:	e5832000 	str	r2, [r3]
  4a5b1c:	13a02001 	movne	r2, #1	; 0x1
  4a5b20:	15c32030 	strbne	r2, [r3, #48]
  4a5b24:	e5953018 	ldr	r3, [r5, #24]
  4a5b28:	e5933008 	ldr	r3, [r3, #8]
  4a5b2c:	e5932000 	ldr	r2, [r3]
  4a5b30:	e3c210ff 	bic	r1, r2, #255	; 0xff
  4a5b34:	e6ef2072 	uxtb	r2, r2
  4a5b38:	e3811011 	orr	r1, r1, #17	; 0x11
  4a5b3c:	e3520011 	cmp	r2, #17	; 0x11
  4a5b40:	e5831000 	str	r1, [r3]
  4a5b44:	13a02001 	movne	r2, #1	; 0x1
  4a5b48:	15c32030 	strbne	r2, [r3, #48]
  4a5b4c:	e5940018 	ldr	r0, [r4, #24]
  4a5b50:	e3500000 	cmp	r0, #0	; 0x0
  4a5b54:	0a00005b 	beq	4a5cc8 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x574>
  4a5b58:	eb0a97b5 	bl	74ba34 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  4a5b5c:	e5946018 	ldr	r6, [r4, #24]
  4a5b60:	e3560000 	cmp	r6, #0	; 0x0
  4a5b64:	e1a07000 	mov	r7, r0
  4a5b68:	0a000064 	beq	4a5d00 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x5ac>
  4a5b6c:	e5963004 	ldr	r3, [r6, #4]
  4a5b70:	e3530000 	cmp	r3, #0	; 0x0
  4a5b74:	0a00006d 	beq	4a5d30 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x5dc>
  4a5b78:	e5933018 	ldr	r3, [r3, #24]
  4a5b7c:	e0877087 	add	r7, r7, r7, lsl #1
  4a5b80:	e0837107 	add	r7, r3, r7, lsl #2
  4a5b84:	e5973008 	ldr	r3, [r7, #8]
  4a5b88:	e5932004 	ldr	r2, [r3, #4]
  4a5b8c:	e3120502 	tst	r2, #8388608	; 0x800000
  4a5b90:	e3c22502 	bic	r2, r2, #8388608	; 0x800000
  4a5b94:	e5832004 	str	r2, [r3, #4]
  4a5b98:	13a02001 	movne	r2, #1	; 0x1
  4a5b9c:	15c32030 	strbne	r2, [r3, #48]
  4a5ba0:	e598301c 	ldr	r3, [r8, #28]
  4a5ba4:	e1a00003 	mov	r0, r3
  4a5ba8:	e5933000 	ldr	r3, [r3]
  4a5bac:	e1a0e00f 	mov	lr, pc
  4a5bb0:	e593f00c 	ldr	pc, [r3, #12]
  4a5bb4:	e3a01001 	mov	r1, #1	; 0x1
  4a5bb8:	e5840000 	str	r0, [r4]
  4a5bbc:	e1a00005 	mov	r0, r5
  4a5bc0:	ebfb842c 	bl	386c78 <__aeabi_uwrite8+0x648>
  4a5bc4:	e3500000 	cmp	r0, #0	; 0x0
  4a5bc8:	1a000003 	bne	4a5bdc <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x488>
  4a5bcc:	e1a00005 	mov	r0, r5
  4a5bd0:	eb0aa054 	bl	74dd28 <_ZN6glitch5video17CMaterialRendererD1Ev>
  4a5bd4:	e1a00005 	mov	r0, r5
  4a5bd8:	ebfb9aa1 	bl	38c664 <_ZdlPv>
  4a5bdc:	e1a00004 	mov	r0, r4
  4a5be0:	e28dd018 	add	sp, sp, #24	; 0x18
  4a5be4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4a5be8:	e1a00005 	mov	r0, r5
  4a5bec:	eb0a9c7f 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  4a5bf0:	eaffff95 	b	4a5a4c <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x2f8>
  4a5bf4:	e1a00005 	mov	r0, r5
  4a5bf8:	eb0a9c7c 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  4a5bfc:	eaffff83 	b	4a5a10 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x2bc>
  4a5c00:	e59f0210 	ldr	r0, [pc, #528]	; 4a5e18 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x6c4>
  4a5c04:	e3a010a6 	mov	r1, #166	; 0xa6
  4a5c08:	e59f220c 	ldr	r2, [pc, #524]	; 4a5e1c <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x6c8>
  4a5c0c:	e59f320c 	ldr	r3, [pc, #524]	; 4a5e20 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x6cc>
  4a5c10:	e08f0000 	add	r0, pc, r0
  4a5c14:	e08f2002 	add	r2, pc, r2
  4a5c18:	e08f3003 	add	r3, pc, r3
  4a5c1c:	ebfb2dd7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a5c20:	e5941008 	ldr	r1, [r4, #8]
  4a5c24:	eaffff1a 	b	4a5894 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x140>
  4a5c28:	e59f01f4 	ldr	r0, [pc, #500]	; 4a5e24 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x6d0>
  4a5c2c:	e3a010a6 	mov	r1, #166	; 0xa6
  4a5c30:	e59f21f0 	ldr	r2, [pc, #496]	; 4a5e28 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x6d4>
  4a5c34:	e59f31f0 	ldr	r3, [pc, #496]	; 4a5e2c <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x6d8>
  4a5c38:	e08f0000 	add	r0, pc, r0
  4a5c3c:	e08f2002 	add	r2, pc, r2
  4a5c40:	e08f3003 	add	r3, pc, r3
  4a5c44:	ebfb2dcd 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a5c48:	e5941008 	ldr	r1, [r4, #8]
  4a5c4c:	eaffff2f 	b	4a5910 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x1bc>
  4a5c50:	e59f01d8 	ldr	r0, [pc, #472]	; 4a5e30 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x6dc>
  4a5c54:	e3a010a6 	mov	r1, #166	; 0xa6
  4a5c58:	e59f21d4 	ldr	r2, [pc, #468]	; 4a5e34 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x6e0>
  4a5c5c:	e59f31d4 	ldr	r3, [pc, #468]	; 4a5e38 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x6e4>
  4a5c60:	e08f0000 	add	r0, pc, r0
  4a5c64:	e08f2002 	add	r2, pc, r2
  4a5c68:	e08f3003 	add	r3, pc, r3
  4a5c6c:	ebfb2dc3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a5c70:	e59d3004 	ldr	r3, [sp, #4]
  4a5c74:	eaffff52 	b	4a59c4 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x270>
  4a5c78:	e59f01bc 	ldr	r0, [pc, #444]	; 4a5e3c <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x6e8>
  4a5c7c:	e3a010a6 	mov	r1, #166	; 0xa6
  4a5c80:	e59f21b8 	ldr	r2, [pc, #440]	; 4a5e40 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x6ec>
  4a5c84:	e59f31b8 	ldr	r3, [pc, #440]	; 4a5e44 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x6f0>
  4a5c88:	e08f0000 	add	r0, pc, r0
  4a5c8c:	e08f2002 	add	r2, pc, r2
  4a5c90:	e08f3003 	add	r3, pc, r3
  4a5c94:	ebfb2db9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a5c98:	e5940018 	ldr	r0, [r4, #24]
  4a5c9c:	eaffff7a 	b	4a5a8c <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x338>
  4a5ca0:	e59f01a0 	ldr	r0, [pc, #416]	; 4a5e48 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x6f4>
  4a5ca4:	e3a010a6 	mov	r1, #166	; 0xa6
  4a5ca8:	e59f219c 	ldr	r2, [pc, #412]	; 4a5e4c <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x6f8>
  4a5cac:	e59f319c 	ldr	r3, [pc, #412]	; 4a5e50 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x6fc>
  4a5cb0:	e08f0000 	add	r0, pc, r0
  4a5cb4:	e08f2002 	add	r2, pc, r2
  4a5cb8:	e08f3003 	add	r3, pc, r3
  4a5cbc:	ebfb2daf 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a5cc0:	e5941008 	ldr	r1, [r4, #8]
  4a5cc4:	eafffed3 	b	4a5818 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0xc4>
  4a5cc8:	e59f0184 	ldr	r0, [pc, #388]	; 4a5e54 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x700>
  4a5ccc:	e3a010a6 	mov	r1, #166	; 0xa6
  4a5cd0:	e59f2180 	ldr	r2, [pc, #384]	; 4a5e58 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x704>
  4a5cd4:	e59f3180 	ldr	r3, [pc, #384]	; 4a5e5c <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x708>
  4a5cd8:	e08f0000 	add	r0, pc, r0
  4a5cdc:	e08f2002 	add	r2, pc, r2
  4a5ce0:	e08f3003 	add	r3, pc, r3
  4a5ce4:	ebfb2da5 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a5ce8:	e5940018 	ldr	r0, [r4, #24]
  4a5cec:	eb0a9750 	bl	74ba34 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  4a5cf0:	e5946018 	ldr	r6, [r4, #24]
  4a5cf4:	e3560000 	cmp	r6, #0	; 0x0
  4a5cf8:	e1a07000 	mov	r7, r0
  4a5cfc:	1affff9a 	bne	4a5b6c <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x418>
  4a5d00:	e59f0158 	ldr	r0, [pc, #344]	; 4a5e60 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x70c>
  4a5d04:	e3a010a6 	mov	r1, #166	; 0xa6
  4a5d08:	e59f2154 	ldr	r2, [pc, #340]	; 4a5e64 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x710>
  4a5d0c:	e59f3154 	ldr	r3, [pc, #340]	; 4a5e68 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x714>
  4a5d10:	e08f0000 	add	r0, pc, r0
  4a5d14:	e08f2002 	add	r2, pc, r2
  4a5d18:	e08f3003 	add	r3, pc, r3
  4a5d1c:	ebfb2d97 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a5d20:	e5946018 	ldr	r6, [r4, #24]
  4a5d24:	e5963004 	ldr	r3, [r6, #4]
  4a5d28:	e3530000 	cmp	r3, #0	; 0x0
  4a5d2c:	1affff91 	bne	4a5b78 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x424>
  4a5d30:	e59f0134 	ldr	r0, [pc, #308]	; 4a5e6c <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x718>
  4a5d34:	e3a010a6 	mov	r1, #166	; 0xa6
  4a5d38:	e59f2130 	ldr	r2, [pc, #304]	; 4a5e70 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x71c>
  4a5d3c:	e59f3130 	ldr	r3, [pc, #304]	; 4a5e74 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x720>
  4a5d40:	e08f0000 	add	r0, pc, r0
  4a5d44:	e08f2002 	add	r2, pc, r2
  4a5d48:	e08f3003 	add	r3, pc, r3
  4a5d4c:	ebfb2d8b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a5d50:	e5963004 	ldr	r3, [r6, #4]
  4a5d54:	eaffff87 	b	4a5b78 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x424>
  4a5d58:	e59f0118 	ldr	r0, [pc, #280]	; 4a5e78 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x724>
  4a5d5c:	e3a010a6 	mov	r1, #166	; 0xa6
  4a5d60:	e59f2114 	ldr	r2, [pc, #276]	; 4a5e7c <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x728>
  4a5d64:	e59f3114 	ldr	r3, [pc, #276]	; 4a5e80 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x72c>
  4a5d68:	e08f0000 	add	r0, pc, r0
  4a5d6c:	e08f2002 	add	r2, pc, r2
  4a5d70:	e08f3003 	add	r3, pc, r3
  4a5d74:	ebfb2d81 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a5d78:	e5963004 	ldr	r3, [r6, #4]
  4a5d7c:	eaffff53 	b	4a5ad0 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x37c>
  4a5d80:	e59f00fc 	ldr	r0, [pc, #252]	; 4a5e84 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x730>
  4a5d84:	e3a010a6 	mov	r1, #166	; 0xa6
  4a5d88:	e59f20f8 	ldr	r2, [pc, #248]	; 4a5e88 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x734>
  4a5d8c:	e59f30f8 	ldr	r3, [pc, #248]	; 4a5e8c <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x738>
  4a5d90:	e08f0000 	add	r0, pc, r0
  4a5d94:	e08f2002 	add	r2, pc, r2
  4a5d98:	e08f3003 	add	r3, pc, r3
  4a5d9c:	ebfb2d77 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a5da0:	eaffff56 	b	4a5b00 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x3ac>
  4a5da4:	e59f00e4 	ldr	r0, [pc, #228]	; 4a5e90 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x73c>
  4a5da8:	e3a010a6 	mov	r1, #166	; 0xa6
  4a5dac:	e59f20e0 	ldr	r2, [pc, #224]	; 4a5e94 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x740>
  4a5db0:	e59f30e0 	ldr	r3, [pc, #224]	; 4a5e98 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x744>
  4a5db4:	e08f0000 	add	r0, pc, r0
  4a5db8:	e08f2002 	add	r2, pc, r2
  4a5dbc:	e08f3003 	add	r3, pc, r3
  4a5dc0:	ebfb2d6e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a5dc4:	e5940018 	ldr	r0, [r4, #24]
  4a5dc8:	eb0a9719 	bl	74ba34 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  4a5dcc:	e5946018 	ldr	r6, [r4, #24]
  4a5dd0:	e3560000 	cmp	r6, #0	; 0x0
  4a5dd4:	e1a07000 	mov	r7, r0
  4a5dd8:	1affff39 	bne	4a5ac4 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x370>
  4a5ddc:	e59f00b8 	ldr	r0, [pc, #184]	; 4a5e9c <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x748>
  4a5de0:	e3a010a6 	mov	r1, #166	; 0xa6
  4a5de4:	e59f20b4 	ldr	r2, [pc, #180]	; 4a5ea0 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x74c>
  4a5de8:	e59f30b4 	ldr	r3, [pc, #180]	; 4a5ea4 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x750>
  4a5dec:	e08f0000 	add	r0, pc, r0
  4a5df0:	e08f2002 	add	r2, pc, r2
  4a5df4:	e08f3003 	add	r3, pc, r3
  4a5df8:	ebfb2d60 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a5dfc:	e5946018 	ldr	r6, [r4, #24]
  4a5e00:	eaffff2f 	b	4a5ac4 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb+0x370>
  4a5e04:	009e44e8 	.word	0x009e44e8
  4a5e08:	00895450 	.word	0x00895450
  4a5e0c:	008953e0 	.word	0x008953e0
  4a5e10:	00895370 	.word	0x00895370
  4a5e14:	008936b8 	.word	0x008936b8
  4a5e18:	00884184 	.word	0x00884184
  4a5e1c:	0089ee6c 	.word	0x0089ee6c
  4a5e20:	008841b8 	.word	0x008841b8
  4a5e24:	0088415c 	.word	0x0088415c
  4a5e28:	0089ee44 	.word	0x0089ee44
  4a5e2c:	00884190 	.word	0x00884190
  4a5e30:	00884134 	.word	0x00884134
  4a5e34:	0089f0d8 	.word	0x0089f0d8
  4a5e38:	00884168 	.word	0x00884168
  4a5e3c:	0088410c 	.word	0x0088410c
  4a5e40:	0089eef0 	.word	0x0089eef0
  4a5e44:	00884140 	.word	0x00884140
  4a5e48:	008840e4 	.word	0x008840e4
  4a5e4c:	0089edcc 	.word	0x0089edcc
  4a5e50:	00884118 	.word	0x00884118
  4a5e54:	008840bc 	.word	0x008840bc
  4a5e58:	0089eea0 	.word	0x0089eea0
  4a5e5c:	008840f0 	.word	0x008840f0
  4a5e60:	00884084 	.word	0x00884084
  4a5e64:	0089ee68 	.word	0x0089ee68
  4a5e68:	008840b8 	.word	0x008840b8
  4a5e6c:	00884054 	.word	0x00884054
  4a5e70:	0089eee0 	.word	0x0089eee0
  4a5e74:	00884088 	.word	0x00884088
  4a5e78:	0088402c 	.word	0x0088402c
  4a5e7c:	0089eeb8 	.word	0x0089eeb8
  4a5e80:	00884060 	.word	0x00884060
  4a5e84:	00884004 	.word	0x00884004
  4a5e88:	0089ee90 	.word	0x0089ee90
  4a5e8c:	00884038 	.word	0x00884038
  4a5e90:	00883fe0 	.word	0x00883fe0
  4a5e94:	0089edc4 	.word	0x0089edc4
  4a5e98:	00884014 	.word	0x00884014
  4a5e9c:	00883fa8 	.word	0x00883fa8
  4a5ea0:	0089ed8c 	.word	0x0089ed8c
  4a5ea4:	00883fdc 	.word	0x00883fdc

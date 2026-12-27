/* _ZN4Boat8PostLoadEb
 * Boat::PostLoad(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24434
 * Address: 0x004d884c  Size: 0x320
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 24434
 * Status: analysis listing
 */

004d884c <_ZN4Boat8PostLoadEb>:
  4d884c:	e3510000 	cmp	r1, #0	; 0x0
  4d8850:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4d8854:	e1a04000 	mov	r4, r0
  4d8858:	e24dd018 	sub	sp, sp, #24	; 0x18
  4d885c:	1a0000a4 	bne	4d8af4 <_ZN4Boat8PostLoadEb+0x2a8>
  4d8860:	ebfc33e0 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  4d8864:	e5942050 	ldr	r2, [r4, #80]
  4d8868:	e59f32e0 	ldr	r3, [pc, #736]	; 4d8b50 <_ZN4Boat8PostLoadEb+0x304>
  4d886c:	e79f3003 	ldr	r3, [pc, r3]
  4d8870:	e1a01302 	lsl	r1, r2, #6
  4d8874:	e5933010 	ldr	r3, [r3, #16]
  4d8878:	e0412182 	sub	r2, r1, r2, lsl #3
  4d887c:	e0833002 	add	r3, r3, r2
  4d8880:	e5932028 	ldr	r2, [r3, #40]
  4d8884:	e5933024 	ldr	r3, [r3, #36]
  4d8888:	e1530002 	cmp	r3, r2
  4d888c:	e1a06000 	mov	r6, r0
  4d8890:	0a00001f 	beq	4d8914 <_ZN4Boat8PostLoadEb+0xc8>
  4d8894:	e5933000 	ldr	r3, [r3]
  4d8898:	e3530000 	cmp	r3, #0	; 0x0
  4d889c:	ba00001c 	blt	4d8914 <_ZN4Boat8PostLoadEb+0xc8>
  4d88a0:	e3a05000 	mov	r5, #0	; 0x0
  4d88a4:	e5941878 	ldr	r1, [r4, #2168]
  4d88a8:	e1a02005 	mov	r2, r5
  4d88ac:	e1a03005 	mov	r3, r5
  4d88b0:	e3a0c001 	mov	ip, #1	; 0x1
  4d88b4:	e88d1020 	stm	sp, {r5, ip}
  4d88b8:	ebfc36d3 	bl	3e640c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb>
  4d88bc:	e1a01005 	mov	r1, r5
  4d88c0:	e28d5014 	add	r5, sp, #20	; 0x14
  4d88c4:	e58401a4 	str	r0, [r4, #420]
  4d88c8:	e5903000 	ldr	r3, [r0]
  4d88cc:	e1a0e00f 	mov	lr, pc
  4d88d0:	e593f054 	ldr	pc, [r3, #84]
  4d88d4:	e594781c 	ldr	r7, [r4, #2076]
  4d88d8:	e59411a4 	ldr	r1, [r4, #420]
  4d88dc:	e1a00005 	mov	r0, r5
  4d88e0:	e5973000 	ldr	r3, [r7]
  4d88e4:	e5938070 	ldr	r8, [r3, #112]
  4d88e8:	eb011343 	bl	51d5fc <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2740>
  4d88ec:	e1a00007 	mov	r0, r7
  4d88f0:	e1a01005 	mov	r1, r5
  4d88f4:	e12fff38 	blx	r8
  4d88f8:	e59d3014 	ldr	r3, [sp, #20]
  4d88fc:	e3530000 	cmp	r3, #0	; 0x0
  4d8900:	0a000003 	beq	4d8914 <_ZN4Boat8PostLoadEb+0xc8>
  4d8904:	e5932000 	ldr	r2, [r3]
  4d8908:	e512000c 	ldr	r0, [r2, #-12]
  4d890c:	e0830000 	add	r0, r3, r0
  4d8910:	ebfac331 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d8914:	e5943828 	ldr	r3, [r4, #2088]
  4d8918:	e3530000 	cmp	r3, #0	; 0x0
  4d891c:	0a000037 	beq	4d8a00 <_ZN4Boat8PostLoadEb+0x1b4>
  4d8920:	e3a05000 	mov	r5, #0	; 0x0
  4d8924:	e5941838 	ldr	r1, [r4, #2104]
  4d8928:	e1a00006 	mov	r0, r6
  4d892c:	e1a02005 	mov	r2, r5
  4d8930:	e1a03005 	mov	r3, r5
  4d8934:	e3a0c001 	mov	ip, #1	; 0x1
  4d8938:	e88d1020 	stm	sp, {r5, ip}
  4d893c:	ebfc36b2 	bl	3e640c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb>
  4d8940:	e1500005 	cmp	r0, r5
  4d8944:	e5840830 	str	r0, [r4, #2096]
  4d8948:	0a00002c 	beq	4d8a00 <_ZN4Boat8PostLoadEb+0x1b4>
  4d894c:	e5903000 	ldr	r3, [r0]
  4d8950:	e1a01005 	mov	r1, r5
  4d8954:	e1a0e00f 	mov	lr, pc
  4d8958:	e593f054 	ldr	pc, [r3, #84]
  4d895c:	e5940830 	ldr	r0, [r4, #2096]
  4d8960:	eb06ff49 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4d8964:	e5905000 	ldr	r5, [r0]
  4d8968:	e5953008 	ldr	r3, [r5, #8]
  4d896c:	e3530000 	cmp	r3, #0	; 0x0
  4d8970:	0a00006c 	beq	4d8b28 <_ZN4Boat8PostLoadEb+0x2dc>
  4d8974:	e1a00003 	mov	r0, r3
  4d8978:	e5933000 	ldr	r3, [r3]
  4d897c:	e1a0e00f 	mov	lr, pc
  4d8980:	e593f044 	ldr	pc, [r3, #68]
  4d8984:	e5903000 	ldr	r3, [r0]
  4d8988:	e3530000 	cmp	r3, #0	; 0x0
  4d898c:	0a000004 	beq	4d89a4 <_ZN4Boat8PostLoadEb+0x158>
  4d8990:	e1a00003 	mov	r0, r3
  4d8994:	e3a01000 	mov	r1, #0	; 0x0
  4d8998:	e5933000 	ldr	r3, [r3]
  4d899c:	e1a0e00f 	mov	lr, pc
  4d89a0:	e593f04c 	ldr	pc, [r3, #76]
  4d89a4:	e5945828 	ldr	r5, [r4, #2088]
  4d89a8:	e5943830 	ldr	r3, [r4, #2096]
  4d89ac:	e5952000 	ldr	r2, [r5]
  4d89b0:	e3530000 	cmp	r3, #0	; 0x0
  4d89b4:	e5927070 	ldr	r7, [r2, #112]
  4d89b8:	e58d3010 	str	r3, [sp, #16]
  4d89bc:	0a000005 	beq	4d89d8 <_ZN4Boat8PostLoadEb+0x18c>
  4d89c0:	e5932000 	ldr	r2, [r3]
  4d89c4:	e3a01001 	mov	r1, #1	; 0x1
  4d89c8:	e512000c 	ldr	r0, [r2, #-12]
  4d89cc:	e2800004 	add	r0, r0, #4	; 0x4
  4d89d0:	e0830000 	add	r0, r3, r0
  4d89d4:	ebfab899 	bl	386c40 <__aeabi_uwrite8+0x610>
  4d89d8:	e1a00005 	mov	r0, r5
  4d89dc:	e28d1010 	add	r1, sp, #16	; 0x10
  4d89e0:	e12fff37 	blx	r7
  4d89e4:	e59d3010 	ldr	r3, [sp, #16]
  4d89e8:	e3530000 	cmp	r3, #0	; 0x0
  4d89ec:	0a000003 	beq	4d8a00 <_ZN4Boat8PostLoadEb+0x1b4>
  4d89f0:	e5932000 	ldr	r2, [r3]
  4d89f4:	e512000c 	ldr	r0, [r2, #-12]
  4d89f8:	e0830000 	add	r0, r3, r0
  4d89fc:	ebfac2f6 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d8a00:	e594382c 	ldr	r3, [r4, #2092]
  4d8a04:	e3530000 	cmp	r3, #0	; 0x0
  4d8a08:	0a000037 	beq	4d8aec <_ZN4Boat8PostLoadEb+0x2a0>
  4d8a0c:	e3a05000 	mov	r5, #0	; 0x0
  4d8a10:	e5941838 	ldr	r1, [r4, #2104]
  4d8a14:	e1a00006 	mov	r0, r6
  4d8a18:	e1a02005 	mov	r2, r5
  4d8a1c:	e1a03005 	mov	r3, r5
  4d8a20:	e3a0c001 	mov	ip, #1	; 0x1
  4d8a24:	e88d1020 	stm	sp, {r5, ip}
  4d8a28:	ebfc3677 	bl	3e640c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb>
  4d8a2c:	e1500005 	cmp	r0, r5
  4d8a30:	e5840834 	str	r0, [r4, #2100]
  4d8a34:	0a00002c 	beq	4d8aec <_ZN4Boat8PostLoadEb+0x2a0>
  4d8a38:	e5903000 	ldr	r3, [r0]
  4d8a3c:	e1a01005 	mov	r1, r5
  4d8a40:	e1a0e00f 	mov	lr, pc
  4d8a44:	e593f054 	ldr	pc, [r3, #84]
  4d8a48:	e5940834 	ldr	r0, [r4, #2100]
  4d8a4c:	eb06ff0e 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4d8a50:	e5905000 	ldr	r5, [r0]
  4d8a54:	e5953008 	ldr	r3, [r5, #8]
  4d8a58:	e3530000 	cmp	r3, #0	; 0x0
  4d8a5c:	0a000027 	beq	4d8b00 <_ZN4Boat8PostLoadEb+0x2b4>
  4d8a60:	e1a00003 	mov	r0, r3
  4d8a64:	e5933000 	ldr	r3, [r3]
  4d8a68:	e1a0e00f 	mov	lr, pc
  4d8a6c:	e593f044 	ldr	pc, [r3, #68]
  4d8a70:	e5903000 	ldr	r3, [r0]
  4d8a74:	e3530000 	cmp	r3, #0	; 0x0
  4d8a78:	0a000004 	beq	4d8a90 <_ZN4Boat8PostLoadEb+0x244>
  4d8a7c:	e1a00003 	mov	r0, r3
  4d8a80:	e3a01000 	mov	r1, #0	; 0x0
  4d8a84:	e5933000 	ldr	r3, [r3]
  4d8a88:	e1a0e00f 	mov	lr, pc
  4d8a8c:	e593f04c 	ldr	pc, [r3, #76]
  4d8a90:	e594582c 	ldr	r5, [r4, #2092]
  4d8a94:	e5943834 	ldr	r3, [r4, #2100]
  4d8a98:	e5952000 	ldr	r2, [r5]
  4d8a9c:	e3530000 	cmp	r3, #0	; 0x0
  4d8aa0:	e5924070 	ldr	r4, [r2, #112]
  4d8aa4:	e58d300c 	str	r3, [sp, #12]
  4d8aa8:	0a000005 	beq	4d8ac4 <_ZN4Boat8PostLoadEb+0x278>
  4d8aac:	e5932000 	ldr	r2, [r3]
  4d8ab0:	e3a01001 	mov	r1, #1	; 0x1
  4d8ab4:	e512000c 	ldr	r0, [r2, #-12]
  4d8ab8:	e2800004 	add	r0, r0, #4	; 0x4
  4d8abc:	e0830000 	add	r0, r3, r0
  4d8ac0:	ebfab85e 	bl	386c40 <__aeabi_uwrite8+0x610>
  4d8ac4:	e1a00005 	mov	r0, r5
  4d8ac8:	e28d100c 	add	r1, sp, #12	; 0xc
  4d8acc:	e12fff34 	blx	r4
  4d8ad0:	e59d300c 	ldr	r3, [sp, #12]
  4d8ad4:	e3530000 	cmp	r3, #0	; 0x0
  4d8ad8:	0a000003 	beq	4d8aec <_ZN4Boat8PostLoadEb+0x2a0>
  4d8adc:	e5932000 	ldr	r2, [r3]
  4d8ae0:	e512000c 	ldr	r0, [r2, #-12]
  4d8ae4:	e0830000 	add	r0, r3, r0
  4d8ae8:	ebfac2bb 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d8aec:	e28dd018 	add	sp, sp, #24	; 0x18
  4d8af0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4d8af4:	e3a01001 	mov	r1, #1	; 0x1
  4d8af8:	eb050d87 	bl	61c11c <_ZN7Vehicle8PostLoadEb>
  4d8afc:	eaffff57 	b	4d8860 <_ZN4Boat8PostLoadEb+0x14>
  4d8b00:	e59f004c 	ldr	r0, [pc, #76]	; 4d8b54 <_ZN4Boat8PostLoadEb+0x308>
  4d8b04:	e3a010a6 	mov	r1, #166	; 0xa6
  4d8b08:	e59f2048 	ldr	r2, [pc, #72]	; 4d8b58 <_ZN4Boat8PostLoadEb+0x30c>
  4d8b0c:	e59f3048 	ldr	r3, [pc, #72]	; 4d8b5c <_ZN4Boat8PostLoadEb+0x310>
  4d8b10:	e08f0000 	add	r0, pc, r0
  4d8b14:	e08f2002 	add	r2, pc, r2
  4d8b18:	e08f3003 	add	r3, pc, r3
  4d8b1c:	ebfa6217 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d8b20:	e5953008 	ldr	r3, [r5, #8]
  4d8b24:	eaffffcd 	b	4d8a60 <_ZN4Boat8PostLoadEb+0x214>
  4d8b28:	e59f0030 	ldr	r0, [pc, #48]	; 4d8b60 <_ZN4Boat8PostLoadEb+0x314>
  4d8b2c:	e3a010a6 	mov	r1, #166	; 0xa6
  4d8b30:	e59f202c 	ldr	r2, [pc, #44]	; 4d8b64 <_ZN4Boat8PostLoadEb+0x318>
  4d8b34:	e59f302c 	ldr	r3, [pc, #44]	; 4d8b68 <_ZN4Boat8PostLoadEb+0x31c>
  4d8b38:	e08f0000 	add	r0, pc, r0
  4d8b3c:	e08f2002 	add	r2, pc, r2
  4d8b40:	e08f3003 	add	r3, pc, r3
  4d8b44:	ebfa620d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d8b48:	e5953008 	ldr	r3, [r5, #8]
  4d8b4c:	eaffff88 	b	4d8974 <_ZN4Boat8PostLoadEb+0x128>
  4d8b50:	009b0238 	.word	0x009b0238
  4d8b54:	00851284 	.word	0x00851284
  4d8b58:	0086c16c 	.word	0x0086c16c
  4d8b5c:	008512b8 	.word	0x008512b8
  4d8b60:	0085125c 	.word	0x0085125c
  4d8b64:	0086c144 	.word	0x0086c144
  4d8b68:	00851290 	.word	0x00851290

/* _ZN7Structs11PerfProfile4ReadER10DataStream
 * Structs::PerfProfile::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13311
 * Address: 0x003a687c  Size: 0xa28
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13311
 * Status: analysis listing
 */

003a687c <_ZN7Structs11PerfProfile4ReadER10DataStream>:
  3a687c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3a6880:	ed2d8b02 	vstmdb	sp!, {d8}
  3a6884:	e1a06000 	mov	r6, r0
  3a6888:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  3a688c:	e1a00001 	mov	r0, r1
  3a6890:	e1a05001 	mov	r5, r1
  3a6894:	eb063ad3 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6898:	e59f47e0 	ldr	r4, [pc, #2016]	; 3a7080 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x804>
  3a689c:	e28d2048 	add	r2, sp, #72	; 0x48
  3a68a0:	e59f97dc 	ldr	r9, [pc, #2012]	; 3a7084 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x808>
  3a68a4:	e08f4004 	add	r4, pc, r4
  3a68a8:	e7949009 	ldr	r9, [r4, r9]
  3a68ac:	e289300c 	add	r3, r9, #12	; 0xc
  3a68b0:	e58d300c 	str	r3, [sp, #12]
  3a68b4:	e5223004 	str	r3, [r2, #-4]!
  3a68b8:	e1a01000 	mov	r1, r0
  3a68bc:	e1a00006 	mov	r0, r6
  3a68c0:	eb013bb7 	bl	3f57a4 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE6resizeEjS4_>
  3a68c4:	e59d4044 	ldr	r4, [sp, #68]
  3a68c8:	e244400c 	sub	r4, r4, #12	; 0xc
  3a68cc:	e1540009 	cmp	r4, r9
  3a68d0:	1a000261 	bne	3a725c <_ZN7Structs11PerfProfile4ReadER10DataStream+0x9e0>
  3a68d4:	e5963000 	ldr	r3, [r6]
  3a68d8:	e5962004 	ldr	r2, [r6, #4]
  3a68dc:	e0632002 	rsb	r2, r3, r2
  3a68e0:	e1b02122 	lsrs	r2, r2, #2
  3a68e4:	0a00000b 	beq	3a6918 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x9c>
  3a68e8:	e3a01000 	mov	r1, #0	; 0x0
  3a68ec:	e1a04001 	mov	r4, r1
  3a68f0:	e0831101 	add	r1, r3, r1, lsl #2
  3a68f4:	e1a00005 	mov	r0, r5
  3a68f8:	eb063b55 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3a68fc:	e5963000 	ldr	r3, [r6]
  3a6900:	e5962004 	ldr	r2, [r6, #4]
  3a6904:	e2844001 	add	r4, r4, #1	; 0x1
  3a6908:	e1a01004 	mov	r1, r4
  3a690c:	e0632002 	rsb	r2, r3, r2
  3a6910:	e1540142 	cmp	r4, r2, asr #2
  3a6914:	3afffff5 	bcc	3a68f0 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x74>
  3a6918:	e1a00005 	mov	r0, r5
  3a691c:	e286400c 	add	r4, r6, #12	; 0xc
  3a6920:	eb063ab0 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6924:	e59d300c 	ldr	r3, [sp, #12]
  3a6928:	e28d2048 	add	r2, sp, #72	; 0x48
  3a692c:	e5223008 	str	r3, [r2, #-8]!
  3a6930:	e1a01000 	mov	r1, r0
  3a6934:	e1a00004 	mov	r0, r4
  3a6938:	eb013b99 	bl	3f57a4 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE6resizeEjS4_>
  3a693c:	e59d4040 	ldr	r4, [sp, #64]
  3a6940:	e244400c 	sub	r4, r4, #12	; 0xc
  3a6944:	e1590004 	cmp	r9, r4
  3a6948:	1a00023a 	bne	3a7238 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x9bc>
  3a694c:	e596300c 	ldr	r3, [r6, #12]
  3a6950:	e5962010 	ldr	r2, [r6, #16]
  3a6954:	e0632002 	rsb	r2, r3, r2
  3a6958:	e1b02122 	lsrs	r2, r2, #2
  3a695c:	0a00000b 	beq	3a6990 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x114>
  3a6960:	e3a01000 	mov	r1, #0	; 0x0
  3a6964:	e1a04001 	mov	r4, r1
  3a6968:	e0831101 	add	r1, r3, r1, lsl #2
  3a696c:	e1a00005 	mov	r0, r5
  3a6970:	eb063b37 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3a6974:	e596300c 	ldr	r3, [r6, #12]
  3a6978:	e5962010 	ldr	r2, [r6, #16]
  3a697c:	e2844001 	add	r4, r4, #1	; 0x1
  3a6980:	e1a01004 	mov	r1, r4
  3a6984:	e0632002 	rsb	r2, r3, r2
  3a6988:	e1540142 	cmp	r4, r2, asr #2
  3a698c:	3afffff5 	bcc	3a6968 <_ZN7Structs11PerfProfile4ReadER10DataStream+0xec>
  3a6990:	e1a00005 	mov	r0, r5
  3a6994:	eb063a93 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6998:	e1a01000 	mov	r1, r0
  3a699c:	e2860018 	add	r0, r6, #24	; 0x18
  3a69a0:	eb01cd11 	bl	419dec <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x15d4>
  3a69a4:	e5967018 	ldr	r7, [r6, #24]
  3a69a8:	e596301c 	ldr	r3, [r6, #28]
  3a69ac:	e0673003 	rsb	r3, r7, r3
  3a69b0:	e1b03123 	lsrs	r3, r3, #2
  3a69b4:	0a00000b 	beq	3a69e8 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x16c>
  3a69b8:	e3a08000 	mov	r8, #0	; 0x0
  3a69bc:	e1a04008 	mov	r4, r8
  3a69c0:	e1a00005 	mov	r0, r5
  3a69c4:	e2844001 	add	r4, r4, #1	; 0x1
  3a69c8:	eb063a86 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a69cc:	e7870108 	str	r0, [r7, r8, lsl #2]
  3a69d0:	e1a08004 	mov	r8, r4
  3a69d4:	e5967018 	ldr	r7, [r6, #24]
  3a69d8:	e596301c 	ldr	r3, [r6, #28]
  3a69dc:	e0673003 	rsb	r3, r7, r3
  3a69e0:	e1540143 	cmp	r4, r3, asr #2
  3a69e4:	3afffff5 	bcc	3a69c0 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x144>
  3a69e8:	e1a00005 	mov	r0, r5
  3a69ec:	e2864024 	add	r4, r6, #36	; 0x24
  3a69f0:	eb063a7c 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a69f4:	e59d300c 	ldr	r3, [sp, #12]
  3a69f8:	e28d2048 	add	r2, sp, #72	; 0x48
  3a69fc:	e522300c 	str	r3, [r2, #-12]!
  3a6a00:	e1a01000 	mov	r1, r0
  3a6a04:	e1a00004 	mov	r0, r4
  3a6a08:	eb013b65 	bl	3f57a4 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE6resizeEjS4_>
  3a6a0c:	e59d403c 	ldr	r4, [sp, #60]
  3a6a10:	e244400c 	sub	r4, r4, #12	; 0xc
  3a6a14:	e1590004 	cmp	r9, r4
  3a6a18:	1a0001fd 	bne	3a7214 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x998>
  3a6a1c:	e5963024 	ldr	r3, [r6, #36]
  3a6a20:	e5962028 	ldr	r2, [r6, #40]
  3a6a24:	e0632002 	rsb	r2, r3, r2
  3a6a28:	e1b02122 	lsrs	r2, r2, #2
  3a6a2c:	0a00000b 	beq	3a6a60 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x1e4>
  3a6a30:	e3a01000 	mov	r1, #0	; 0x0
  3a6a34:	e1a04001 	mov	r4, r1
  3a6a38:	e0831101 	add	r1, r3, r1, lsl #2
  3a6a3c:	e1a00005 	mov	r0, r5
  3a6a40:	eb063b03 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3a6a44:	e5963024 	ldr	r3, [r6, #36]
  3a6a48:	e5962028 	ldr	r2, [r6, #40]
  3a6a4c:	e2844001 	add	r4, r4, #1	; 0x1
  3a6a50:	e1a01004 	mov	r1, r4
  3a6a54:	e0632002 	rsb	r2, r3, r2
  3a6a58:	e1540142 	cmp	r4, r2, asr #2
  3a6a5c:	3afffff5 	bcc	3a6a38 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x1bc>
  3a6a60:	e2861030 	add	r1, r6, #48	; 0x30
  3a6a64:	e1a00005 	mov	r0, r5
  3a6a68:	eb063af9 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3a6a6c:	e1a00005 	mov	r0, r5
  3a6a70:	eb063a5c 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6a74:	e1a01000 	mov	r1, r0
  3a6a78:	e2860034 	add	r0, r6, #52	; 0x34
  3a6a7c:	eb01ccda 	bl	419dec <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x15d4>
  3a6a80:	e5967034 	ldr	r7, [r6, #52]
  3a6a84:	e5963038 	ldr	r3, [r6, #56]
  3a6a88:	e0673003 	rsb	r3, r7, r3
  3a6a8c:	e1b03123 	lsrs	r3, r3, #2
  3a6a90:	0a00000b 	beq	3a6ac4 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x248>
  3a6a94:	e3a08000 	mov	r8, #0	; 0x0
  3a6a98:	e1a04008 	mov	r4, r8
  3a6a9c:	e1a00005 	mov	r0, r5
  3a6aa0:	e2844001 	add	r4, r4, #1	; 0x1
  3a6aa4:	eb063a4f 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6aa8:	e7870108 	str	r0, [r7, r8, lsl #2]
  3a6aac:	e1a08004 	mov	r8, r4
  3a6ab0:	e5967034 	ldr	r7, [r6, #52]
  3a6ab4:	e5963038 	ldr	r3, [r6, #56]
  3a6ab8:	e0673003 	rsb	r3, r7, r3
  3a6abc:	e1540143 	cmp	r4, r3, asr #2
  3a6ac0:	3afffff5 	bcc	3a6a9c <_ZN7Structs11PerfProfile4ReadER10DataStream+0x220>
  3a6ac4:	e1a00005 	mov	r0, r5
  3a6ac8:	eb063a46 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6acc:	e1a01000 	mov	r1, r0
  3a6ad0:	e2860040 	add	r0, r6, #64	; 0x40
  3a6ad4:	eb01ccc4 	bl	419dec <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x15d4>
  3a6ad8:	e5967040 	ldr	r7, [r6, #64]
  3a6adc:	e5963044 	ldr	r3, [r6, #68]
  3a6ae0:	e0673003 	rsb	r3, r7, r3
  3a6ae4:	e1b03123 	lsrs	r3, r3, #2
  3a6ae8:	0a00000b 	beq	3a6b1c <_ZN7Structs11PerfProfile4ReadER10DataStream+0x2a0>
  3a6aec:	e3a08000 	mov	r8, #0	; 0x0
  3a6af0:	e1a04008 	mov	r4, r8
  3a6af4:	e1a00005 	mov	r0, r5
  3a6af8:	e2844001 	add	r4, r4, #1	; 0x1
  3a6afc:	eb063a39 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6b00:	e7870108 	str	r0, [r7, r8, lsl #2]
  3a6b04:	e1a08004 	mov	r8, r4
  3a6b08:	e5967040 	ldr	r7, [r6, #64]
  3a6b0c:	e5963044 	ldr	r3, [r6, #68]
  3a6b10:	e0673003 	rsb	r3, r7, r3
  3a6b14:	e1540143 	cmp	r4, r3, asr #2
  3a6b18:	3afffff5 	bcc	3a6af4 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x278>
  3a6b1c:	e1a00005 	mov	r0, r5
  3a6b20:	eb063a30 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6b24:	e2861050 	add	r1, r6, #80	; 0x50
  3a6b28:	e586004c 	str	r0, [r6, #76]
  3a6b2c:	e1a00005 	mov	r0, r5
  3a6b30:	eb063ac7 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3a6b34:	e1a00005 	mov	r0, r5
  3a6b38:	eb063a05 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  3a6b3c:	e5c60054 	strb	r0, [r6, #84]
  3a6b40:	e1a00005 	mov	r0, r5
  3a6b44:	eb063a27 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6b48:	e5860058 	str	r0, [r6, #88]
  3a6b4c:	e1a00005 	mov	r0, r5
  3a6b50:	eb063a24 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6b54:	e586005c 	str	r0, [r6, #92]
  3a6b58:	e1a00005 	mov	r0, r5
  3a6b5c:	eb063a21 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6b60:	e5860060 	str	r0, [r6, #96]
  3a6b64:	e1a00005 	mov	r0, r5
  3a6b68:	eb063a42 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  3a6b6c:	e5860064 	str	r0, [r6, #100]
  3a6b70:	e1a00005 	mov	r0, r5
  3a6b74:	eb063a1b 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6b78:	e5860068 	str	r0, [r6, #104]
  3a6b7c:	e1a00005 	mov	r0, r5
  3a6b80:	eb063a18 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6b84:	e586006c 	str	r0, [r6, #108]
  3a6b88:	e1a00005 	mov	r0, r5
  3a6b8c:	eb063a39 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  3a6b90:	e5860070 	str	r0, [r6, #112]
  3a6b94:	e1a00005 	mov	r0, r5
  3a6b98:	eb063a12 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6b9c:	e5860074 	str	r0, [r6, #116]
  3a6ba0:	e1a00005 	mov	r0, r5
  3a6ba4:	eb063a0f 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6ba8:	e596407c 	ldr	r4, [r6, #124]
  3a6bac:	e596c078 	ldr	ip, [r6, #120]
  3a6bb0:	e3061db7 	movw	r1, #28087	; 0x6db7
  3a6bb4:	e34b16db 	movt	r1, #46811	; 0xb6db
  3a6bb8:	e59d300c 	ldr	r3, [sp, #12]
  3a6bbc:	e06c2004 	rsb	r2, ip, r4
  3a6bc0:	e1a02142 	asr	r2, r2, #2
  3a6bc4:	e58d3010 	str	r3, [sp, #16]
  3a6bc8:	e3a03000 	mov	r3, #0	; 0x0
  3a6bcc:	e58d3028 	str	r3, [sp, #40]
  3a6bd0:	e0020291 	mul	r2, r1, r2
  3a6bd4:	e58d3014 	str	r3, [sp, #20]
  3a6bd8:	e58d3018 	str	r3, [sp, #24]
  3a6bdc:	e58d301c 	str	r3, [sp, #28]
  3a6be0:	e58d3020 	str	r3, [sp, #32]
  3a6be4:	e58d3024 	str	r3, [sp, #36]
  3a6be8:	e1500002 	cmp	r0, r2
  3a6bec:	2a00015e 	bcs	3a716c <_ZN7Structs11PerfProfile4ReadER10DataStream+0x8f0>
  3a6bf0:	e1a03280 	lsl	r3, r0, #5
  3a6bf4:	e0430100 	sub	r0, r3, r0, lsl #2
  3a6bf8:	e08ca000 	add	sl, ip, r0
  3a6bfc:	e15a0004 	cmp	sl, r4
  3a6c00:	0a000013 	beq	3a6c54 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x3d8>
  3a6c04:	e1a0700a 	mov	r7, sl
  3a6c08:	e5973010 	ldr	r3, [r7, #16]
  3a6c0c:	e3a01000 	mov	r1, #0	; 0x0
  3a6c10:	e1530001 	cmp	r3, r1
  3a6c14:	e1a00003 	mov	r0, r3
  3a6c18:	0a000000 	beq	3a6c20 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x3a4>
  3a6c1c:	ebff95d7 	bl	38c380 <_Z10CustomFreePvi>
  3a6c20:	e5973004 	ldr	r3, [r7, #4]
  3a6c24:	e3a01000 	mov	r1, #0	; 0x0
  3a6c28:	e1530001 	cmp	r3, r1
  3a6c2c:	e1a00003 	mov	r0, r3
  3a6c30:	0a000000 	beq	3a6c38 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x3bc>
  3a6c34:	ebff95d1 	bl	38c380 <_Z10CustomFreePvi>
  3a6c38:	e5978000 	ldr	r8, [r7]
  3a6c3c:	e287701c 	add	r7, r7, #28	; 0x1c
  3a6c40:	e248800c 	sub	r8, r8, #12	; 0xc
  3a6c44:	e1590008 	cmp	r9, r8
  3a6c48:	1a000156 	bne	3a71a8 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x92c>
  3a6c4c:	e1570004 	cmp	r7, r4
  3a6c50:	1affffec 	bne	3a6c08 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x38c>
  3a6c54:	e586a07c 	str	sl, [r6, #124]
  3a6c58:	e59d0020 	ldr	r0, [sp, #32]
  3a6c5c:	e3500000 	cmp	r0, #0	; 0x0
  3a6c60:	0a000001 	beq	3a6c6c <_ZN7Structs11PerfProfile4ReadER10DataStream+0x3f0>
  3a6c64:	e3a01000 	mov	r1, #0	; 0x0
  3a6c68:	ebff95c4 	bl	38c380 <_Z10CustomFreePvi>
  3a6c6c:	e59d0014 	ldr	r0, [sp, #20]
  3a6c70:	e3500000 	cmp	r0, #0	; 0x0
  3a6c74:	0a000001 	beq	3a6c80 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x404>
  3a6c78:	e3a01000 	mov	r1, #0	; 0x0
  3a6c7c:	ebff95bf 	bl	38c380 <_Z10CustomFreePvi>
  3a6c80:	e59d4010 	ldr	r4, [sp, #16]
  3a6c84:	e244400c 	sub	r4, r4, #12	; 0xc
  3a6c88:	e1590004 	cmp	r9, r4
  3a6c8c:	1a000157 	bne	3a71f0 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x974>
  3a6c90:	e5962078 	ldr	r2, [r6, #120]
  3a6c94:	e306bdb7 	movw	fp, #28087	; 0x6db7
  3a6c98:	e596307c 	ldr	r3, [r6, #124]
  3a6c9c:	e34bb6db 	movt	fp, #46811	; 0xb6db
  3a6ca0:	e0623003 	rsb	r3, r2, r3
  3a6ca4:	e1a03143 	asr	r3, r3, #2
  3a6ca8:	e003039b 	mul	r3, fp, r3
  3a6cac:	e3530000 	cmp	r3, #0	; 0x0
  3a6cb0:	0a00005b 	beq	3a6e24 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x5a8>
  3a6cb4:	e3a03000 	mov	r3, #0	; 0x0
  3a6cb8:	e28d1034 	add	r1, sp, #52	; 0x34
  3a6cbc:	e1a07003 	mov	r7, r3
  3a6cc0:	e58d1008 	str	r1, [sp, #8]
  3a6cc4:	ed9f8aec 	flds	s16, [pc, #944]
  3a6cc8:	e1a04283 	lsl	r4, r3, #5
  3a6ccc:	e1a00005 	mov	r0, r5
  3a6cd0:	e0444103 	sub	r4, r4, r3, lsl #2
  3a6cd4:	e0824004 	add	r4, r2, r4
  3a6cd8:	e1a01004 	mov	r1, r4
  3a6cdc:	eb063a5c 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3a6ce0:	e1a00005 	mov	r0, r5
  3a6ce4:	eb0639bf 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6ce8:	ed8d8a0d 	fsts	s16, [sp, #52]
  3a6cec:	e5941008 	ldr	r1, [r4, #8]
  3a6cf0:	e594a004 	ldr	sl, [r4, #4]
  3a6cf4:	e06a3001 	rsb	r3, sl, r1
  3a6cf8:	e1500143 	cmp	r0, r3, asr #2
  3a6cfc:	e1a08000 	mov	r8, r0
  3a6d00:	308a8100 	addcc	r8, sl, r0, lsl #2
  3a6d04:	35848008 	strcc	r8, [r4, #8]
  3a6d08:	3a000009 	bcc	3a6d34 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x4b8>
  3a6d0c:	e284a004 	add	sl, r4, #4	; 0x4
  3a6d10:	e58d1004 	str	r1, [sp, #4]
  3a6d14:	e1a0000a 	mov	r0, sl
  3a6d18:	eb013ba4 	bl	3f5bb0 <_ZNKSt6vectorIf13GameAllocatorIfEE4sizeEv>
  3a6d1c:	e99d000a 	ldmib	sp, {r1, r3}
  3a6d20:	e0602008 	rsb	r2, r0, r8
  3a6d24:	e1a0000a 	mov	r0, sl
  3a6d28:	eb018eef 	bl	40a8ec <_ZNSt6vectorIf13GameAllocatorIfEE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPfS2_EEjRKf>
  3a6d2c:	e5948008 	ldr	r8, [r4, #8]
  3a6d30:	e594a004 	ldr	sl, [r4, #4]
  3a6d34:	e06a8008 	rsb	r8, sl, r8
  3a6d38:	e1b08128 	lsrs	r8, r8, #2
  3a6d3c:	0a00000d 	beq	3a6d78 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x4fc>
  3a6d40:	e3a03000 	mov	r3, #0	; 0x0
  3a6d44:	e1a08003 	mov	r8, r3
  3a6d48:	e1a00005 	mov	r0, r5
  3a6d4c:	e58d3004 	str	r3, [sp, #4]
  3a6d50:	eb0639c8 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  3a6d54:	e59d3004 	ldr	r3, [sp, #4]
  3a6d58:	e2888001 	add	r8, r8, #1	; 0x1
  3a6d5c:	e78a0103 	str	r0, [sl, r3, lsl #2]
  3a6d60:	e1a03008 	mov	r3, r8
  3a6d64:	e594a004 	ldr	sl, [r4, #4]
  3a6d68:	e5942008 	ldr	r2, [r4, #8]
  3a6d6c:	e06a2002 	rsb	r2, sl, r2
  3a6d70:	e1580142 	cmp	r8, r2, asr #2
  3a6d74:	3afffff3 	bcc	3a6d48 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x4cc>
  3a6d78:	e1a00005 	mov	r0, r5
  3a6d7c:	eb063999 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6d80:	ed8d8a0d 	fsts	s16, [sp, #52]
  3a6d84:	e5941014 	ldr	r1, [r4, #20]
  3a6d88:	e594a010 	ldr	sl, [r4, #16]
  3a6d8c:	e06a2001 	rsb	r2, sl, r1
  3a6d90:	e1a02142 	asr	r2, r2, #2
  3a6d94:	e1500002 	cmp	r0, r2
  3a6d98:	308a0100 	addcc	r0, sl, r0, lsl #2
  3a6d9c:	35840014 	strcc	r0, [r4, #20]
  3a6da0:	3a000005 	bcc	3a6dbc <_ZN7Structs11PerfProfile4ReadER10DataStream+0x540>
  3a6da4:	e0622000 	rsb	r2, r2, r0
  3a6da8:	e59d3008 	ldr	r3, [sp, #8]
  3a6dac:	e2840010 	add	r0, r4, #16	; 0x10
  3a6db0:	eb018ecd 	bl	40a8ec <_ZNSt6vectorIf13GameAllocatorIfEE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPfS2_EEjRKf>
  3a6db4:	e5940014 	ldr	r0, [r4, #20]
  3a6db8:	e594a010 	ldr	sl, [r4, #16]
  3a6dbc:	e06a0000 	rsb	r0, sl, r0
  3a6dc0:	e1b00120 	lsrs	r0, r0, #2
  3a6dc4:	0a00000d 	beq	3a6e00 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x584>
  3a6dc8:	e3a03000 	mov	r3, #0	; 0x0
  3a6dcc:	e1a08003 	mov	r8, r3
  3a6dd0:	e1a00005 	mov	r0, r5
  3a6dd4:	e58d3004 	str	r3, [sp, #4]
  3a6dd8:	eb0639a6 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  3a6ddc:	e59d3004 	ldr	r3, [sp, #4]
  3a6de0:	e2888001 	add	r8, r8, #1	; 0x1
  3a6de4:	e78a0103 	str	r0, [sl, r3, lsl #2]
  3a6de8:	e1a03008 	mov	r3, r8
  3a6dec:	e594a010 	ldr	sl, [r4, #16]
  3a6df0:	e5942014 	ldr	r2, [r4, #20]
  3a6df4:	e06a2002 	rsb	r2, sl, r2
  3a6df8:	e1580142 	cmp	r8, r2, asr #2
  3a6dfc:	3afffff3 	bcc	3a6dd0 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x554>
  3a6e00:	e5962078 	ldr	r2, [r6, #120]
  3a6e04:	e2877001 	add	r7, r7, #1	; 0x1
  3a6e08:	e596107c 	ldr	r1, [r6, #124]
  3a6e0c:	e1a03007 	mov	r3, r7
  3a6e10:	e0621001 	rsb	r1, r2, r1
  3a6e14:	e1a01141 	asr	r1, r1, #2
  3a6e18:	e001019b 	mul	r1, fp, r1
  3a6e1c:	e1570001 	cmp	r7, r1
  3a6e20:	3affffa8 	bcc	3a6cc8 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x44c>
  3a6e24:	e1a00005 	mov	r0, r5
  3a6e28:	e28640ac 	add	r4, r6, #172	; 0xac
  3a6e2c:	eb06396d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6e30:	e5860084 	str	r0, [r6, #132]
  3a6e34:	e1a00005 	mov	r0, r5
  3a6e38:	eb06396a 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6e3c:	e5860088 	str	r0, [r6, #136]
  3a6e40:	e1a00005 	mov	r0, r5
  3a6e44:	eb063967 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6e48:	e586008c 	str	r0, [r6, #140]
  3a6e4c:	e1a00005 	mov	r0, r5
  3a6e50:	eb063964 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6e54:	e5860090 	str	r0, [r6, #144]
  3a6e58:	e1a00005 	mov	r0, r5
  3a6e5c:	eb063961 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6e60:	e5860094 	str	r0, [r6, #148]
  3a6e64:	e1a00005 	mov	r0, r5
  3a6e68:	eb06395e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6e6c:	e5860098 	str	r0, [r6, #152]
  3a6e70:	e1a00005 	mov	r0, r5
  3a6e74:	eb06395b 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6e78:	e586009c 	str	r0, [r6, #156]
  3a6e7c:	e1a00005 	mov	r0, r5
  3a6e80:	eb063958 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6e84:	e58600a0 	str	r0, [r6, #160]
  3a6e88:	e1a00005 	mov	r0, r5
  3a6e8c:	eb063955 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6e90:	e58600a4 	str	r0, [r6, #164]
  3a6e94:	e1a00005 	mov	r0, r5
  3a6e98:	eb063952 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6e9c:	e58600a8 	str	r0, [r6, #168]
  3a6ea0:	e1a00005 	mov	r0, r5
  3a6ea4:	eb06394f 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6ea8:	e59d300c 	ldr	r3, [sp, #12]
  3a6eac:	e28d2048 	add	r2, sp, #72	; 0x48
  3a6eb0:	e5223010 	str	r3, [r2, #-16]!
  3a6eb4:	e1a01000 	mov	r1, r0
  3a6eb8:	e1a00004 	mov	r0, r4
  3a6ebc:	eb013a38 	bl	3f57a4 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE6resizeEjS4_>
  3a6ec0:	e59d4038 	ldr	r4, [sp, #56]
  3a6ec4:	e244400c 	sub	r4, r4, #12	; 0xc
  3a6ec8:	e1590004 	cmp	r9, r4
  3a6ecc:	1a0000be 	bne	3a71cc <_ZN7Structs11PerfProfile4ReadER10DataStream+0x950>
  3a6ed0:	e59630ac 	ldr	r3, [r6, #172]
  3a6ed4:	e59620b0 	ldr	r2, [r6, #176]
  3a6ed8:	e0632002 	rsb	r2, r3, r2
  3a6edc:	e1b02122 	lsrs	r2, r2, #2
  3a6ee0:	0a00000b 	beq	3a6f14 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x698>
  3a6ee4:	e3a01000 	mov	r1, #0	; 0x0
  3a6ee8:	e1a04001 	mov	r4, r1
  3a6eec:	e0831101 	add	r1, r3, r1, lsl #2
  3a6ef0:	e1a00005 	mov	r0, r5
  3a6ef4:	eb0639d6 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3a6ef8:	e59630ac 	ldr	r3, [r6, #172]
  3a6efc:	e59620b0 	ldr	r2, [r6, #176]
  3a6f00:	e2844001 	add	r4, r4, #1	; 0x1
  3a6f04:	e1a01004 	mov	r1, r4
  3a6f08:	e0632002 	rsb	r2, r3, r2
  3a6f0c:	e1540142 	cmp	r4, r2, asr #2
  3a6f10:	3afffff5 	bcc	3a6eec <_ZN7Structs11PerfProfile4ReadER10DataStream+0x670>
  3a6f14:	e1a00005 	mov	r0, r5
  3a6f18:	eb063932 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6f1c:	e58600b8 	str	r0, [r6, #184]
  3a6f20:	e1a00005 	mov	r0, r5
  3a6f24:	eb06392f 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6f28:	e58600bc 	str	r0, [r6, #188]
  3a6f2c:	e1a00005 	mov	r0, r5
  3a6f30:	eb06392c 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6f34:	e28610c4 	add	r1, r6, #196	; 0xc4
  3a6f38:	e58600c0 	str	r0, [r6, #192]
  3a6f3c:	e1a00005 	mov	r0, r5
  3a6f40:	eb0639c3 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3a6f44:	e1a00005 	mov	r0, r5
  3a6f48:	eb063926 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6f4c:	e58600c8 	str	r0, [r6, #200]
  3a6f50:	e1a00005 	mov	r0, r5
  3a6f54:	eb063923 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6f58:	e58600cc 	str	r0, [r6, #204]
  3a6f5c:	e1a00005 	mov	r0, r5
  3a6f60:	eb063944 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  3a6f64:	e58600d0 	str	r0, [r6, #208]
  3a6f68:	e1a00005 	mov	r0, r5
  3a6f6c:	eb06391d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6f70:	e58600d4 	str	r0, [r6, #212]
  3a6f74:	e1a00005 	mov	r0, r5
  3a6f78:	eb06393e 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  3a6f7c:	e58600d8 	str	r0, [r6, #216]
  3a6f80:	e1a00005 	mov	r0, r5
  3a6f84:	eb063917 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6f88:	e58600dc 	str	r0, [r6, #220]
  3a6f8c:	e1a00005 	mov	r0, r5
  3a6f90:	eb063914 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6f94:	e58600e0 	str	r0, [r6, #224]
  3a6f98:	e1a00005 	mov	r0, r5
  3a6f9c:	eb063911 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6fa0:	e58600e4 	str	r0, [r6, #228]
  3a6fa4:	e1a00005 	mov	r0, r5
  3a6fa8:	eb06390e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6fac:	e58600e8 	str	r0, [r6, #232]
  3a6fb0:	e1a00005 	mov	r0, r5
  3a6fb4:	eb06390b 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6fb8:	e58600ec 	str	r0, [r6, #236]
  3a6fbc:	e1a00005 	mov	r0, r5
  3a6fc0:	eb063908 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a6fc4:	e59640f4 	ldr	r4, [r6, #244]
  3a6fc8:	e596a0f0 	ldr	sl, [r6, #240]
  3a6fcc:	e59d100c 	ldr	r1, [sp, #12]
  3a6fd0:	e06a2004 	rsb	r2, sl, r4
  3a6fd4:	e1a021c2 	asr	r2, r2, #3
  3a6fd8:	e58d102c 	str	r1, [sp, #44]
  3a6fdc:	e1500002 	cmp	r0, r2
  3a6fe0:	2a00005b 	bcs	3a7154 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x8d8>
  3a6fe4:	e08aa180 	add	sl, sl, r0, lsl #3
  3a6fe8:	e15a0004 	cmp	sl, r4
  3a6fec:	0a000007 	beq	3a7010 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x794>
  3a6ff0:	e1a0700a 	mov	r7, sl
  3a6ff4:	e5978000 	ldr	r8, [r7]
  3a6ff8:	e2877008 	add	r7, r7, #8	; 0x8
  3a6ffc:	e248800c 	sub	r8, r8, #12	; 0xc
  3a7000:	e1590008 	cmp	r9, r8
  3a7004:	1a00005e 	bne	3a7184 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x908>
  3a7008:	e1570004 	cmp	r7, r4
  3a700c:	1afffff8 	bne	3a6ff4 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x778>
  3a7010:	e586a0f4 	str	sl, [r6, #244]
  3a7014:	e59d402c 	ldr	r4, [sp, #44]
  3a7018:	e244400c 	sub	r4, r4, #12	; 0xc
  3a701c:	e1590004 	cmp	r9, r4
  3a7020:	1a000096 	bne	3a7280 <_ZN7Structs11PerfProfile4ReadER10DataStream+0xa04>
  3a7024:	e59670f0 	ldr	r7, [r6, #240]
  3a7028:	e59630f4 	ldr	r3, [r6, #244]
  3a702c:	e0673003 	rsb	r3, r7, r3
  3a7030:	e1b031a3 	lsrs	r3, r3, #3
  3a7034:	0a000013 	beq	3a7088 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x80c>
  3a7038:	e3a03000 	mov	r3, #0	; 0x0
  3a703c:	e1a04003 	mov	r4, r3
  3a7040:	e0877183 	add	r7, r7, r3, lsl #3
  3a7044:	e1a00005 	mov	r0, r5
  3a7048:	e1a01007 	mov	r1, r7
  3a704c:	e2844001 	add	r4, r4, #1	; 0x1
  3a7050:	eb06397f 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3a7054:	e1a00005 	mov	r0, r5
  3a7058:	eb0638e2 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a705c:	e1a03004 	mov	r3, r4
  3a7060:	e5870004 	str	r0, [r7, #4]
  3a7064:	e59670f0 	ldr	r7, [r6, #240]
  3a7068:	e59620f4 	ldr	r2, [r6, #244]
  3a706c:	e0672002 	rsb	r2, r7, r2
  3a7070:	e15401c2 	cmp	r4, r2, asr #3
  3a7074:	3afffff1 	bcc	3a7040 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x7c4>
  3a7078:	ea000002 	b	3a7088 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x80c>
  3a707c:	00000000 	.word	0x00000000
  3a7080:	00adec00 	.word	0x00adec00
  3a7084:	000041b8 	.word	0x000041b8
  3a7088:	e1a00005 	mov	r0, r5
  3a708c:	eb0638d5 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a7090:	e58600fc 	str	r0, [r6, #252]
  3a7094:	e1a00005 	mov	r0, r5
  3a7098:	eb0638f6 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  3a709c:	e5860100 	str	r0, [r6, #256]
  3a70a0:	e1a00005 	mov	r0, r5
  3a70a4:	eb0638f3 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  3a70a8:	e5860104 	str	r0, [r6, #260]
  3a70ac:	e1a00005 	mov	r0, r5
  3a70b0:	eb0638a7 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  3a70b4:	e5c60108 	strb	r0, [r6, #264]
  3a70b8:	e1a00005 	mov	r0, r5
  3a70bc:	eb0638a4 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  3a70c0:	e5c60109 	strb	r0, [r6, #265]
  3a70c4:	e1a00005 	mov	r0, r5
  3a70c8:	eb0638a1 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  3a70cc:	e5c6010a 	strb	r0, [r6, #266]
  3a70d0:	e1a00005 	mov	r0, r5
  3a70d4:	eb06389e 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  3a70d8:	e5c6010b 	strb	r0, [r6, #267]
  3a70dc:	e1a00005 	mov	r0, r5
  3a70e0:	eb06389b 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  3a70e4:	e5c6010c 	strb	r0, [r6, #268]
  3a70e8:	e1a00005 	mov	r0, r5
  3a70ec:	eb063898 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  3a70f0:	e5c6010d 	strb	r0, [r6, #269]
  3a70f4:	e1a00005 	mov	r0, r5
  3a70f8:	eb063895 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  3a70fc:	e5c6010e 	strb	r0, [r6, #270]
  3a7100:	e1a00005 	mov	r0, r5
  3a7104:	eb063892 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  3a7108:	e5c6010f 	strb	r0, [r6, #271]
  3a710c:	e1a00005 	mov	r0, r5
  3a7110:	eb06388f 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  3a7114:	e5c60110 	strb	r0, [r6, #272]
  3a7118:	e1a00005 	mov	r0, r5
  3a711c:	eb0638b1 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  3a7120:	e5860114 	str	r0, [r6, #276]
  3a7124:	e1a00005 	mov	r0, r5
  3a7128:	eb0638d2 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  3a712c:	e5860118 	str	r0, [r6, #280]
  3a7130:	e1a00005 	mov	r0, r5
  3a7134:	eb0638cf 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  3a7138:	e586011c 	str	r0, [r6, #284]
  3a713c:	e1a00005 	mov	r0, r5
  3a7140:	eb0638cc 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  3a7144:	e5860120 	str	r0, [r6, #288]
  3a7148:	e28dd04c 	add	sp, sp, #76	; 0x4c
  3a714c:	ecbd8b02 	vldmia	sp!, {d8}
  3a7150:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3a7154:	e0622000 	rsb	r2, r2, r0
  3a7158:	e1a01004 	mov	r1, r4
  3a715c:	e28600f0 	add	r0, r6, #240	; 0xf0
  3a7160:	e28d302c 	add	r3, sp, #44	; 0x2c
  3a7164:	eb0191a6 	bl	40b804 <_ZNSt6vectorIN7Structs8ATexInfoE13GameAllocatorIS1_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS1_S4_EEjRKS1_>
  3a7168:	eaffffa9 	b	3a7014 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x798>
  3a716c:	e0622000 	rsb	r2, r2, r0
  3a7170:	e1a01004 	mov	r1, r4
  3a7174:	e2860078 	add	r0, r6, #120	; 0x78
  3a7178:	e28d3010 	add	r3, sp, #16	; 0x10
  3a717c:	eb018e90 	bl	40abc4 <_ZNSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS1_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS1_S4_EEjRKS1_>
  3a7180:	eafffeb4 	b	3a6c58 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x3dc>
  3a7184:	e3e01000 	mvn	r1, #0	; 0x0
  3a7188:	e2880008 	add	r0, r8, #8	; 0x8
  3a718c:	eb237353 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3a7190:	e3500000 	cmp	r0, #0	; 0x0
  3a7194:	caffff9b 	bgt	3a7008 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x78c>
  3a7198:	e1a00008 	mov	r0, r8
  3a719c:	e3a01000 	mov	r1, #0	; 0x0
  3a71a0:	ebff9476 	bl	38c380 <_Z10CustomFreePvi>
  3a71a4:	eaffff97 	b	3a7008 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x78c>
  3a71a8:	e3e01000 	mvn	r1, #0	; 0x0
  3a71ac:	e2880008 	add	r0, r8, #8	; 0x8
  3a71b0:	eb23734a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3a71b4:	e3500000 	cmp	r0, #0	; 0x0
  3a71b8:	cafffea3 	bgt	3a6c4c <_ZN7Structs11PerfProfile4ReadER10DataStream+0x3d0>
  3a71bc:	e1a00008 	mov	r0, r8
  3a71c0:	e3a01000 	mov	r1, #0	; 0x0
  3a71c4:	ebff946d 	bl	38c380 <_Z10CustomFreePvi>
  3a71c8:	eafffe9f 	b	3a6c4c <_ZN7Structs11PerfProfile4ReadER10DataStream+0x3d0>
  3a71cc:	e2840008 	add	r0, r4, #8	; 0x8
  3a71d0:	e3e01000 	mvn	r1, #0	; 0x0
  3a71d4:	eb237341 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3a71d8:	e3500000 	cmp	r0, #0	; 0x0
  3a71dc:	caffff3b 	bgt	3a6ed0 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x654>
  3a71e0:	e1a00004 	mov	r0, r4
  3a71e4:	e3a01000 	mov	r1, #0	; 0x0
  3a71e8:	ebff9464 	bl	38c380 <_Z10CustomFreePvi>
  3a71ec:	eaffff37 	b	3a6ed0 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x654>
  3a71f0:	e2840008 	add	r0, r4, #8	; 0x8
  3a71f4:	e3e01000 	mvn	r1, #0	; 0x0
  3a71f8:	eb237338 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3a71fc:	e3500000 	cmp	r0, #0	; 0x0
  3a7200:	cafffea2 	bgt	3a6c90 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x414>
  3a7204:	e1a00004 	mov	r0, r4
  3a7208:	e3a01000 	mov	r1, #0	; 0x0
  3a720c:	ebff945b 	bl	38c380 <_Z10CustomFreePvi>
  3a7210:	eafffe9e 	b	3a6c90 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x414>
  3a7214:	e2840008 	add	r0, r4, #8	; 0x8
  3a7218:	e3e01000 	mvn	r1, #0	; 0x0
  3a721c:	eb23732f 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3a7220:	e3500000 	cmp	r0, #0	; 0x0
  3a7224:	cafffdfc 	bgt	3a6a1c <_ZN7Structs11PerfProfile4ReadER10DataStream+0x1a0>
  3a7228:	e1a00004 	mov	r0, r4
  3a722c:	e3a01000 	mov	r1, #0	; 0x0
  3a7230:	ebff9452 	bl	38c380 <_Z10CustomFreePvi>
  3a7234:	eafffdf8 	b	3a6a1c <_ZN7Structs11PerfProfile4ReadER10DataStream+0x1a0>
  3a7238:	e2840008 	add	r0, r4, #8	; 0x8
  3a723c:	e3e01000 	mvn	r1, #0	; 0x0
  3a7240:	eb237326 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3a7244:	e3500000 	cmp	r0, #0	; 0x0
  3a7248:	cafffdbf 	bgt	3a694c <_ZN7Structs11PerfProfile4ReadER10DataStream+0xd0>
  3a724c:	e1a00004 	mov	r0, r4
  3a7250:	e3a01000 	mov	r1, #0	; 0x0
  3a7254:	ebff9449 	bl	38c380 <_Z10CustomFreePvi>
  3a7258:	eafffdbb 	b	3a694c <_ZN7Structs11PerfProfile4ReadER10DataStream+0xd0>
  3a725c:	e2840008 	add	r0, r4, #8	; 0x8
  3a7260:	e3e01000 	mvn	r1, #0	; 0x0
  3a7264:	eb23731d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3a7268:	e3500000 	cmp	r0, #0	; 0x0
  3a726c:	cafffd98 	bgt	3a68d4 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x58>
  3a7270:	e1a00004 	mov	r0, r4
  3a7274:	e3a01000 	mov	r1, #0	; 0x0
  3a7278:	ebff9440 	bl	38c380 <_Z10CustomFreePvi>
  3a727c:	eafffd94 	b	3a68d4 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x58>
  3a7280:	e2840008 	add	r0, r4, #8	; 0x8
  3a7284:	e3e01000 	mvn	r1, #0	; 0x0
  3a7288:	eb237314 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3a728c:	e3500000 	cmp	r0, #0	; 0x0
  3a7290:	caffff63 	bgt	3a7024 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x7a8>
  3a7294:	e1a00004 	mov	r0, r4
  3a7298:	e3a01000 	mov	r1, #0	; 0x0
  3a729c:	ebff9437 	bl	38c380 <_Z10CustomFreePvi>
  3a72a0:	eaffff5f 	b	3a7024 <_ZN7Structs11PerfProfile4ReadER10DataStream+0x7a8>

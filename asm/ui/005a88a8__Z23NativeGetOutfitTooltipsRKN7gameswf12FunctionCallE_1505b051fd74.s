/* _Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE
 * NativeGetOutfitTooltips(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1587
 * Address: 0x005a88a8  Size: 0x480
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1587
 * Status: analysis listing
 */

005a88a8 <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE>:
  5a88a8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5a88ac:	ed2d8b02 	vstmdb	sp!, {d8}
  5a88b0:	e59f544c 	ldr	r5, [pc, #1100]	; 5a8d04 <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x45c>
  5a88b4:	e59f844c 	ldr	r8, [pc, #1100]	; 5a8d08 <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x460>
  5a88b8:	e24ddf59 	sub	sp, sp, #356	; 0x164
  5a88bc:	e08f5005 	add	r5, pc, r5
  5a88c0:	e590200c 	ldr	r2, [r0, #12]
  5a88c4:	e5903014 	ldr	r3, [r0, #20]
  5a88c8:	e1a04000 	mov	r4, r0
  5a88cc:	e7951008 	ldr	r1, [r5, r8]
  5a88d0:	e59f6434 	ldr	r6, [pc, #1076]	; 5a8d0c <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x464>
  5a88d4:	e0833083 	add	r3, r3, r3, lsl #1
  5a88d8:	e5911000 	ldr	r1, [r1]
  5a88dc:	e58d115c 	str	r1, [sp, #348]
  5a88e0:	e5922000 	ldr	r2, [r2]
  5a88e4:	e0820103 	add	r0, r2, r3, lsl #2
  5a88e8:	eb11be72 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5a88ec:	e5943014 	ldr	r3, [r4, #20]
  5a88f0:	e594200c 	ldr	r2, [r4, #12]
  5a88f4:	e2433001 	sub	r3, r3, #1	; 0x1
  5a88f8:	e0833083 	add	r3, r3, r3, lsl #1
  5a88fc:	e5922000 	ldr	r2, [r2]
  5a8900:	e1a03103 	lsl	r3, r3, #2
  5a8904:	e082c003 	add	ip, r2, r3
  5a8908:	e19230d3 	ldrsb	r3, [r2, r3]
  5a890c:	e3072aec 	movw	r2, #31468	; 0x7aec
  5a8910:	e3402001 	movt	r2, #1	; 0x1
  5a8914:	e3530005 	cmp	r3, #5	; 0x5
  5a8918:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5a891c:	e3403001 	movt	r3, #1	; 0x1
  5a8920:	13a04000 	movne	r4, #0	; 0x0
  5a8924:	059c4004 	ldreq	r4, [ip, #4]
  5a8928:	ec410b17 	vmov	d7, r0, r1
  5a892c:	e59f13dc 	ldr	r1, [pc, #988]	; 5a8d10 <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x468>
  5a8930:	eebd8bc7 	ftosizd	s16, d7
  5a8934:	e7950001 	ldr	r0, [r5, r1]
  5a8938:	e3a01000 	mov	r1, #0	; 0x0
  5a893c:	e58d1014 	str	r1, [sp, #20]
  5a8940:	e58d100c 	str	r1, [sp, #12]
  5a8944:	e5900000 	ldr	r0, [r0]
  5a8948:	e58d1010 	str	r1, [sp, #16]
  5a894c:	e7907002 	ldr	r7, [r0, r2]
  5a8950:	e790a003 	ldr	sl, [r0, r3]
  5a8954:	eb1a20b1 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  5a8958:	e7953006 	ldr	r3, [r5, r6]
  5a895c:	e30213cb 	movw	r1, #9163	; 0x23cb
  5a8960:	e5933000 	ldr	r3, [r3]
  5a8964:	e593267c 	ldr	r2, [r3, #1660]
  5a8968:	e2822001 	add	r2, r2, #1	; 0x1
  5a896c:	eb003112 	bl	5b4dbc <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x1e98>
  5a8970:	ee183a10 	fmrs	r3, s16
  5a8974:	e3530003 	cmp	r3, #3	; 0x3
  5a8978:	908ff103 	addls	pc, pc, r3, lsl #2
  5a897c:	ea00008b 	b	5a8bb0 <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x308>
  5a8980:	ea000046 	b	5a8aa0 <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x1f8>
  5a8984:	ea000067 	b	5a8b28 <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x280>
  5a8988:	ea000022 	b	5a8a18 <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x170>
  5a898c:	eaffffff 	b	5a8990 <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0xe8>
  5a8990:	e7953006 	ldr	r3, [r5, r6]
  5a8994:	e5930000 	ldr	r0, [r3]
  5a8998:	e3500000 	cmp	r0, #0	; 0x0
  5a899c:	0a000000 	beq	5a89a4 <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0xfc>
  5a89a0:	ebfc3a25 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5a89a4:	e5903004 	ldr	r3, [r0, #4]
  5a89a8:	e3011129 	movw	r1, #4393	; 0x1129
  5a89ac:	e1a0000a 	mov	r0, sl
  5a89b0:	e28d605c 	add	r6, sp, #92	; 0x5c
  5a89b4:	e28d901c 	add	r9, sp, #28	; 0x1c
  5a89b8:	e593b00c 	ldr	fp, [r3, #12]
  5a89bc:	ebfdeee1 	bl	524548 <_ZNK13StringManager9getStringEi>
  5a89c0:	e5973070 	ldr	r3, [r7, #112]
  5a89c4:	e59f1348 	ldr	r1, [pc, #840]	; 5a8d14 <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x46c>
  5a89c8:	e0030b93 	mul	r3, r3, fp
  5a89cc:	e08f1001 	add	r1, pc, r1
  5a89d0:	e1a02000 	mov	r2, r0
  5a89d4:	e1a00006 	mov	r0, r6
  5a89d8:	ebf7220b 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  5a89dc:	e5971074 	ldr	r1, [r7, #116]
  5a89e0:	e1a0000a 	mov	r0, sl
  5a89e4:	ebfdeed7 	bl	524548 <_ZNK13StringManager9getStringEi>
  5a89e8:	e28d204c 	add	r2, sp, #76	; 0x4c
  5a89ec:	e1a01000 	mov	r1, r0
  5a89f0:	e1a00009 	mov	r0, r9
  5a89f4:	ebf93193 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5a89f8:	e1a01009 	mov	r1, r9
  5a89fc:	e28d000c 	add	r0, sp, #12	; 0xc
  5a8a00:	ebf93606 	bl	3f6220 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE9push_backERKS4_>
  5a8a04:	e59d001c 	ldr	r0, [sp, #28]
  5a8a08:	e28d1038 	add	r1, sp, #56	; 0x38
  5a8a0c:	e240000c 	sub	r0, r0, #12	; 0xc
  5a8a10:	ebf97192 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5a8a14:	ea000066 	b	5a8bb4 <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x30c>
  5a8a18:	e7953006 	ldr	r3, [r5, r6]
  5a8a1c:	e5930000 	ldr	r0, [r3]
  5a8a20:	e3500000 	cmp	r0, #0	; 0x0
  5a8a24:	0a000000 	beq	5a8a2c <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x184>
  5a8a28:	ebfc3a03 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5a8a2c:	e5903004 	ldr	r3, [r0, #4]
  5a8a30:	e3011127 	movw	r1, #4391	; 0x1127
  5a8a34:	e1a0000a 	mov	r0, sl
  5a8a38:	e28d605c 	add	r6, sp, #92	; 0x5c
  5a8a3c:	e28d9020 	add	r9, sp, #32	; 0x20
  5a8a40:	e593b008 	ldr	fp, [r3, #8]
  5a8a44:	ebfdeebf 	bl	524548 <_ZNK13StringManager9getStringEi>
  5a8a48:	e5973060 	ldr	r3, [r7, #96]
  5a8a4c:	e59f12c4 	ldr	r1, [pc, #708]	; 5a8d18 <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x470>
  5a8a50:	e0030b93 	mul	r3, r3, fp
  5a8a54:	e08f1001 	add	r1, pc, r1
  5a8a58:	e1a02000 	mov	r2, r0
  5a8a5c:	e1a00006 	mov	r0, r6
  5a8a60:	ebf721e9 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  5a8a64:	e5971064 	ldr	r1, [r7, #100]
  5a8a68:	e1a0000a 	mov	r0, sl
  5a8a6c:	ebfdeeb5 	bl	524548 <_ZNK13StringManager9getStringEi>
  5a8a70:	e28d2050 	add	r2, sp, #80	; 0x50
  5a8a74:	e1a01000 	mov	r1, r0
  5a8a78:	e1a00009 	mov	r0, r9
  5a8a7c:	ebf93171 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5a8a80:	e1a01009 	mov	r1, r9
  5a8a84:	e28d000c 	add	r0, sp, #12	; 0xc
  5a8a88:	ebf935e4 	bl	3f6220 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE9push_backERKS4_>
  5a8a8c:	e59d0020 	ldr	r0, [sp, #32]
  5a8a90:	e28d103c 	add	r1, sp, #60	; 0x3c
  5a8a94:	e240000c 	sub	r0, r0, #12	; 0xc
  5a8a98:	ebf97170 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5a8a9c:	ea000044 	b	5a8bb4 <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x30c>
  5a8aa0:	e7953006 	ldr	r3, [r5, r6]
  5a8aa4:	e5930000 	ldr	r0, [r3]
  5a8aa8:	e3500000 	cmp	r0, #0	; 0x0
  5a8aac:	0a000000 	beq	5a8ab4 <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x20c>
  5a8ab0:	ebfc39e1 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5a8ab4:	e5903004 	ldr	r3, [r0, #4]
  5a8ab8:	e3011123 	movw	r1, #4387	; 0x1123
  5a8abc:	e1a0000a 	mov	r0, sl
  5a8ac0:	e28d605c 	add	r6, sp, #92	; 0x5c
  5a8ac4:	e28d9028 	add	r9, sp, #40	; 0x28
  5a8ac8:	e593b000 	ldr	fp, [r3]
  5a8acc:	ebfdee9d 	bl	524548 <_ZNK13StringManager9getStringEi>
  5a8ad0:	e5973068 	ldr	r3, [r7, #104]
  5a8ad4:	e59f1240 	ldr	r1, [pc, #576]	; 5a8d1c <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x474>
  5a8ad8:	e0030b93 	mul	r3, r3, fp
  5a8adc:	e08f1001 	add	r1, pc, r1
  5a8ae0:	e1a02000 	mov	r2, r0
  5a8ae4:	e1a00006 	mov	r0, r6
  5a8ae8:	ebf721c7 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  5a8aec:	e597106c 	ldr	r1, [r7, #108]
  5a8af0:	e1a0000a 	mov	r0, sl
  5a8af4:	ebfdee93 	bl	524548 <_ZNK13StringManager9getStringEi>
  5a8af8:	e28d2058 	add	r2, sp, #88	; 0x58
  5a8afc:	e1a01000 	mov	r1, r0
  5a8b00:	e1a00009 	mov	r0, r9
  5a8b04:	ebf9314f 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5a8b08:	e1a01009 	mov	r1, r9
  5a8b0c:	e28d000c 	add	r0, sp, #12	; 0xc
  5a8b10:	ebf935c2 	bl	3f6220 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE9push_backERKS4_>
  5a8b14:	e59d0028 	ldr	r0, [sp, #40]
  5a8b18:	e28d1044 	add	r1, sp, #68	; 0x44
  5a8b1c:	e240000c 	sub	r0, r0, #12	; 0xc
  5a8b20:	ebf9714e 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5a8b24:	ea000022 	b	5a8bb4 <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x30c>
  5a8b28:	e7953006 	ldr	r3, [r5, r6]
  5a8b2c:	e5930000 	ldr	r0, [r3]
  5a8b30:	e3500000 	cmp	r0, #0	; 0x0
  5a8b34:	0a000000 	beq	5a8b3c <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x294>
  5a8b38:	ebfc39bf 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5a8b3c:	e5903004 	ldr	r3, [r0, #4]
  5a8b40:	e3011125 	movw	r1, #4389	; 0x1125
  5a8b44:	e1a0000a 	mov	r0, sl
  5a8b48:	e28d605c 	add	r6, sp, #92	; 0x5c
  5a8b4c:	e28d9024 	add	r9, sp, #36	; 0x24
  5a8b50:	e593b004 	ldr	fp, [r3, #4]
  5a8b54:	ebfdee7b 	bl	524548 <_ZNK13StringManager9getStringEi>
  5a8b58:	e5973078 	ldr	r3, [r7, #120]
  5a8b5c:	e59f11bc 	ldr	r1, [pc, #444]	; 5a8d20 <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x478>
  5a8b60:	e0030b93 	mul	r3, r3, fp
  5a8b64:	e08f1001 	add	r1, pc, r1
  5a8b68:	e1a02000 	mov	r2, r0
  5a8b6c:	e1a00006 	mov	r0, r6
  5a8b70:	ebf721a5 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  5a8b74:	e597107c 	ldr	r1, [r7, #124]
  5a8b78:	e1a0000a 	mov	r0, sl
  5a8b7c:	ebfdee71 	bl	524548 <_ZNK13StringManager9getStringEi>
  5a8b80:	e28d2054 	add	r2, sp, #84	; 0x54
  5a8b84:	e1a01000 	mov	r1, r0
  5a8b88:	e1a00009 	mov	r0, r9
  5a8b8c:	ebf9312d 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5a8b90:	e1a01009 	mov	r1, r9
  5a8b94:	e28d000c 	add	r0, sp, #12	; 0xc
  5a8b98:	ebf935a0 	bl	3f6220 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE9push_backERKS4_>
  5a8b9c:	e59d0024 	ldr	r0, [sp, #36]
  5a8ba0:	e28d1040 	add	r1, sp, #64	; 0x40
  5a8ba4:	e240000c 	sub	r0, r0, #12	; 0xc
  5a8ba8:	ebf9712c 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5a8bac:	ea000000 	b	5a8bb4 <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x30c>
  5a8bb0:	e28d605c 	add	r6, sp, #92	; 0x5c
  5a8bb4:	e1a00006 	mov	r0, r6
  5a8bb8:	ebf71e69 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5a8bbc:	e28d2048 	add	r2, sp, #72	; 0x48
  5a8bc0:	e0861000 	add	r1, r6, r0
  5a8bc4:	e1a00006 	mov	r0, r6
  5a8bc8:	ebfba343 	bl	4918dc <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE12_S_constructIPKcEEPcT_S8_RKS2_>
  5a8bcc:	e59d6010 	ldr	r6, [sp, #16]
  5a8bd0:	e59d3014 	ldr	r3, [sp, #20]
  5a8bd4:	e1560003 	cmp	r6, r3
  5a8bd8:	e58d0018 	str	r0, [sp, #24]
  5a8bdc:	0a000038 	beq	5a8cc4 <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x41c>
  5a8be0:	e3560000 	cmp	r6, #0	; 0x0
  5a8be4:	0a000006 	beq	5a8c04 <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x35c>
  5a8be8:	e240000c 	sub	r0, r0, #12	; 0xc
  5a8bec:	e28d102c 	add	r1, sp, #44	; 0x2c
  5a8bf0:	e28d2030 	add	r2, sp, #48	; 0x30
  5a8bf4:	ebf97129 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  5a8bf8:	e5860000 	str	r0, [r6]
  5a8bfc:	e59d6010 	ldr	r6, [sp, #16]
  5a8c00:	e59d0018 	ldr	r0, [sp, #24]
  5a8c04:	e2866004 	add	r6, r6, #4	; 0x4
  5a8c08:	e58d6010 	str	r6, [sp, #16]
  5a8c0c:	e240000c 	sub	r0, r0, #12	; 0xc
  5a8c10:	e28d1034 	add	r1, sp, #52	; 0x34
  5a8c14:	ebf97111 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5a8c18:	e1a00004 	mov	r0, r4
  5a8c1c:	ebffc197 	bl	599280 <_Z10EraseArrayPN7gameswf7ASArrayE>
  5a8c20:	e3a0a000 	mov	sl, #0	; 0x0
  5a8c24:	e59d600c 	ldr	r6, [sp, #12]
  5a8c28:	e1a0700d 	mov	r7, sp
  5a8c2c:	ea000009 	b	5a8c58 <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x3b0>
  5a8c30:	e4961004 	ldr	r1, [r6], #4
  5a8c34:	e1a0000d 	mov	r0, sp
  5a8c38:	e5cda000 	strb	sl, [sp]
  5a8c3c:	e5cda001 	strb	sl, [sp, #1]
  5a8c40:	eb11c199 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5a8c44:	e1a00004 	mov	r0, r4
  5a8c48:	e1a0100d 	mov	r1, sp
  5a8c4c:	eb0f5947 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5a8c50:	e1a0000d 	mov	r0, sp
  5a8c54:	eb11bf1b 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a8c58:	e59d0010 	ldr	r0, [sp, #16]
  5a8c5c:	e1500006 	cmp	r0, r6
  5a8c60:	1afffff2 	bne	5a8c30 <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x388>
  5a8c64:	e59d400c 	ldr	r4, [sp, #12]
  5a8c68:	e1560004 	cmp	r6, r4
  5a8c6c:	0a000008 	beq	5a8c94 <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x3ec>
  5a8c70:	e59f30ac 	ldr	r3, [pc, #172]	; 5a8d24 <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x47c>
  5a8c74:	e795a003 	ldr	sl, [r5, r3]
  5a8c78:	e4947004 	ldr	r7, [r4], #4
  5a8c7c:	e247700c 	sub	r7, r7, #12	; 0xc
  5a8c80:	e157000a 	cmp	r7, sl
  5a8c84:	1a000014 	bne	5a8cdc <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x434>
  5a8c88:	e1560004 	cmp	r6, r4
  5a8c8c:	1afffff9 	bne	5a8c78 <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x3d0>
  5a8c90:	e59d000c 	ldr	r0, [sp, #12]
  5a8c94:	e3500000 	cmp	r0, #0	; 0x0
  5a8c98:	0a000001 	beq	5a8ca4 <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x3fc>
  5a8c9c:	e3a01000 	mov	r1, #0	; 0x0
  5a8ca0:	ebf78db6 	bl	38c380 <_Z10CustomFreePvi>
  5a8ca4:	e7953008 	ldr	r3, [r5, r8]
  5a8ca8:	e59d215c 	ldr	r2, [sp, #348]
  5a8cac:	e5933000 	ldr	r3, [r3]
  5a8cb0:	e1520003 	cmp	r2, r3
  5a8cb4:	1a000011 	bne	5a8d00 <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x458>
  5a8cb8:	e28ddf59 	add	sp, sp, #356	; 0x164
  5a8cbc:	ecbd8b02 	vldmia	sp!, {d8}
  5a8cc0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5a8cc4:	e28d000c 	add	r0, sp, #12	; 0xc
  5a8cc8:	e1a01006 	mov	r1, r6
  5a8ccc:	e28d2018 	add	r2, sp, #24	; 0x18
  5a8cd0:	eb002893 	bl	5b2f24 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_>
  5a8cd4:	e59d0018 	ldr	r0, [sp, #24]
  5a8cd8:	eaffffcb 	b	5a8c0c <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x364>
  5a8cdc:	e2870008 	add	r0, r7, #8	; 0x8
  5a8ce0:	e3e01000 	mvn	r1, #0	; 0x0
  5a8ce4:	eb1b6c7d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5a8ce8:	e3500000 	cmp	r0, #0	; 0x0
  5a8cec:	caffffe5 	bgt	5a8c88 <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x3e0>
  5a8cf0:	e1a00007 	mov	r0, r7
  5a8cf4:	e3a01000 	mov	r1, #0	; 0x0
  5a8cf8:	ebf78da0 	bl	38c380 <_Z10CustomFreePvi>
  5a8cfc:	eaffffe1 	b	5a8c88 <_Z23NativeGetOutfitTooltipsRKN7gameswf12FunctionCallE+0x3e0>
  5a8d00:	ebf71f49 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5a8d04:	008dcbe8 	.word	0x008dcbe8
  5a8d08:	00004038 	.word	0x00004038
  5a8d0c:	00003748 	.word	0x00003748
  5a8d10:	000047e0 	.word	0x000047e0
  5a8d14:	007a75b8 	.word	0x007a75b8
  5a8d18:	007a7530 	.word	0x007a7530
  5a8d1c:	007a74a8 	.word	0x007a74a8
  5a8d20:	007a7420 	.word	0x007a7420
  5a8d24:	000041b8 	.word	0x000041b8

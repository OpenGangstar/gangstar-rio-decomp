/* _ZN16AnimationManager17loadAnimationSetsEPKc
 * AnimationManager::loadAnimationSets(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31579
 * Address: 0x005e6960  Size: 0x4bc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31579
 * Status: analysis listing
 */

005e6960 <_ZN16AnimationManager17loadAnimationSetsEPKc>:
  5e6960:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5e6964:	e59f449c 	ldr	r4, [pc, #1180]	; 5e6e08 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x4a8>
  5e6968:	e59f049c 	ldr	r0, [pc, #1180]	; 5e6e0c <_ZN16AnimationManager17loadAnimationSetsEPKc+0x4ac>
  5e696c:	e24ddd1e 	sub	sp, sp, #1920	; 0x780
  5e6970:	e08f4004 	add	r4, pc, r4
  5e6974:	e24dd004 	sub	sp, sp, #4	; 0x4
  5e6978:	e59f5490 	ldr	r5, [pc, #1168]	; 5e6e10 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x4b0>
  5e697c:	e3056ce5 	movw	r6, #23781	; 0x5ce5
  5e6980:	e7943000 	ldr	r3, [r4, r0]
  5e6984:	e34c6b12 	movt	r6, #51986	; 0xcb12
  5e6988:	e58d0000 	str	r0, [sp]
  5e698c:	e59f7480 	ldr	r7, [pc, #1152]	; 5e6e14 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x4b4>
  5e6990:	e5933000 	ldr	r3, [r3]
  5e6994:	e1a00003 	mov	r0, r3
  5e6998:	e5933000 	ldr	r3, [r3]
  5e699c:	e1a0e00f 	mov	lr, pc
  5e69a0:	e593f01c 	ldr	pc, [r3, #28]
  5e69a4:	e28d1d1e 	add	r1, sp, #1920	; 0x780
  5e69a8:	e3a02004 	mov	r2, #4	; 0x4
  5e69ac:	e3a03000 	mov	r3, #0	; 0x0
  5e69b0:	e3a0e000 	mov	lr, #0	; 0x0
  5e69b4:	e521e008 	str	lr, [r1, #-8]!
  5e69b8:	e58d077c 	str	r0, [sp, #1916]
  5e69bc:	e590c000 	ldr	ip, [r0]
  5e69c0:	e1a0e00f 	mov	lr, pc
  5e69c4:	e59cf014 	ldr	pc, [ip, #20]
  5e69c8:	e794a005 	ldr	sl, [r4, r5]
  5e69cc:	e59db778 	ldr	fp, [sp, #1912]
  5e69d0:	e7942007 	ldr	r2, [r4, r7]
  5e69d4:	e59a8004 	ldr	r8, [sl, #4]
  5e69d8:	e1a0300b 	mov	r3, fp
  5e69dc:	e59a1000 	ldr	r1, [sl]
  5e69e0:	e2822008 	add	r2, r2, #8	; 0x8
  5e69e4:	e58d23c4 	str	r2, [sp, #964]
  5e69e8:	e0619008 	rsb	r9, r1, r8
  5e69ec:	e1a09149 	asr	r9, r9, #2
  5e69f0:	e0090996 	mul	r9, r6, r9
  5e69f4:	e15b0009 	cmp	fp, r9
  5e69f8:	2a000027 	bcs	5e6a9c <_ZN16AnimationManager17loadAnimationSetsEPKc+0x13c>
  5e69fc:	e3a03fed 	mov	r3, #948	; 0x3b4
  5e6a00:	e0211b93 	mla	r1, r3, fp, r1
  5e6a04:	e1510008 	cmp	r1, r8
  5e6a08:	0a000004 	beq	5e6a20 <_ZN16AnimationManager17loadAnimationSetsEPKc+0xc0>
  5e6a0c:	e1a03001 	mov	r3, r1
  5e6a10:	e48323b4 	str	r2, [r3], #948
  5e6a14:	e1530008 	cmp	r3, r8
  5e6a18:	1afffffc 	bne	5e6a10 <_ZN16AnimationManager17loadAnimationSetsEPKc+0xb0>
  5e6a1c:	e59db778 	ldr	fp, [sp, #1912]
  5e6a20:	e7942005 	ldr	r2, [r4, r5]
  5e6a24:	e1a0300b 	mov	r3, fp
  5e6a28:	e5821004 	str	r1, [r2, #4]
  5e6a2c:	e3530000 	cmp	r3, #0	; 0x0
  5e6a30:	da00000d 	ble	5e6a6c <_ZN16AnimationManager17loadAnimationSetsEPKc+0x10c>
  5e6a34:	e7947005 	ldr	r7, [r4, r5]
  5e6a38:	e3a05000 	mov	r5, #0	; 0x0
  5e6a3c:	e1a06005 	mov	r6, r5
  5e6a40:	e5973000 	ldr	r3, [r7]
  5e6a44:	e2866001 	add	r6, r6, #1	; 0x1
  5e6a48:	e59d177c 	ldr	r1, [sp, #1916]
  5e6a4c:	e0830005 	add	r0, r3, r5
  5e6a50:	e7933005 	ldr	r3, [r3, r5]
  5e6a54:	e2855fed 	add	r5, r5, #948	; 0x3b4
  5e6a58:	e1a0e00f 	mov	lr, pc
  5e6a5c:	e593f004 	ldr	pc, [r3, #4]
  5e6a60:	e59d3778 	ldr	r3, [sp, #1912]
  5e6a64:	e1530006 	cmp	r3, r6
  5e6a68:	cafffff4 	bgt	5e6a40 <_ZN16AnimationManager17loadAnimationSetsEPKc+0xe0>
  5e6a6c:	e59d2000 	ldr	r2, [sp]
  5e6a70:	e28d1e77 	add	r1, sp, #1904	; 0x770
  5e6a74:	e281100c 	add	r1, r1, #12	; 0xc
  5e6a78:	e7943002 	ldr	r3, [r4, r2]
  5e6a7c:	e5933000 	ldr	r3, [r3]
  5e6a80:	e1a00003 	mov	r0, r3
  5e6a84:	e5933000 	ldr	r3, [r3]
  5e6a88:	e1a0e00f 	mov	lr, pc
  5e6a8c:	e593f014 	ldr	pc, [r3, #20]
  5e6a90:	e28ddfe1 	add	sp, sp, #900	; 0x384
  5e6a94:	e28ddb01 	add	sp, sp, #1024	; 0x400
  5e6a98:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5e6a9c:	e05bb009 	subs	fp, fp, r9
  5e6aa0:	0affffe1 	beq	5e6a2c <_ZN16AnimationManager17loadAnimationSetsEPKc+0xcc>
  5e6aa4:	e59a3008 	ldr	r3, [sl, #8]
  5e6aa8:	e28d1ff1 	add	r1, sp, #964	; 0x3c4
  5e6aac:	e58d1004 	str	r1, [sp, #4]
  5e6ab0:	e0683003 	rsb	r3, r8, r3
  5e6ab4:	e1a03143 	asr	r3, r3, #2
  5e6ab8:	e0030396 	mul	r3, r6, r3
  5e6abc:	e15b0003 	cmp	fp, r3
  5e6ac0:	8a00003a 	bhi	5e6bb0 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x250>
  5e6ac4:	e28d9010 	add	r9, sp, #16	; 0x10
  5e6ac8:	e1a00009 	mov	r0, r9
  5e6acc:	ebfffdc2 	bl	5e61dc <_ZN4Data12AnimationSetC1ERKS0_>
  5e6ad0:	e59a7004 	ldr	r7, [sl, #4]
  5e6ad4:	e0683007 	rsb	r3, r8, r7
  5e6ad8:	e1a03143 	asr	r3, r3, #2
  5e6adc:	e0030396 	mul	r3, r6, r3
  5e6ae0:	e15b0003 	cmp	fp, r3
  5e6ae4:	e58d3004 	str	r3, [sp, #4]
  5e6ae8:	2a000087 	bcs	5e6d0c <_ZN16AnimationManager17loadAnimationSetsEPKc+0x3ac>
  5e6aec:	e3a03fed 	mov	r3, #948	; 0x3b4
  5e6af0:	e0030b93 	mul	r3, r3, fp
  5e6af4:	e063b007 	rsb	fp, r3, r7
  5e6af8:	e157000b 	cmp	r7, fp
  5e6afc:	e58d3004 	str	r3, [sp, #4]
  5e6b00:	0a00000b 	beq	5e6b34 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x1d4>
  5e6b04:	e1a0600b 	mov	r6, fp
  5e6b08:	e1a0a007 	mov	sl, r7
  5e6b0c:	ea000000 	b	5e6b14 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x1b4>
  5e6b10:	e28aafed 	add	sl, sl, #948	; 0x3b4
  5e6b14:	e35a0000 	cmp	sl, #0	; 0x0
  5e6b18:	0a000002 	beq	5e6b28 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x1c8>
  5e6b1c:	e1a0000a 	mov	r0, sl
  5e6b20:	e1a01006 	mov	r1, r6
  5e6b24:	ebfffdac 	bl	5e61dc <_ZN4Data12AnimationSetC1ERKS0_>
  5e6b28:	e2866fed 	add	r6, r6, #948	; 0x3b4
  5e6b2c:	e1570006 	cmp	r7, r6
  5e6b30:	1afffff6 	bne	5e6b10 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x1b0>
  5e6b34:	e068600b 	rsb	r6, r8, fp
  5e6b38:	e3053ce5 	movw	r3, #23781	; 0x5ce5
  5e6b3c:	e34c3b12 	movt	r3, #51986	; 0xcb12
  5e6b40:	e7942005 	ldr	r2, [r4, r5]
  5e6b44:	e1a06146 	asr	r6, r6, #2
  5e6b48:	e59d0004 	ldr	r0, [sp, #4]
  5e6b4c:	e0060693 	mul	r6, r3, r6
  5e6b50:	e5923004 	ldr	r3, [r2, #4]
  5e6b54:	e0833000 	add	r3, r3, r0
  5e6b58:	e5823004 	str	r3, [r2, #4]
  5e6b5c:	e3560000 	cmp	r6, #0	; 0x0
  5e6b60:	da000006 	ble	5e6b80 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x220>
  5e6b64:	e2477fed 	sub	r7, r7, #948	; 0x3b4
  5e6b68:	e24bbfed 	sub	fp, fp, #948	; 0x3b4
  5e6b6c:	e1a00007 	mov	r0, r7
  5e6b70:	e1a0100b 	mov	r1, fp
  5e6b74:	ebfb029b 	bl	4a75e8 <_ZN4Data12AnimationSetaSERKS0_>
  5e6b78:	e2566001 	subs	r6, r6, #1	; 0x1
  5e6b7c:	1afffff8 	bne	5e6b64 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x204>
  5e6b80:	e59d1004 	ldr	r1, [sp, #4]
  5e6b84:	e0886001 	add	r6, r8, r1
  5e6b88:	e1580006 	cmp	r8, r6
  5e6b8c:	0a000005 	beq	5e6ba8 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x248>
  5e6b90:	e1a00008 	mov	r0, r8
  5e6b94:	e1a01009 	mov	r1, r9
  5e6b98:	e2888fed 	add	r8, r8, #948	; 0x3b4
  5e6b9c:	ebfb0291 	bl	4a75e8 <_ZN4Data12AnimationSetaSERKS0_>
  5e6ba0:	e1560008 	cmp	r6, r8
  5e6ba4:	1afffff9 	bne	5e6b90 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x230>
  5e6ba8:	e59d3778 	ldr	r3, [sp, #1912]
  5e6bac:	eaffff9e 	b	5e6a2c <_ZN16AnimationManager17loadAnimationSetsEPKc+0xcc>
  5e6bb0:	eb000188 	bl	5e71d8 <_ZNSt6vectorIN4Data12AnimationSetE13GameAllocatorIS1_EED1Ev+0x148>
  5e6bb4:	e302317c 	movw	r3, #8572	; 0x217c
  5e6bb8:	e3403045 	movt	r3, #69	; 0x45
  5e6bbc:	e1a02003 	mov	r2, r3
  5e6bc0:	e0603003 	rsb	r3, r0, r3
  5e6bc4:	e15b0003 	cmp	fp, r3
  5e6bc8:	8a00008b 	bhi	5e6dfc <_ZN16AnimationManager17loadAnimationSetsEPKc+0x49c>
  5e6bcc:	e150000b 	cmp	r0, fp
  5e6bd0:	20803000 	addcs	r3, r0, r0
  5e6bd4:	3080300b 	addcc	r3, r0, fp
  5e6bd8:	e1500003 	cmp	r0, r3
  5e6bdc:	83e010cf 	mvnhi	r1, #207	; 0xcf
  5e6be0:	858d100c 	strhi	r1, [sp, #12]
  5e6be4:	9a000075 	bls	5e6dc0 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x460>
  5e6be8:	e59d000c 	ldr	r0, [sp, #12]
  5e6bec:	ebf695dd 	bl	38c368 <_Z11CustomAllocj>
  5e6bf0:	e1a02000 	mov	r2, r0
  5e6bf4:	e58d0008 	str	r0, [sp, #8]
  5e6bf8:	e3a06fed 	mov	r6, #948	; 0x3b4
  5e6bfc:	e1a0a00b 	mov	sl, fp
  5e6c00:	e0262996 	mla	r6, r6, r9, r2
  5e6c04:	ea000000 	b	5e6c0c <_ZN16AnimationManager17loadAnimationSetsEPKc+0x2ac>
  5e6c08:	e2866fed 	add	r6, r6, #948	; 0x3b4
  5e6c0c:	e3560000 	cmp	r6, #0	; 0x0
  5e6c10:	0a000002 	beq	5e6c20 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x2c0>
  5e6c14:	e1a00006 	mov	r0, r6
  5e6c18:	e59d1004 	ldr	r1, [sp, #4]
  5e6c1c:	ebfffd6e 	bl	5e61dc <_ZN4Data12AnimationSetC1ERKS0_>
  5e6c20:	e25aa001 	subs	sl, sl, #1	; 0x1
  5e6c24:	1afffff7 	bne	5e6c08 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x2a8>
  5e6c28:	e7943005 	ldr	r3, [r4, r5]
  5e6c2c:	e593a000 	ldr	sl, [r3]
  5e6c30:	e158000a 	cmp	r8, sl
  5e6c34:	059d6008 	ldreq	r6, [sp, #8]
  5e6c38:	0a000009 	beq	5e6c64 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x304>
  5e6c3c:	e59d6008 	ldr	r6, [sp, #8]
  5e6c40:	e3560000 	cmp	r6, #0	; 0x0
  5e6c44:	0a000002 	beq	5e6c54 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x2f4>
  5e6c48:	e1a00006 	mov	r0, r6
  5e6c4c:	e1a0100a 	mov	r1, sl
  5e6c50:	ebfffd61 	bl	5e61dc <_ZN4Data12AnimationSetC1ERKS0_>
  5e6c54:	e28aafed 	add	sl, sl, #948	; 0x3b4
  5e6c58:	e2866fed 	add	r6, r6, #948	; 0x3b4
  5e6c5c:	e158000a 	cmp	r8, sl
  5e6c60:	1afffff6 	bne	5e6c40 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x2e0>
  5e6c64:	e7943005 	ldr	r3, [r4, r5]
  5e6c68:	e3a02fed 	mov	r2, #948	; 0x3b4
  5e6c6c:	e0266b92 	mla	r6, r2, fp, r6
  5e6c70:	e593a004 	ldr	sl, [r3, #4]
  5e6c74:	e158000a 	cmp	r8, sl
  5e6c78:	0a00000a 	beq	5e6ca8 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x348>
  5e6c7c:	e3560000 	cmp	r6, #0	; 0x0
  5e6c80:	0a000002 	beq	5e6c90 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x330>
  5e6c84:	e1a00006 	mov	r0, r6
  5e6c88:	e1a01008 	mov	r1, r8
  5e6c8c:	ebfffd52 	bl	5e61dc <_ZN4Data12AnimationSetC1ERKS0_>
  5e6c90:	e2888fed 	add	r8, r8, #948	; 0x3b4
  5e6c94:	e2866fed 	add	r6, r6, #948	; 0x3b4
  5e6c98:	e15a0008 	cmp	sl, r8
  5e6c9c:	1afffff6 	bne	5e6c7c <_ZN16AnimationManager17loadAnimationSetsEPKc+0x31c>
  5e6ca0:	e7943005 	ldr	r3, [r4, r5]
  5e6ca4:	e5938004 	ldr	r8, [r3, #4]
  5e6ca8:	e5933000 	ldr	r3, [r3]
  5e6cac:	e1530008 	cmp	r3, r8
  5e6cb0:	0a000006 	beq	5e6cd0 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x370>
  5e6cb4:	e7942007 	ldr	r2, [r4, r7]
  5e6cb8:	e2822008 	add	r2, r2, #8	; 0x8
  5e6cbc:	e48323b4 	str	r2, [r3], #948
  5e6cc0:	e1530008 	cmp	r3, r8
  5e6cc4:	1afffffc 	bne	5e6cbc <_ZN16AnimationManager17loadAnimationSetsEPKc+0x35c>
  5e6cc8:	e7943005 	ldr	r3, [r4, r5]
  5e6ccc:	e5938000 	ldr	r8, [r3]
  5e6cd0:	e3580000 	cmp	r8, #0	; 0x0
  5e6cd4:	0a000002 	beq	5e6ce4 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x384>
  5e6cd8:	e1a00008 	mov	r0, r8
  5e6cdc:	e3a01000 	mov	r1, #0	; 0x0
  5e6ce0:	ebf695a6 	bl	38c380 <_Z10CustomFreePvi>
  5e6ce4:	e7942005 	ldr	r2, [r4, r5]
  5e6ce8:	e59d3008 	ldr	r3, [sp, #8]
  5e6cec:	e59d000c 	ldr	r0, [sp, #12]
  5e6cf0:	e5826004 	str	r6, [r2, #4]
  5e6cf4:	e0831000 	add	r1, r3, r0
  5e6cf8:	e5821008 	str	r1, [r2, #8]
  5e6cfc:	e59d1008 	ldr	r1, [sp, #8]
  5e6d00:	e59d3778 	ldr	r3, [sp, #1912]
  5e6d04:	e5821000 	str	r1, [r2]
  5e6d08:	eaffff47 	b	5e6a2c <_ZN16AnimationManager17loadAnimationSetsEPKc+0xcc>
  5e6d0c:	e05bb003 	subs	fp, fp, r3
  5e6d10:	0a00000a 	beq	5e6d40 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x3e0>
  5e6d14:	e1a0a00b 	mov	sl, fp
  5e6d18:	e1a06007 	mov	r6, r7
  5e6d1c:	ea000000 	b	5e6d24 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x3c4>
  5e6d20:	e2866fed 	add	r6, r6, #948	; 0x3b4
  5e6d24:	e3560000 	cmp	r6, #0	; 0x0
  5e6d28:	0a000002 	beq	5e6d38 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x3d8>
  5e6d2c:	e1a00006 	mov	r0, r6
  5e6d30:	e1a01009 	mov	r1, r9
  5e6d34:	ebfffd28 	bl	5e61dc <_ZN4Data12AnimationSetC1ERKS0_>
  5e6d38:	e25aa001 	subs	sl, sl, #1	; 0x1
  5e6d3c:	1afffff7 	bne	5e6d20 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x3c0>
  5e6d40:	e7942005 	ldr	r2, [r4, r5]
  5e6d44:	e3a03fed 	mov	r3, #948	; 0x3b4
  5e6d48:	e1580007 	cmp	r8, r7
  5e6d4c:	e592a004 	ldr	sl, [r2, #4]
  5e6d50:	e02aab93 	mla	sl, r3, fp, sl
  5e6d54:	e582a004 	str	sl, [r2, #4]
  5e6d58:	0a000022 	beq	5e6de8 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x488>
  5e6d5c:	e1a06008 	mov	r6, r8
  5e6d60:	ea000000 	b	5e6d68 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x408>
  5e6d64:	e28aafed 	add	sl, sl, #948	; 0x3b4
  5e6d68:	e35a0000 	cmp	sl, #0	; 0x0
  5e6d6c:	0a000002 	beq	5e6d7c <_ZN16AnimationManager17loadAnimationSetsEPKc+0x41c>
  5e6d70:	e1a0000a 	mov	r0, sl
  5e6d74:	e1a01006 	mov	r1, r6
  5e6d78:	ebfffd17 	bl	5e61dc <_ZN4Data12AnimationSetC1ERKS0_>
  5e6d7c:	e2866fed 	add	r6, r6, #948	; 0x3b4
  5e6d80:	e1570006 	cmp	r7, r6
  5e6d84:	1afffff6 	bne	5e6d64 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x404>
  5e6d88:	e7943005 	ldr	r3, [r4, r5]
  5e6d8c:	e3a01fed 	mov	r1, #948	; 0x3b4
  5e6d90:	e59d0004 	ldr	r0, [sp, #4]
  5e6d94:	e5932004 	ldr	r2, [r3, #4]
  5e6d98:	e0222091 	mla	r2, r1, r0, r2
  5e6d9c:	e5832004 	str	r2, [r3, #4]
  5e6da0:	e1a00008 	mov	r0, r8
  5e6da4:	e1a01009 	mov	r1, r9
  5e6da8:	e2888fed 	add	r8, r8, #948	; 0x3b4
  5e6dac:	ebfb020d 	bl	4a75e8 <_ZN4Data12AnimationSetaSERKS0_>
  5e6db0:	e1570008 	cmp	r7, r8
  5e6db4:	1afffff9 	bne	5e6da0 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x440>
  5e6db8:	e59d3778 	ldr	r3, [sp, #1912]
  5e6dbc:	eaffff1a 	b	5e6a2c <_ZN16AnimationManager17loadAnimationSetsEPKc+0xcc>
  5e6dc0:	e1530002 	cmp	r3, r2
  5e6dc4:	21a03002 	movcs	r3, r2
  5e6dc8:	e3a02fed 	mov	r2, #948	; 0x3b4
  5e6dcc:	e3530000 	cmp	r3, #0	; 0x0
  5e6dd0:	058d3008 	streq	r3, [sp, #8]
  5e6dd4:	e0020392 	mul	r2, r2, r3
  5e6dd8:	e58d200c 	str	r2, [sp, #12]
  5e6ddc:	01a02003 	moveq	r2, r3
  5e6de0:	0affff84 	beq	5e6bf8 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x298>
  5e6de4:	eaffff7f 	b	5e6be8 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x288>
  5e6de8:	e59d0004 	ldr	r0, [sp, #4]
  5e6dec:	e02aa093 	mla	sl, r3, r0, sl
  5e6df0:	e59d3778 	ldr	r3, [sp, #1912]
  5e6df4:	e582a004 	str	sl, [r2, #4]
  5e6df8:	eaffff0b 	b	5e6a2c <_ZN16AnimationManager17loadAnimationSetsEPKc+0xcc>
  5e6dfc:	e59f0014 	ldr	r0, [pc, #20]	; 5e6e18 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x4b8>
  5e6e00:	e08f0000 	add	r0, pc, r0
  5e6e04:	eb1949c9 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  5e6e08:	0089eb34 	.word	0x0089eb34
  5e6e0c:	00000dcc 	.word	0x00000dcc
  5e6e10:	00004254 	.word	0x00004254
  5e6e14:	00002a0c 	.word	0x00002a0c
  5e6e18:	006a89a8 	.word	0x006a89a8

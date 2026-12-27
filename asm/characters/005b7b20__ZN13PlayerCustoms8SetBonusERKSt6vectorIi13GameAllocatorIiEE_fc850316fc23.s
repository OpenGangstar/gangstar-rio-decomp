/* _ZN13PlayerCustoms8SetBonusERKSt6vectorIi13GameAllocatorIiEE
 * PlayerCustoms::SetBonus(std::vector<int, GameAllocator<int> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23751
 * Address: 0x005b7b20  Size: 0x1dc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PlayerCustoms
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23751
 * Status: analysis listing
 */

005b7b20 <_ZN13PlayerCustoms8SetBonusERKSt6vectorIi13GameAllocatorIiEE>:
  5b7b20:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5b7b24:	e5903004 	ldr	r3, [r0, #4]
  5b7b28:	e1a06001 	mov	r6, r1
  5b7b2c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5b7b30:	e1a04000 	mov	r4, r0
  5b7b34:	e2808004 	add	r8, r0, #4	; 0x4
  5b7b38:	e5803008 	str	r3, [r0, #8]
  5b7b3c:	e3e0a103 	mvn	sl, #-1073741824	; 0xc0000000
  5b7b40:	e5915000 	ldr	r5, [r1]
  5b7b44:	e5963004 	ldr	r3, [r6, #4]
  5b7b48:	e1550003 	cmp	r5, r3
  5b7b4c:	0a00000d 	beq	5b7b88 <_ZN13PlayerCustoms8SetBonusERKSt6vectorIi13GameAllocatorIiEE+0x68>
  5b7b50:	e594b008 	ldr	fp, [r4, #8]
  5b7b54:	e594900c 	ldr	r9, [r4, #12]
  5b7b58:	e15b0009 	cmp	fp, r9
  5b7b5c:	0a00000b 	beq	5b7b90 <_ZN13PlayerCustoms8SetBonusERKSt6vectorIi13GameAllocatorIiEE+0x70>
  5b7b60:	e35b0000 	cmp	fp, #0	; 0x0
  5b7b64:	15953000 	ldrne	r3, [r5]
  5b7b68:	e2855004 	add	r5, r5, #4	; 0x4
  5b7b6c:	158b3000 	strne	r3, [fp]
  5b7b70:	1594b008 	ldrne	fp, [r4, #8]
  5b7b74:	e28bb004 	add	fp, fp, #4	; 0x4
  5b7b78:	e584b008 	str	fp, [r4, #8]
  5b7b7c:	e5963004 	ldr	r3, [r6, #4]
  5b7b80:	e1550003 	cmp	r5, r3
  5b7b84:	1afffff1 	bne	5b7b50 <_ZN13PlayerCustoms8SetBonusERKSt6vectorIi13GameAllocatorIiEE+0x30>
  5b7b88:	e28dd00c 	add	sp, sp, #12	; 0xc
  5b7b8c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5b7b90:	e1a00008 	mov	r0, r8
  5b7b94:	ebf8f80a 	bl	3f5bc4 <_ZNKSt6vectorIi13GameAllocatorIiEE4sizeEv>
  5b7b98:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  5b7b9c:	0a000052 	beq	5b7cec <_ZN13PlayerCustoms8SetBonusERKSt6vectorIi13GameAllocatorIiEE+0x1cc>
  5b7ba0:	e1a00008 	mov	r0, r8
  5b7ba4:	ebf8f806 	bl	3f5bc4 <_ZNKSt6vectorIi13GameAllocatorIiEE4sizeEv>
  5b7ba8:	e1a07000 	mov	r7, r0
  5b7bac:	e1a00008 	mov	r0, r8
  5b7bb0:	ebf8f803 	bl	3f5bc4 <_ZNKSt6vectorIi13GameAllocatorIiEE4sizeEv>
  5b7bb4:	e3500001 	cmp	r0, #1	; 0x1
  5b7bb8:	20877000 	addcs	r7, r7, r0
  5b7bbc:	32877001 	addcc	r7, r7, #1	; 0x1
  5b7bc0:	e1a00008 	mov	r0, r8
  5b7bc4:	ebf8f7fe 	bl	3f5bc4 <_ZNKSt6vectorIi13GameAllocatorIiEE4sizeEv>
  5b7bc8:	e1570000 	cmp	r7, r0
  5b7bcc:	33e0c003 	mvncc	ip, #3	; 0x3
  5b7bd0:	33e07103 	mvncc	r7, #-1073741824	; 0xc0000000
  5b7bd4:	3a000002 	bcc	5b7be4 <_ZN13PlayerCustoms8SetBonusERKSt6vectorIi13GameAllocatorIiEE+0xc4>
  5b7bd8:	e157000a 	cmp	r7, sl
  5b7bdc:	21a0700a 	movcs	r7, sl
  5b7be0:	e1a0c107 	lsl	ip, r7, #2
  5b7be4:	e5943004 	ldr	r3, [r4, #4]
  5b7be8:	e3570000 	cmp	r7, #0	; 0x0
  5b7bec:	e063300b 	rsb	r3, r3, fp
  5b7bf0:	e1a03143 	asr	r3, r3, #2
  5b7bf4:	1a000034 	bne	5b7ccc <_ZN13PlayerCustoms8SetBonusERKSt6vectorIi13GameAllocatorIiEE+0x1ac>
  5b7bf8:	e0872103 	add	r2, r7, r3, lsl #2
  5b7bfc:	e3520000 	cmp	r2, #0	; 0x0
  5b7c00:	15952000 	ldrne	r2, [r5]
  5b7c04:	17872103 	strne	r2, [r7, r3, lsl #2]
  5b7c08:	e5941004 	ldr	r1, [r4, #4]
  5b7c0c:	e15b0001 	cmp	fp, r1
  5b7c10:	01a03007 	moveq	r3, r7
  5b7c14:	0a00000d 	beq	5b7c50 <_ZN13PlayerCustoms8SetBonusERKSt6vectorIi13GameAllocatorIiEE+0x130>
  5b7c18:	e2810004 	add	r0, r1, #4	; 0x4
  5b7c1c:	e3a03000 	mov	r3, #0	; 0x0
  5b7c20:	e0600009 	rsb	r0, r0, r9
  5b7c24:	e3c00003 	bic	r0, r0, #3	; 0x3
  5b7c28:	e2800004 	add	r0, r0, #4	; 0x4
  5b7c2c:	e0872003 	add	r2, r7, r3
  5b7c30:	e3520000 	cmp	r2, #0	; 0x0
  5b7c34:	17912003 	ldrne	r2, [r1, r3]
  5b7c38:	17872003 	strne	r2, [r7, r3]
  5b7c3c:	e2833004 	add	r3, r3, #4	; 0x4
  5b7c40:	e1530000 	cmp	r3, r0
  5b7c44:	1afffff8 	bne	5b7c2c <_ZN13PlayerCustoms8SetBonusERKSt6vectorIi13GameAllocatorIiEE+0x10c>
  5b7c48:	e081b003 	add	fp, r1, r3
  5b7c4c:	e0873003 	add	r3, r7, r3
  5b7c50:	e5940008 	ldr	r0, [r4, #8]
  5b7c54:	e2839004 	add	r9, r3, #4	; 0x4
  5b7c58:	e15b0000 	cmp	fp, r0
  5b7c5c:	0a00000d 	beq	5b7c98 <_ZN13PlayerCustoms8SetBonusERKSt6vectorIi13GameAllocatorIiEE+0x178>
  5b7c60:	e1a0200b 	mov	r2, fp
  5b7c64:	e1a03009 	mov	r3, r9
  5b7c68:	e3530000 	cmp	r3, #0	; 0x0
  5b7c6c:	15921000 	ldrne	r1, [r2]
  5b7c70:	e2822004 	add	r2, r2, #4	; 0x4
  5b7c74:	15831000 	strne	r1, [r3]
  5b7c78:	e1500002 	cmp	r0, r2
  5b7c7c:	e2833004 	add	r3, r3, #4	; 0x4
  5b7c80:	1afffff8 	bne	5b7c68 <_ZN13PlayerCustoms8SetBonusERKSt6vectorIi13GameAllocatorIiEE+0x148>
  5b7c84:	e28b3004 	add	r3, fp, #4	; 0x4
  5b7c88:	e0633000 	rsb	r3, r3, r0
  5b7c8c:	e3c33003 	bic	r3, r3, #3	; 0x3
  5b7c90:	e2833004 	add	r3, r3, #4	; 0x4
  5b7c94:	e0899003 	add	r9, r9, r3
  5b7c98:	e5940004 	ldr	r0, [r4, #4]
  5b7c9c:	e3500000 	cmp	r0, #0	; 0x0
  5b7ca0:	0a000003 	beq	5b7cb4 <_ZN13PlayerCustoms8SetBonusERKSt6vectorIi13GameAllocatorIiEE+0x194>
  5b7ca4:	e3a01000 	mov	r1, #0	; 0x0
  5b7ca8:	e58dc000 	str	ip, [sp]
  5b7cac:	ebf751b3 	bl	38c380 <_Z10CustomFreePvi>
  5b7cb0:	e59dc000 	ldr	ip, [sp]
  5b7cb4:	e087c00c 	add	ip, r7, ip
  5b7cb8:	e5849008 	str	r9, [r4, #8]
  5b7cbc:	e584c00c 	str	ip, [r4, #12]
  5b7cc0:	e2855004 	add	r5, r5, #4	; 0x4
  5b7cc4:	e5847004 	str	r7, [r4, #4]
  5b7cc8:	eaffffab 	b	5b7b7c <_ZN13PlayerCustoms8SetBonusERKSt6vectorIi13GameAllocatorIiEE+0x5c>
  5b7ccc:	e1a0000c 	mov	r0, ip
  5b7cd0:	e58d3004 	str	r3, [sp, #4]
  5b7cd4:	e58dc000 	str	ip, [sp]
  5b7cd8:	ebf751a2 	bl	38c368 <_Z11CustomAllocj>
  5b7cdc:	e59dc000 	ldr	ip, [sp]
  5b7ce0:	e59d3004 	ldr	r3, [sp, #4]
  5b7ce4:	e1a07000 	mov	r7, r0
  5b7ce8:	eaffffc2 	b	5b7bf8 <_ZN13PlayerCustoms8SetBonusERKSt6vectorIi13GameAllocatorIiEE+0xd8>
  5b7cec:	e59f0004 	ldr	r0, [pc, #4]	; 5b7cf8 <_ZN13PlayerCustoms8SetBonusERKSt6vectorIi13GameAllocatorIiEE+0x1d8>
  5b7cf0:	e08f0000 	add	r0, pc, r0
  5b7cf4:	eb1a060d 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  5b7cf8:	007721ac 	.word	0x007721ac

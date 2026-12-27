/* _ZN13StringManager5SheetaSERKS0_
 * StringManager::Sheet::operator=(StringManager::Sheet const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29282
 * Address: 0x0054d7e8  Size: 0x4bc
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29282
 * Status: analysis listing
 */

0054d7e8 <_ZN13StringManager5SheetaSERKS0_>:
  54d7e8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  54d7ec:	e5d12000 	ldrb	r2, [r1]
  54d7f0:	e5903004 	ldr	r3, [r0, #4]
  54d7f4:	e1a08000 	mov	r8, r0
  54d7f8:	e59f7498 	ldr	r7, [pc, #1176]	; 54dc98 <_ZN13StringManager5SheetaSERKS0_+0x4b0>
  54d7fc:	e24dd044 	sub	sp, sp, #68	; 0x44
  54d800:	e5c02000 	strb	r2, [r0]
  54d804:	e1a04001 	mov	r4, r1
  54d808:	e5910004 	ldr	r0, [r1, #4]
  54d80c:	e08f7007 	add	r7, pc, r7
  54d810:	e1530000 	cmp	r3, r0
  54d814:	0a00000a 	beq	54d844 <_ZN13StringManager5SheetaSERKS0_+0x5c>
  54d818:	e28d503c 	add	r5, sp, #60	; 0x3c
  54d81c:	e28d2038 	add	r2, sp, #56	; 0x38
  54d820:	e1a01005 	mov	r1, r5
  54d824:	e240000c 	sub	r0, r0, #12	; 0xc
  54d828:	ebfade1c 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  54d82c:	e1a01005 	mov	r1, r5
  54d830:	e1a06000 	mov	r6, r0
  54d834:	e5980004 	ldr	r0, [r8, #4]
  54d838:	e240000c 	sub	r0, r0, #12	; 0xc
  54d83c:	ebfade07 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  54d840:	e5886004 	str	r6, [r8, #4]
  54d844:	e288a008 	add	sl, r8, #8	; 0x8
  54d848:	e2843008 	add	r3, r4, #8	; 0x8
  54d84c:	e15a0003 	cmp	sl, r3
  54d850:	0a000051 	beq	54d99c <_ZN13StringManager5SheetaSERKS0_+0x1b4>
  54d854:	e594300c 	ldr	r3, [r4, #12]
  54d858:	e5946008 	ldr	r6, [r4, #8]
  54d85c:	e5981010 	ldr	r1, [r8, #16]
  54d860:	e5982008 	ldr	r2, [r8, #8]
  54d864:	e0665003 	rsb	r5, r6, r3
  54d868:	e0622001 	rsb	r2, r2, r1
  54d86c:	e1a051c5 	asr	r5, r5, #3
  54d870:	e15501c2 	cmp	r5, r2, asr #3
  54d874:	9a000070 	bls	54da3c <_ZN13StringManager5SheetaSERKS0_+0x254>
  54d878:	e3550000 	cmp	r5, #0	; 0x0
  54d87c:	058d5010 	streq	r5, [sp, #16]
  54d880:	1a000096 	bne	54dae0 <_ZN13StringManager5SheetaSERKS0_+0x2f8>
  54d884:	e1530006 	cmp	r3, r6
  54d888:	0a000025 	beq	54d924 <_ZN13StringManager5SheetaSERKS0_+0x13c>
  54d88c:	e59f2408 	ldr	r2, [pc, #1032]	; 54dc9c <_ZN13StringManager5SheetaSERKS0_+0x4b4>
  54d890:	e1a0b003 	mov	fp, r3
  54d894:	e59fc404 	ldr	ip, [pc, #1028]	; 54dca0 <_ZN13StringManager5SheetaSERKS0_+0x4b8>
  54d898:	e3a04000 	mov	r4, #0	; 0x0
  54d89c:	e1a03002 	mov	r3, r2
  54d8a0:	e28d0034 	add	r0, sp, #52	; 0x34
  54d8a4:	e28d1030 	add	r1, sp, #48	; 0x30
  54d8a8:	e58d0014 	str	r0, [sp, #20]
  54d8ac:	e58d1018 	str	r1, [sp, #24]
  54d8b0:	e58d801c 	str	r8, [sp, #28]
  54d8b4:	e095a004 	adds	sl, r5, r4
  54d8b8:	0a000014 	beq	54d910 <_ZN13StringManager5SheetaSERKS0_+0x128>
  54d8bc:	e7968004 	ldr	r8, [r6, r4]
  54d8c0:	e248800c 	sub	r8, r8, #12	; 0xc
  54d8c4:	e5982008 	ldr	r2, [r8, #8]
  54d8c8:	e3520000 	cmp	r2, #0	; 0x0
  54d8cc:	ba000046 	blt	54d9ec <_ZN13StringManager5SheetaSERKS0_+0x204>
  54d8d0:	e7972003 	ldr	r2, [r7, r3]
  54d8d4:	e1580002 	cmp	r8, r2
  54d8d8:	1a0000c6 	bne	54dbf8 <_ZN13StringManager5SheetaSERKS0_+0x410>
  54d8dc:	e288000c 	add	r0, r8, #12	; 0xc
  54d8e0:	e0862004 	add	r2, r6, r4
  54d8e4:	e7850004 	str	r0, [r5, r4]
  54d8e8:	e5928004 	ldr	r8, [r2, #4]
  54d8ec:	e248900c 	sub	r9, r8, #12	; 0xc
  54d8f0:	e5992008 	ldr	r2, [r9, #8]
  54d8f4:	e3520000 	cmp	r2, #0	; 0x0
  54d8f8:	ba00002a 	blt	54d9a8 <_ZN13StringManager5SheetaSERKS0_+0x1c0>
  54d8fc:	e797200c 	ldr	r2, [r7, ip]
  54d900:	e1590002 	cmp	r9, r2
  54d904:	1a0000b3 	bne	54dbd8 <_ZN13StringManager5SheetaSERKS0_+0x3f0>
  54d908:	e289900c 	add	r9, r9, #12	; 0xc
  54d90c:	e58a9004 	str	r9, [sl, #4]
  54d910:	e2844008 	add	r4, r4, #8	; 0x8
  54d914:	e0862004 	add	r2, r6, r4
  54d918:	e15b0002 	cmp	fp, r2
  54d91c:	1affffe4 	bne	54d8b4 <_ZN13StringManager5SheetaSERKS0_+0xcc>
  54d920:	e59d801c 	ldr	r8, [sp, #28]
  54d924:	e5984008 	ldr	r4, [r8, #8]
  54d928:	e598a00c 	ldr	sl, [r8, #12]
  54d92c:	e154000a 	cmp	r4, sl
  54d930:	0a00000f 	beq	54d974 <_ZN13StringManager5SheetaSERKS0_+0x18c>
  54d934:	e59f3360 	ldr	r3, [pc, #864]	; 54dc9c <_ZN13StringManager5SheetaSERKS0_+0x4b4>
  54d938:	e7979003 	ldr	r9, [r7, r3]
  54d93c:	e59f335c 	ldr	r3, [pc, #860]	; 54dca0 <_ZN13StringManager5SheetaSERKS0_+0x4b8>
  54d940:	e7977003 	ldr	r7, [r7, r3]
  54d944:	e5946004 	ldr	r6, [r4, #4]
  54d948:	e246600c 	sub	r6, r6, #12	; 0xc
  54d94c:	e1570006 	cmp	r7, r6
  54d950:	1a0000b7 	bne	54dc34 <_ZN13StringManager5SheetaSERKS0_+0x44c>
  54d954:	e5946000 	ldr	r6, [r4]
  54d958:	e2844008 	add	r4, r4, #8	; 0x8
  54d95c:	e246600c 	sub	r6, r6, #12	; 0xc
  54d960:	e1560009 	cmp	r6, r9
  54d964:	1a0000a9 	bne	54dc10 <_ZN13StringManager5SheetaSERKS0_+0x428>
  54d968:	e15a0004 	cmp	sl, r4
  54d96c:	1afffff4 	bne	54d944 <_ZN13StringManager5SheetaSERKS0_+0x15c>
  54d970:	e598a008 	ldr	sl, [r8, #8]
  54d974:	e35a0000 	cmp	sl, #0	; 0x0
  54d978:	0a000002 	beq	54d988 <_ZN13StringManager5SheetaSERKS0_+0x1a0>
  54d97c:	e1a0000a 	mov	r0, sl
  54d980:	e3a01000 	mov	r1, #0	; 0x0
  54d984:	ebf8fa7d 	bl	38c380 <_Z10CustomFreePvi>
  54d988:	e59d1010 	ldr	r1, [sp, #16]
  54d98c:	e5885008 	str	r5, [r8, #8]
  54d990:	e0853001 	add	r3, r5, r1
  54d994:	e5883010 	str	r3, [r8, #16]
  54d998:	e588300c 	str	r3, [r8, #12]
  54d99c:	e1a00008 	mov	r0, r8
  54d9a0:	e28dd044 	add	sp, sp, #68	; 0x44
  54d9a4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  54d9a8:	e5991004 	ldr	r1, [r9, #4]
  54d9ac:	e518000c 	ldr	r0, [r8, #-12]
  54d9b0:	e59d2014 	ldr	r2, [sp, #20]
  54d9b4:	e98d1008 	stmib	sp, {r3, ip}
  54d9b8:	ebfffb29 	bl	54c664 <_ZNSbIc9ci_traitsIcESaIcEE4_Rep9_S_createEjjRKS1_>
  54d9bc:	e99d1008 	ldmib	sp, {r3, ip}
  54d9c0:	e58d000c 	str	r0, [sp, #12]
  54d9c4:	e518200c 	ldr	r2, [r8, #-12]
  54d9c8:	e3520000 	cmp	r2, #0	; 0x0
  54d9cc:	0280900c 	addeq	r9, r0, #12	; 0xc
  54d9d0:	1a00000c 	bne	54da08 <_ZN13StringManager5SheetaSERKS0_+0x220>
  54d9d4:	e59d100c 	ldr	r1, [sp, #12]
  54d9d8:	e3a00000 	mov	r0, #0	; 0x0
  54d9dc:	e5812000 	str	r2, [r1]
  54d9e0:	e5810008 	str	r0, [r1, #8]
  54d9e4:	e7c90002 	strb	r0, [r9, r2]
  54d9e8:	eaffffc7 	b	54d90c <_ZN13StringManager5SheetaSERKS0_+0x124>
  54d9ec:	e1a00008 	mov	r0, r8
  54d9f0:	e59d1018 	ldr	r1, [sp, #24]
  54d9f4:	e3a02000 	mov	r2, #0	; 0x0
  54d9f8:	e98d1008 	stmib	sp, {r3, ip}
  54d9fc:	ebfaf2ef 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  54da00:	e99d1008 	ldmib	sp, {r3, ip}
  54da04:	eaffffb5 	b	54d8e0 <_ZN13StringManager5SheetaSERKS0_+0xf8>
  54da08:	e280900c 	add	r9, r0, #12	; 0xc
  54da0c:	e1a01008 	mov	r1, r8
  54da10:	e1a00009 	mov	r0, r9
  54da14:	e98d1008 	stmib	sp, {r3, ip}
  54da18:	ebfffb34 	bl	54c6f0 <_ZNSbIc9ci_traitsIcESaIcEE7_M_copyEPcPKcj>
  54da1c:	e518200c 	ldr	r2, [r8, #-12]
  54da20:	e3a00000 	mov	r0, #0	; 0x0
  54da24:	e59d100c 	ldr	r1, [sp, #12]
  54da28:	e99d1008 	ldmib	sp, {r3, ip}
  54da2c:	e5812000 	str	r2, [r1]
  54da30:	e5810008 	str	r0, [r1, #8]
  54da34:	e7c90002 	strb	r0, [r9, r2]
  54da38:	eaffffb3 	b	54d90c <_ZN13StringManager5SheetaSERKS0_+0x124>
  54da3c:	e1a0000a 	mov	r0, sl
  54da40:	ebffe97a 	bl	548030 <_ZNKSt6vectorIN13StringManager6StringE13GameAllocatorIS1_EE4sizeEv>
  54da44:	e1500005 	cmp	r0, r5
  54da48:	3a00002c 	bcc	54db00 <_ZN13StringManager5SheetaSERKS0_+0x318>
  54da4c:	e594b00c 	ldr	fp, [r4, #12]
  54da50:	e5949008 	ldr	r9, [r4, #8]
  54da54:	e5984008 	ldr	r4, [r8, #8]
  54da58:	e069b00b 	rsb	fp, r9, fp
  54da5c:	e1a0b1cb 	asr	fp, fp, #3
  54da60:	e35b0000 	cmp	fp, #0	; 0x0
  54da64:	da000008 	ble	54da8c <_ZN13StringManager5SheetaSERKS0_+0x2a4>
  54da68:	e1a0a00b 	mov	sl, fp
  54da6c:	e3a06000 	mov	r6, #0	; 0x0
  54da70:	e0840006 	add	r0, r4, r6
  54da74:	e0891006 	add	r1, r9, r6
  54da78:	eb000089 	bl	54dca4 <_ZN13StringManager6StringaSERKS0_>
  54da7c:	e25aa001 	subs	sl, sl, #1	; 0x1
  54da80:	e2866008 	add	r6, r6, #8	; 0x8
  54da84:	1afffff9 	bne	54da70 <_ZN13StringManager5SheetaSERKS0_+0x288>
  54da88:	e084418b 	add	r4, r4, fp, lsl #3
  54da8c:	e598a00c 	ldr	sl, [r8, #12]
  54da90:	e15a0004 	cmp	sl, r4
  54da94:	0a00000e 	beq	54dad4 <_ZN13StringManager5SheetaSERKS0_+0x2ec>
  54da98:	e59f31fc 	ldr	r3, [pc, #508]	; 54dc9c <_ZN13StringManager5SheetaSERKS0_+0x4b4>
  54da9c:	e7979003 	ldr	r9, [r7, r3]
  54daa0:	e59f31f8 	ldr	r3, [pc, #504]	; 54dca0 <_ZN13StringManager5SheetaSERKS0_+0x4b8>
  54daa4:	e7977003 	ldr	r7, [r7, r3]
  54daa8:	e5946004 	ldr	r6, [r4, #4]
  54daac:	e246600c 	sub	r6, r6, #12	; 0xc
  54dab0:	e1560007 	cmp	r6, r7
  54dab4:	1a00006f 	bne	54dc78 <_ZN13StringManager5SheetaSERKS0_+0x490>
  54dab8:	e5946000 	ldr	r6, [r4]
  54dabc:	e2844008 	add	r4, r4, #8	; 0x8
  54dac0:	e246600c 	sub	r6, r6, #12	; 0xc
  54dac4:	e1560009 	cmp	r6, r9
  54dac8:	1a000061 	bne	54dc54 <_ZN13StringManager5SheetaSERKS0_+0x46c>
  54dacc:	e15a0004 	cmp	sl, r4
  54dad0:	1afffff4 	bne	54daa8 <_ZN13StringManager5SheetaSERKS0_+0x2c0>
  54dad4:	e5983008 	ldr	r3, [r8, #8]
  54dad8:	e0833185 	add	r3, r3, r5, lsl #3
  54dadc:	eaffffad 	b	54d998 <_ZN13StringManager5SheetaSERKS0_+0x1b0>
  54dae0:	e1a05185 	lsl	r5, r5, #3
  54dae4:	e58d3004 	str	r3, [sp, #4]
  54dae8:	e1a00005 	mov	r0, r5
  54daec:	e58d5010 	str	r5, [sp, #16]
  54daf0:	ebf8fa1c 	bl	38c368 <_Z11CustomAllocj>
  54daf4:	e59d3004 	ldr	r3, [sp, #4]
  54daf8:	e1a05000 	mov	r5, r0
  54dafc:	eaffff60 	b	54d884 <_ZN13StringManager5SheetaSERKS0_+0x9c>
  54db00:	e1a0000a 	mov	r0, sl
  54db04:	e594b008 	ldr	fp, [r4, #8]
  54db08:	ebffe948 	bl	548030 <_ZNKSt6vectorIN13StringManager6StringE13GameAllocatorIS1_EE4sizeEv>
  54db0c:	e5989008 	ldr	r9, [r8, #8]
  54db10:	e7bc7050 	sbfx	r7, r0, #0, #29
  54db14:	e3570000 	cmp	r7, #0	; 0x0
  54db18:	da000006 	ble	54db38 <_ZN13StringManager5SheetaSERKS0_+0x350>
  54db1c:	e3a06000 	mov	r6, #0	; 0x0
  54db20:	e0890006 	add	r0, r9, r6
  54db24:	e08b1006 	add	r1, fp, r6
  54db28:	eb00005d 	bl	54dca4 <_ZN13StringManager6StringaSERKS0_>
  54db2c:	e2577001 	subs	r7, r7, #1	; 0x1
  54db30:	e2866008 	add	r6, r6, #8	; 0x8
  54db34:	1afffff9 	bne	54db20 <_ZN13StringManager5SheetaSERKS0_+0x338>
  54db38:	e1a0000a 	mov	r0, sl
  54db3c:	e594a008 	ldr	sl, [r4, #8]
  54db40:	ebffe93a 	bl	548030 <_ZNKSt6vectorIN13StringManager6StringE13GameAllocatorIS1_EE4sizeEv>
  54db44:	e594b00c 	ldr	fp, [r4, #12]
  54db48:	e598700c 	ldr	r7, [r8, #12]
  54db4c:	e08aa180 	add	sl, sl, r0, lsl #3
  54db50:	e15a000b 	cmp	sl, fp
  54db54:	0affffde 	beq	54dad4 <_ZN13StringManager5SheetaSERKS0_+0x2ec>
  54db58:	e28d3020 	add	r3, sp, #32	; 0x20
  54db5c:	e58d8018 	str	r8, [sp, #24]
  54db60:	e3a04000 	mov	r4, #0	; 0x0
  54db64:	e28d9024 	add	r9, sp, #36	; 0x24
  54db68:	e1a08003 	mov	r8, r3
  54db6c:	e28d2028 	add	r2, sp, #40	; 0x28
  54db70:	e28d002c 	add	r0, sp, #44	; 0x2c
  54db74:	e58d200c 	str	r2, [sp, #12]
  54db78:	e58d0010 	str	r0, [sp, #16]
  54db7c:	e58d5014 	str	r5, [sp, #20]
  54db80:	e0976004 	adds	r6, r7, r4
  54db84:	e1a0500a 	mov	r5, sl
  54db88:	e1a01009 	mov	r1, r9
  54db8c:	e1a02008 	mov	r2, r8
  54db90:	0a000009 	beq	54dbbc <_ZN13StringManager5SheetaSERKS0_+0x3d4>
  54db94:	e7b50004 	ldr	r0, [r5, r4]!
  54db98:	e240000c 	sub	r0, r0, #12	; 0xc
  54db9c:	ebfadd3f 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  54dba0:	e59d100c 	ldr	r1, [sp, #12]
  54dba4:	e59d2010 	ldr	r2, [sp, #16]
  54dba8:	e7870004 	str	r0, [r7, r4]
  54dbac:	e5950004 	ldr	r0, [r5, #4]
  54dbb0:	e240000c 	sub	r0, r0, #12	; 0xc
  54dbb4:	ebffecb7 	bl	548e98 <_ZNSbIc9ci_traitsIcESaIcEE4_Rep7_M_grabERKS1_S5_>
  54dbb8:	e5860004 	str	r0, [r6, #4]
  54dbbc:	e2844008 	add	r4, r4, #8	; 0x8
  54dbc0:	e08a3004 	add	r3, sl, r4
  54dbc4:	e15b0003 	cmp	fp, r3
  54dbc8:	1affffec 	bne	54db80 <_ZN13StringManager5SheetaSERKS0_+0x398>
  54dbcc:	e59d5014 	ldr	r5, [sp, #20]
  54dbd0:	e59d8018 	ldr	r8, [sp, #24]
  54dbd4:	eaffffbe 	b	54dad4 <_ZN13StringManager5SheetaSERKS0_+0x2ec>
  54dbd8:	e2890008 	add	r0, r9, #8	; 0x8
  54dbdc:	e3a01001 	mov	r1, #1	; 0x1
  54dbe0:	e58d3004 	str	r3, [sp, #4]
  54dbe4:	e289900c 	add	r9, r9, #12	; 0xc
  54dbe8:	e58dc008 	str	ip, [sp, #8]
  54dbec:	eb1cd904 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  54dbf0:	e99d1008 	ldmib	sp, {r3, ip}
  54dbf4:	eaffff44 	b	54d90c <_ZN13StringManager5SheetaSERKS0_+0x124>
  54dbf8:	e2880008 	add	r0, r8, #8	; 0x8
  54dbfc:	e3a01001 	mov	r1, #1	; 0x1
  54dc00:	e98d1008 	stmib	sp, {r3, ip}
  54dc04:	eb1cd8fe 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  54dc08:	e99d1008 	ldmib	sp, {r3, ip}
  54dc0c:	eaffff32 	b	54d8dc <_ZN13StringManager5SheetaSERKS0_+0xf4>
  54dc10:	e3e01000 	mvn	r1, #0	; 0x0
  54dc14:	e2860008 	add	r0, r6, #8	; 0x8
  54dc18:	eb1cd8b0 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  54dc1c:	e3500000 	cmp	r0, #0	; 0x0
  54dc20:	caffff50 	bgt	54d968 <_ZN13StringManager5SheetaSERKS0_+0x180>
  54dc24:	e1a00006 	mov	r0, r6
  54dc28:	e3a01000 	mov	r1, #0	; 0x0
  54dc2c:	ebf8f9d3 	bl	38c380 <_Z10CustomFreePvi>
  54dc30:	eaffff4c 	b	54d968 <_ZN13StringManager5SheetaSERKS0_+0x180>
  54dc34:	e3e01000 	mvn	r1, #0	; 0x0
  54dc38:	e2860008 	add	r0, r6, #8	; 0x8
  54dc3c:	eb1cd8a7 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  54dc40:	e3500000 	cmp	r0, #0	; 0x0
  54dc44:	caffff42 	bgt	54d954 <_ZN13StringManager5SheetaSERKS0_+0x16c>
  54dc48:	e1a00006 	mov	r0, r6
  54dc4c:	ebf8fa84 	bl	38c664 <_ZdlPv>
  54dc50:	eaffff3f 	b	54d954 <_ZN13StringManager5SheetaSERKS0_+0x16c>
  54dc54:	e3e01000 	mvn	r1, #0	; 0x0
  54dc58:	e2860008 	add	r0, r6, #8	; 0x8
  54dc5c:	eb1cd89f 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  54dc60:	e3500000 	cmp	r0, #0	; 0x0
  54dc64:	caffff98 	bgt	54dacc <_ZN13StringManager5SheetaSERKS0_+0x2e4>
  54dc68:	e1a00006 	mov	r0, r6
  54dc6c:	e3a01000 	mov	r1, #0	; 0x0
  54dc70:	ebf8f9c2 	bl	38c380 <_Z10CustomFreePvi>
  54dc74:	eaffff94 	b	54dacc <_ZN13StringManager5SheetaSERKS0_+0x2e4>
  54dc78:	e3e01000 	mvn	r1, #0	; 0x0
  54dc7c:	e2860008 	add	r0, r6, #8	; 0x8
  54dc80:	eb1cd896 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  54dc84:	e3500000 	cmp	r0, #0	; 0x0
  54dc88:	caffff8a 	bgt	54dab8 <_ZN13StringManager5SheetaSERKS0_+0x2d0>
  54dc8c:	e1a00006 	mov	r0, r6
  54dc90:	ebf8fa73 	bl	38c664 <_ZdlPv>
  54dc94:	eaffff87 	b	54dab8 <_ZN13StringManager5SheetaSERKS0_+0x2d0>
  54dc98:	00937c98 	.word	0x00937c98
  54dc9c:	000041b8 	.word	0x000041b8
  54dca0:	00000918 	.word	0x00000918

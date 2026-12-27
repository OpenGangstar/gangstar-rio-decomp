/* _Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE
 * NativeGetSkillBonus(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18822
 * Address: 0x005a4850  Size: 0x558
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18822
 * Status: analysis listing
 */

005a4850 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE>:
  5a4850:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5a4854:	ed2d8b02 	vstmdb	sp!, {d8}
  5a4858:	e59f951c 	ldr	r9, [pc, #1308]	; 5a4d7c <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x52c>
  5a485c:	e59f151c 	ldr	r1, [pc, #1308]	; 5a4d80 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x530>
  5a4860:	e24ddf41 	sub	sp, sp, #260	; 0x104
  5a4864:	e08f9009 	add	r9, pc, r9
  5a4868:	e1a04000 	mov	r4, r0
  5a486c:	e7992001 	ldr	r2, [r9, r1]
  5a4870:	e58d1014 	str	r1, [sp, #20]
  5a4874:	e590300c 	ldr	r3, [r0, #12]
  5a4878:	e5922000 	ldr	r2, [r2]
  5a487c:	e5900014 	ldr	r0, [r0, #20]
  5a4880:	e58d20fc 	str	r2, [sp, #252]
  5a4884:	e0800080 	add	r0, r0, r0, lsl #1
  5a4888:	e5933000 	ldr	r3, [r3]
  5a488c:	e0830100 	add	r0, r3, r0, lsl #2
  5a4890:	eb11ce88 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5a4894:	e5943014 	ldr	r3, [r4, #20]
  5a4898:	e594200c 	ldr	r2, [r4, #12]
  5a489c:	e2433001 	sub	r3, r3, #1	; 0x1
  5a48a0:	e59f44dc 	ldr	r4, [pc, #1244]	; 5a4d84 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x534>
  5a48a4:	e0833083 	add	r3, r3, r3, lsl #1
  5a48a8:	e5922000 	ldr	r2, [r2]
  5a48ac:	e1a03103 	lsl	r3, r3, #2
  5a48b0:	e082c003 	add	ip, r2, r3
  5a48b4:	e19230d3 	ldrsb	r3, [r2, r3]
  5a48b8:	e3530005 	cmp	r3, #5	; 0x5
  5a48bc:	059cc004 	ldreq	ip, [ip, #4]
  5a48c0:	058dc018 	streq	ip, [sp, #24]
  5a48c4:	ec410b17 	vmov	d7, r0, r1
  5a48c8:	13a01000 	movne	r1, #0	; 0x0
  5a48cc:	eebd8bc7 	ftosizd	s16, d7
  5a48d0:	158d1018 	strne	r1, [sp, #24]
  5a48d4:	eb1a30d1 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  5a48d8:	e7993004 	ldr	r3, [r9, r4]
  5a48dc:	e30213ca 	movw	r1, #9162	; 0x23ca
  5a48e0:	e5933000 	ldr	r3, [r3]
  5a48e4:	e593267c 	ldr	r2, [r3, #1660]
  5a48e8:	e2822001 	add	r2, r2, #1	; 0x1
  5a48ec:	eb004132 	bl	5b4dbc <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x1e98>
  5a48f0:	ee182a10 	fmrs	r2, s16
  5a48f4:	e3520003 	cmp	r2, #3	; 0x3
  5a48f8:	908ff102 	addls	pc, pc, r2, lsl #2
  5a48fc:	ea000027 	b	5a49a0 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x150>
  5a4900:	ea0000dc 	b	5a4c78 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x428>
  5a4904:	ea0000c8 	b	5a4c2c <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x3dc>
  5a4908:	ea0000b4 	b	5a4be0 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x390>
  5a490c:	ea00002c 	b	5a49c4 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x174>
  5a4910:	e59d0018 	ldr	r0, [sp, #24]
  5a4914:	e3a06000 	mov	r6, #0	; 0x0
  5a4918:	ebffd258 	bl	599280 <_Z10EraseArrayPN7gameswf7ASArrayE>
  5a491c:	e28d502c 	add	r5, sp, #44	; 0x2c
  5a4920:	e59d4038 	ldr	r4, [sp, #56]
  5a4924:	e59d7018 	ldr	r7, [sp, #24]
  5a4928:	ea000009 	b	5a4954 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x104>
  5a492c:	e4941004 	ldr	r1, [r4], #4
  5a4930:	e1a00005 	mov	r0, r5
  5a4934:	e5cd602c 	strb	r6, [sp, #44]
  5a4938:	e5cd602d 	strb	r6, [sp, #45]
  5a493c:	eb11d25a 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5a4940:	e1a00007 	mov	r0, r7
  5a4944:	e1a01005 	mov	r1, r5
  5a4948:	eb0f6a08 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5a494c:	e1a00005 	mov	r0, r5
  5a4950:	eb11cfdc 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5a4954:	e59d003c 	ldr	r0, [sp, #60]
  5a4958:	e1500004 	cmp	r0, r4
  5a495c:	1afffff2 	bne	5a492c <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0xdc>
  5a4960:	e59d5038 	ldr	r5, [sp, #56]
  5a4964:	e1540005 	cmp	r4, r5
  5a4968:	0a000008 	beq	5a4990 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x140>
  5a496c:	e59f3414 	ldr	r3, [pc, #1044]	; 5a4d88 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x538>
  5a4970:	e7997003 	ldr	r7, [r9, r3]
  5a4974:	e4956004 	ldr	r6, [r5], #4
  5a4978:	e246600c 	sub	r6, r6, #12	; 0xc
  5a497c:	e1560007 	cmp	r6, r7
  5a4980:	1a0000f0 	bne	5a4d48 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x4f8>
  5a4984:	e1540005 	cmp	r4, r5
  5a4988:	1afffff9 	bne	5a4974 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x124>
  5a498c:	e59d0038 	ldr	r0, [sp, #56]
  5a4990:	e3500000 	cmp	r0, #0	; 0x0
  5a4994:	0a000001 	beq	5a49a0 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x150>
  5a4998:	e3a01000 	mov	r1, #0	; 0x0
  5a499c:	ebf79e77 	bl	38c380 <_Z10CustomFreePvi>
  5a49a0:	e59d2014 	ldr	r2, [sp, #20]
  5a49a4:	e7993002 	ldr	r3, [r9, r2]
  5a49a8:	e59d20fc 	ldr	r2, [sp, #252]
  5a49ac:	e5933000 	ldr	r3, [r3]
  5a49b0:	e1520003 	cmp	r2, r3
  5a49b4:	1a0000ef 	bne	5a4d78 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x528>
  5a49b8:	e28ddf41 	add	sp, sp, #260	; 0x104
  5a49bc:	ecbd8b02 	vldmia	sp!, {d8}
  5a49c0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5a49c4:	e7993004 	ldr	r3, [r9, r4]
  5a49c8:	e28d4048 	add	r4, sp, #72	; 0x48
  5a49cc:	e59f13b8 	ldr	r1, [pc, #952]	; 5a4d8c <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x53c>
  5a49d0:	e28d206c 	add	r2, sp, #108	; 0x6c
  5a49d4:	e1a00004 	mov	r0, r4
  5a49d8:	e5935000 	ldr	r5, [r3]
  5a49dc:	e08f1001 	add	r1, pc, r1
  5a49e0:	e3550000 	cmp	r5, #0	; 0x0
  5a49e4:	12855eb1 	addne	r5, r5, #2832	; 0xb10
  5a49e8:	ebf94196 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5a49ec:	e1a01004 	mov	r1, r4
  5a49f0:	e1a00005 	mov	r0, r5
  5a49f4:	ebfc92f5 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5a49f8:	e28d105c 	add	r1, sp, #92	; 0x5c
  5a49fc:	e1a06000 	mov	r6, r0
  5a4a00:	e59d0048 	ldr	r0, [sp, #72]
  5a4a04:	e240000c 	sub	r0, r0, #12	; 0xc
  5a4a08:	ebf98194 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5a4a0c:	e3560000 	cmp	r6, #0	; 0x0
  5a4a10:	0affffe2 	beq	5a49a0 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x150>
  5a4a14:	e59f1374 	ldr	r1, [pc, #884]	; 5a4d90 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x540>
  5a4a18:	e3a03000 	mov	r3, #0	; 0x0
  5a4a1c:	e59f0370 	ldr	r0, [pc, #880]	; 5a4d94 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x544>
  5a4a20:	e3072ae8 	movw	r2, #31464	; 0x7ae8
  5a4a24:	e58d3038 	str	r3, [sp, #56]
  5a4a28:	e3402001 	movt	r2, #1	; 0x1
  5a4a2c:	e7991001 	ldr	r1, [r9, r1]
  5a4a30:	e08f0000 	add	r0, pc, r0
  5a4a34:	e58d303c 	str	r3, [sp, #60]
  5a4a38:	e286b014 	add	fp, r6, #20	; 0x14
  5a4a3c:	e58d3040 	str	r3, [sp, #64]
  5a4a40:	e28d407c 	add	r4, sp, #124	; 0x7c
  5a4a44:	e58d0010 	str	r0, [sp, #16]
  5a4a48:	e5913000 	ldr	r3, [r1]
  5a4a4c:	e5961008 	ldr	r1, [r6, #8]
  5a4a50:	e5965014 	ldr	r5, [r6, #20]
  5a4a54:	e58d1004 	str	r1, [sp, #4]
  5a4a58:	e28d1038 	add	r1, sp, #56	; 0x38
  5a4a5c:	e58d101c 	str	r1, [sp, #28]
  5a4a60:	e28d1058 	add	r1, sp, #88	; 0x58
  5a4a64:	e7932002 	ldr	r2, [r3, r2]
  5a4a68:	e59f3318 	ldr	r3, [pc, #792]	; 5a4d88 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x538>
  5a4a6c:	e58d1024 	str	r1, [sp, #36]
  5a4a70:	e58d200c 	str	r2, [sp, #12]
  5a4a74:	e28d2044 	add	r2, sp, #68	; 0x44
  5a4a78:	e58d3008 	str	r3, [sp, #8]
  5a4a7c:	e58d2020 	str	r2, [sp, #32]
  5a4a80:	e59b3004 	ldr	r3, [fp, #4]
  5a4a84:	e1530005 	cmp	r3, r5
  5a4a88:	0affffa0 	beq	5a4910 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0xc0>
  5a4a8c:	e4951004 	ldr	r1, [r5], #4
  5a4a90:	e59d000c 	ldr	r0, [sp, #12]
  5a4a94:	ebfdfeab 	bl	524548 <_ZNK13StringManager9getStringEi>
  5a4a98:	e59d1004 	ldr	r1, [sp, #4]
  5a4a9c:	e4913004 	ldr	r3, [r1], #4
  5a4aa0:	e58d1004 	str	r1, [sp, #4]
  5a4aa4:	e596c004 	ldr	ip, [r6, #4]
  5a4aa8:	e59d1010 	ldr	r1, [sp, #16]
  5a4aac:	e003039c 	mul	r3, ip, r3
  5a4ab0:	e1a02000 	mov	r2, r0
  5a4ab4:	e1a00004 	mov	r0, r4
  5a4ab8:	ebf731d3 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  5a4abc:	e1a00004 	mov	r0, r4
  5a4ac0:	ebf72ea7 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5a4ac4:	e0840000 	add	r0, r4, r0
  5a4ac8:	e1500004 	cmp	r0, r4
  5a4acc:	0a000082 	beq	5a4cdc <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x48c>
  5a4ad0:	e0647000 	rsb	r7, r4, r0
  5a4ad4:	e3770113 	cmn	r7, #-1073741820	; 0xc0000004
  5a4ad8:	8a0000a3 	bhi	5a4d6c <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x51c>
  5a4adc:	e287301d 	add	r3, r7, #29	; 0x1d
  5a4ae0:	e287000d 	add	r0, r7, #13	; 0xd
  5a4ae4:	e3570000 	cmp	r7, #0	; 0x0
  5a4ae8:	13530a01 	cmpne	r3, #4096	; 0x1000
  5a4aec:	91a03007 	movls	r3, r7
  5a4af0:	9a000007 	bls	5a4b14 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x2c4>
  5a4af4:	e1a03a03 	lsl	r3, r3, #20
  5a4af8:	e2872a01 	add	r2, r7, #4096	; 0x1000
  5a4afc:	e3e0110f 	mvn	r1, #-1073741821	; 0xc0000003
  5a4b00:	e1a03a23 	lsr	r3, r3, #20
  5a4b04:	e0633002 	rsb	r3, r3, r2
  5a4b08:	e1530001 	cmp	r3, r1
  5a4b0c:	21a03001 	movcs	r3, r1
  5a4b10:	e283000d 	add	r0, r3, #13	; 0xd
  5a4b14:	e58d3000 	str	r3, [sp]
  5a4b18:	ebf79e12 	bl	38c368 <_Z11CustomAllocj>
  5a4b1c:	e59d3000 	ldr	r3, [sp]
  5a4b20:	e3570001 	cmp	r7, #1	; 0x1
  5a4b24:	e3a02000 	mov	r2, #0	; 0x0
  5a4b28:	e1a0a000 	mov	sl, r0
  5a4b2c:	e280800c 	add	r8, r0, #12	; 0xc
  5a4b30:	e5803004 	str	r3, [r0, #4]
  5a4b34:	e5802008 	str	r2, [r0, #8]
  5a4b38:	0a000061 	beq	5a4cc4 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x474>
  5a4b3c:	e1a00008 	mov	r0, r8
  5a4b40:	e1a01004 	mov	r1, r4
  5a4b44:	e1a02007 	mov	r2, r7
  5a4b48:	ebf73119 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5a4b4c:	e58a7000 	str	r7, [sl]
  5a4b50:	e3a03000 	mov	r3, #0	; 0x0
  5a4b54:	e58a3008 	str	r3, [sl, #8]
  5a4b58:	e7c83007 	strb	r3, [r8, r7]
  5a4b5c:	e59d703c 	ldr	r7, [sp, #60]
  5a4b60:	e59d3040 	ldr	r3, [sp, #64]
  5a4b64:	e58d8044 	str	r8, [sp, #68]
  5a4b68:	e1570003 	cmp	r7, r3
  5a4b6c:	0a000062 	beq	5a4cfc <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x4ac>
  5a4b70:	e3570000 	cmp	r7, #0	; 0x0
  5a4b74:	0a000055 	beq	5a4cd0 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x480>
  5a4b78:	e248800c 	sub	r8, r8, #12	; 0xc
  5a4b7c:	e5983008 	ldr	r3, [r8, #8]
  5a4b80:	e3530000 	cmp	r3, #0	; 0x0
  5a4b84:	ba000064 	blt	5a4d1c <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x4cc>
  5a4b88:	e59d2008 	ldr	r2, [sp, #8]
  5a4b8c:	e799a002 	ldr	sl, [r9, r2]
  5a4b90:	e158000a 	cmp	r8, sl
  5a4b94:	1a000067 	bne	5a4d38 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x4e8>
  5a4b98:	e288000c 	add	r0, r8, #12	; 0xc
  5a4b9c:	e5870000 	str	r0, [r7]
  5a4ba0:	e59d703c 	ldr	r7, [sp, #60]
  5a4ba4:	e59d8044 	ldr	r8, [sp, #68]
  5a4ba8:	e2877004 	add	r7, r7, #4	; 0x4
  5a4bac:	e58d703c 	str	r7, [sp, #60]
  5a4bb0:	e248800c 	sub	r8, r8, #12	; 0xc
  5a4bb4:	e158000a 	cmp	r8, sl
  5a4bb8:	0affffb0 	beq	5a4a80 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x230>
  5a4bbc:	e2880008 	add	r0, r8, #8	; 0x8
  5a4bc0:	e3e01000 	mvn	r1, #0	; 0x0
  5a4bc4:	eb1b7cc5 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5a4bc8:	e3500000 	cmp	r0, #0	; 0x0
  5a4bcc:	caffffab 	bgt	5a4a80 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x230>
  5a4bd0:	e1a00008 	mov	r0, r8
  5a4bd4:	e3a01000 	mov	r1, #0	; 0x0
  5a4bd8:	ebf79de8 	bl	38c380 <_Z10CustomFreePvi>
  5a4bdc:	eaffffa7 	b	5a4a80 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x230>
  5a4be0:	e7993004 	ldr	r3, [r9, r4]
  5a4be4:	e28d404c 	add	r4, sp, #76	; 0x4c
  5a4be8:	e59f11a8 	ldr	r1, [pc, #424]	; 5a4d98 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x548>
  5a4bec:	e28d2070 	add	r2, sp, #112	; 0x70
  5a4bf0:	e1a00004 	mov	r0, r4
  5a4bf4:	e5935000 	ldr	r5, [r3]
  5a4bf8:	e08f1001 	add	r1, pc, r1
  5a4bfc:	e3550000 	cmp	r5, #0	; 0x0
  5a4c00:	12855eb1 	addne	r5, r5, #2832	; 0xb10
  5a4c04:	ebf9410f 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5a4c08:	e1a01004 	mov	r1, r4
  5a4c0c:	e1a00005 	mov	r0, r5
  5a4c10:	ebfc926e 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5a4c14:	e28d1060 	add	r1, sp, #96	; 0x60
  5a4c18:	e1a06000 	mov	r6, r0
  5a4c1c:	e59d004c 	ldr	r0, [sp, #76]
  5a4c20:	e240000c 	sub	r0, r0, #12	; 0xc
  5a4c24:	ebf9810d 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5a4c28:	eaffff77 	b	5a4a0c <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x1bc>
  5a4c2c:	e7993004 	ldr	r3, [r9, r4]
  5a4c30:	e28d4050 	add	r4, sp, #80	; 0x50
  5a4c34:	e59f1160 	ldr	r1, [pc, #352]	; 5a4d9c <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x54c>
  5a4c38:	e28d2074 	add	r2, sp, #116	; 0x74
  5a4c3c:	e1a00004 	mov	r0, r4
  5a4c40:	e5935000 	ldr	r5, [r3]
  5a4c44:	e08f1001 	add	r1, pc, r1
  5a4c48:	e3550000 	cmp	r5, #0	; 0x0
  5a4c4c:	12855eb1 	addne	r5, r5, #2832	; 0xb10
  5a4c50:	ebf940fc 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5a4c54:	e1a01004 	mov	r1, r4
  5a4c58:	e1a00005 	mov	r0, r5
  5a4c5c:	ebfc925b 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5a4c60:	e28d1064 	add	r1, sp, #100	; 0x64
  5a4c64:	e1a06000 	mov	r6, r0
  5a4c68:	e59d0050 	ldr	r0, [sp, #80]
  5a4c6c:	e240000c 	sub	r0, r0, #12	; 0xc
  5a4c70:	ebf980fa 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5a4c74:	eaffff64 	b	5a4a0c <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x1bc>
  5a4c78:	e7993004 	ldr	r3, [r9, r4]
  5a4c7c:	e28d4054 	add	r4, sp, #84	; 0x54
  5a4c80:	e59f1118 	ldr	r1, [pc, #280]	; 5a4da0 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x550>
  5a4c84:	e28d2078 	add	r2, sp, #120	; 0x78
  5a4c88:	e1a00004 	mov	r0, r4
  5a4c8c:	e5935000 	ldr	r5, [r3]
  5a4c90:	e08f1001 	add	r1, pc, r1
  5a4c94:	e3550000 	cmp	r5, #0	; 0x0
  5a4c98:	12855eb1 	addne	r5, r5, #2832	; 0xb10
  5a4c9c:	ebf940e9 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5a4ca0:	e1a01004 	mov	r1, r4
  5a4ca4:	e1a00005 	mov	r0, r5
  5a4ca8:	ebfc9248 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5a4cac:	e28d1068 	add	r1, sp, #104	; 0x68
  5a4cb0:	e1a06000 	mov	r6, r0
  5a4cb4:	e59d0054 	ldr	r0, [sp, #84]
  5a4cb8:	e240000c 	sub	r0, r0, #12	; 0xc
  5a4cbc:	ebf980e7 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5a4cc0:	eaffff51 	b	5a4a0c <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x1bc>
  5a4cc4:	e5dd307c 	ldrb	r3, [sp, #124]
  5a4cc8:	e5c0300c 	strb	r3, [r0, #12]
  5a4ccc:	eaffff9e 	b	5a4b4c <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x2fc>
  5a4cd0:	e59d1008 	ldr	r1, [sp, #8]
  5a4cd4:	e799a001 	ldr	sl, [r9, r1]
  5a4cd8:	eaffffb2 	b	5a4ba8 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x358>
  5a4cdc:	e59d2008 	ldr	r2, [sp, #8]
  5a4ce0:	e59d703c 	ldr	r7, [sp, #60]
  5a4ce4:	e59d3040 	ldr	r3, [sp, #64]
  5a4ce8:	e7998002 	ldr	r8, [r9, r2]
  5a4cec:	e1570003 	cmp	r7, r3
  5a4cf0:	e288800c 	add	r8, r8, #12	; 0xc
  5a4cf4:	e58d8044 	str	r8, [sp, #68]
  5a4cf8:	1affff9c 	bne	5a4b70 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x320>
  5a4cfc:	e1a01007 	mov	r1, r7
  5a4d00:	e59d001c 	ldr	r0, [sp, #28]
  5a4d04:	e59d2020 	ldr	r2, [sp, #32]
  5a4d08:	eb003885 	bl	5b2f24 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_>
  5a4d0c:	e59d1008 	ldr	r1, [sp, #8]
  5a4d10:	e59d8044 	ldr	r8, [sp, #68]
  5a4d14:	e799a001 	ldr	sl, [r9, r1]
  5a4d18:	eaffffa4 	b	5a4bb0 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x360>
  5a4d1c:	e1a00008 	mov	r0, r8
  5a4d20:	e59d1024 	ldr	r1, [sp, #36]
  5a4d24:	e3a02000 	mov	r2, #0	; 0x0
  5a4d28:	ebf99624 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  5a4d2c:	e59d3008 	ldr	r3, [sp, #8]
  5a4d30:	e799a003 	ldr	sl, [r9, r3]
  5a4d34:	eaffff98 	b	5a4b9c <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x34c>
  5a4d38:	e2880008 	add	r0, r8, #8	; 0x8
  5a4d3c:	e3a01001 	mov	r1, #1	; 0x1
  5a4d40:	eb1b7caf 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  5a4d44:	eaffff93 	b	5a4b98 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x348>
  5a4d48:	e2860008 	add	r0, r6, #8	; 0x8
  5a4d4c:	e3e01000 	mvn	r1, #0	; 0x0
  5a4d50:	eb1b7c62 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5a4d54:	e3500000 	cmp	r0, #0	; 0x0
  5a4d58:	caffff09 	bgt	5a4984 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x134>
  5a4d5c:	e1a00006 	mov	r0, r6
  5a4d60:	e3a01000 	mov	r1, #0	; 0x0
  5a4d64:	ebf79d85 	bl	38c380 <_Z10CustomFreePvi>
  5a4d68:	eaffff05 	b	5a4984 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x134>
  5a4d6c:	e59f0030 	ldr	r0, [pc, #48]	; 5a4da4 <_Z19NativeGetSkillBonusRKN7gameswf12FunctionCallE+0x554>
  5a4d70:	e08f0000 	add	r0, pc, r0
  5a4d74:	eb1a51ed 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  5a4d78:	ebf72f2b 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5a4d7c:	008e0c40 	.word	0x008e0c40
  5a4d80:	00004038 	.word	0x00004038
  5a4d84:	00003748 	.word	0x00003748
  5a4d88:	000041b8 	.word	0x000041b8
  5a4d8c:	00788d30 	.word	0x00788d30
  5a4d90:	000047e0 	.word	0x000047e0
  5a4d94:	007ab3f4 	.word	0x007ab3f4
  5a4d98:	00788b0c 	.word	0x00788b0c
  5a4d9c:	00788ab4 	.word	0x00788ab4
  5a4da0:	00788a60 	.word	0x00788a60
  5a4da4:	0078956c 	.word	0x0078956c

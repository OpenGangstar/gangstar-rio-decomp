/* _ZN13LightsManager11deserializeEv
 * LightsManager::deserialize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14048
 * Address: 0x005117fc  Size: 0x890
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightsManager; source candidate from embedded path
 * Source file candidate: LightsManager.cpp
 * Section: .text
 * Alias symbol indices: 14048
 * Status: analysis listing
 */

005117fc <_ZN13LightsManager11deserializeEv>:
  5117fc:	e59f1860 	ldr	r1, [pc, #2144]	; 512064 <_ZN13LightsManager11deserializeEv+0x868>
  511800:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  511804:	e59f385c 	ldr	r3, [pc, #2140]	; 512068 <_ZN13LightsManager11deserializeEv+0x86c>
  511808:	e24dde62 	sub	sp, sp, #1568	; 0x620
  51180c:	e08f1001 	add	r1, pc, r1
  511810:	e24dd00c 	sub	sp, sp, #12	; 0xc
  511814:	e1a07000 	mov	r7, r0
  511818:	e28d2088 	add	r2, sp, #136	; 0x88
  51181c:	e28d90a8 	add	r9, sp, #168	; 0xa8
  511820:	e58d3024 	str	r3, [sp, #36]
  511824:	e2424004 	sub	r4, r2, #4	; 0x4
  511828:	e7913003 	ldr	r3, [r1, r3]
  51182c:	e1a00004 	mov	r0, r4
  511830:	e58d100c 	str	r1, [sp, #12]
  511834:	e3a06000 	mov	r6, #0	; 0x0
  511838:	e59f182c 	ldr	r1, [pc, #2092]	; 51206c <_ZN13LightsManager11deserializeEv+0x870>
  51183c:	e28d5078 	add	r5, sp, #120	; 0x78
  511840:	e5933000 	ldr	r3, [r3]
  511844:	e2455008 	sub	r5, r5, #8	; 0x8
  511848:	e58d2010 	str	r2, [sp, #16]
  51184c:	e08f1001 	add	r1, pc, r1
  511850:	e2492004 	sub	r2, r9, #4	; 0x4
  511854:	e58d6070 	str	r6, [sp, #112]
  511858:	e58d3624 	str	r3, [sp, #1572]
  51185c:	e58d6074 	str	r6, [sp, #116]
  511860:	e58d6078 	str	r6, [sp, #120]
  511864:	ebfb8df7 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  511868:	e59f1800 	ldr	r1, [pc, #2048]	; 512070 <_ZN13LightsManager11deserializeEv+0x874>
  51186c:	e1a00005 	mov	r0, r5
  511870:	e58d1020 	str	r1, [sp, #32]
  511874:	e1a01004 	mov	r1, r4
  511878:	eb000e9f 	bl	5152fc <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEESaIS4_EE9push_backERKS4_>
  51187c:	e59d300c 	ldr	r3, [sp, #12]
  511880:	e59d2020 	ldr	r2, [sp, #32]
  511884:	e59d8084 	ldr	r8, [sp, #132]
  511888:	e7934002 	ldr	r4, [r3, r2]
  51188c:	e248800c 	sub	r8, r8, #12	; 0xc
  511890:	e1580004 	cmp	r8, r4
  511894:	1a0001d4 	bne	511fec <_ZN13LightsManager11deserializeEv+0x7f0>
  511898:	e59d3070 	ldr	r3, [sp, #112]
  51189c:	e3a02000 	mov	r2, #0	; 0x0
  5118a0:	e59d1074 	ldr	r1, [sp, #116]
  5118a4:	e58d2064 	str	r2, [sp, #100]
  5118a8:	e0631001 	rsb	r1, r3, r1
  5118ac:	e58d2068 	str	r2, [sp, #104]
  5118b0:	e1b01121 	lsrs	r1, r1, #2
  5118b4:	e58d206c 	str	r2, [sp, #108]
  5118b8:	0a00017d 	beq	511eb4 <_ZN13LightsManager11deserializeEv+0x6b8>
  5118bc:	e1a06002 	mov	r6, r2
  5118c0:	ea000008 	b	5118e8 <_ZN13LightsManager11deserializeEv+0xec>
  5118c4:	e1a00009 	mov	r0, r9
  5118c8:	e2866001 	add	r6, r6, #1	; 0x1
  5118cc:	eb0090c5 	bl	535be8 <_ZN10FileStreamD1Ev>
  5118d0:	e59d3070 	ldr	r3, [sp, #112]
  5118d4:	e59d1074 	ldr	r1, [sp, #116]
  5118d8:	e1a02006 	mov	r2, r6
  5118dc:	e0631001 	rsb	r1, r3, r1
  5118e0:	e1560141 	cmp	r6, r1, asr #2
  5118e4:	2a000172 	bcs	511eb4 <_ZN13LightsManager11deserializeEv+0x6b8>
  5118e8:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  5118ec:	e1a00009 	mov	r0, r9
  5118f0:	e3a02001 	mov	r2, #1	; 0x1
  5118f4:	eb009091 	bl	535b40 <_ZN10FileStreamC1EPKci>
  5118f8:	e5dd30ac 	ldrb	r3, [sp, #172]
  5118fc:	e3530000 	cmp	r3, #0	; 0x0
  511900:	0affffef 	beq	5118c4 <_ZN13LightsManager11deserializeEv+0xc8>
  511904:	e1a00009 	mov	r0, r9
  511908:	e3a08000 	mov	r8, #0	; 0x0
  51190c:	eb0091af 	bl	535fd0 <_ZN10FileStream4SizeEv>
  511910:	e59f175c 	ldr	r1, [pc, #1884]	; 512074 <_ZN13LightsManager11deserializeEv+0x878>
  511914:	e3a03002 	mov	r3, #2	; 0x2
  511918:	e30024f2 	movw	r2, #1266	; 0x4f2
  51191c:	e08f1001 	add	r1, pc, r1
  511920:	e1a06000 	mov	r6, r0
  511924:	e2800001 	add	r0, r0, #1	; 0x1
  511928:	ebf9ea5f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  51192c:	e1a02006 	mov	r2, r6
  511930:	e1a01000 	mov	r1, r0
  511934:	e58d001c 	str	r0, [sp, #28]
  511938:	e7c08006 	strb	r8, [r0, r6]
  51193c:	e1a00009 	mov	r0, r9
  511940:	eb009124 	bl	535dd8 <_ZN10FileStream4ReadEPvi>
  511944:	e1a00009 	mov	r0, r9
  511948:	eb009112 	bl	535d98 <_ZN10FileStream5CloseEv>
  51194c:	e1a00009 	mov	r0, r9
  511950:	eb0090a4 	bl	535be8 <_ZN10FileStreamD1Ev>
  511954:	e59d101c 	ldr	r1, [sp, #28]
  511958:	e1510008 	cmp	r1, r8
  51195c:	0a000154 	beq	511eb4 <_ZN13LightsManager11deserializeEv+0x6b8>
  511960:	e1a00001 	mov	r0, r1
  511964:	e59f170c 	ldr	r1, [pc, #1804]	; 512078 <_ZN13LightsManager11deserializeEv+0x87c>
  511968:	e08f1001 	add	r1, pc, r1
  51196c:	ebf97b74 	bl	370744 <_ZN3glf11GlobalsBaseD1Ev-0xe04>
  511970:	e59d2010 	ldr	r2, [sp, #16]
  511974:	e59f1700 	ldr	r1, [pc, #1792]	; 51207c <_ZN13LightsManager11deserializeEv+0x880>
  511978:	e08f1001 	add	r1, pc, r1
  51197c:	e1a05000 	mov	r5, r0
  511980:	e2420008 	sub	r0, r2, #8	; 0x8
  511984:	e2492008 	sub	r2, r9, #8	; 0x8
  511988:	ebfb8dae 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  51198c:	e3550000 	cmp	r5, #0	; 0x0
  511990:	0a00007c 	beq	511b88 <_ZN13LightsManager11deserializeEv+0x38c>
  511994:	e28d3098 	add	r3, sp, #152	; 0x98
  511998:	e58d3018 	str	r3, [sp, #24]
  51199c:	e28d3068 	add	r3, sp, #104	; 0x68
  5119a0:	e59d1018 	ldr	r1, [sp, #24]
  5119a4:	e2433004 	sub	r3, r3, #4	; 0x4
  5119a8:	e58d3014 	str	r3, [sp, #20]
  5119ac:	e59f36cc 	ldr	r3, [pc, #1740]	; 512080 <_ZN13LightsManager11deserializeEv+0x884>
  5119b0:	e241100c 	sub	r1, r1, #12	; 0xc
  5119b4:	e58d902c 	str	r9, [sp, #44]
  5119b8:	e08f3003 	add	r3, pc, r3
  5119bc:	e58d3028 	str	r3, [sp, #40]
  5119c0:	e59f36bc 	ldr	r3, [pc, #1724]	; 512084 <_ZN13LightsManager11deserializeEv+0x888>
  5119c4:	e58d1034 	str	r1, [sp, #52]
  5119c8:	e08f3003 	add	r3, pc, r3
  5119cc:	e58d7030 	str	r7, [sp, #48]
  5119d0:	e1a09003 	mov	r9, r3
  5119d4:	e1a00005 	mov	r0, r5
  5119d8:	ebf97ae1 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5119dc:	e2403001 	sub	r3, r0, #1	; 0x1
  5119e0:	e19520d3 	ldrsb	r2, [r5, r3]
  5119e4:	e352000d 	cmp	r2, #13	; 0xd
  5119e8:	0a0000d2 	beq	511d38 <_ZN13LightsManager11deserializeEv+0x53c>
  5119ec:	e0850000 	add	r0, r5, r0
  5119f0:	e1550000 	cmp	r5, r0
  5119f4:	0a0000d6 	beq	511d54 <_ZN13LightsManager11deserializeEv+0x558>
  5119f8:	e0657000 	rsb	r7, r5, r0
  5119fc:	e3770113 	cmn	r7, #-1073741820	; 0xc0000004
  511a00:	8a00016a 	bhi	511fb0 <_ZN13LightsManager11deserializeEv+0x7b4>
  511a04:	e287a01d 	add	sl, r7, #29	; 0x1d
  511a08:	e287000d 	add	r0, r7, #13	; 0xd
  511a0c:	e3570000 	cmp	r7, #0	; 0x0
  511a10:	135a0a01 	cmpne	sl, #4096	; 0x1000
  511a14:	91a0a007 	movls	sl, r7
  511a18:	9a000007 	bls	511a3c <_ZN13LightsManager11deserializeEv+0x240>
  511a1c:	e1a0aa0a 	lsl	sl, sl, #20
  511a20:	e2873a01 	add	r3, r7, #4096	; 0x1000
  511a24:	e1a0aa2a 	lsr	sl, sl, #20
  511a28:	e06aa003 	rsb	sl, sl, r3
  511a2c:	e3e0310f 	mvn	r3, #-1073741821	; 0xc0000003
  511a30:	e15a0003 	cmp	sl, r3
  511a34:	21a0a003 	movcs	sl, r3
  511a38:	e28a000d 	add	r0, sl, #13	; 0xd
  511a3c:	ebf9ea49 	bl	38c368 <_Z11CustomAllocj>
  511a40:	e3570001 	cmp	r7, #1	; 0x1
  511a44:	e3a02000 	mov	r2, #0	; 0x0
  511a48:	e1a08000 	mov	r8, r0
  511a4c:	e280600c 	add	r6, r0, #12	; 0xc
  511a50:	e580a004 	str	sl, [r0, #4]
  511a54:	e5802008 	str	r2, [r0, #8]
  511a58:	0a0000cd 	beq	511d94 <_ZN13LightsManager11deserializeEv+0x598>
  511a5c:	e1a01005 	mov	r1, r5
  511a60:	e1a00006 	mov	r0, r6
  511a64:	e1a02007 	mov	r2, r7
  511a68:	ebf97d51 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  511a6c:	e5887000 	str	r7, [r8]
  511a70:	e3a03000 	mov	r3, #0	; 0x0
  511a74:	e5883008 	str	r3, [r8, #8]
  511a78:	e7c63007 	strb	r3, [r6, r7]
  511a7c:	e59db080 	ldr	fp, [sp, #128]
  511a80:	e24bb00c 	sub	fp, fp, #12	; 0xc
  511a84:	e59b3008 	ldr	r3, [fp, #8]
  511a88:	e3530000 	cmp	r3, #0	; 0x0
  511a8c:	ba0000b9 	blt	511d78 <_ZN13LightsManager11deserializeEv+0x57c>
  511a90:	e154000b 	cmp	r4, fp
  511a94:	1a000110 	bne	511edc <_ZN13LightsManager11deserializeEv+0x6e0>
  511a98:	e28bb00c 	add	fp, fp, #12	; 0xc
  511a9c:	e516800c 	ldr	r8, [r6, #-12]
  511aa0:	e246700c 	sub	r7, r6, #12	; 0xc
  511aa4:	e3580000 	cmp	r8, #0	; 0x0
  511aa8:	024b500c 	subeq	r5, fp, #12	; 0xc
  511aac:	0a00001b 	beq	511b20 <_ZN13LightsManager11deserializeEv+0x324>
  511ab0:	e24b500c 	sub	r5, fp, #12	; 0xc
  511ab4:	e51b200c 	ldr	r2, [fp, #-12]
  511ab8:	e5953004 	ldr	r3, [r5, #4]
  511abc:	e082a008 	add	sl, r2, r8
  511ac0:	e15a0003 	cmp	sl, r3
  511ac4:	9a000092 	bls	511d14 <_ZN13LightsManager11deserializeEv+0x518>
  511ac8:	e15a0002 	cmp	sl, r2
  511acc:	2062200a 	rsbcs	r2, r2, sl
  511ad0:	30622002 	rsbcc	r2, r2, r2
  511ad4:	e1a00005 	mov	r0, r5
  511ad8:	e59d1018 	ldr	r1, [sp, #24]
  511adc:	ebfbe2b7 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  511ae0:	e1540005 	cmp	r4, r5
  511ae4:	e1a0b000 	mov	fp, r0
  511ae8:	1a000148 	bne	512010 <_ZN13LightsManager11deserializeEv+0x814>
  511aec:	e51b200c 	ldr	r2, [fp, #-12]
  511af0:	e3580001 	cmp	r8, #1	; 0x1
  511af4:	e24b500c 	sub	r5, fp, #12	; 0xc
  511af8:	e08b0002 	add	r0, fp, r2
  511afc:	0a00008a 	beq	511d2c <_ZN13LightsManager11deserializeEv+0x530>
  511b00:	e1a01006 	mov	r1, r6
  511b04:	e1a02008 	mov	r2, r8
  511b08:	ebf97d29 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  511b0c:	e1a03005 	mov	r3, r5
  511b10:	e3a01000 	mov	r1, #0	; 0x0
  511b14:	e5851008 	str	r1, [r5, #8]
  511b18:	e683a00a 	str	sl, [r3], sl
  511b1c:	e5c3100c 	strb	r1, [r3, #12]
  511b20:	e59d6068 	ldr	r6, [sp, #104]
  511b24:	e59d306c 	ldr	r3, [sp, #108]
  511b28:	e1560003 	cmp	r6, r3
  511b2c:	0a00009b 	beq	511da0 <_ZN13LightsManager11deserializeEv+0x5a4>
  511b30:	e3560000 	cmp	r6, #0	; 0x0
  511b34:	0a000007 	beq	511b58 <_ZN13LightsManager11deserializeEv+0x35c>
  511b38:	e5953008 	ldr	r3, [r5, #8]
  511b3c:	e3530000 	cmp	r3, #0	; 0x0
  511b40:	ba0000d5 	blt	511e9c <_ZN13LightsManager11deserializeEv+0x6a0>
  511b44:	e1540005 	cmp	r4, r5
  511b48:	1a0000e7 	bne	511eec <_ZN13LightsManager11deserializeEv+0x6f0>
  511b4c:	e285000c 	add	r0, r5, #12	; 0xc
  511b50:	e5860000 	str	r0, [r6]
  511b54:	e59d6068 	ldr	r6, [sp, #104]
  511b58:	e2866004 	add	r6, r6, #4	; 0x4
  511b5c:	e58d6068 	str	r6, [sp, #104]
  511b60:	e1540005 	cmp	r4, r5
  511b64:	1a0000e4 	bne	511efc <_ZN13LightsManager11deserializeEv+0x700>
  511b68:	e1540007 	cmp	r4, r7
  511b6c:	1a0000eb 	bne	511f20 <_ZN13LightsManager11deserializeEv+0x724>
  511b70:	e3a00000 	mov	r0, #0	; 0x0
  511b74:	e1a01009 	mov	r1, r9
  511b78:	ebf97af1 	bl	370744 <_ZN3glf11GlobalsBaseD1Ev-0xe04>
  511b7c:	e2505000 	subs	r5, r0, #0	; 0x0
  511b80:	1affff93 	bne	5119d4 <_ZN13LightsManager11deserializeEv+0x1d8>
  511b84:	e59d7030 	ldr	r7, [sp, #48]
  511b88:	e59d001c 	ldr	r0, [sp, #28]
  511b8c:	e28d5048 	add	r5, sp, #72	; 0x48
  511b90:	ebf9eab3 	bl	38c664 <_ZdlPv>
  511b94:	e59d3064 	ldr	r3, [sp, #100]
  511b98:	e59d6068 	ldr	r6, [sp, #104]
  511b9c:	e245500c 	sub	r5, r5, #12	; 0xc
  511ba0:	e1a00005 	mov	r0, r5
  511ba4:	e0636006 	rsb	r6, r3, r6
  511ba8:	ebfff0f5 	bl	50df84 <_ZN13LightZoneInfoC1Ev>
  511bac:	e1a02005 	mov	r2, r5
  511bb0:	e1a00007 	mov	r0, r7
  511bb4:	e1a06146 	asr	r6, r6, #2
  511bb8:	e1a01006 	mov	r1, r6
  511bbc:	eb001129 	bl	516068 <_ZNSt6vectorI13LightZoneInfoSaIS0_EE6resizeEjS0_>
  511bc0:	e1a00005 	mov	r0, r5
  511bc4:	ebfffdb7 	bl	5112a8 <_ZN13LightZoneInfoD1Ev>
  511bc8:	e59d8068 	ldr	r8, [sp, #104]
  511bcc:	e59d2064 	ldr	r2, [sp, #100]
  511bd0:	e0623008 	rsb	r3, r2, r8
  511bd4:	e1b03123 	lsrs	r3, r3, #2
  511bd8:	0a000022 	beq	511c68 <_ZN13LightsManager11deserializeEv+0x46c>
  511bdc:	e3a03000 	mov	r3, #0	; 0x0
  511be0:	e28da088 	add	sl, sp, #136	; 0x88
  511be4:	e24aa00c 	sub	sl, sl, #12	; 0xc
  511be8:	e1a05003 	mov	r5, r3
  511bec:	e1a09003 	mov	r9, r3
  511bf0:	e792b103 	ldr	fp, [r2, r3, lsl #2]
  511bf4:	e0833103 	add	r3, r3, r3, lsl #2
  511bf8:	e5978000 	ldr	r8, [r7]
  511bfc:	e24bb00c 	sub	fp, fp, #12	; 0xc
  511c00:	e1a06183 	lsl	r6, r3, #3
  511c04:	e0888006 	add	r8, r8, r6
  511c08:	e59b3008 	ldr	r3, [fp, #8]
  511c0c:	e3530000 	cmp	r3, #0	; 0x0
  511c10:	ba00009b 	blt	511e84 <_ZN13LightsManager11deserializeEv+0x688>
  511c14:	e154000b 	cmp	r4, fp
  511c18:	1a0000ab 	bne	511ecc <_ZN13LightsManager11deserializeEv+0x6d0>
  511c1c:	e28bb00c 	add	fp, fp, #12	; 0xc
  511c20:	e1a00008 	mov	r0, r8
  511c24:	e1a0100a 	mov	r1, sl
  511c28:	e58db07c 	str	fp, [sp, #124]
  511c2c:	ebfff323 	bl	50e8c0 <_ZN13LightZoneInfo11deserializeESbIcSt11char_traitsIcE13GameAllocatorIcEE>
  511c30:	e59d807c 	ldr	r8, [sp, #124]
  511c34:	e248800c 	sub	r8, r8, #12	; 0xc
  511c38:	e1580004 	cmp	r8, r4
  511c3c:	1a0000d2 	bne	511f8c <_ZN13LightsManager11deserializeEv+0x790>
  511c40:	e5972000 	ldr	r2, [r7]
  511c44:	e2855001 	add	r5, r5, #1	; 0x1
  511c48:	e1a03005 	mov	r3, r5
  511c4c:	e0826006 	add	r6, r2, r6
  511c50:	e5c69024 	strb	r9, [r6, #36]
  511c54:	e59d8068 	ldr	r8, [sp, #104]
  511c58:	e59d2064 	ldr	r2, [sp, #100]
  511c5c:	e0621008 	rsb	r1, r2, r8
  511c60:	e1550141 	cmp	r5, r1, asr #2
  511c64:	3affffe1 	bcc	511bf0 <_ZN13LightsManager11deserializeEv+0x3f4>
  511c68:	e59d6080 	ldr	r6, [sp, #128]
  511c6c:	e246600c 	sub	r6, r6, #12	; 0xc
  511c70:	e1560004 	cmp	r6, r4
  511c74:	1a0000ef 	bne	512038 <_ZN13LightsManager11deserializeEv+0x83c>
  511c78:	e1520008 	cmp	r2, r8
  511c7c:	0a000007 	beq	511ca0 <_ZN13LightsManager11deserializeEv+0x4a4>
  511c80:	e1a05002 	mov	r5, r2
  511c84:	e4956004 	ldr	r6, [r5], #4
  511c88:	e246600c 	sub	r6, r6, #12	; 0xc
  511c8c:	e1540006 	cmp	r4, r6
  511c90:	1a0000ab 	bne	511f44 <_ZN13LightsManager11deserializeEv+0x748>
  511c94:	e1580005 	cmp	r8, r5
  511c98:	1afffff9 	bne	511c84 <_ZN13LightsManager11deserializeEv+0x488>
  511c9c:	e59d8064 	ldr	r8, [sp, #100]
  511ca0:	e3580000 	cmp	r8, #0	; 0x0
  511ca4:	0a000001 	beq	511cb0 <_ZN13LightsManager11deserializeEv+0x4b4>
  511ca8:	e1a00008 	mov	r0, r8
  511cac:	ebf9ea6c 	bl	38c664 <_ZdlPv>
  511cb0:	e59d5070 	ldr	r5, [sp, #112]
  511cb4:	e59d7074 	ldr	r7, [sp, #116]
  511cb8:	e1550007 	cmp	r5, r7
  511cbc:	0a000006 	beq	511cdc <_ZN13LightsManager11deserializeEv+0x4e0>
  511cc0:	e4956004 	ldr	r6, [r5], #4
  511cc4:	e246600c 	sub	r6, r6, #12	; 0xc
  511cc8:	e1540006 	cmp	r4, r6
  511ccc:	1a0000a5 	bne	511f68 <_ZN13LightsManager11deserializeEv+0x76c>
  511cd0:	e1570005 	cmp	r7, r5
  511cd4:	1afffff9 	bne	511cc0 <_ZN13LightsManager11deserializeEv+0x4c4>
  511cd8:	e59d7070 	ldr	r7, [sp, #112]
  511cdc:	e3570000 	cmp	r7, #0	; 0x0
  511ce0:	0a000001 	beq	511cec <_ZN13LightsManager11deserializeEv+0x4f0>
  511ce4:	e1a00007 	mov	r0, r7
  511ce8:	ebf9ea5d 	bl	38c664 <_ZdlPv>
  511cec:	e59d200c 	ldr	r2, [sp, #12]
  511cf0:	e59d1024 	ldr	r1, [sp, #36]
  511cf4:	e7923001 	ldr	r3, [r2, r1]
  511cf8:	e59d2624 	ldr	r2, [sp, #1572]
  511cfc:	e5933000 	ldr	r3, [r3]
  511d00:	e1520003 	cmp	r2, r3
  511d04:	1a0000ca 	bne	512034 <_ZN13LightsManager11deserializeEv+0x838>
  511d08:	e28ddf8b 	add	sp, sp, #556	; 0x22c
  511d0c:	e28ddb01 	add	sp, sp, #1024	; 0x400
  511d10:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  511d14:	e5953008 	ldr	r3, [r5, #8]
  511d18:	e3530000 	cmp	r3, #0	; 0x0
  511d1c:	caffff69 	bgt	511ac8 <_ZN13LightsManager11deserializeEv+0x2cc>
  511d20:	e3580001 	cmp	r8, #1	; 0x1
  511d24:	e08b0002 	add	r0, fp, r2
  511d28:	1affff74 	bne	511b00 <_ZN13LightsManager11deserializeEv+0x304>
  511d2c:	e5d63000 	ldrb	r3, [r6]
  511d30:	e7cb3002 	strb	r3, [fp, r2]
  511d34:	eaffff74 	b	511b0c <_ZN13LightsManager11deserializeEv+0x310>
  511d38:	e3a02000 	mov	r2, #0	; 0x0
  511d3c:	e1a00005 	mov	r0, r5
  511d40:	e7c52003 	strb	r2, [r5, r3]
  511d44:	ebf97a06 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  511d48:	e0850000 	add	r0, r5, r0
  511d4c:	e1550000 	cmp	r5, r0
  511d50:	1affff28 	bne	5119f8 <_ZN13LightsManager11deserializeEv+0x1fc>
  511d54:	e59db080 	ldr	fp, [sp, #128]
  511d58:	e59d3020 	ldr	r3, [sp, #32]
  511d5c:	e59d100c 	ldr	r1, [sp, #12]
  511d60:	e24bb00c 	sub	fp, fp, #12	; 0xc
  511d64:	e7916003 	ldr	r6, [r1, r3]
  511d68:	e59b3008 	ldr	r3, [fp, #8]
  511d6c:	e286600c 	add	r6, r6, #12	; 0xc
  511d70:	e3530000 	cmp	r3, #0	; 0x0
  511d74:	aaffff45 	bge	511a90 <_ZN13LightsManager11deserializeEv+0x294>
  511d78:	e59d202c 	ldr	r2, [sp, #44]
  511d7c:	e1a0000b 	mov	r0, fp
  511d80:	e242100c 	sub	r1, r2, #12	; 0xc
  511d84:	e3a02000 	mov	r2, #0	; 0x0
  511d88:	ebfbe20c 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  511d8c:	e1a0b000 	mov	fp, r0
  511d90:	eaffff41 	b	511a9c <_ZN13LightsManager11deserializeEv+0x2a0>
  511d94:	e5d53000 	ldrb	r3, [r5]
  511d98:	e5c0300c 	strb	r3, [r0, #12]
  511d9c:	eaffff32 	b	511a6c <_ZN13LightsManager11deserializeEv+0x270>
  511da0:	e3a01001 	mov	r1, #1	; 0x1
  511da4:	e59d2028 	ldr	r2, [sp, #40]
  511da8:	e59d0014 	ldr	r0, [sp, #20]
  511dac:	eb001fe1 	bl	519d38 <_ZNKSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEESaIS4_EE12_M_check_lenEjPKc>
  511db0:	e59da064 	ldr	sl, [sp, #100]
  511db4:	e06aa006 	rsb	sl, sl, r6
  511db8:	e1a0a14a 	asr	sl, sl, #2
  511dbc:	e1a0b000 	mov	fp, r0
  511dc0:	e59d0014 	ldr	r0, [sp, #20]
  511dc4:	e1a0100b 	mov	r1, fp
  511dc8:	eb001fc3 	bl	519cdc <_ZNSt12_Vector_baseISbIcSt11char_traitsIcE13GameAllocatorIcEESaIS4_EE11_M_allocateEj>
  511dcc:	e080310a 	add	r3, r0, sl, lsl #2
  511dd0:	e1a08000 	mov	r8, r0
  511dd4:	e3530000 	cmp	r3, #0	; 0x0
  511dd8:	0a000005 	beq	511df4 <_ZN13LightsManager11deserializeEv+0x5f8>
  511ddc:	e59d3018 	ldr	r3, [sp, #24]
  511de0:	e1a00005 	mov	r0, r5
  511de4:	e59d1034 	ldr	r1, [sp, #52]
  511de8:	e2432008 	sub	r2, r3, #8	; 0x8
  511dec:	ebfbccab 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  511df0:	e788010a 	str	r0, [r8, sl, lsl #2]
  511df4:	e1a01006 	mov	r1, r6
  511df8:	e1a02008 	mov	r2, r8
  511dfc:	e59d3014 	ldr	r3, [sp, #20]
  511e00:	e59d0064 	ldr	r0, [sp, #100]
  511e04:	eb001fe0 	bl	519d8c <_ZSt22__uninitialized_move_aIPSbIcSt11char_traitsIcE13GameAllocatorIcEES5_SaIS4_EET0_T_S8_S7_RT1_>
  511e08:	e59d3014 	ldr	r3, [sp, #20]
  511e0c:	e59d1068 	ldr	r1, [sp, #104]
  511e10:	e2802004 	add	r2, r0, #4	; 0x4
  511e14:	e1a00006 	mov	r0, r6
  511e18:	eb001fdb 	bl	519d8c <_ZSt22__uninitialized_move_aIPSbIcSt11char_traitsIcE13GameAllocatorIcEES5_SaIS4_EET0_T_S8_S7_RT1_>
  511e1c:	e59d3068 	ldr	r3, [sp, #104]
  511e20:	e1a02000 	mov	r2, r0
  511e24:	e59d0064 	ldr	r0, [sp, #100]
  511e28:	e1500003 	cmp	r0, r3
  511e2c:	0a00000a 	beq	511e5c <_ZN13LightsManager11deserializeEv+0x660>
  511e30:	e1a0a003 	mov	sl, r3
  511e34:	e1a06000 	mov	r6, r0
  511e38:	e1a03005 	mov	r3, r5
  511e3c:	e4965004 	ldr	r5, [r6], #4
  511e40:	e245500c 	sub	r5, r5, #12	; 0xc
  511e44:	e1540005 	cmp	r4, r5
  511e48:	1a00005b 	bne	511fbc <_ZN13LightsManager11deserializeEv+0x7c0>
  511e4c:	e15a0006 	cmp	sl, r6
  511e50:	1afffff9 	bne	511e3c <_ZN13LightsManager11deserializeEv+0x640>
  511e54:	e59d0064 	ldr	r0, [sp, #100]
  511e58:	e1a05003 	mov	r5, r3
  511e5c:	e3500000 	cmp	r0, #0	; 0x0
  511e60:	0a000002 	beq	511e70 <_ZN13LightsManager11deserializeEv+0x674>
  511e64:	e58d2004 	str	r2, [sp, #4]
  511e68:	ebf9e9fd 	bl	38c664 <_ZdlPv>
  511e6c:	e59d2004 	ldr	r2, [sp, #4]
  511e70:	e088b10b 	add	fp, r8, fp, lsl #2
  511e74:	e58d2068 	str	r2, [sp, #104]
  511e78:	e58db06c 	str	fp, [sp, #108]
  511e7c:	e58d8064 	str	r8, [sp, #100]
  511e80:	eaffff36 	b	511b60 <_ZN13LightsManager11deserializeEv+0x364>
  511e84:	e1a0000b 	mov	r0, fp
  511e88:	e59d1010 	ldr	r1, [sp, #16]
  511e8c:	e3a02000 	mov	r2, #0	; 0x0
  511e90:	ebfbe1ca 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  511e94:	e1a0b000 	mov	fp, r0
  511e98:	eaffff60 	b	511c20 <_ZN13LightsManager11deserializeEv+0x424>
  511e9c:	e59d2018 	ldr	r2, [sp, #24]
  511ea0:	e1a00005 	mov	r0, r5
  511ea4:	e2421004 	sub	r1, r2, #4	; 0x4
  511ea8:	e3a02000 	mov	r2, #0	; 0x0
  511eac:	ebfbe1c3 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  511eb0:	eaffff26 	b	511b50 <_ZN13LightsManager11deserializeEv+0x354>
  511eb4:	e28d0068 	add	r0, sp, #104	; 0x68
  511eb8:	e2400004 	sub	r0, r0, #4	; 0x4
  511ebc:	eb000cf1 	bl	515288 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEESaIS4_EED1Ev>
  511ec0:	e1a00005 	mov	r0, r5
  511ec4:	eb000cef 	bl	515288 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEESaIS4_EED1Ev>
  511ec8:	eaffff87 	b	511cec <_ZN13LightsManager11deserializeEv+0x4f0>
  511ecc:	e28b0008 	add	r0, fp, #8	; 0x8
  511ed0:	e3a01001 	mov	r1, #1	; 0x1
  511ed4:	eb1dc84a 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  511ed8:	eaffff4f 	b	511c1c <_ZN13LightsManager11deserializeEv+0x420>
  511edc:	e28b0008 	add	r0, fp, #8	; 0x8
  511ee0:	e3a01001 	mov	r1, #1	; 0x1
  511ee4:	eb1dc846 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  511ee8:	eafffeea 	b	511a98 <_ZN13LightsManager11deserializeEv+0x29c>
  511eec:	e2850008 	add	r0, r5, #8	; 0x8
  511ef0:	e3a01001 	mov	r1, #1	; 0x1
  511ef4:	eb1dc842 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  511ef8:	eaffff13 	b	511b4c <_ZN13LightsManager11deserializeEv+0x350>
  511efc:	e2850008 	add	r0, r5, #8	; 0x8
  511f00:	e3e01000 	mvn	r1, #0	; 0x0
  511f04:	eb1dc7f5 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  511f08:	e3500000 	cmp	r0, #0	; 0x0
  511f0c:	caffff15 	bgt	511b68 <_ZN13LightsManager11deserializeEv+0x36c>
  511f10:	e1a00005 	mov	r0, r5
  511f14:	e3a01000 	mov	r1, #0	; 0x0
  511f18:	ebf9e918 	bl	38c380 <_Z10CustomFreePvi>
  511f1c:	eaffff11 	b	511b68 <_ZN13LightsManager11deserializeEv+0x36c>
  511f20:	e2870008 	add	r0, r7, #8	; 0x8
  511f24:	e3e01000 	mvn	r1, #0	; 0x0
  511f28:	eb1dc7ec 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  511f2c:	e3500000 	cmp	r0, #0	; 0x0
  511f30:	caffff0e 	bgt	511b70 <_ZN13LightsManager11deserializeEv+0x374>
  511f34:	e1a00007 	mov	r0, r7
  511f38:	e3a01000 	mov	r1, #0	; 0x0
  511f3c:	ebf9e90f 	bl	38c380 <_Z10CustomFreePvi>
  511f40:	eaffff0a 	b	511b70 <_ZN13LightsManager11deserializeEv+0x374>
  511f44:	e2860008 	add	r0, r6, #8	; 0x8
  511f48:	e3e01000 	mvn	r1, #0	; 0x0
  511f4c:	eb1dc7e3 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  511f50:	e3500000 	cmp	r0, #0	; 0x0
  511f54:	caffff4e 	bgt	511c94 <_ZN13LightsManager11deserializeEv+0x498>
  511f58:	e1a00006 	mov	r0, r6
  511f5c:	e3a01000 	mov	r1, #0	; 0x0
  511f60:	ebf9e906 	bl	38c380 <_Z10CustomFreePvi>
  511f64:	eaffff4a 	b	511c94 <_ZN13LightsManager11deserializeEv+0x498>
  511f68:	e2860008 	add	r0, r6, #8	; 0x8
  511f6c:	e3e01000 	mvn	r1, #0	; 0x0
  511f70:	eb1dc7da 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  511f74:	e3500000 	cmp	r0, #0	; 0x0
  511f78:	caffff54 	bgt	511cd0 <_ZN13LightsManager11deserializeEv+0x4d4>
  511f7c:	e1a00006 	mov	r0, r6
  511f80:	e3a01000 	mov	r1, #0	; 0x0
  511f84:	ebf9e8fd 	bl	38c380 <_Z10CustomFreePvi>
  511f88:	eaffff50 	b	511cd0 <_ZN13LightsManager11deserializeEv+0x4d4>
  511f8c:	e2880008 	add	r0, r8, #8	; 0x8
  511f90:	e3e01000 	mvn	r1, #0	; 0x0
  511f94:	eb1dc7d1 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  511f98:	e3500000 	cmp	r0, #0	; 0x0
  511f9c:	caffff27 	bgt	511c40 <_ZN13LightsManager11deserializeEv+0x444>
  511fa0:	e1a00008 	mov	r0, r8
  511fa4:	e3a01000 	mov	r1, #0	; 0x0
  511fa8:	ebf9e8f4 	bl	38c380 <_Z10CustomFreePvi>
  511fac:	eaffff23 	b	511c40 <_ZN13LightsManager11deserializeEv+0x444>
  511fb0:	e59f00d0 	ldr	r0, [pc, #208]	; 512088 <_ZN13LightsManager11deserializeEv+0x88c>
  511fb4:	e08f0000 	add	r0, pc, r0
  511fb8:	eb1c9d5c 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  511fbc:	e2850008 	add	r0, r5, #8	; 0x8
  511fc0:	e3e01000 	mvn	r1, #0	; 0x0
  511fc4:	e98d000c 	stmib	sp, {r2, r3}
  511fc8:	eb1dc7c4 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  511fcc:	e99d000c 	ldmib	sp, {r2, r3}
  511fd0:	e3500000 	cmp	r0, #0	; 0x0
  511fd4:	caffff9c 	bgt	511e4c <_ZN13LightsManager11deserializeEv+0x650>
  511fd8:	e1a00005 	mov	r0, r5
  511fdc:	e3a01000 	mov	r1, #0	; 0x0
  511fe0:	ebf9e8e6 	bl	38c380 <_Z10CustomFreePvi>
  511fe4:	e99d000c 	ldmib	sp, {r2, r3}
  511fe8:	eaffff97 	b	511e4c <_ZN13LightsManager11deserializeEv+0x650>
  511fec:	e2880008 	add	r0, r8, #8	; 0x8
  511ff0:	e3e01000 	mvn	r1, #0	; 0x0
  511ff4:	eb1dc7b9 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  511ff8:	e1500006 	cmp	r0, r6
  511ffc:	cafffe25 	bgt	511898 <_ZN13LightsManager11deserializeEv+0x9c>
  512000:	e1a00008 	mov	r0, r8
  512004:	e1a01006 	mov	r1, r6
  512008:	ebf9e8dc 	bl	38c380 <_Z10CustomFreePvi>
  51200c:	eafffe21 	b	511898 <_ZN13LightsManager11deserializeEv+0x9c>
  512010:	e2850008 	add	r0, r5, #8	; 0x8
  512014:	e3e01000 	mvn	r1, #0	; 0x0
  512018:	eb1dc7b0 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  51201c:	e3500000 	cmp	r0, #0	; 0x0
  512020:	cafffeb1 	bgt	511aec <_ZN13LightsManager11deserializeEv+0x2f0>
  512024:	e1a00005 	mov	r0, r5
  512028:	e3a01000 	mov	r1, #0	; 0x0
  51202c:	ebf9e8d3 	bl	38c380 <_Z10CustomFreePvi>
  512030:	eafffead 	b	511aec <_ZN13LightsManager11deserializeEv+0x2f0>
  512034:	ebf97a7c 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  512038:	e2860008 	add	r0, r6, #8	; 0x8
  51203c:	e3e01000 	mvn	r1, #0	; 0x0
  512040:	eb1dc7a6 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  512044:	e3500000 	cmp	r0, #0	; 0x0
  512048:	ca000002 	bgt	512058 <_ZN13LightsManager11deserializeEv+0x85c>
  51204c:	e1a00006 	mov	r0, r6
  512050:	e3a01000 	mov	r1, #0	; 0x0
  512054:	ebf9e8c9 	bl	38c380 <_Z10CustomFreePvi>
  512058:	e59d2064 	ldr	r2, [sp, #100]
  51205c:	e59d8068 	ldr	r8, [sp, #104]
  512060:	eaffff04 	b	511c78 <_ZN13LightsManager11deserializeEv+0x47c>
  512064:	00973c98 	.word	0x00973c98
  512068:	00004038 	.word	0x00004038
  51206c:	00832ac4 	.word	0x00832ac4
  512070:	000041b8 	.word	0x000041b8
  512074:	00832994 	.word	0x00832994
  512078:	0088439c 	.word	0x0088439c
  51207c:	008329ac 	.word	0x008329ac
  512080:	008184e4 	.word	0x008184e4
  512084:	0088433c 	.word	0x0088433c
  512088:	0081c328 	.word	0x0081c328

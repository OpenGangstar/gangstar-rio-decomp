/* _ZN13LightZoneInfo11deserializeESbIcSt11char_traitsIcE13GameAllocatorIcEE
 * LightZoneInfo::deserialize(std::basic_string<char, std::char_traits<char>, GameAllocator<char> >)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30377
 * Address: 0x0050e8c0  Size: 0x320
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightZoneInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30377
 * Status: analysis listing
 */

0050e8c0 <_ZN13LightZoneInfo11deserializeESbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  50e8c0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  50e8c4:	e59f2304 	ldr	r2, [pc, #772]	; 50ebd0 <_ZN13LightZoneInfo11deserializeESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x310>
  50e8c8:	e24dde67 	sub	sp, sp, #1648	; 0x670
  50e8cc:	e59f6300 	ldr	r6, [pc, #768]	; 50ebd4 <_ZN13LightZoneInfo11deserializeESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x314>
  50e8d0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  50e8d4:	e1a04000 	mov	r4, r0
  50e8d8:	e08f6006 	add	r6, pc, r6
  50e8dc:	e28d90f8 	add	r9, sp, #248	; 0xf8
  50e8e0:	e58d2004 	str	r2, [sp, #4]
  50e8e4:	e1a00009 	mov	r0, r9
  50e8e8:	e59dc004 	ldr	ip, [sp, #4]
  50e8ec:	e3a02001 	mov	r2, #1	; 0x1
  50e8f0:	e796300c 	ldr	r3, [r6, ip]
  50e8f4:	e5933000 	ldr	r3, [r3]
  50e8f8:	e58d3674 	str	r3, [sp, #1652]
  50e8fc:	e5911000 	ldr	r1, [r1]
  50e900:	eb009c8e 	bl	535b40 <_ZN10FileStreamC1EPKci>
  50e904:	e5dd30fc 	ldrb	r3, [sp, #252]
  50e908:	e3530000 	cmp	r3, #0	; 0x0
  50e90c:	0a00007a 	beq	50eafc <_ZN13LightZoneInfo11deserializeESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x23c>
  50e910:	e28d50e8 	add	r5, sp, #232	; 0xe8
  50e914:	e1a01009 	mov	r1, r9
  50e918:	e2455004 	sub	r5, r5, #4	; 0x4
  50e91c:	e3a02000 	mov	r2, #0	; 0x0
  50e920:	e1a00005 	mov	r0, r5
  50e924:	e28d8008 	add	r8, sp, #8	; 0x8
  50e928:	eb009a4f 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  50e92c:	e1a00005 	mov	r0, r5
  50e930:	eb009a95 	bl	53538c <_ZN10DataStream9ReadShortEv>
  50e934:	e6bf7070 	sxth	r7, r0
  50e938:	e1a00005 	mov	r0, r5
  50e93c:	eb009a84 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  50e940:	e5c40008 	strb	r0, [r4, #8]
  50e944:	e1a00005 	mov	r0, r5
  50e948:	eb009a88 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50e94c:	e6afb070 	sxtb	fp, r0
  50e950:	e1a00008 	mov	r0, r8
  50e954:	ebfffb90 	bl	50d79c <_ZN11TimedValuesC1Ev>
  50e958:	e594a01c 	ldr	sl, [r4, #28]
  50e95c:	e5941018 	ldr	r1, [r4, #24]
  50e960:	e061300a 	rsb	r3, r1, sl
  50e964:	e1a031c3 	asr	r3, r3, #3
  50e968:	e0832183 	add	r2, r3, r3, lsl #3
  50e96c:	e0833082 	add	r3, r3, r2, lsl #1
  50e970:	e0633483 	rsb	r3, r3, r3, lsl #9
  50e974:	e0833903 	add	r3, r3, r3, lsl #18
  50e978:	e2632000 	rsb	r2, r3, #0	; 0x0
  50e97c:	e15b0002 	cmp	fp, r2
  50e980:	3a000068 	bcc	50eb28 <_ZN13LightZoneInfo11deserializeESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x268>
  50e984:	e062200b 	rsb	r2, r2, fp
  50e988:	e1a0100a 	mov	r1, sl
  50e98c:	e1a03008 	mov	r3, r8
  50e990:	e2840018 	add	r0, r4, #24	; 0x18
  50e994:	eb00233d 	bl	517690 <_ZNSt6vectorI11TimedValuesSaIS0_EE6insertEN9__gnu_cxx17__normal_iteratorIPS0_S2_EEjRKS0_>
  50e998:	e59d0018 	ldr	r0, [sp, #24]
  50e99c:	e3500000 	cmp	r0, #0	; 0x0
  50e9a0:	0a000000 	beq	50e9a8 <_ZN13LightZoneInfo11deserializeESbIcSt11char_traitsIcE13GameAllocatorIcEE+0xe8>
  50e9a4:	ebf9f72e 	bl	38c664 <_ZdlPv>
  50e9a8:	e5942018 	ldr	r2, [r4, #24]
  50e9ac:	e594301c 	ldr	r3, [r4, #28]
  50e9b0:	e0623003 	rsb	r3, r2, r3
  50e9b4:	e1a031c3 	asr	r3, r3, #3
  50e9b8:	e0831183 	add	r1, r3, r3, lsl #3
  50e9bc:	e0833081 	add	r3, r3, r1, lsl #1
  50e9c0:	e0633483 	rsb	r3, r3, r3, lsl #9
  50e9c4:	e0833903 	add	r3, r3, r3, lsl #18
  50e9c8:	e3530000 	cmp	r3, #0	; 0x0
  50e9cc:	0a000013 	beq	50ea20 <_ZN13LightZoneInfo11deserializeESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x160>
  50e9d0:	e3a00000 	mov	r0, #0	; 0x0
  50e9d4:	e3a0a0d8 	mov	sl, #216	; 0xd8
  50e9d8:	e1a08000 	mov	r8, r0
  50e9dc:	e020209a 	mla	r0, sl, r0, r2
  50e9e0:	e1a01005 	mov	r1, r5
  50e9e4:	e1a02007 	mov	r2, r7
  50e9e8:	e2888001 	add	r8, r8, #1	; 0x1
  50e9ec:	ebfffcb0 	bl	50dcb4 <_ZN11TimedValues11deserializeER10DataStreami>
  50e9f0:	e5942018 	ldr	r2, [r4, #24]
  50e9f4:	e594301c 	ldr	r3, [r4, #28]
  50e9f8:	e1a00008 	mov	r0, r8
  50e9fc:	e0623003 	rsb	r3, r2, r3
  50ea00:	e1a031c3 	asr	r3, r3, #3
  50ea04:	e0831183 	add	r1, r3, r3, lsl #3
  50ea08:	e0833081 	add	r3, r3, r1, lsl #1
  50ea0c:	e0633483 	rsb	r3, r3, r3, lsl #9
  50ea10:	e0833903 	add	r3, r3, r3, lsl #18
  50ea14:	e2633000 	rsb	r3, r3, #0	; 0x0
  50ea18:	e1580003 	cmp	r8, r3
  50ea1c:	3affffee 	bcc	50e9dc <_ZN13LightZoneInfo11deserializeESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x11c>
  50ea20:	e2841004 	add	r1, r4, #4	; 0x4
  50ea24:	e1a00005 	mov	r0, r5
  50ea28:	eb009adf 	bl	5355ac <_ZN10DataStream19ReadStringShortSizeERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  50ea2c:	e1a00005 	mov	r0, r5
  50ea30:	eb009a4e 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50ea34:	e5948010 	ldr	r8, [r4, #16]
  50ea38:	e594300c 	ldr	r3, [r4, #12]
  50ea3c:	e59f7194 	ldr	r7, [pc, #404]	; 50ebd8 <_ZN13LightZoneInfo11deserializeESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x318>
  50ea40:	e0632008 	rsb	r2, r3, r8
  50ea44:	e1a02142 	asr	r2, r2, #2
  50ea48:	e7967007 	ldr	r7, [r6, r7]
  50ea4c:	e287100c 	add	r1, r7, #12	; 0xc
  50ea50:	e58d10f4 	str	r1, [sp, #244]
  50ea54:	e6af0070 	sxtb	r0, r0
  50ea58:	e1500002 	cmp	r0, r2
  50ea5c:	2a00003f 	bcs	50eb60 <_ZN13LightZoneInfo11deserializeESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2a0>
  50ea60:	e0833100 	add	r3, r3, r0, lsl #2
  50ea64:	e1530008 	cmp	r3, r8
  50ea68:	0a000006 	beq	50ea88 <_ZN13LightZoneInfo11deserializeESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1c8>
  50ea6c:	e1a0a003 	mov	sl, r3
  50ea70:	e49ab004 	ldr	fp, [sl], #4
  50ea74:	e24bb00c 	sub	fp, fp, #12	; 0xc
  50ea78:	e15b0007 	cmp	fp, r7
  50ea7c:	1a00003d 	bne	50eb78 <_ZN13LightZoneInfo11deserializeESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2b8>
  50ea80:	e158000a 	cmp	r8, sl
  50ea84:	1afffff9 	bne	50ea70 <_ZN13LightZoneInfo11deserializeESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1b0>
  50ea88:	e5843010 	str	r3, [r4, #16]
  50ea8c:	e59d80f4 	ldr	r8, [sp, #244]
  50ea90:	e248800c 	sub	r8, r8, #12	; 0xc
  50ea94:	e1580007 	cmp	r8, r7
  50ea98:	1a000043 	bne	50ebac <_ZN13LightZoneInfo11deserializeESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2ec>
  50ea9c:	e594300c 	ldr	r3, [r4, #12]
  50eaa0:	e5942010 	ldr	r2, [r4, #16]
  50eaa4:	e0632002 	rsb	r2, r3, r2
  50eaa8:	e1b02122 	lsrs	r2, r2, #2
  50eaac:	0a00000b 	beq	50eae0 <_ZN13LightZoneInfo11deserializeESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x220>
  50eab0:	e3a01000 	mov	r1, #0	; 0x0
  50eab4:	e1a07001 	mov	r7, r1
  50eab8:	e0831101 	add	r1, r3, r1, lsl #2
  50eabc:	e1a00005 	mov	r0, r5
  50eac0:	eb009ab9 	bl	5355ac <_ZN10DataStream19ReadStringShortSizeERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  50eac4:	e594300c 	ldr	r3, [r4, #12]
  50eac8:	e5942010 	ldr	r2, [r4, #16]
  50eacc:	e2877001 	add	r7, r7, #1	; 0x1
  50ead0:	e1a01007 	mov	r1, r7
  50ead4:	e0632002 	rsb	r2, r3, r2
  50ead8:	e1570142 	cmp	r7, r2, asr #2
  50eadc:	3afffff5 	bcc	50eab8 <_ZN13LightZoneInfo11deserializeESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1f8>
  50eae0:	e59f30f4 	ldr	r3, [pc, #244]	; 50ebdc <_ZN13LightZoneInfo11deserializeESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x31c>
  50eae4:	e1a00009 	mov	r0, r9
  50eae8:	e7963003 	ldr	r3, [r6, r3]
  50eaec:	e2833008 	add	r3, r3, #8	; 0x8
  50eaf0:	e58d30e4 	str	r3, [sp, #228]
  50eaf4:	eb009c3b 	bl	535be8 <_ZN10FileStreamD1Ev>
  50eaf8:	ea000001 	b	50eb04 <_ZN13LightZoneInfo11deserializeESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x244>
  50eafc:	e1a00009 	mov	r0, r9
  50eb00:	eb009c38 	bl	535be8 <_ZN10FileStreamD1Ev>
  50eb04:	e59d2004 	ldr	r2, [sp, #4]
  50eb08:	e7963002 	ldr	r3, [r6, r2]
  50eb0c:	e59d2674 	ldr	r2, [sp, #1652]
  50eb10:	e5933000 	ldr	r3, [r3]
  50eb14:	e1520003 	cmp	r2, r3
  50eb18:	1a000022 	bne	50eba8 <_ZN13LightZoneInfo11deserializeESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2e8>
  50eb1c:	e28ddf9f 	add	sp, sp, #636	; 0x27c
  50eb20:	e28ddb01 	add	sp, sp, #1024	; 0x400
  50eb24:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  50eb28:	e3a030d8 	mov	r3, #216	; 0xd8
  50eb2c:	e02b1b93 	mla	fp, r3, fp, r1
  50eb30:	e15b000a 	cmp	fp, sl
  50eb34:	0a000007 	beq	50eb58 <_ZN13LightZoneInfo11deserializeESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x298>
  50eb38:	e1a0800b 	mov	r8, fp
  50eb3c:	e5980010 	ldr	r0, [r8, #16]
  50eb40:	e3500000 	cmp	r0, #0	; 0x0
  50eb44:	0a000000 	beq	50eb4c <_ZN13LightZoneInfo11deserializeESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x28c>
  50eb48:	ebf9f6c5 	bl	38c664 <_ZdlPv>
  50eb4c:	e28880d8 	add	r8, r8, #216	; 0xd8
  50eb50:	e158000a 	cmp	r8, sl
  50eb54:	1afffff8 	bne	50eb3c <_ZN13LightZoneInfo11deserializeESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x27c>
  50eb58:	e584b01c 	str	fp, [r4, #28]
  50eb5c:	eaffff8d 	b	50e998 <_ZN13LightZoneInfo11deserializeESbIcSt11char_traitsIcE13GameAllocatorIcEE+0xd8>
  50eb60:	e0622000 	rsb	r2, r2, r0
  50eb64:	e1a01008 	mov	r1, r8
  50eb68:	e284000c 	add	r0, r4, #12	; 0xc
  50eb6c:	e2493004 	sub	r3, r9, #4	; 0x4
  50eb70:	eb002390 	bl	5179b8 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEESaIS4_EE6insertEN9__gnu_cxx17__normal_iteratorIPS4_S6_EEjRKS4_>
  50eb74:	eaffffc4 	b	50ea8c <_ZN13LightZoneInfo11deserializeESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1cc>
  50eb78:	e28b0008 	add	r0, fp, #8	; 0x8
  50eb7c:	e3e01000 	mvn	r1, #0	; 0x0
  50eb80:	e58d3000 	str	r3, [sp]
  50eb84:	eb1dd4d5 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  50eb88:	e59d3000 	ldr	r3, [sp]
  50eb8c:	e3500000 	cmp	r0, #0	; 0x0
  50eb90:	caffffba 	bgt	50ea80 <_ZN13LightZoneInfo11deserializeESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1c0>
  50eb94:	e1a0000b 	mov	r0, fp
  50eb98:	e3a01000 	mov	r1, #0	; 0x0
  50eb9c:	ebf9f5f7 	bl	38c380 <_Z10CustomFreePvi>
  50eba0:	e59d3000 	ldr	r3, [sp]
  50eba4:	eaffffb5 	b	50ea80 <_ZN13LightZoneInfo11deserializeESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1c0>
  50eba8:	ebf9879f 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  50ebac:	e2880008 	add	r0, r8, #8	; 0x8
  50ebb0:	e3e01000 	mvn	r1, #0	; 0x0
  50ebb4:	eb1dd4c9 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  50ebb8:	e3500000 	cmp	r0, #0	; 0x0
  50ebbc:	caffffb6 	bgt	50ea9c <_ZN13LightZoneInfo11deserializeESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1dc>
  50ebc0:	e1a00008 	mov	r0, r8
  50ebc4:	e3a01000 	mov	r1, #0	; 0x0
  50ebc8:	ebf9f5ec 	bl	38c380 <_Z10CustomFreePvi>
  50ebcc:	eaffffb2 	b	50ea9c <_ZN13LightZoneInfo11deserializeESbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1dc>
  50ebd0:	00004038 	.word	0x00004038
  50ebd4:	00976bcc 	.word	0x00976bcc
  50ebd8:	000041b8 	.word	0x000041b8
  50ebdc:	00003058 	.word	0x00003058

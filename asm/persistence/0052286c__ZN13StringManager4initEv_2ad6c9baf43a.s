/* _ZN13StringManager4initEv
 * StringManager::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25788
 * Address: 0x0052286c  Size: 0xc5c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25788
 * Status: analysis listing
 */

0052286c <_ZN13StringManager4initEv>:
  52286c:	e59f1c30 	ldr	r1, [pc, #3120]	; 5234a4 <_ZN13StringManager4initEv+0xc38>
  522870:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  522874:	e59f2c2c 	ldr	r2, [pc, #3116]	; 5234a8 <_ZN13StringManager4initEv+0xc3c>
  522878:	e24dde49 	sub	sp, sp, #1168	; 0x490
  52287c:	e08f1001 	add	r1, pc, r1
  522880:	e24dd00c 	sub	sp, sp, #12	; 0xc
  522884:	e28d4078 	add	r4, sp, #120	; 0x78
  522888:	e28dc058 	add	ip, sp, #88	; 0x58
  52288c:	e2443004 	sub	r3, r4, #4	; 0x4
  522890:	e58d3030 	str	r3, [sp, #48]
  522894:	e7913002 	ldr	r3, [r1, r2]
  522898:	e24cc008 	sub	ip, ip, #8	; 0x8
  52289c:	e58d1014 	str	r1, [sp, #20]
  5228a0:	e244e00a 	sub	lr, r4, #10	; 0xa
  5228a4:	e58d0010 	str	r0, [sp, #16]
  5228a8:	e5933000 	ldr	r3, [r3]
  5228ac:	e58dc004 	str	ip, [sp, #4]
  5228b0:	e28dce49 	add	ip, sp, #1168	; 0x490
  5228b4:	e58de024 	str	lr, [sp, #36]
  5228b8:	e28cc008 	add	ip, ip, #8	; 0x8
  5228bc:	e59febe8 	ldr	lr, [pc, #3048]	; 5234ac <_ZN13StringManager4initEv+0xc40>
  5228c0:	e59f1be8 	ldr	r1, [pc, #3048]	; 5234b0 <_ZN13StringManager4initEv+0xc44>
  5228c4:	e58dc018 	str	ip, [sp, #24]
  5228c8:	e59dc010 	ldr	ip, [sp, #16]
  5228cc:	e08f1001 	add	r1, pc, r1
  5228d0:	e58d2034 	str	r2, [sp, #52]
  5228d4:	e3a02001 	mov	r2, #1	; 0x1
  5228d8:	e59d0030 	ldr	r0, [sp, #48]
  5228dc:	e28c5004 	add	r5, ip, #4	; 0x4
  5228e0:	e58de00c 	str	lr, [sp, #12]
  5228e4:	e58d3494 	str	r3, [sp, #1172]
  5228e8:	eb004e52 	bl	536238 <_ZN9ResStreamC1EPKci>
  5228ec:	e59d1030 	ldr	r1, [sp, #48]
  5228f0:	e3a02000 	mov	r2, #0	; 0x0
  5228f4:	e59d0004 	ldr	r0, [sp, #4]
  5228f8:	eb004a5b 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  5228fc:	e59d1024 	ldr	r1, [sp, #36]
  522900:	e3a02002 	mov	r2, #2	; 0x2
  522904:	e59d0004 	ldr	r0, [sp, #4]
  522908:	eb004a6f 	bl	5352cc <_ZN10DataStream4ReadEPvi>
  52290c:	e59d0014 	ldr	r0, [sp, #20]
  522910:	e59de00c 	ldr	lr, [sp, #12]
  522914:	e30f2bd6 	movw	r2, #64470	; 0xfbd6
  522918:	e28dce49 	add	ip, sp, #1168	; 0x490
  52291c:	e34f2fff 	movt	r2, #65535	; 0xffff
  522920:	e28cc008 	add	ip, ip, #8	; 0x8
  522924:	e790300e 	ldr	r3, [r0, lr]
  522928:	e1a00005 	mov	r0, r5
  52292c:	e59de018 	ldr	lr, [sp, #24]
  522930:	e19c10b2 	ldrh	r1, [ip, r2]
  522934:	e283300c 	add	r3, r3, #12	; 0xc
  522938:	e58d3020 	str	r3, [sp, #32]
  52293c:	e52e3430 	str	r3, [lr, #-1072]!
  522940:	e1a0200e 	mov	r2, lr
  522944:	e58de018 	str	lr, [sp, #24]
  522948:	ebfb4b95 	bl	3f57a4 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE6resizeEjS4_>
  52294c:	e59d0068 	ldr	r0, [sp, #104]
  522950:	e2441008 	sub	r1, r4, #8	; 0x8
  522954:	e240000c 	sub	r0, r0, #12	; 0xc
  522958:	ebfb89c0 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  52295c:	e59d0010 	ldr	r0, [sp, #16]
  522960:	e990000a 	ldmib	r0, {r1, r3}
  522964:	e0613003 	rsb	r3, r1, r3
  522968:	e1b03123 	lsrs	r3, r3, #2
  52296c:	0a000053 	beq	522ac0 <_ZN13StringManager4initEv+0x254>
  522970:	e3a08000 	mov	r8, #0	; 0x0
  522974:	e3e09000 	mvn	r9, #0	; 0x0
  522978:	e1a0a000 	mov	sl, r0
  52297c:	e1a05108 	lsl	r5, r8, #2
  522980:	e59d0004 	ldr	r0, [sp, #4]
  522984:	e0811005 	add	r1, r1, r5
  522988:	eb004b07 	bl	5355ac <_ZN10DataStream19ReadStringShortSizeERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  52298c:	e59a6004 	ldr	r6, [sl, #4]
  522990:	e086c005 	add	ip, r6, r5
  522994:	e7967108 	ldr	r7, [r6, r8, lsl #2]
  522998:	e247300c 	sub	r3, r7, #12	; 0xc
  52299c:	e5932008 	ldr	r2, [r3, #8]
  5229a0:	e3520000 	cmp	r2, #0	; 0x0
  5229a4:	ba000265 	blt	523340 <_ZN13StringManager4initEv+0xad4>
  5229a8:	e59de014 	ldr	lr, [sp, #20]
  5229ac:	e59d100c 	ldr	r1, [sp, #12]
  5229b0:	e79eb001 	ldr	fp, [lr, r1]
  5229b4:	e153000b 	cmp	r3, fp
  5229b8:	0a00000c 	beq	5229f0 <_ZN13StringManager4initEv+0x184>
  5229bc:	e3520000 	cmp	r2, #0	; 0x0
  5229c0:	0a000008 	beq	5229e8 <_ZN13StringManager4initEv+0x17c>
  5229c4:	e3a01000 	mov	r1, #0	; 0x0
  5229c8:	e1a0000c 	mov	r0, ip
  5229cc:	e1a03001 	mov	r3, r1
  5229d0:	e1a02001 	mov	r2, r1
  5229d4:	e58dc000 	str	ip, [sp]
  5229d8:	ebfcc568 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  5229dc:	e7963005 	ldr	r3, [r6, r5]
  5229e0:	e59dc000 	ldr	ip, [sp]
  5229e4:	e243300c 	sub	r3, r3, #12	; 0xc
  5229e8:	e5839008 	str	r9, [r3, #8]
  5229ec:	e7967005 	ldr	r7, [r6, r5]
  5229f0:	e247300c 	sub	r3, r7, #12	; 0xc
  5229f4:	e5931008 	ldr	r1, [r3, #8]
  5229f8:	e3510000 	cmp	r1, #0	; 0x0
  5229fc:	ba00024f 	blt	523340 <_ZN13StringManager4initEv+0xad4>
  522a00:	e15b0003 	cmp	fp, r3
  522a04:	0a00025a 	beq	523374 <_ZN13StringManager4initEv+0xb08>
  522a08:	e3510000 	cmp	r1, #0	; 0x0
  522a0c:	0a000008 	beq	522a34 <_ZN13StringManager4initEv+0x1c8>
  522a10:	e3a01000 	mov	r1, #0	; 0x0
  522a14:	e1a0000c 	mov	r0, ip
  522a18:	e1a03001 	mov	r3, r1
  522a1c:	e1a02001 	mov	r2, r1
  522a20:	e58dc000 	str	ip, [sp]
  522a24:	ebfcc555 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  522a28:	e7963005 	ldr	r3, [r6, r5]
  522a2c:	e59dc000 	ldr	ip, [sp]
  522a30:	e243300c 	sub	r3, r3, #12	; 0xc
  522a34:	e5839008 	str	r9, [r3, #8]
  522a38:	e7963005 	ldr	r3, [r6, r5]
  522a3c:	e243200c 	sub	r2, r3, #12	; 0xc
  522a40:	e513400c 	ldr	r4, [r3, #-12]
  522a44:	e5921008 	ldr	r1, [r2, #8]
  522a48:	e0834004 	add	r4, r3, r4
  522a4c:	e3510000 	cmp	r1, #0	; 0x0
  522a50:	ba00000c 	blt	522a88 <_ZN13StringManager4initEv+0x21c>
  522a54:	e152000b 	cmp	r2, fp
  522a58:	0a00000a 	beq	522a88 <_ZN13StringManager4initEv+0x21c>
  522a5c:	e3510000 	cmp	r1, #0	; 0x0
  522a60:	0a000006 	beq	522a80 <_ZN13StringManager4initEv+0x214>
  522a64:	e3a01000 	mov	r1, #0	; 0x0
  522a68:	e1a0000c 	mov	r0, ip
  522a6c:	e1a02001 	mov	r2, r1
  522a70:	e1a03001 	mov	r3, r1
  522a74:	ebfcc541 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  522a78:	e7962005 	ldr	r2, [r6, r5]
  522a7c:	e242200c 	sub	r2, r2, #12	; 0xc
  522a80:	e5829008 	str	r9, [r2, #8]
  522a84:	e7963005 	ldr	r3, [r6, r5]
  522a88:	e1570004 	cmp	r7, r4
  522a8c:	0a000005 	beq	522aa8 <_ZN13StringManager4initEv+0x23c>
  522a90:	e1a05003 	mov	r5, r3
  522a94:	e0d700d1 	ldrsb	r0, [r7], #1
  522a98:	ebf9383d 	bl	370b94 <_ZN3glf11GlobalsBaseD1Ev-0x9b4>
  522a9c:	e1570004 	cmp	r7, r4
  522aa0:	e4c50001 	strb	r0, [r5], #1
  522aa4:	1afffffa 	bne	522a94 <_ZN13StringManager4initEv+0x228>
  522aa8:	e59a1004 	ldr	r1, [sl, #4]
  522aac:	e2888001 	add	r8, r8, #1	; 0x1
  522ab0:	e59a3008 	ldr	r3, [sl, #8]
  522ab4:	e0613003 	rsb	r3, r1, r3
  522ab8:	e1580143 	cmp	r8, r3, asr #2
  522abc:	3affffae 	bcc	52297c <_ZN13StringManager4initEv+0x110>
  522ac0:	e59d1024 	ldr	r1, [sp, #36]
  522ac4:	e3a02002 	mov	r2, #2	; 0x2
  522ac8:	e59d0004 	ldr	r0, [sp, #4]
  522acc:	eb0049fe 	bl	5352cc <_ZN10DataStream4ReadEPvi>
  522ad0:	e59d0010 	ldr	r0, [sp, #16]
  522ad4:	e30c2ccd 	movw	r2, #52429	; 0xcccd
  522ad8:	e30f3bd6 	movw	r3, #64470	; 0xfbd6
  522adc:	e34c2ccc 	movt	r2, #52428	; 0xcccc
  522ae0:	e28dee49 	add	lr, sp, #1168	; 0x490
  522ae4:	e590b014 	ldr	fp, [r0, #20]
  522ae8:	e34f3fff 	movt	r3, #65535	; 0xffff
  522aec:	e5900010 	ldr	r0, [r0, #16]
  522af0:	e28ee008 	add	lr, lr, #8	; 0x8
  522af4:	e3a01000 	mov	r1, #0	; 0x0
  522af8:	e060c00b 	rsb	ip, r0, fp
  522afc:	e19e30b3 	ldrh	r3, [lr, r3]
  522b00:	e58d104c 	str	r1, [sp, #76]
  522b04:	e1a0c14c 	asr	ip, ip, #2
  522b08:	e58d1044 	str	r1, [sp, #68]
  522b0c:	e58d1048 	str	r1, [sp, #72]
  522b10:	e0020c92 	mul	r2, r2, ip
  522b14:	e59dc020 	ldr	ip, [sp, #32]
  522b18:	e1530002 	cmp	r3, r2
  522b1c:	e58dc040 	str	ip, [sp, #64]
  522b20:	2a000218 	bcs	523388 <_ZN13StringManager4initEv+0xb1c>
  522b24:	e3a02014 	mov	r2, #20	; 0x14
  522b28:	e0220392 	mla	r2, r2, r3, r0
  522b2c:	e152000b 	cmp	r2, fp
  522b30:	e58d201c 	str	r2, [sp, #28]
  522b34:	0a000024 	beq	522bcc <_ZN13StringManager4initEv+0x360>
  522b38:	e59d0014 	ldr	r0, [sp, #20]
  522b3c:	e1a0a002 	mov	sl, r2
  522b40:	e59de00c 	ldr	lr, [sp, #12]
  522b44:	e59f1968 	ldr	r1, [pc, #2408]	; 5234b4 <_ZN13StringManager4initEv+0xc48>
  522b48:	e790700e 	ldr	r7, [r0, lr]
  522b4c:	e58d1008 	str	r1, [sp, #8]
  522b50:	e59a4008 	ldr	r4, [sl, #8]
  522b54:	e28a9008 	add	r9, sl, #8	; 0x8
  522b58:	e59a600c 	ldr	r6, [sl, #12]
  522b5c:	e1540006 	cmp	r4, r6
  522b60:	0a00000d 	beq	522b9c <_ZN13StringManager4initEv+0x330>
  522b64:	e59d3014 	ldr	r3, [sp, #20]
  522b68:	e59d2008 	ldr	r2, [sp, #8]
  522b6c:	e7938002 	ldr	r8, [r3, r2]
  522b70:	e5945004 	ldr	r5, [r4, #4]
  522b74:	e245500c 	sub	r5, r5, #12	; 0xc
  522b78:	e1550008 	cmp	r5, r8
  522b7c:	1a00020a 	bne	5233ac <_ZN13StringManager4initEv+0xb40>
  522b80:	e5945000 	ldr	r5, [r4]
  522b84:	e245500c 	sub	r5, r5, #12	; 0xc
  522b88:	e1550007 	cmp	r5, r7
  522b8c:	1a00020e 	bne	5233cc <_ZN13StringManager4initEv+0xb60>
  522b90:	e2844008 	add	r4, r4, #8	; 0x8
  522b94:	e1560004 	cmp	r6, r4
  522b98:	1afffff4 	bne	522b70 <_ZN13StringManager4initEv+0x304>
  522b9c:	e5990000 	ldr	r0, [r9]
  522ba0:	e3500000 	cmp	r0, #0	; 0x0
  522ba4:	0a000001 	beq	522bb0 <_ZN13StringManager4initEv+0x344>
  522ba8:	e3a01000 	mov	r1, #0	; 0x0
  522bac:	ebf9a5f3 	bl	38c380 <_Z10CustomFreePvi>
  522bb0:	e59a4004 	ldr	r4, [sl, #4]
  522bb4:	e244400c 	sub	r4, r4, #12	; 0xc
  522bb8:	e1540007 	cmp	r4, r7
  522bbc:	1a00020b 	bne	5233f0 <_ZN13StringManager4initEv+0xb84>
  522bc0:	e28aa014 	add	sl, sl, #20	; 0x14
  522bc4:	e15a000b 	cmp	sl, fp
  522bc8:	1affffe0 	bne	522b50 <_ZN13StringManager4initEv+0x2e4>
  522bcc:	e28d4048 	add	r4, sp, #72	; 0x48
  522bd0:	e59dc01c 	ldr	ip, [sp, #28]
  522bd4:	e59de010 	ldr	lr, [sp, #16]
  522bd8:	e244400c 	sub	r4, r4, #12	; 0xc
  522bdc:	e58ec014 	str	ip, [lr, #20]
  522be0:	e1a00004 	mov	r0, r4
  522be4:	ebfffe6d 	bl	5225a0 <_ZN13StringManager5SheetD1Ev>
  522be8:	e59dc010 	ldr	ip, [sp, #16]
  522bec:	e30c2ccd 	movw	r2, #52429	; 0xcccd
  522bf0:	e34c2ccc 	movt	r2, #52428	; 0xcccc
  522bf4:	e59c3010 	ldr	r3, [ip, #16]
  522bf8:	e59c1014 	ldr	r1, [ip, #20]
  522bfc:	e0631001 	rsb	r1, r3, r1
  522c00:	e1a01141 	asr	r1, r1, #2
  522c04:	e0020192 	mul	r2, r2, r1
  522c08:	e3520000 	cmp	r2, #0	; 0x0
  522c0c:	0a00015e 	beq	52318c <_ZN13StringManager4initEv+0x920>
  522c10:	e30f2bd6 	movw	r2, #64470	; 0xfbd6
  522c14:	e59d1014 	ldr	r1, [sp, #20]
  522c18:	e59d000c 	ldr	r0, [sp, #12]
  522c1c:	e34f2fff 	movt	r2, #65535	; 0xffff
  522c20:	e58d201c 	str	r2, [sp, #28]
  522c24:	e3a0e000 	mov	lr, #0	; 0x0
  522c28:	e59f2884 	ldr	r2, [pc, #2180]	; 5234b4 <_ZN13StringManager4initEv+0xc48>
  522c2c:	e7914000 	ldr	r4, [r1, r0]
  522c30:	e59dc018 	ldr	ip, [sp, #24]
  522c34:	e7912002 	ldr	r2, [r1, r2]
  522c38:	e24cc008 	sub	ip, ip, #8	; 0x8
  522c3c:	e58de008 	str	lr, [sp, #8]
  522c40:	e58dc02c 	str	ip, [sp, #44]
  522c44:	e58d2018 	str	r2, [sp, #24]
  522c48:	e282200c 	add	r2, r2, #12	; 0xc
  522c4c:	e58de00c 	str	lr, [sp, #12]
  522c50:	e58d2028 	str	r2, [sp, #40]
  522c54:	e59de008 	ldr	lr, [sp, #8]
  522c58:	e3a00000 	mov	r0, #0	; 0x0
  522c5c:	e083500e 	add	r5, r3, lr
  522c60:	e7c3000e 	strb	r0, [r3, lr]
  522c64:	e2858004 	add	r8, r5, #4	; 0x4
  522c68:	e59d0004 	ldr	r0, [sp, #4]
  522c6c:	e1a01008 	mov	r1, r8
  522c70:	eb004a4d 	bl	5355ac <_ZN10DataStream19ReadStringShortSizeERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  522c74:	e5957004 	ldr	r7, [r5, #4]
  522c78:	e247300c 	sub	r3, r7, #12	; 0xc
  522c7c:	e5932008 	ldr	r2, [r3, #8]
  522c80:	e3520000 	cmp	r2, #0	; 0x0
  522c84:	ba0001ab 	blt	523338 <_ZN13StringManager4initEv+0xacc>
  522c88:	e1530004 	cmp	r3, r4
  522c8c:	0a00000d 	beq	522cc8 <_ZN13StringManager4initEv+0x45c>
  522c90:	e3520000 	cmp	r2, #0	; 0x0
  522c94:	0a000006 	beq	522cb4 <_ZN13StringManager4initEv+0x448>
  522c98:	e3a01000 	mov	r1, #0	; 0x0
  522c9c:	e1a00008 	mov	r0, r8
  522ca0:	e1a03001 	mov	r3, r1
  522ca4:	e1a02001 	mov	r2, r1
  522ca8:	ebfcc4b4 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  522cac:	e5953004 	ldr	r3, [r5, #4]
  522cb0:	e243300c 	sub	r3, r3, #12	; 0xc
  522cb4:	e3e01000 	mvn	r1, #0	; 0x0
  522cb8:	e5831008 	str	r1, [r3, #8]
  522cbc:	e5957004 	ldr	r7, [r5, #4]
  522cc0:	e247300c 	sub	r3, r7, #12	; 0xc
  522cc4:	e5932008 	ldr	r2, [r3, #8]
  522cc8:	e3520000 	cmp	r2, #0	; 0x0
  522ccc:	ba000199 	blt	523338 <_ZN13StringManager4initEv+0xacc>
  522cd0:	e1540003 	cmp	r4, r3
  522cd4:	0a000197 	beq	523338 <_ZN13StringManager4initEv+0xacc>
  522cd8:	e3520000 	cmp	r2, #0	; 0x0
  522cdc:	0a000006 	beq	522cfc <_ZN13StringManager4initEv+0x490>
  522ce0:	e3a01000 	mov	r1, #0	; 0x0
  522ce4:	e1a00008 	mov	r0, r8
  522ce8:	e1a03001 	mov	r3, r1
  522cec:	e1a02001 	mov	r2, r1
  522cf0:	ebfcc4a2 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  522cf4:	e5953004 	ldr	r3, [r5, #4]
  522cf8:	e243300c 	sub	r3, r3, #12	; 0xc
  522cfc:	e3e02000 	mvn	r2, #0	; 0x0
  522d00:	e5832008 	str	r2, [r3, #8]
  522d04:	e595a004 	ldr	sl, [r5, #4]
  522d08:	e24a300c 	sub	r3, sl, #12	; 0xc
  522d0c:	e5932008 	ldr	r2, [r3, #8]
  522d10:	e5936000 	ldr	r6, [r3]
  522d14:	e3520000 	cmp	r2, #0	; 0x0
  522d18:	e08a6006 	add	r6, sl, r6
  522d1c:	ba00000d 	blt	522d58 <_ZN13StringManager4initEv+0x4ec>
  522d20:	e1540003 	cmp	r4, r3
  522d24:	0a00000b 	beq	522d58 <_ZN13StringManager4initEv+0x4ec>
  522d28:	e3520000 	cmp	r2, #0	; 0x0
  522d2c:	0a000006 	beq	522d4c <_ZN13StringManager4initEv+0x4e0>
  522d30:	e3a01000 	mov	r1, #0	; 0x0
  522d34:	e1a00008 	mov	r0, r8
  522d38:	e1a03001 	mov	r3, r1
  522d3c:	e1a02001 	mov	r2, r1
  522d40:	ebfcc48e 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  522d44:	e5953004 	ldr	r3, [r5, #4]
  522d48:	e243300c 	sub	r3, r3, #12	; 0xc
  522d4c:	e3e0c000 	mvn	ip, #0	; 0x0
  522d50:	e583c008 	str	ip, [r3, #8]
  522d54:	e595a004 	ldr	sl, [r5, #4]
  522d58:	e1560007 	cmp	r6, r7
  522d5c:	0a000004 	beq	522d74 <_ZN13StringManager4initEv+0x508>
  522d60:	e0d700d1 	ldrsb	r0, [r7], #1
  522d64:	ebf9378a 	bl	370b94 <_ZN3glf11GlobalsBaseD1Ev-0x9b4>
  522d68:	e1570006 	cmp	r7, r6
  522d6c:	e4ca0001 	strb	r0, [sl], #1
  522d70:	1afffffa 	bne	522d60 <_ZN13StringManager4initEv+0x4f4>
  522d74:	e59d1024 	ldr	r1, [sp, #36]
  522d78:	e3a02002 	mov	r2, #2	; 0x2
  522d7c:	e59d0004 	ldr	r0, [sp, #4]
  522d80:	eb004951 	bl	5352cc <_ZN10DataStream4ReadEPvi>
  522d84:	e59d2028 	ldr	r2, [sp, #40]
  522d88:	e28d0e49 	add	r0, sp, #1168	; 0x490
  522d8c:	e59de01c 	ldr	lr, [sp, #28]
  522d90:	e59d1020 	ldr	r1, [sp, #32]
  522d94:	e2800008 	add	r0, r0, #8	; 0x8
  522d98:	e19030be 	ldrh	r3, [r0, lr]
  522d9c:	e58d2064 	str	r2, [sp, #100]
  522da0:	e58d1060 	str	r1, [sp, #96]
  522da4:	e595600c 	ldr	r6, [r5, #12]
  522da8:	e595a008 	ldr	sl, [r5, #8]
  522dac:	e06a2006 	rsb	r2, sl, r6
  522db0:	e1a021c2 	asr	r2, r2, #3
  522db4:	e1530002 	cmp	r3, r2
  522db8:	2a00010b 	bcs	5231ec <_ZN13StringManager4initEv+0x980>
  522dbc:	e08aa183 	add	sl, sl, r3, lsl #3
  522dc0:	e15a0006 	cmp	sl, r6
  522dc4:	0a00000c 	beq	522dfc <_ZN13StringManager4initEv+0x590>
  522dc8:	e59d9018 	ldr	r9, [sp, #24]
  522dcc:	e1a0700a 	mov	r7, sl
  522dd0:	e5978004 	ldr	r8, [r7, #4]
  522dd4:	e248800c 	sub	r8, r8, #12	; 0xc
  522dd8:	e1580009 	cmp	r8, r9
  522ddc:	1a00018c 	bne	523414 <_ZN13StringManager4initEv+0xba8>
  522de0:	e5978000 	ldr	r8, [r7]
  522de4:	e248800c 	sub	r8, r8, #12	; 0xc
  522de8:	e1580004 	cmp	r8, r4
  522dec:	1a000190 	bne	523434 <_ZN13StringManager4initEv+0xbc8>
  522df0:	e2877008 	add	r7, r7, #8	; 0x8
  522df4:	e1570006 	cmp	r7, r6
  522df8:	1afffff4 	bne	522dd0 <_ZN13StringManager4initEv+0x564>
  522dfc:	e585a00c 	str	sl, [r5, #12]
  522e00:	e59d6064 	ldr	r6, [sp, #100]
  522e04:	e59d3018 	ldr	r3, [sp, #24]
  522e08:	e246600c 	sub	r6, r6, #12	; 0xc
  522e0c:	e1560003 	cmp	r6, r3
  522e10:	1a0000ff 	bne	523214 <_ZN13StringManager4initEv+0x9a8>
  522e14:	e59d6060 	ldr	r6, [sp, #96]
  522e18:	e246600c 	sub	r6, r6, #12	; 0xc
  522e1c:	e1560004 	cmp	r6, r4
  522e20:	1a00018c 	bne	523458 <_ZN13StringManager4initEv+0xbec>
  522e24:	e5956008 	ldr	r6, [r5, #8]
  522e28:	e595300c 	ldr	r3, [r5, #12]
  522e2c:	e0663003 	rsb	r3, r6, r3
  522e30:	e1b031a3 	lsrs	r3, r3, #3
  522e34:	0a0000c1 	beq	523140 <_ZN13StringManager4initEv+0x8d4>
  522e38:	e3a08000 	mov	r8, #0	; 0x0
  522e3c:	e0867188 	add	r7, r6, r8, lsl #3
  522e40:	e59d0004 	ldr	r0, [sp, #4]
  522e44:	e1a01007 	mov	r1, r7
  522e48:	eb0049d7 	bl	5355ac <_ZN10DataStream19ReadStringShortSizeERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  522e4c:	e7966188 	ldr	r6, [r6, r8, lsl #3]
  522e50:	e246300c 	sub	r3, r6, #12	; 0xc
  522e54:	e5932008 	ldr	r2, [r3, #8]
  522e58:	e3520000 	cmp	r2, #0	; 0x0
  522e5c:	ba0000dc 	blt	5231d4 <_ZN13StringManager4initEv+0x968>
  522e60:	e1530004 	cmp	r3, r4
  522e64:	0a000035 	beq	522f40 <_ZN13StringManager4initEv+0x6d4>
  522e68:	e3520000 	cmp	r2, #0	; 0x0
  522e6c:	0a00002e 	beq	522f2c <_ZN13StringManager4initEv+0x6c0>
  522e70:	e5936000 	ldr	r6, [r3]
  522e74:	e5933004 	ldr	r3, [r3, #4]
  522e78:	e3760113 	cmn	r6, #-1073741820	; 0xc0000004
  522e7c:	8a00017e 	bhi	52347c <_ZN13StringManager4initEv+0xc10>
  522e80:	e1560003 	cmp	r6, r3
  522e84:	91a0a006 	movls	sl, r6
  522e88:	9a000002 	bls	522e98 <_ZN13StringManager4initEv+0x62c>
  522e8c:	e1a0a083 	lsl	sl, r3, #1
  522e90:	e15a0006 	cmp	sl, r6
  522e94:	31a0a006 	movcc	sl, r6
  522e98:	e28a201d 	add	r2, sl, #29	; 0x1d
  522e9c:	e28a000d 	add	r0, sl, #13	; 0xd
  522ea0:	e3520a01 	cmp	r2, #4096	; 0x1000
  522ea4:	93a01000 	movls	r1, #0	; 0x0
  522ea8:	83a01001 	movhi	r1, #1	; 0x1
  522eac:	e153000a 	cmp	r3, sl
  522eb0:	23a01000 	movcs	r1, #0	; 0x0
  522eb4:	e3510000 	cmp	r1, #0	; 0x0
  522eb8:	0a000007 	beq	522edc <_ZN13StringManager4initEv+0x670>
  522ebc:	e1a02a02 	lsl	r2, r2, #20
  522ec0:	e28aaa01 	add	sl, sl, #4096	; 0x1000
  522ec4:	e3e0c10f 	mvn	ip, #-1073741821	; 0xc0000003
  522ec8:	e1a02a22 	lsr	r2, r2, #20
  522ecc:	e062a00a 	rsb	sl, r2, sl
  522ed0:	e15a000c 	cmp	sl, ip
  522ed4:	21a0a00c 	movcs	sl, ip
  522ed8:	e28a000d 	add	r0, sl, #13	; 0xd
  522edc:	ebf9a521 	bl	38c368 <_Z11CustomAllocj>
  522ee0:	e3560000 	cmp	r6, #0	; 0x0
  522ee4:	e3a0e000 	mov	lr, #0	; 0x0
  522ee8:	e580a004 	str	sl, [r0, #4]
  522eec:	0280a00c 	addeq	sl, r0, #12	; 0xc
  522ef0:	e580e008 	str	lr, [r0, #8]
  522ef4:	1a0000e7 	bne	523298 <_ZN13StringManager4initEv+0xa2c>
  522ef8:	e5979000 	ldr	r9, [r7]
  522efc:	e249900c 	sub	r9, r9, #12	; 0xc
  522f00:	e1590004 	cmp	r9, r4
  522f04:	1a0000ee 	bne	5232c4 <_ZN13StringManager4initEv+0xa58>
  522f08:	e24a300c 	sub	r3, sl, #12	; 0xc
  522f0c:	e587a000 	str	sl, [r7]
  522f10:	e0832006 	add	r2, r3, r6
  522f14:	e3a00000 	mov	r0, #0	; 0x0
  522f18:	e5830008 	str	r0, [r3, #8]
  522f1c:	e50a600c 	str	r6, [sl, #-12]
  522f20:	e5c2000c 	strb	r0, [r2, #12]
  522f24:	e5973000 	ldr	r3, [r7]
  522f28:	e243300c 	sub	r3, r3, #12	; 0xc
  522f2c:	e3e01000 	mvn	r1, #0	; 0x0
  522f30:	e5831008 	str	r1, [r3, #8]
  522f34:	e5976000 	ldr	r6, [r7]
  522f38:	e246300c 	sub	r3, r6, #12	; 0xc
  522f3c:	e5932008 	ldr	r2, [r3, #8]
  522f40:	e3520000 	cmp	r2, #0	; 0x0
  522f44:	ba0000a2 	blt	5231d4 <_ZN13StringManager4initEv+0x968>
  522f48:	e1540003 	cmp	r4, r3
  522f4c:	0a0000a0 	beq	5231d4 <_ZN13StringManager4initEv+0x968>
  522f50:	e3520000 	cmp	r2, #0	; 0x0
  522f54:	0a00002e 	beq	523014 <_ZN13StringManager4initEv+0x7a8>
  522f58:	e593a000 	ldr	sl, [r3]
  522f5c:	e5933004 	ldr	r3, [r3, #4]
  522f60:	e37a0113 	cmn	sl, #-1073741820	; 0xc0000004
  522f64:	8a000147 	bhi	523488 <_ZN13StringManager4initEv+0xc1c>
  522f68:	e15a0003 	cmp	sl, r3
  522f6c:	91a0900a 	movls	r9, sl
  522f70:	9a000002 	bls	522f80 <_ZN13StringManager4initEv+0x714>
  522f74:	e1a09083 	lsl	r9, r3, #1
  522f78:	e159000a 	cmp	r9, sl
  522f7c:	31a0900a 	movcc	r9, sl
  522f80:	e289201d 	add	r2, r9, #29	; 0x1d
  522f84:	e289000d 	add	r0, r9, #13	; 0xd
  522f88:	e3520a01 	cmp	r2, #4096	; 0x1000
  522f8c:	93a01000 	movls	r1, #0	; 0x0
  522f90:	83a01001 	movhi	r1, #1	; 0x1
  522f94:	e1530009 	cmp	r3, r9
  522f98:	23a01000 	movcs	r1, #0	; 0x0
  522f9c:	e3510000 	cmp	r1, #0	; 0x0
  522fa0:	0a000007 	beq	522fc4 <_ZN13StringManager4initEv+0x758>
  522fa4:	e1a02a02 	lsl	r2, r2, #20
  522fa8:	e2899a01 	add	r9, r9, #4096	; 0x1000
  522fac:	e1a02a22 	lsr	r2, r2, #20
  522fb0:	e0629009 	rsb	r9, r2, r9
  522fb4:	e3e0210f 	mvn	r2, #-1073741821	; 0xc0000003
  522fb8:	e1590002 	cmp	r9, r2
  522fbc:	21a09002 	movcs	r9, r2
  522fc0:	e289000d 	add	r0, r9, #13	; 0xd
  522fc4:	ebf9a4e7 	bl	38c368 <_Z11CustomAllocj>
  522fc8:	e35a0000 	cmp	sl, #0	; 0x0
  522fcc:	e3a03000 	mov	r3, #0	; 0x0
  522fd0:	e5809004 	str	r9, [r0, #4]
  522fd4:	0280b00c 	addeq	fp, r0, #12	; 0xc
  522fd8:	e5803008 	str	r3, [r0, #8]
  522fdc:	1a0000c1 	bne	5232e8 <_ZN13StringManager4initEv+0xa7c>
  522fe0:	e5979000 	ldr	r9, [r7]
  522fe4:	e249900c 	sub	r9, r9, #12	; 0xc
  522fe8:	e1590004 	cmp	r9, r4
  522fec:	1a0000c8 	bne	523314 <_ZN13StringManager4initEv+0xaa8>
  522ff0:	e24b300c 	sub	r3, fp, #12	; 0xc
  522ff4:	e587b000 	str	fp, [r7]
  522ff8:	e083200a 	add	r2, r3, sl
  522ffc:	e3a0c000 	mov	ip, #0	; 0x0
  523000:	e583c008 	str	ip, [r3, #8]
  523004:	e50ba00c 	str	sl, [fp, #-12]
  523008:	e5c2c00c 	strb	ip, [r2, #12]
  52300c:	e5973000 	ldr	r3, [r7]
  523010:	e243300c 	sub	r3, r3, #12	; 0xc
  523014:	e3e0e000 	mvn	lr, #0	; 0x0
  523018:	e583e008 	str	lr, [r3, #8]
  52301c:	e5979000 	ldr	r9, [r7]
  523020:	e249300c 	sub	r3, r9, #12	; 0xc
  523024:	e5932008 	ldr	r2, [r3, #8]
  523028:	e593a000 	ldr	sl, [r3]
  52302c:	e3520000 	cmp	r2, #0	; 0x0
  523030:	ba00006b 	blt	5231e4 <_ZN13StringManager4initEv+0x978>
  523034:	e1540003 	cmp	r4, r3
  523038:	0a000069 	beq	5231e4 <_ZN13StringManager4initEv+0x978>
  52303c:	e3520000 	cmp	r2, #0	; 0x0
  523040:	0a00002d 	beq	5230fc <_ZN13StringManager4initEv+0x890>
  523044:	e37a0113 	cmn	sl, #-1073741820	; 0xc0000004
  523048:	e5933004 	ldr	r3, [r3, #4]
  52304c:	8a000110 	bhi	523494 <_ZN13StringManager4initEv+0xc28>
  523050:	e15a0003 	cmp	sl, r3
  523054:	91a0b00a 	movls	fp, sl
  523058:	9a000002 	bls	523068 <_ZN13StringManager4initEv+0x7fc>
  52305c:	e1a0b083 	lsl	fp, r3, #1
  523060:	e15b000a 	cmp	fp, sl
  523064:	31a0b00a 	movcc	fp, sl
  523068:	e28b201d 	add	r2, fp, #29	; 0x1d
  52306c:	e28b000d 	add	r0, fp, #13	; 0xd
  523070:	e3520a01 	cmp	r2, #4096	; 0x1000
  523074:	93a01000 	movls	r1, #0	; 0x0
  523078:	83a01001 	movhi	r1, #1	; 0x1
  52307c:	e153000b 	cmp	r3, fp
  523080:	23a01000 	movcs	r1, #0	; 0x0
  523084:	e3510000 	cmp	r1, #0	; 0x0
  523088:	0a000007 	beq	5230ac <_ZN13StringManager4initEv+0x840>
  52308c:	e1a02a02 	lsl	r2, r2, #20
  523090:	e28bba01 	add	fp, fp, #4096	; 0x1000
  523094:	e3e0010f 	mvn	r0, #-1073741821	; 0xc0000003
  523098:	e1a02a22 	lsr	r2, r2, #20
  52309c:	e062b00b 	rsb	fp, r2, fp
  5230a0:	e15b0000 	cmp	fp, r0
  5230a4:	21a0b000 	movcs	fp, r0
  5230a8:	e28b000d 	add	r0, fp, #13	; 0xd
  5230ac:	ebf9a4ad 	bl	38c368 <_Z11CustomAllocj>
  5230b0:	e35a0000 	cmp	sl, #0	; 0x0
  5230b4:	e3a01000 	mov	r1, #0	; 0x0
  5230b8:	e580b004 	str	fp, [r0, #4]
  5230bc:	0280300c 	addeq	r3, r0, #12	; 0xc
  5230c0:	e5801008 	str	r1, [r0, #8]
  5230c4:	1a00005a 	bne	523234 <_ZN13StringManager4initEv+0x9c8>
  5230c8:	e597b000 	ldr	fp, [r7]
  5230cc:	e24bb00c 	sub	fp, fp, #12	; 0xc
  5230d0:	e15b0004 	cmp	fp, r4
  5230d4:	1a000063 	bne	523268 <_ZN13StringManager4initEv+0x9fc>
  5230d8:	e243200c 	sub	r2, r3, #12	; 0xc
  5230dc:	e5873000 	str	r3, [r7]
  5230e0:	e082100a 	add	r1, r2, sl
  5230e4:	e3a0c000 	mov	ip, #0	; 0x0
  5230e8:	e582c008 	str	ip, [r2, #8]
  5230ec:	e503a00c 	str	sl, [r3, #-12]
  5230f0:	e5c1c00c 	strb	ip, [r1, #12]
  5230f4:	e5973000 	ldr	r3, [r7]
  5230f8:	e243300c 	sub	r3, r3, #12	; 0xc
  5230fc:	e3e0e000 	mvn	lr, #0	; 0x0
  523100:	e583e008 	str	lr, [r3, #8]
  523104:	e5977000 	ldr	r7, [r7]
  523108:	e089a00a 	add	sl, r9, sl
  52310c:	e15a0006 	cmp	sl, r6
  523110:	0a000004 	beq	523128 <_ZN13StringManager4initEv+0x8bc>
  523114:	e0d600d1 	ldrsb	r0, [r6], #1
  523118:	ebf9369d 	bl	370b94 <_ZN3glf11GlobalsBaseD1Ev-0x9b4>
  52311c:	e156000a 	cmp	r6, sl
  523120:	e4c70001 	strb	r0, [r7], #1
  523124:	1afffffa 	bne	523114 <_ZN13StringManager4initEv+0x8a8>
  523128:	e5956008 	ldr	r6, [r5, #8]
  52312c:	e2888001 	add	r8, r8, #1	; 0x1
  523130:	e595300c 	ldr	r3, [r5, #12]
  523134:	e0663003 	rsb	r3, r6, r3
  523138:	e15801c3 	cmp	r8, r3, asr #3
  52313c:	3affff3e 	bcc	522e3c <_ZN13StringManager4initEv+0x5d0>
  523140:	e59d0010 	ldr	r0, [sp, #16]
  523144:	e59d100c 	ldr	r1, [sp, #12]
  523148:	e59dc008 	ldr	ip, [sp, #8]
  52314c:	e5903010 	ldr	r3, [r0, #16]
  523150:	e2811001 	add	r1, r1, #1	; 0x1
  523154:	e58d100c 	str	r1, [sp, #12]
  523158:	e28cc014 	add	ip, ip, #20	; 0x14
  52315c:	e5902014 	ldr	r2, [r0, #20]
  523160:	e59de00c 	ldr	lr, [sp, #12]
  523164:	e0632002 	rsb	r2, r3, r2
  523168:	e58dc008 	str	ip, [sp, #8]
  52316c:	e1a02142 	asr	r2, r2, #2
  523170:	e0821082 	add	r1, r2, r2, lsl #1
  523174:	e0811201 	add	r1, r1, r1, lsl #4
  523178:	e0811401 	add	r1, r1, r1, lsl #8
  52317c:	e0811801 	add	r1, r1, r1, lsl #16
  523180:	e0822101 	add	r2, r2, r1, lsl #2
  523184:	e15e0002 	cmp	lr, r2
  523188:	3afffeb1 	bcc	522c54 <_ZN13StringManager4initEv+0x3e8>
  52318c:	e59d1014 	ldr	r1, [sp, #20]
  523190:	e59f3320 	ldr	r3, [pc, #800]	; 5234b8 <_ZN13StringManager4initEv+0xc4c>
  523194:	e59d0030 	ldr	r0, [sp, #48]
  523198:	e7913003 	ldr	r3, [r1, r3]
  52319c:	e2833008 	add	r3, r3, #8	; 0x8
  5231a0:	e58d3050 	str	r3, [sp, #80]
  5231a4:	eb004c56 	bl	536304 <_ZN9ResStreamD1Ev>
  5231a8:	e59d2034 	ldr	r2, [sp, #52]
  5231ac:	e59dc014 	ldr	ip, [sp, #20]
  5231b0:	e3a00001 	mov	r0, #1	; 0x1
  5231b4:	e79c3002 	ldr	r3, [ip, r2]
  5231b8:	e59d2494 	ldr	r2, [sp, #1172]
  5231bc:	e5933000 	ldr	r3, [r3]
  5231c0:	e1520003 	cmp	r2, r3
  5231c4:	1a0000b5 	bne	5234a0 <_ZN13StringManager4initEv+0xc34>
  5231c8:	e28dd09c 	add	sp, sp, #156	; 0x9c
  5231cc:	e28ddb01 	add	sp, sp, #1024	; 0x400
  5231d0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5231d4:	e3520000 	cmp	r2, #0	; 0x0
  5231d8:	e1a09006 	mov	r9, r6
  5231dc:	e593a000 	ldr	sl, [r3]
  5231e0:	aaffff93 	bge	523034 <_ZN13StringManager4initEv+0x7c8>
  5231e4:	e1a07009 	mov	r7, r9
  5231e8:	eaffffc6 	b	523108 <_ZN13StringManager4initEv+0x89c>
  5231ec:	e0622003 	rsb	r2, r2, r3
  5231f0:	e1a01006 	mov	r1, r6
  5231f4:	e59d302c 	ldr	r3, [sp, #44]
  5231f8:	e2850008 	add	r0, r5, #8	; 0x8
  5231fc:	eb00992a 	bl	5496ac <_ZNSt6vectorIN13StringManager6StringE13GameAllocatorIS1_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS1_S4_EEjRKS1_>
  523200:	e59d6064 	ldr	r6, [sp, #100]
  523204:	e59d3018 	ldr	r3, [sp, #24]
  523208:	e246600c 	sub	r6, r6, #12	; 0xc
  52320c:	e1560003 	cmp	r6, r3
  523210:	0afffeff 	beq	522e14 <_ZN13StringManager4initEv+0x5a8>
  523214:	e2860008 	add	r0, r6, #8	; 0x8
  523218:	e3e01000 	mvn	r1, #0	; 0x0
  52321c:	eb1d832f 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  523220:	e3500000 	cmp	r0, #0	; 0x0
  523224:	cafffefa 	bgt	522e14 <_ZN13StringManager4initEv+0x5a8>
  523228:	e1a00006 	mov	r0, r6
  52322c:	ebf9a50c 	bl	38c664 <_ZdlPv>
  523230:	eafffef7 	b	522e14 <_ZN13StringManager4initEv+0x5a8>
  523234:	e35a0001 	cmp	sl, #1	; 0x1
  523238:	e280300c 	add	r3, r0, #12	; 0xc
  52323c:	e5971000 	ldr	r1, [r7]
  523240:	0a000042 	beq	523350 <_ZN13StringManager4initEv+0xae4>
  523244:	e1a00003 	mov	r0, r3
  523248:	e1a0200a 	mov	r2, sl
  52324c:	e58d3000 	str	r3, [sp]
  523250:	ebf93757 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  523254:	e597b000 	ldr	fp, [r7]
  523258:	e59d3000 	ldr	r3, [sp]
  52325c:	e24bb00c 	sub	fp, fp, #12	; 0xc
  523260:	e15b0004 	cmp	fp, r4
  523264:	0affff9b 	beq	5230d8 <_ZN13StringManager4initEv+0x86c>
  523268:	e28b0008 	add	r0, fp, #8	; 0x8
  52326c:	e3e01000 	mvn	r1, #0	; 0x0
  523270:	e58d3000 	str	r3, [sp]
  523274:	eb1d8319 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  523278:	e59d3000 	ldr	r3, [sp]
  52327c:	e3500000 	cmp	r0, #0	; 0x0
  523280:	caffff94 	bgt	5230d8 <_ZN13StringManager4initEv+0x86c>
  523284:	e1a0000b 	mov	r0, fp
  523288:	e3a01000 	mov	r1, #0	; 0x0
  52328c:	ebf9a43b 	bl	38c380 <_Z10CustomFreePvi>
  523290:	e59d3000 	ldr	r3, [sp]
  523294:	eaffff8f 	b	5230d8 <_ZN13StringManager4initEv+0x86c>
  523298:	e3560001 	cmp	r6, #1	; 0x1
  52329c:	e280a00c 	add	sl, r0, #12	; 0xc
  5232a0:	e5971000 	ldr	r1, [r7]
  5232a4:	0a00002c 	beq	52335c <_ZN13StringManager4initEv+0xaf0>
  5232a8:	e1a0000a 	mov	r0, sl
  5232ac:	e1a02006 	mov	r2, r6
  5232b0:	ebf9373f 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5232b4:	e5979000 	ldr	r9, [r7]
  5232b8:	e249900c 	sub	r9, r9, #12	; 0xc
  5232bc:	e1590004 	cmp	r9, r4
  5232c0:	0affff10 	beq	522f08 <_ZN13StringManager4initEv+0x69c>
  5232c4:	e2890008 	add	r0, r9, #8	; 0x8
  5232c8:	e3e01000 	mvn	r1, #0	; 0x0
  5232cc:	eb1d8303 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5232d0:	e3500000 	cmp	r0, #0	; 0x0
  5232d4:	caffff0b 	bgt	522f08 <_ZN13StringManager4initEv+0x69c>
  5232d8:	e1a00009 	mov	r0, r9
  5232dc:	e3a01000 	mov	r1, #0	; 0x0
  5232e0:	ebf9a426 	bl	38c380 <_Z10CustomFreePvi>
  5232e4:	eaffff07 	b	522f08 <_ZN13StringManager4initEv+0x69c>
  5232e8:	e35a0001 	cmp	sl, #1	; 0x1
  5232ec:	e280b00c 	add	fp, r0, #12	; 0xc
  5232f0:	e5971000 	ldr	r1, [r7]
  5232f4:	0a00001b 	beq	523368 <_ZN13StringManager4initEv+0xafc>
  5232f8:	e1a0000b 	mov	r0, fp
  5232fc:	e1a0200a 	mov	r2, sl
  523300:	ebf9372b 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  523304:	e5979000 	ldr	r9, [r7]
  523308:	e249900c 	sub	r9, r9, #12	; 0xc
  52330c:	e1590004 	cmp	r9, r4
  523310:	0affff36 	beq	522ff0 <_ZN13StringManager4initEv+0x784>
  523314:	e2890008 	add	r0, r9, #8	; 0x8
  523318:	e3e01000 	mvn	r1, #0	; 0x0
  52331c:	eb1d82ef 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  523320:	e3500000 	cmp	r0, #0	; 0x0
  523324:	caffff31 	bgt	522ff0 <_ZN13StringManager4initEv+0x784>
  523328:	e1a00009 	mov	r0, r9
  52332c:	e3a01000 	mov	r1, #0	; 0x0
  523330:	ebf9a412 	bl	38c380 <_Z10CustomFreePvi>
  523334:	eaffff2d 	b	522ff0 <_ZN13StringManager4initEv+0x784>
  523338:	e1a0a007 	mov	sl, r7
  52333c:	eafffe73 	b	522d10 <_ZN13StringManager4initEv+0x4a4>
  523340:	e5934000 	ldr	r4, [r3]
  523344:	e1a03007 	mov	r3, r7
  523348:	e0874004 	add	r4, r7, r4
  52334c:	eafffdcd 	b	522a88 <_ZN13StringManager4initEv+0x21c>
  523350:	e5d12000 	ldrb	r2, [r1]
  523354:	e5c0200c 	strb	r2, [r0, #12]
  523358:	eaffff5a 	b	5230c8 <_ZN13StringManager4initEv+0x85c>
  52335c:	e5d13000 	ldrb	r3, [r1]
  523360:	e5c0300c 	strb	r3, [r0, #12]
  523364:	eafffee3 	b	522ef8 <_ZN13StringManager4initEv+0x68c>
  523368:	e5d13000 	ldrb	r3, [r1]
  52336c:	e5c0300c 	strb	r3, [r0, #12]
  523370:	eaffff1a 	b	522fe0 <_ZN13StringManager4initEv+0x774>
  523374:	e59b4000 	ldr	r4, [fp]
  523378:	e1a03007 	mov	r3, r7
  52337c:	e1a0200b 	mov	r2, fp
  523380:	e0874004 	add	r4, r7, r4
  523384:	eafffdb2 	b	522a54 <_ZN13StringManager4initEv+0x1e8>
  523388:	e28d4048 	add	r4, sp, #72	; 0x48
  52338c:	e0622003 	rsb	r2, r2, r3
  523390:	e59d3010 	ldr	r3, [sp, #16]
  523394:	e244400c 	sub	r4, r4, #12	; 0xc
  523398:	e1a0100b 	mov	r1, fp
  52339c:	e2830010 	add	r0, r3, #16	; 0x10
  5233a0:	e1a03004 	mov	r3, r4
  5233a4:	eb009786 	bl	5491c4 <_ZNSt6vectorIN13StringManager5SheetE13GameAllocatorIS1_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS1_S4_EEjRKS1_>
  5233a8:	eafffe0c 	b	522be0 <_ZN13StringManager4initEv+0x374>
  5233ac:	e2850008 	add	r0, r5, #8	; 0x8
  5233b0:	e3e01000 	mvn	r1, #0	; 0x0
  5233b4:	eb1d82c9 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5233b8:	e3500000 	cmp	r0, #0	; 0x0
  5233bc:	cafffdef 	bgt	522b80 <_ZN13StringManager4initEv+0x314>
  5233c0:	e1a00005 	mov	r0, r5
  5233c4:	ebf9a4a6 	bl	38c664 <_ZdlPv>
  5233c8:	eafffdec 	b	522b80 <_ZN13StringManager4initEv+0x314>
  5233cc:	e2850008 	add	r0, r5, #8	; 0x8
  5233d0:	e3e01000 	mvn	r1, #0	; 0x0
  5233d4:	eb1d82c1 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5233d8:	e3500000 	cmp	r0, #0	; 0x0
  5233dc:	cafffdeb 	bgt	522b90 <_ZN13StringManager4initEv+0x324>
  5233e0:	e1a00005 	mov	r0, r5
  5233e4:	e3a01000 	mov	r1, #0	; 0x0
  5233e8:	ebf9a3e4 	bl	38c380 <_Z10CustomFreePvi>
  5233ec:	eafffde7 	b	522b90 <_ZN13StringManager4initEv+0x324>
  5233f0:	e2840008 	add	r0, r4, #8	; 0x8
  5233f4:	e3e01000 	mvn	r1, #0	; 0x0
  5233f8:	eb1d82b8 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5233fc:	e3500000 	cmp	r0, #0	; 0x0
  523400:	cafffdee 	bgt	522bc0 <_ZN13StringManager4initEv+0x354>
  523404:	e1a00004 	mov	r0, r4
  523408:	e3a01000 	mov	r1, #0	; 0x0
  52340c:	ebf9a3db 	bl	38c380 <_Z10CustomFreePvi>
  523410:	eafffdea 	b	522bc0 <_ZN13StringManager4initEv+0x354>
  523414:	e2880008 	add	r0, r8, #8	; 0x8
  523418:	e3e01000 	mvn	r1, #0	; 0x0
  52341c:	eb1d82af 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  523420:	e3500000 	cmp	r0, #0	; 0x0
  523424:	cafffe6d 	bgt	522de0 <_ZN13StringManager4initEv+0x574>
  523428:	e1a00008 	mov	r0, r8
  52342c:	ebf9a48c 	bl	38c664 <_ZdlPv>
  523430:	eafffe6a 	b	522de0 <_ZN13StringManager4initEv+0x574>
  523434:	e2880008 	add	r0, r8, #8	; 0x8
  523438:	e3e01000 	mvn	r1, #0	; 0x0
  52343c:	eb1d82a7 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  523440:	e3500000 	cmp	r0, #0	; 0x0
  523444:	cafffe69 	bgt	522df0 <_ZN13StringManager4initEv+0x584>
  523448:	e1a00008 	mov	r0, r8
  52344c:	e3a01000 	mov	r1, #0	; 0x0
  523450:	ebf9a3ca 	bl	38c380 <_Z10CustomFreePvi>
  523454:	eafffe65 	b	522df0 <_ZN13StringManager4initEv+0x584>
  523458:	e2860008 	add	r0, r6, #8	; 0x8
  52345c:	e3e01000 	mvn	r1, #0	; 0x0
  523460:	eb1d829e 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  523464:	e3500000 	cmp	r0, #0	; 0x0
  523468:	cafffe6d 	bgt	522e24 <_ZN13StringManager4initEv+0x5b8>
  52346c:	e1a00006 	mov	r0, r6
  523470:	e3a01000 	mov	r1, #0	; 0x0
  523474:	ebf9a3c1 	bl	38c380 <_Z10CustomFreePvi>
  523478:	eafffe69 	b	522e24 <_ZN13StringManager4initEv+0x5b8>
  52347c:	e59f0038 	ldr	r0, [pc, #56]	; 5234bc <_ZN13StringManager4initEv+0xc50>
  523480:	e08f0000 	add	r0, pc, r0
  523484:	eb1c5829 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  523488:	e59f0030 	ldr	r0, [pc, #48]	; 5234c0 <_ZN13StringManager4initEv+0xc54>
  52348c:	e08f0000 	add	r0, pc, r0
  523490:	eb1c5826 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  523494:	e59f0028 	ldr	r0, [pc, #40]	; 5234c4 <_ZN13StringManager4initEv+0xc58>
  523498:	e08f0000 	add	r0, pc, r0
  52349c:	eb1c5823 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  5234a0:	ebf93561 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5234a4:	00962c28 	.word	0x00962c28
  5234a8:	00004038 	.word	0x00004038
  5234ac:	000041b8 	.word	0x000041b8
  5234b0:	00822c8c 	.word	0x00822c8c
  5234b4:	00000918 	.word	0x00000918
  5234b8:	00003058 	.word	0x00003058
  5234bc:	0080ae5c 	.word	0x0080ae5c
  5234c0:	0080ae50 	.word	0x0080ae50
  5234c4:	0080ae44 	.word	0x0080ae44

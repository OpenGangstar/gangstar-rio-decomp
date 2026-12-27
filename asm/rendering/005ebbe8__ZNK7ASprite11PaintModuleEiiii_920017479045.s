/* _ZNK7ASprite11PaintModuleEiiii
 * ASprite::PaintModule(int, int, int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30513
 * Address: 0x005ebbe8  Size: 0x590
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 30513
 * Status: analysis listing
 */

005ebbe8 <_ZNK7ASprite11PaintModuleEiiii>:
  5ebbe8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5ebbec:	ed2d8b10 	vstmdb	sp!, {d8-d15}
  5ebbf0:	e5908010 	ldr	r8, [r0, #16]
  5ebbf4:	e59f555c 	ldr	r5, [pc, #1372]	; 5ec158 <_ZNK7ASprite11PaintModuleEiiii+0x570>
  5ebbf8:	e24dd0a4 	sub	sp, sp, #164	; 0xa4
  5ebbfc:	e3580000 	cmp	r8, #0	; 0x0
  5ebc00:	e1a04000 	mov	r4, r0
  5ebc04:	e08f5005 	add	r5, pc, r5
  5ebc08:	e1a06002 	mov	r6, r2
  5ebc0c:	e1a07003 	mov	r7, r3
  5ebc10:	0a000068 	beq	5ebdb8 <_ZNK7ASprite11PaintModuleEiiii+0x1d0>
  5ebc14:	e5903004 	ldr	r3, [r0, #4]
  5ebc18:	e0811101 	add	r1, r1, r1, lsl #2
  5ebc1c:	e5d0c024 	ldrb	ip, [r0, #36]
  5ebc20:	e59f0534 	ldr	r0, [pc, #1332]	; 5ec15c <_ZNK7ASprite11PaintModuleEiiii+0x574>
  5ebc24:	e5932020 	ldr	r2, [r3, #32]
  5ebc28:	e35c0000 	cmp	ip, #0	; 0x0
  5ebc2c:	e7950000 	ldr	r0, [r5, r0]
  5ebc30:	e0832002 	add	r2, r3, r2
  5ebc34:	e0823081 	add	r3, r2, r1, lsl #1
  5ebc38:	e5900000 	ldr	r0, [r0]
  5ebc3c:	e58d0014 	str	r0, [sp, #20]
  5ebc40:	e5d3c007 	ldrb	ip, [r3, #7]
  5ebc44:	e5d39009 	ldrb	r9, [r3, #9]
  5ebc48:	e5d30006 	ldrb	r0, [r3, #6]
  5ebc4c:	e5d3a008 	ldrb	sl, [r3, #8]
  5ebc50:	e5d3b003 	ldrb	fp, [r3, #3]
  5ebc54:	e180040c 	orr	r0, r0, ip, lsl #8
  5ebc58:	e5d3c005 	ldrb	ip, [r3, #5]
  5ebc5c:	e18a9409 	orr	r9, sl, r9, lsl #8
  5ebc60:	e5d3a002 	ldrb	sl, [r3, #2]
  5ebc64:	e6bf0070 	sxth	r0, r0
  5ebc68:	e5d33004 	ldrb	r3, [r3, #4]
  5ebc6c:	e6bf9079 	sxth	r9, r9
  5ebc70:	e18aa40b 	orr	sl, sl, fp, lsl #8
  5ebc74:	e183c40c 	orr	ip, r3, ip, lsl #8
  5ebc78:	1a000051 	bne	5ebdc4 <_ZNK7ASprite11PaintModuleEiiii+0x1dc>
  5ebc7c:	e7d23081 	ldrb	r3, [r2, r1, lsl #1]
  5ebc80:	e3530005 	cmp	r3, #5	; 0x5
  5ebc84:	0a00004b 	beq	5ebdb8 <_ZNK7ASprite11PaintModuleEiiii+0x1d0>
  5ebc88:	e5d43025 	ldrb	r3, [r4, #37]
  5ebc8c:	e6bfa07a 	sxth	sl, sl
  5ebc90:	e5941030 	ldr	r1, [r4, #48]
  5ebc94:	e6bfc07c 	sxth	ip, ip
  5ebc98:	e5942034 	ldr	r2, [r4, #52]
  5ebc9c:	e3530000 	cmp	r3, #0	; 0x0
  5ebca0:	12866078 	addne	r6, r6, #120	; 0x78
  5ebca4:	e594302c 	ldr	r3, [r4, #44]
  5ebca8:	e3510000 	cmp	r1, #0	; 0x0
  5ebcac:	e594e028 	ldr	lr, [r4, #40]
  5ebcb0:	b1a01000 	movlt	r1, r0
  5ebcb4:	e3520000 	cmp	r2, #0	; 0x0
  5ebcb8:	b1a02009 	movlt	r2, r9
  5ebcbc:	e0873003 	add	r3, r7, r3
  5ebcc0:	e0822003 	add	r2, r2, r3
  5ebcc4:	e58d3084 	str	r3, [sp, #132]
  5ebcc8:	e59f3490 	ldr	r3, [pc, #1168]	; 5ec160 <_ZNK7ASprite11PaintModuleEiiii+0x578>
  5ebccc:	e080000a 	add	r0, r0, sl
  5ebcd0:	e59db108 	ldr	fp, [sp, #264]
  5ebcd4:	e089900c 	add	r9, r9, ip
  5ebcd8:	e58d0078 	str	r0, [sp, #120]
  5ebcdc:	e086e00e 	add	lr, r6, lr
  5ebce0:	e7953003 	ldr	r3, [r5, r3]
  5ebce4:	e31b0010 	tst	fp, #16	; 0x10
  5ebce8:	e58da070 	str	sl, [sp, #112]
  5ebcec:	e081100e 	add	r1, r1, lr
  5ebcf0:	158d0070 	strne	r0, [sp, #112]
  5ebcf4:	e5d33000 	ldrb	r3, [r3]
  5ebcf8:	e59d0108 	ldr	r0, [sp, #264]
  5ebcfc:	e58dc074 	str	ip, [sp, #116]
  5ebd00:	e58d907c 	str	r9, [sp, #124]
  5ebd04:	158da078 	strne	sl, [sp, #120]
  5ebd08:	e3100020 	tst	r0, #32	; 0x20
  5ebd0c:	158dc07c 	strne	ip, [sp, #124]
  5ebd10:	158d9074 	strne	r9, [sp, #116]
  5ebd14:	e3530000 	cmp	r3, #0	; 0x0
  5ebd18:	e58de080 	str	lr, [sp, #128]
  5ebd1c:	e58d1088 	str	r1, [sp, #136]
  5ebd20:	e58d208c 	str	r2, [sp, #140]
  5ebd24:	0a000039 	beq	5ebe10 <_ZNK7ASprite11PaintModuleEiiii+0x228>
  5ebd28:	e59fa434 	ldr	sl, [pc, #1076]	; 5ec164 <_ZNK7ASprite11PaintModuleEiiii+0x57c>
  5ebd2c:	e795300a 	ldr	r3, [r5, sl]
  5ebd30:	e5933000 	ldr	r3, [r3]
  5ebd34:	e3530000 	cmp	r3, #0	; 0x0
  5ebd38:	0a000034 	beq	5ebe10 <_ZNK7ASprite11PaintModuleEiiii+0x228>
  5ebd3c:	e5930004 	ldr	r0, [r3, #4]
  5ebd40:	e3500000 	cmp	r0, #0	; 0x0
  5ebd44:	e58d009c 	str	r0, [sp, #156]
  5ebd48:	01a09000 	moveq	r9, r0
  5ebd4c:	0a000004 	beq	5ebd64 <_ZNK7ASprite11PaintModuleEiiii+0x17c>
  5ebd50:	e2800004 	add	r0, r0, #4	; 0x4
  5ebd54:	e3a01001 	mov	r1, #1	; 0x1
  5ebd58:	ebf66bb8 	bl	386c40 <__aeabi_uwrite8+0x610>
  5ebd5c:	e59d909c 	ldr	r9, [sp, #156]
  5ebd60:	e5948010 	ldr	r8, [r4, #16]
  5ebd64:	e28d009c 	add	r0, sp, #156	; 0x9c
  5ebd68:	ebf8230f 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5ebd6c:	e1580009 	cmp	r8, r9
  5ebd70:	1a000026 	bne	5ebe10 <_ZNK7ASprite11PaintModuleEiiii+0x228>
  5ebd74:	e59f23ec 	ldr	r2, [pc, #1004]	; 5ec168 <_ZNK7ASprite11PaintModuleEiiii+0x580>
  5ebd78:	e3e03000 	mvn	r3, #0	; 0x0
  5ebd7c:	e5cd309b 	strb	r3, [sp, #155]
  5ebd80:	e28d1080 	add	r1, sp, #128	; 0x80
  5ebd84:	e5cd3098 	strb	r3, [sp, #152]
  5ebd88:	e7952002 	ldr	r2, [r5, r2]
  5ebd8c:	e5cd3099 	strb	r3, [sp, #153]
  5ebd90:	e5cd309a 	strb	r3, [sp, #154]
  5ebd94:	e5923000 	ldr	r3, [r2]
  5ebd98:	e28d2070 	add	r2, sp, #112	; 0x70
  5ebd9c:	e795000a 	ldr	r0, [r5, sl]
  5ebda0:	e3530000 	cmp	r3, #0	; 0x0
  5ebda4:	15933000 	ldrne	r3, [r3]
  5ebda8:	e5900000 	ldr	r0, [r0]
  5ebdac:	158d3098 	strne	r3, [sp, #152]
  5ebdb0:	e28d3098 	add	r3, sp, #152	; 0x98
  5ebdb4:	ebfff383 	bl	5e8bc8 <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE>
  5ebdb8:	e28dd0a4 	add	sp, sp, #164	; 0xa4
  5ebdbc:	ecbd8b10 	vldmia	sp!, {d8-d15}
  5ebdc0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5ebdc4:	e594c014 	ldr	ip, [r4, #20]
  5ebdc8:	e0860000 	add	r0, r6, r0
  5ebdcc:	e594301c 	ldr	r3, [r4, #28]
  5ebdd0:	e0879009 	add	r9, r7, r9
  5ebdd4:	e5941018 	ldr	r1, [r4, #24]
  5ebdd8:	e5942020 	ldr	r2, [r4, #32]
  5ebddc:	e15c0006 	cmp	ip, r6
  5ebde0:	d584c014 	strle	ip, [r4, #20]
  5ebde4:	c5846014 	strgt	r6, [r4, #20]
  5ebde8:	e1510000 	cmp	r1, r0
  5ebdec:	a5841018 	strge	r1, [r4, #24]
  5ebdf0:	b5840018 	strlt	r0, [r4, #24]
  5ebdf4:	e1520009 	cmp	r2, r9
  5ebdf8:	a5842020 	strge	r2, [r4, #32]
  5ebdfc:	b5849020 	strlt	r9, [r4, #32]
  5ebe00:	e1530007 	cmp	r3, r7
  5ebe04:	d584301c 	strle	r3, [r4, #28]
  5ebe08:	c584701c 	strgt	r7, [r4, #28]
  5ebe0c:	eaffffe9 	b	5ebdb8 <_ZNK7ASprite11PaintModuleEiiii+0x1d0>
  5ebe10:	eeb78a00 	fconsts	s16, #112
  5ebe14:	e3a08000 	mov	r8, #0	; 0x0
  5ebe18:	e28da01c 	add	sl, sp, #28	; 0x1c
  5ebe1c:	e1a01008 	mov	r1, r8
  5ebe20:	e3a02040 	mov	r2, #64	; 0x40
  5ebe24:	e1a0000a 	mov	r0, sl
  5ebe28:	ed8d8a25 	fsts	s16, [sp, #148]
  5ebe2c:	ed8d8a24 	fsts	s16, [sp, #144]
  5ebe30:	ebf6134e 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  5ebe34:	e28d2090 	add	r2, sp, #144	; 0x90
  5ebe38:	e28d1094 	add	r1, sp, #148	; 0x94
  5ebe3c:	e59d0014 	ldr	r0, [sp, #20]
  5ebe40:	e3a03001 	mov	r3, #1	; 0x1
  5ebe44:	ed8d8a07 	fsts	s16, [sp, #28]
  5ebe48:	e5cd305c 	strb	r3, [sp, #92]
  5ebe4c:	ed8d8a0c 	fsts	s16, [sp, #48]
  5ebe50:	ed8d8a11 	fsts	s16, [sp, #68]
  5ebe54:	ed8d8a16 	fsts	s16, [sp, #88]
  5ebe58:	ebf6b2f5 	bl	398a34 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  5ebe5c:	ebf695f3 	bl	391630 <_ZN11Application16GetViewportWidthEv>
  5ebe60:	ebf695ea 	bl	391610 <_ZN11Application17GetViewportHeightEv>
  5ebe64:	e59f3300 	ldr	r3, [pc, #768]	; 5ec16c <_ZNK7ASprite11PaintModuleEiiii+0x584>
  5ebe68:	e5cd805c 	strb	r8, [sp, #92]
  5ebe6c:	ed8d8a11 	fsts	s16, [sp, #68]
  5ebe70:	ed8d8a25 	fsts	s16, [sp, #148]
  5ebe74:	ed8d8a24 	fsts	s16, [sp, #144]
  5ebe78:	e7953003 	ldr	r3, [r5, r3]
  5ebe7c:	ed8d8a07 	fsts	s16, [sp, #28]
  5ebe80:	ed8d8a0c 	fsts	s16, [sp, #48]
  5ebe84:	e5d32040 	ldrb	r2, [r3, #64]
  5ebe88:	e1520008 	cmp	r2, r8
  5ebe8c:	1a000069 	bne	5ec038 <_ZNK7ASprite11PaintModuleEiiii+0x450>
  5ebe90:	edddba0e 	flds	s23, [sp, #56]
  5ebe94:	ed934a01 	flds	s8, [r3, #4]
  5ebe98:	ed935a05 	flds	s10, [r3, #20]
  5ebe9c:	ee2b7a84 	fmuls	s14, s23, s8
  5ebea0:	edd3ea00 	flds	s29, [r3]
  5ebea4:	ed93ea04 	flds	s28, [r3, #16]
  5ebea8:	ed939a08 	flds	s18, [r3, #32]
  5ebeac:	ed9dba0d 	flds	s22, [sp, #52]
  5ebeb0:	edddaa0a 	flds	s21, [sp, #40]
  5ebeb4:	eddd5a0b 	flds	s11, [sp, #44]
  5ebeb8:	ed9daa08 	flds	s20, [sp, #32]
  5ebebc:	edd36a09 	flds	s13, [r3, #36]
  5ebec0:	eddd9a09 	flds	s19, [sp, #36]
  5ebec4:	edd3da02 	flds	s27, [r3, #8]
  5ebec8:	eddd8a12 	flds	s17, [sp, #72]
  5ebecc:	ed93da06 	flds	s26, [r3, #24]
  5ebed0:	ed9d0a10 	flds	s0, [sp, #64]
  5ebed4:	edd30a0a 	flds	s1, [r3, #40]
  5ebed8:	ed9d8a0f 	flds	s16, [sp, #60]
  5ebedc:	edd3ca03 	flds	s25, [r3, #12]
  5ebee0:	ed9d1a16 	flds	s2, [sp, #88]
  5ebee4:	ed93ca07 	flds	s24, [r3, #28]
  5ebee8:	eddd2a15 	flds	s5, [sp, #84]
  5ebeec:	ed933a0b 	flds	s6, [r3, #44]
  5ebef0:	ed9d2a14 	flds	s4, [sp, #80]
  5ebef4:	eddd1a13 	flds	s3, [sp, #76]
  5ebef8:	ee6b7a85 	fmuls	s15, s23, s10
  5ebefc:	eef03a6e 	fcpys	s7, s29
  5ebf00:	eef04a4e 	fcpys	s9, s28
  5ebf04:	eeb06a49 	fcpys	s12, s18
  5ebf08:	ee6bfa04 	fmuls	s31, s22, s8
  5ebf0c:	ee2bfa05 	fmuls	s30, s22, s10
  5ebf10:	ee443a25 	fmacs	s7, s8, s11
  5ebf14:	ee454a25 	fmacs	s9, s10, s11
  5ebf18:	ee056aa6 	fmacs	s12, s11, s13
  5ebf1c:	ee0a7aae 	fmacs	s14, s21, s29
  5ebf20:	ee4a7a8e 	fmacs	s15, s21, s28
  5ebf24:	ee0a4a2e 	fmacs	s8, s20, s29
  5ebf28:	ee0a5a0e 	fmacs	s10, s20, s28
  5ebf2c:	ee49faae 	fmacs	s31, s19, s29
  5ebf30:	ee09fa8e 	fmacs	s30, s19, s28
  5ebf34:	ee087aad 	fmacs	s14, s17, s27
  5ebf38:	ee487a8d 	fmacs	s15, s17, s26
  5ebf3c:	ee483a2d 	fmacs	s7, s16, s27
  5ebf40:	ee004a2d 	fmacs	s8, s0, s27
  5ebf44:	ee484a0d 	fmacs	s9, s16, s26
  5ebf48:	ee005a0d 	fmacs	s10, s0, s26
  5ebf4c:	ee086a20 	fmacs	s12, s16, s1
  5ebf50:	ee7ddaaf 	fadds	s27, s27, s31
  5ebf54:	ee3dda0f 	fadds	s26, s26, s30
  5ebf58:	ee017a2c 	fmacs	s14, s2, s25
  5ebf5c:	ee417a0c 	fmacs	s15, s2, s24
  5ebf60:	ed8d7a0a 	fsts	s14, [sp, #40]
  5ebf64:	ee4c3aa1 	fmacs	s7, s25, s3
  5ebf68:	edcd7a0e 	fsts	s15, [sp, #56]
  5ebf6c:	ee024a2c 	fmacs	s8, s4, s25
  5ebf70:	edcd3a07 	fsts	s7, [sp, #28]
  5ebf74:	ee4c4a21 	fmacs	s9, s24, s3
  5ebf78:	ed8d4a08 	fsts	s8, [sp, #32]
  5ebf7c:	ee025a0c 	fmacs	s10, s4, s24
  5ebf80:	edcd4a0b 	fsts	s9, [sp, #44]
  5ebf84:	ee016a83 	fmacs	s12, s3, s6
  5ebf88:	ed8d5a0c 	fsts	s10, [sp, #48]
  5ebf8c:	ee4cdaa2 	fmacs	s27, s25, s5
  5ebf90:	ee02da8c 	fmacs	s26, s5, s24
  5ebf94:	edcdda09 	fsts	s27, [sp, #36]
  5ebf98:	ee6b7aa6 	fmuls	s15, s23, s13
  5ebf9c:	ed8dda0d 	fsts	s26, [sp, #52]
  5ebfa0:	ed8d6a0f 	fsts	s12, [sp, #60]
  5ebfa4:	ed936a0d 	flds	s12, [r3, #52]
  5ebfa8:	ed934a0c 	flds	s8, [r3, #48]
  5ebfac:	edd34a0e 	flds	s9, [r3, #56]
  5ebfb0:	ed935a0f 	flds	s10, [r3, #60]
  5ebfb4:	ee2b7a86 	fmuls	s14, s23, s12
  5ebfb8:	ee4a7a89 	fmacs	s15, s21, s18
  5ebfbc:	ee0a7a84 	fmacs	s14, s21, s8
  5ebfc0:	eef0aa44 	fcpys	s21, s8
  5ebfc4:	ee45aa86 	fmacs	s21, s11, s12
  5ebfc8:	ee6b3a06 	fmuls	s7, s22, s12
  5ebfcc:	ee2bba26 	fmuls	s22, s22, s13
  5ebfd0:	ee0a6a04 	fmacs	s12, s20, s8
  5ebfd4:	ee4a6a09 	fmacs	s13, s20, s18
  5ebfd8:	ee493a84 	fmacs	s7, s19, s8
  5ebfdc:	ee09ba89 	fmacs	s22, s19, s18
  5ebfe0:	eef05a6a 	fcpys	s11, s21
  5ebfe4:	ee087aa4 	fmacs	s14, s17, s9
  5ebfe8:	ee487aa0 	fmacs	s15, s17, s1
  5ebfec:	ee485a24 	fmacs	s11, s16, s9
  5ebff0:	ee006a24 	fmacs	s12, s0, s9
  5ebff4:	ee406a20 	fmacs	s13, s0, s1
  5ebff8:	ee744aa3 	fadds	s9, s9, s7
  5ebffc:	ee700a8b 	fadds	s1, s1, s22
  5ec000:	ee017a05 	fmacs	s14, s2, s10
  5ec004:	ee417a03 	fmacs	s15, s2, s6
  5ec008:	ed8d7a16 	fsts	s14, [sp, #88]
  5ec00c:	ee415a85 	fmacs	s11, s3, s10
  5ec010:	edcd7a12 	fsts	s15, [sp, #72]
  5ec014:	ee026a05 	fmacs	s12, s4, s10
  5ec018:	edcd5a13 	fsts	s11, [sp, #76]
  5ec01c:	ee424a85 	fmacs	s9, s5, s10
  5ec020:	ed8d6a14 	fsts	s12, [sp, #80]
  5ec024:	ee426a03 	fmacs	s13, s4, s6
  5ec028:	edcd4a15 	fsts	s9, [sp, #84]
  5ec02c:	ee420a83 	fmacs	s1, s5, s6
  5ec030:	edcd6a10 	fsts	s13, [sp, #64]
  5ec034:	edcd0a11 	fsts	s1, [sp, #68]
  5ec038:	e59d0014 	ldr	r0, [sp, #20]
  5ec03c:	e3073abc 	movw	r3, #31420	; 0x7abc
  5ec040:	e3403001 	movt	r3, #1	; 0x1
  5ec044:	e1a0200a 	mov	r2, sl
  5ec048:	e3a01000 	mov	r1, #0	; 0x0
  5ec04c:	e7903003 	ldr	r3, [r0, r3]
  5ec050:	e5933008 	ldr	r3, [r3, #8]
  5ec054:	e1a00003 	mov	r0, r3
  5ec058:	e5933000 	ldr	r3, [r3]
  5ec05c:	e1a0e00f 	mov	lr, pc
  5ec060:	e593f04c 	ldr	pc, [r3, #76]
  5ec064:	e59f3104 	ldr	r3, [pc, #260]	; 5ec170 <_ZNK7ASprite11PaintModuleEiiii+0x588>
  5ec068:	e59d0070 	ldr	r0, [sp, #112]
  5ec06c:	e59d2078 	ldr	r2, [sp, #120]
  5ec070:	e795e003 	ldr	lr, [r5, r3]
  5ec074:	e59d1074 	ldr	r1, [sp, #116]
  5ec078:	e0608002 	rsb	r8, r0, r2
  5ec07c:	e59d307c 	ldr	r3, [sp, #124]
  5ec080:	e028cfc8 	eor	ip, r8, r8, asr #31
  5ec084:	e04ccfc8 	sub	ip, ip, r8, asr #31
  5ec088:	e5dee000 	ldrb	lr, [lr]
  5ec08c:	e086c00c 	add	ip, r6, ip
  5ec090:	e0618003 	rsb	r8, r1, r3
  5ec094:	e58dc068 	str	ip, [sp, #104]
  5ec098:	e028cfc8 	eor	ip, r8, r8, asr #31
  5ec09c:	e04ccfc8 	sub	ip, ip, r8, asr #31
  5ec0a0:	e35e0000 	cmp	lr, #0	; 0x0
  5ec0a4:	e087c00c 	add	ip, r7, ip
  5ec0a8:	e58d6060 	str	r6, [sp, #96]
  5ec0ac:	e58dc06c 	str	ip, [sp, #108]
  5ec0b0:	e58d7064 	str	r7, [sp, #100]
  5ec0b4:	0a000016 	beq	5ec114 <_ZNK7ASprite11PaintModuleEiiii+0x52c>
  5ec0b8:	ee061a90 	fmsr	s13, r1
  5ec0bc:	eef85ae6 	fsitos	s11, s13
  5ec0c0:	ee050a10 	fmsr	s10, r0
  5ec0c4:	e59f00a8 	ldr	r0, [pc, #168]	; 5ec174 <_ZNK7ASprite11PaintModuleEiiii+0x58c>
  5ec0c8:	ee0a2a90 	fmsr	s21, r2
  5ec0cc:	e7950000 	ldr	r0, [r5, r0]
  5ec0d0:	edd07a00 	flds	s15, [r0]
  5ec0d4:	eeb86ac5 	fsitos	s12, s10
  5ec0d8:	ee053a10 	fmsr	s10, r3
  5ec0dc:	eeb87aea 	fsitos	s14, s21
  5ec0e0:	eef86ac5 	fsitos	s13, s10
  5ec0e4:	eec55aa7 	fdivs	s11, s11, s15
  5ec0e8:	eec66aa7 	fdivs	s13, s13, s15
  5ec0ec:	ee866a27 	fdivs	s12, s12, s15
  5ec0f0:	ee877a27 	fdivs	s14, s14, s15
  5ec0f4:	eefd7ae5 	ftosizs	s15, s11
  5ec0f8:	eebd6ac6 	ftosizs	s12, s12
  5ec0fc:	edcd7a1d 	fsts	s15, [sp, #116]
  5ec100:	eebd7ac7 	ftosizs	s14, s14
  5ec104:	ed8d6a1c 	fsts	s12, [sp, #112]
  5ec108:	eefd7ae6 	ftosizs	s15, s13
  5ec10c:	ed8d7a1e 	fsts	s14, [sp, #120]
  5ec110:	edcd7a1f 	fsts	s15, [sp, #124]
  5ec114:	e59fc04c 	ldr	ip, [pc, #76]	; 5ec168 <_ZNK7ASprite11PaintModuleEiiii+0x580>
  5ec118:	e3070abc 	movw	r0, #31420	; 0x7abc
  5ec11c:	e59db014 	ldr	fp, [sp, #20]
  5ec120:	e3400001 	movt	r0, #1	; 0x1
  5ec124:	e2841010 	add	r1, r4, #16	; 0x10
  5ec128:	e28d2060 	add	r2, sp, #96	; 0x60
  5ec12c:	e795c00c 	ldr	ip, [r5, ip]
  5ec130:	e28d3070 	add	r3, sp, #112	; 0x70
  5ec134:	e79b0000 	ldr	r0, [fp, r0]
  5ec138:	e28de080 	add	lr, sp, #128	; 0x80
  5ec13c:	e59cc000 	ldr	ip, [ip]
  5ec140:	e590000c 	ldr	r0, [r0, #12]
  5ec144:	e58de000 	str	lr, [sp]
  5ec148:	e3a0e000 	mov	lr, #0	; 0x0
  5ec14c:	e98d5000 	stmib	sp, {ip, lr}
  5ec150:	eb06c860 	bl	79e2d8 <_ZN6glitch5video9C2DDriver11draw2DImageERKN5boost13intrusive_ptrINS0_8ITextureEEERKNS_4core4rectIiEESC_PSB_PKNS0_6SColorEb>
  5ec154:	eaffff17 	b	5ebdb8 <_ZNK7ASprite11PaintModuleEiiii+0x1d0>
  5ec158:	008998a0 	.word	0x008998a0
  5ec15c:	000047e0 	.word	0x000047e0
  5ec160:	000008e8 	.word	0x000008e8
  5ec164:	000034bc 	.word	0x000034bc
  5ec168:	000020a0 	.word	0x000020a0
  5ec16c:	00001584 	.word	0x00001584
  5ec170:	000037e0 	.word	0x000037e0
  5ec174:	000010bc 	.word	0x000010bc

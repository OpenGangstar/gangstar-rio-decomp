/* _ZN9Character12canSeeTargetEP11LevelObject
 * Character::canSeeTarget(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16424
 * Address: 0x0057e924  Size: 0x680
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 16424
 * Status: analysis listing
 */

0057e924 <_ZN9Character12canSeeTargetEP11LevelObject>:
  57e924:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  57e928:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  57e92c:	e2516000 	subs	r6, r1, #0	; 0x0
  57e930:	e59f53f4 	ldr	r5, [pc, #1012]	; 57ed2c <_ZN9Character12canSeeTargetEP11LevelObject+0x408>
  57e934:	e24dd0fc 	sub	sp, sp, #252	; 0xfc
  57e938:	e1a04000 	mov	r4, r0
  57e93c:	e08f5005 	add	r5, pc, r5
  57e940:	0a000097 	beq	57eba4 <_ZN9Character12canSeeTargetEP11LevelObject+0x280>
  57e944:	e596304c 	ldr	r3, [r6, #76]
  57e948:	e3a00002 	mov	r0, #2	; 0x2
  57e94c:	e3a01000 	mov	r1, #0	; 0x0
  57e950:	e1c381d8 	ldrd	r8, [r3, #24]
  57e954:	e0082000 	and	r2, r8, r0
  57e958:	e0093001 	and	r3, r9, r1
  57e95c:	e1920003 	orrs	r0, r2, r3
  57e960:	1a00008c 	bne	57eb98 <_ZN9Character12canSeeTargetEP11LevelObject+0x274>
  57e964:	e1a00004 	mov	r0, r4
  57e968:	ebffb0e5 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  57e96c:	e2507000 	subs	r7, r0, #0	; 0x0
  57e970:	0a0000f6 	beq	57ed50 <_ZN9Character12canSeeTargetEP11LevelObject+0x42c>
  57e974:	e1a00004 	mov	r0, r4
  57e978:	eddf7aea 	flds	s15, [pc, #936]
  57e97c:	edcd7a32 	fsts	s15, [sp, #200]
  57e980:	edcd7a30 	fsts	s15, [sp, #192]
  57e984:	edcd7a31 	fsts	s15, [sp, #196]
  57e988:	ebffb0dd 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  57e98c:	e3500000 	cmp	r0, #0	; 0x0
  57e990:	0a000088 	beq	57ebb8 <_ZN9Character12canSeeTargetEP11LevelObject+0x294>
  57e994:	e28d00b4 	add	r0, sp, #180	; 0xb4
  57e998:	e594143c 	ldr	r1, [r4, #1084]
  57e99c:	eb0467cf 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  57e9a0:	ed9d7a2d 	flds	s14, [sp, #180]
  57e9a4:	eddd7a2f 	flds	s15, [sp, #188]
  57e9a8:	ed8d7a30 	fsts	s14, [sp, #192]
  57e9ac:	edcd7a32 	fsts	s15, [sp, #200]
  57e9b0:	ed9d7a2e 	flds	s14, [sp, #184]
  57e9b4:	ed8d7a31 	fsts	s14, [sp, #196]
  57e9b8:	e5d43554 	ldrb	r3, [r4, #1364]
  57e9bc:	e3a01000 	mov	r1, #0	; 0x0
  57e9c0:	e3a00002 	mov	r0, #2	; 0x2
  57e9c4:	e3530000 	cmp	r3, #0	; 0x0
  57e9c8:	1d9f7adc 	fldsne	s14, [pc, #880]
  57e9cc:	1e777a87 	faddsne	s15, s15, s14
  57e9d0:	1dcd7a32 	fstsne	s15, [sp, #200]
  57e9d4:	e596304c 	ldr	r3, [r6, #76]
  57e9d8:	e1c381d8 	ldrd	r8, [r3, #24]
  57e9dc:	e0082000 	and	r2, r8, r0
  57e9e0:	e0093001 	and	r3, r9, r1
  57e9e4:	e1921003 	orrs	r1, r2, r3
  57e9e8:	1a0000b8 	bne	57ecd0 <_ZN9Character12canSeeTargetEP11LevelObject+0x3ac>
  57e9ec:	e5963000 	ldr	r3, [r6]
  57e9f0:	e28d009c 	add	r0, sp, #156	; 0x9c
  57e9f4:	e1a01006 	mov	r1, r6
  57e9f8:	e1a0e00f 	mov	lr, pc
  57e9fc:	e593f06c 	ldr	pc, [r3, #108]
  57ea00:	eddf7ace 	flds	s15, [pc, #824]
  57ea04:	ed9d8a29 	flds	s16, [sp, #164]
  57ea08:	ee388a27 	fadds	s16, s16, s15
  57ea0c:	ed9d9a27 	flds	s18, [sp, #156]
  57ea10:	eddd8a28 	flds	s17, [sp, #160]
  57ea14:	e1a00004 	mov	r0, r4
  57ea18:	e3a03000 	mov	r3, #0	; 0x0
  57ea1c:	e58d30f4 	str	r3, [sp, #244]
  57ea20:	ebffb0b7 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  57ea24:	e3500000 	cmp	r0, #0	; 0x0
  57ea28:	0a000080 	beq	57ec30 <_ZN9Character12canSeeTargetEP11LevelObject+0x30c>
  57ea2c:	eddd7a30 	flds	s15, [sp, #192]
  57ea30:	ee797a67 	fsubs	s15, s18, s15
  57ea34:	ed9d7a31 	flds	s14, [sp, #196]
  57ea38:	e3a0c000 	mov	ip, #0	; 0x0
  57ea3c:	e1a0300c 	mov	r3, ip
  57ea40:	e1a00004 	mov	r0, r4
  57ea44:	e28d10c0 	add	r1, sp, #192	; 0xc0
  57ea48:	e28d2078 	add	r2, sp, #120	; 0x78
  57ea4c:	e3a0e001 	mov	lr, #1	; 0x1
  57ea50:	e58dc000 	str	ip, [sp]
  57ea54:	e58de008 	str	lr, [sp, #8]
  57ea58:	e28de0f4 	add	lr, sp, #244	; 0xf4
  57ea5c:	e58dc004 	str	ip, [sp, #4]
  57ea60:	e58de014 	str	lr, [sp, #20]
  57ea64:	e58dc00c 	str	ip, [sp, #12]
  57ea68:	e58dc010 	str	ip, [sp, #16]
  57ea6c:	ee387ac7 	fsubs	s14, s17, s14
  57ea70:	edcd7a1e 	fsts	s15, [sp, #120]
  57ea74:	eddd7a32 	flds	s15, [sp, #200]
  57ea78:	e58dc018 	str	ip, [sp, #24]
  57ea7c:	ee787a67 	fsubs	s15, s16, s15
  57ea80:	ed8d7a1f 	fsts	s14, [sp, #124]
  57ea84:	edcd7a20 	fsts	s15, [sp, #128]
  57ea88:	ebf937d1 	bl	3cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>
  57ea8c:	e59d30f4 	ldr	r3, [sp, #244]
  57ea90:	e3530000 	cmp	r3, #0	; 0x0
  57ea94:	0a0000e0 	beq	57ee1c <_ZN9Character12canSeeTargetEP11LevelObject+0x4f8>
  57ea98:	e5933020 	ldr	r3, [r3, #32]
  57ea9c:	e59330a4 	ldr	r3, [r3, #164]
  57eaa0:	e3530000 	cmp	r3, #0	; 0x0
  57eaa4:	0a0000dc 	beq	57ee1c <_ZN9Character12canSeeTargetEP11LevelObject+0x4f8>
  57eaa8:	e5933000 	ldr	r3, [r3]
  57eaac:	e1530006 	cmp	r3, r6
  57eab0:	13a05000 	movne	r5, #0	; 0x0
  57eab4:	0a0000d8 	beq	57ee1c <_ZN9Character12canSeeTargetEP11LevelObject+0x4f8>
  57eab8:	e5d43734 	ldrb	r3, [r4, #1844]
  57eabc:	e3530000 	cmp	r3, #0	; 0x0
  57eac0:	0a000038 	beq	57eba8 <_ZN9Character12canSeeTargetEP11LevelObject+0x284>
  57eac4:	e3550000 	cmp	r5, #0	; 0x0
  57eac8:	ed8d8a17 	fsts	s16, [sp, #92]
  57eacc:	03a030ff 	moveq	r3, #255	; 0xff
  57ead0:	13e03000 	mvnne	r3, #0	; 0x0
  57ead4:	07cf3415 	bfieq	r3, r5, #8, #8
  57ead8:	ed9f8a92 	flds	s16, [pc, #584]
  57eadc:	07d73815 	bfieq	r3, r5, #16, #8
  57eae0:	ee182a10 	fmrs	r2, s16
  57eae4:	038334ff 	orreq	r3, r3, #-16777216	; 0xff000000
  57eae8:	e28d0060 	add	r0, sp, #96	; 0x60
  57eaec:	e28d1054 	add	r1, sp, #84	; 0x54
  57eaf0:	eddd7a30 	flds	s15, [sp, #192]
  57eaf4:	ed8d9a15 	fsts	s18, [sp, #84]
  57eaf8:	edcd7a18 	fsts	s15, [sp, #96]
  57eafc:	edcd8a16 	fsts	s17, [sp, #88]
  57eb00:	eddd7a31 	flds	s15, [sp, #196]
  57eb04:	edcd7a19 	fsts	s15, [sp, #100]
  57eb08:	eddd7a32 	flds	s15, [sp, #200]
  57eb0c:	edcd7a1a 	fsts	s15, [sp, #104]
  57eb10:	ebf8d20d 	bl	3b334c <_ZN9GS3DStuff8drawLineEN6glitch4core8vector3dIfEES3_fNS0_5video6SColorE>
  57eb14:	e1a01004 	mov	r1, r4
  57eb18:	e28d0048 	add	r0, sp, #72	; 0x48
  57eb1c:	eb0054a8 	bl	593dc4 <_ZNK9Character25getTargetLastKnowPositionEv>
  57eb20:	eddd7a12 	flds	s15, [sp, #72]
  57eb24:	ee777a88 	fadds	s15, s15, s16
  57eb28:	ed9d7a13 	flds	s14, [sp, #76]
  57eb2c:	e1a00004 	mov	r0, r4
  57eb30:	ee378a08 	fadds	s16, s14, s16
  57eb34:	edcd7a0f 	fsts	s15, [sp, #60]
  57eb38:	ed9d7a14 	flds	s14, [sp, #80]
  57eb3c:	eddf7a7f 	flds	s15, [pc, #508]
  57eb40:	ee777a27 	fadds	s15, s14, s15
  57eb44:	ed8d8a10 	fsts	s16, [sp, #64]
  57eb48:	edcd7a11 	fsts	s15, [sp, #68]
  57eb4c:	eb0054cc 	bl	593e84 <_ZNK9Character25hasTargetLastKnowPositionEv>
  57eb50:	e3001000 	movw	r1, #0	; 0x0
  57eb54:	e3a02f5a 	mov	r2, #360	; 0x168
  57eb58:	e3441248 	movt	r1, #16968	; 0x4248
  57eb5c:	e3500000 	cmp	r0, #0	; 0x0
  57eb60:	05cd00f2 	strbeq	r0, [sp, #242]
  57eb64:	13e03000 	mvnne	r3, #0	; 0x0
  57eb68:	03e03000 	mvneq	r3, #0	; 0x0
  57eb6c:	15cd30f3 	strbne	r3, [sp, #243]
  57eb70:	15cd30f0 	strbne	r3, [sp, #240]
  57eb74:	15cd30f1 	strbne	r3, [sp, #241]
  57eb78:	15cd30f2 	strbne	r3, [sp, #242]
  57eb7c:	05cd30f3 	strbeq	r3, [sp, #243]
  57eb80:	05cd30f0 	strbeq	r3, [sp, #240]
  57eb84:	e28d30f0 	add	r3, sp, #240	; 0xf0
  57eb88:	05cd00f1 	strbeq	r0, [sp, #241]
  57eb8c:	e28d003c 	add	r0, sp, #60	; 0x3c
  57eb90:	ebf8d0e9 	bl	3b2f3c <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  57eb94:	ea000003 	b	57eba8 <_ZN9Character12canSeeTargetEP11LevelObject+0x284>
  57eb98:	e5d636df 	ldrb	r3, [r6, #1759]
  57eb9c:	e3530000 	cmp	r3, #0	; 0x0
  57eba0:	0affff6f 	beq	57e964 <_ZN9Character12canSeeTargetEP11LevelObject+0x40>
  57eba4:	e3a05000 	mov	r5, #0	; 0x0
  57eba8:	e1a00005 	mov	r0, r5
  57ebac:	e28dd0fc 	add	sp, sp, #252	; 0xfc
  57ebb0:	ecbd8b04 	vldmia	sp!, {d8-d9}
  57ebb4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  57ebb8:	e5943884 	ldr	r3, [r4, #2180]
  57ebbc:	e3530000 	cmp	r3, #0	; 0x0
  57ebc0:	0affff73 	beq	57e994 <_ZN9Character12canSeeTargetEP11LevelObject+0x70>
  57ebc4:	e30038b8 	movw	r3, #2232	; 0x8b8
  57ebc8:	e3a00c01 	mov	r0, #256	; 0x100
  57ebcc:	e3a01000 	mov	r1, #0	; 0x0
  57ebd0:	e18480d3 	ldrd	r8, [r4, r3]
  57ebd4:	e0082000 	and	r2, r8, r0
  57ebd8:	e0093001 	and	r3, r9, r1
  57ebdc:	e3520c01 	cmp	r2, #256	; 0x100
  57ebe0:	1affff6b 	bne	57e994 <_ZN9Character12canSeeTargetEP11LevelObject+0x70>
  57ebe4:	e3530000 	cmp	r3, #0	; 0x0
  57ebe8:	1affff69 	bne	57e994 <_ZN9Character12canSeeTargetEP11LevelObject+0x70>
  57ebec:	e5943000 	ldr	r3, [r4]
  57ebf0:	e1a00004 	mov	r0, r4
  57ebf4:	e1a0e00f 	mov	lr, pc
  57ebf8:	e593f140 	ldr	pc, [r3, #320]
  57ebfc:	e1a03000 	mov	r3, r0
  57ec00:	e1a01000 	mov	r1, r0
  57ec04:	e28d00a8 	add	r0, sp, #168	; 0xa8
  57ec08:	e5933000 	ldr	r3, [r3]
  57ec0c:	e1a0e00f 	mov	lr, pc
  57ec10:	e593f06c 	ldr	pc, [r3, #108]
  57ec14:	ed9d7a2a 	flds	s14, [sp, #168]
  57ec18:	eddd7a2c 	flds	s15, [sp, #176]
  57ec1c:	ed8d7a30 	fsts	s14, [sp, #192]
  57ec20:	edcd7a32 	fsts	s15, [sp, #200]
  57ec24:	ed9d7a2b 	flds	s14, [sp, #172]
  57ec28:	ed8d7a31 	fsts	s14, [sp, #196]
  57ec2c:	eaffff61 	b	57e9b8 <_ZN9Character12canSeeTargetEP11LevelObject+0x94>
  57ec30:	e5943884 	ldr	r3, [r4, #2180]
  57ec34:	e3530000 	cmp	r3, #0	; 0x0
  57ec38:	0affff7b 	beq	57ea2c <_ZN9Character12canSeeTargetEP11LevelObject+0x108>
  57ec3c:	e30038b8 	movw	r3, #2232	; 0x8b8
  57ec40:	e3a02c01 	mov	r2, #256	; 0x100
  57ec44:	e18400d3 	ldrd	r0, [r4, r3]
  57ec48:	e3a03000 	mov	r3, #0	; 0x0
  57ec4c:	e0008002 	and	r8, r0, r2
  57ec50:	e0019003 	and	r9, r1, r3
  57ec54:	e3580c01 	cmp	r8, #256	; 0x100
  57ec58:	1affff73 	bne	57ea2c <_ZN9Character12canSeeTargetEP11LevelObject+0x108>
  57ec5c:	e3590000 	cmp	r9, #0	; 0x0
  57ec60:	1affff71 	bne	57ea2c <_ZN9Character12canSeeTargetEP11LevelObject+0x108>
  57ec64:	e5943000 	ldr	r3, [r4]
  57ec68:	e1a00004 	mov	r0, r4
  57ec6c:	e1a0e00f 	mov	lr, pc
  57ec70:	e593f140 	ldr	pc, [r3, #320]
  57ec74:	eddd7a30 	flds	s15, [sp, #192]
  57ec78:	ee797a67 	fsubs	s15, s18, s15
  57ec7c:	ed9d7a31 	flds	s14, [sp, #196]
  57ec80:	e1a03009 	mov	r3, r9
  57ec84:	e28d10c0 	add	r1, sp, #192	; 0xc0
  57ec88:	e28d206c 	add	r2, sp, #108	; 0x6c
  57ec8c:	e3a0c001 	mov	ip, #1	; 0x1
  57ec90:	e58d9000 	str	r9, [sp]
  57ec94:	e58dc008 	str	ip, [sp, #8]
  57ec98:	e28dc0f4 	add	ip, sp, #244	; 0xf4
  57ec9c:	e58d9004 	str	r9, [sp, #4]
  57eca0:	e58dc014 	str	ip, [sp, #20]
  57eca4:	e58d900c 	str	r9, [sp, #12]
  57eca8:	e58d9010 	str	r9, [sp, #16]
  57ecac:	e58d9018 	str	r9, [sp, #24]
  57ecb0:	ee387ac7 	fsubs	s14, s17, s14
  57ecb4:	edcd7a1b 	fsts	s15, [sp, #108]
  57ecb8:	eddd7a32 	flds	s15, [sp, #200]
  57ecbc:	ee787a67 	fsubs	s15, s16, s15
  57ecc0:	ed8d7a1c 	fsts	s14, [sp, #112]
  57ecc4:	edcd7a1d 	fsts	s15, [sp, #116]
  57ecc8:	ebf93741 	bl	3cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>
  57eccc:	eaffff6e 	b	57ea8c <_ZN9Character12canSeeTargetEP11LevelObject+0x168>
  57ecd0:	e5963000 	ldr	r3, [r6]
  57ecd4:	e1a00006 	mov	r0, r6
  57ecd8:	e1a0e00f 	mov	lr, pc
  57ecdc:	e593f140 	ldr	pc, [r3, #320]
  57ece0:	e3500000 	cmp	r0, #0	; 0x0
  57ece4:	0a000053 	beq	57ee38 <_ZN9Character12canSeeTargetEP11LevelObject+0x514>
  57ece8:	e5963000 	ldr	r3, [r6]
  57ecec:	e1a00006 	mov	r0, r6
  57ecf0:	e1a0e00f 	mov	lr, pc
  57ecf4:	e593f140 	ldr	pc, [r3, #320]
  57ecf8:	e1a06000 	mov	r6, r0
  57ecfc:	e1a01000 	mov	r1, r0
  57ed00:	e28d0090 	add	r0, sp, #144	; 0x90
  57ed04:	e5963000 	ldr	r3, [r6]
  57ed08:	e1a0e00f 	mov	lr, pc
  57ed0c:	e593f06c 	ldr	pc, [r3, #108]
  57ed10:	eddf7a0a 	flds	s15, [pc, #40]
  57ed14:	ed9d8a26 	flds	s16, [sp, #152]
  57ed18:	ed9d9a24 	flds	s18, [sp, #144]
  57ed1c:	eddd8a25 	flds	s17, [sp, #148]
  57ed20:	ee388a27 	fadds	s16, s16, s15
  57ed24:	eaffff3a 	b	57ea14 <_ZN9Character12canSeeTargetEP11LevelObject+0xf0>
  57ed28:	00000000 	.word	0x00000000
  57ed2c:	00906b68 	.word	0x00906b68
  57ed30:	00003650 	.word	0x00003650
  57ed34:	00002ee4 	.word	0x00002ee4
  57ed38:	007ab170 	.word	0x007ab170
  57ed3c:	00003748 	.word	0x00003748
  57ed40:	42480000 	.word	0x42480000
  57ed44:	49742400 	.word	0x49742400
  57ed48:	49f42400 	.word	0x49f42400
  57ed4c:	4a742400 	.word	0x4a742400
  57ed50:	ebf845df 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  57ed54:	e51f202c 	ldr	r2, [pc, #-44]	; 57ed30 <_ZN9Character12canSeeTargetEP11LevelObject+0x40c>
  57ed58:	e59438d0 	ldr	r3, [r4, #2256]
  57ed5c:	e7952002 	ldr	r2, [r5, r2]
  57ed60:	e7d23003 	ldrb	r3, [r2, r3]
  57ed64:	e3530000 	cmp	r3, #0	; 0x0
  57ed68:	0affff01 	beq	57e974 <_ZN9Character12canSeeTargetEP11LevelObject+0x50>
  57ed6c:	e1a01007 	mov	r1, r7
  57ed70:	e594000c 	ldr	r0, [r4, #12]
  57ed74:	eb017bd9 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  57ed78:	e2507000 	subs	r7, r0, #0	; 0x0
  57ed7c:	0afffefc 	beq	57e974 <_ZN9Character12canSeeTargetEP11LevelObject+0x50>
  57ed80:	e51f9054 	ldr	r9, [pc, #-84]	; 57ed34 <_ZN9Character12canSeeTargetEP11LevelObject+0x410>
  57ed84:	e3a0a002 	mov	sl, #2	; 0x2
  57ed88:	e51f3058 	ldr	r3, [pc, #-88]	; 57ed38 <_ZN9Character12canSeeTargetEP11LevelObject+0x414>
  57ed8c:	e3a0b000 	mov	fp, #0	; 0x0
  57ed90:	e58d6028 	str	r6, [sp, #40]
  57ed94:	e1a06005 	mov	r6, r5
  57ed98:	e08f3003 	add	r3, pc, r3
  57ed9c:	e28d10e4 	add	r1, sp, #228	; 0xe4
  57eda0:	e58d302c 	str	r3, [sp, #44]
  57eda4:	e28d30d8 	add	r3, sp, #216	; 0xd8
  57eda8:	e58d1030 	str	r1, [sp, #48]
  57edac:	e58d3034 	str	r3, [sp, #52]
  57edb0:	e1540007 	cmp	r4, r7
  57edb4:	0a000012 	beq	57ee04 <_ZN9Character12canSeeTargetEP11LevelObject+0x4e0>
  57edb8:	e597304c 	ldr	r3, [r7, #76]
  57edbc:	e1c301d8 	ldrd	r0, [r3, #24]
  57edc0:	e000200a 	and	r2, r0, sl
  57edc4:	e001300b 	and	r3, r1, fp
  57edc8:	e1920003 	orrs	r0, r2, r3
  57edcc:	0a00000c 	beq	57ee04 <_ZN9Character12canSeeTargetEP11LevelObject+0x4e0>
  57edd0:	e7965009 	ldr	r5, [r6, r9]
  57edd4:	e5950000 	ldr	r0, [r5]
  57edd8:	e3500000 	cmp	r0, #0	; 0x0
  57eddc:	0a000024 	beq	57ee74 <_ZN9Character12canSeeTargetEP11LevelObject+0x550>
  57ede0:	e59718d0 	ldr	r1, [r7, #2256]
  57ede4:	e59428d0 	ldr	r2, [r4, #2256]
  57ede8:	ebfc2ccc 	bl	48a120 <_ZN15FactionsManager10isFriendlyEii>
  57edec:	e3500000 	cmp	r0, #0	; 0x0
  57edf0:	0a000003 	beq	57ee04 <_ZN9Character12canSeeTargetEP11LevelObject+0x4e0>
  57edf4:	e5978960 	ldr	r8, [r7, #2400]
  57edf8:	e59d1028 	ldr	r1, [sp, #40]
  57edfc:	e1510008 	cmp	r1, r8
  57ee00:	0a000027 	beq	57eea4 <_ZN9Character12canSeeTargetEP11LevelObject+0x580>
  57ee04:	e5977014 	ldr	r7, [r7, #20]
  57ee08:	e3570000 	cmp	r7, #0	; 0x0
  57ee0c:	1affffe7 	bne	57edb0 <_ZN9Character12canSeeTargetEP11LevelObject+0x48c>
  57ee10:	e1a05006 	mov	r5, r6
  57ee14:	e59d6028 	ldr	r6, [sp, #40]
  57ee18:	eafffed5 	b	57e974 <_ZN9Character12canSeeTargetEP11LevelObject+0x50>
  57ee1c:	e51f30e8 	ldr	r3, [pc, #-232]	; 57ed3c <_ZN9Character12canSeeTargetEP11LevelObject+0x418>
  57ee20:	e7953003 	ldr	r3, [r5, r3]
  57ee24:	e5933000 	ldr	r3, [r3]
  57ee28:	e1530006 	cmp	r3, r6
  57ee2c:	0a00000a 	beq	57ee5c <_ZN9Character12canSeeTargetEP11LevelObject+0x538>
  57ee30:	e3a05001 	mov	r5, #1	; 0x1
  57ee34:	eaffff1f 	b	57eab8 <_ZN9Character12canSeeTargetEP11LevelObject+0x194>
  57ee38:	e28d0084 	add	r0, sp, #132	; 0x84
  57ee3c:	e596143c 	ldr	r1, [r6, #1084]
  57ee40:	eb0466a6 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  57ee44:	ed5f7a43 	flds	s15, [pc, #-268]
  57ee48:	ed9d8a23 	flds	s16, [sp, #140]
  57ee4c:	ed9d9a21 	flds	s18, [sp, #132]
  57ee50:	eddd8a22 	flds	s17, [sp, #136]
  57ee54:	ee388a27 	fadds	s16, s16, s15
  57ee58:	eafffeed 	b	57ea14 <_ZN9Character12canSeeTargetEP11LevelObject+0xf0>
  57ee5c:	e5d63b6e 	ldrb	r3, [r6, #2926]
  57ee60:	e3530000 	cmp	r3, #0	; 0x0
  57ee64:	0afffff1 	beq	57ee30 <_ZN9Character12canSeeTargetEP11LevelObject+0x50c>
  57ee68:	e3a05001 	mov	r5, #1	; 0x1
  57ee6c:	e5c65b6f 	strb	r5, [r6, #2927]
  57ee70:	eaffff10 	b	57eab8 <_ZN9Character12canSeeTargetEP11LevelObject+0x194>
  57ee74:	e3a00001 	mov	r0, #1	; 0x1
  57ee78:	e59d102c 	ldr	r1, [sp, #44]
  57ee7c:	e3a02036 	mov	r2, #54	; 0x36
  57ee80:	e1a03000 	mov	r3, r0
  57ee84:	ebf83508 	bl	38c2ac <_Z11CustomAllocjPKcii>
  57ee88:	e1a08000 	mov	r8, r0
  57ee8c:	ebfc2ba5 	bl	489d28 <_ZN15FactionsManagerC1Ev>
  57ee90:	e1a00008 	mov	r0, r8
  57ee94:	e5858000 	str	r8, [r5]
  57ee98:	ebfc2ba5 	bl	489d34 <_ZN15FactionsManager4initEv>
  57ee9c:	e5950000 	ldr	r0, [r5]
  57eea0:	eaffffce 	b	57ede0 <_ZN9Character12canSeeTargetEP11LevelObject+0x4bc>
  57eea4:	e5d736de 	ldrb	r3, [r7, #1758]
  57eea8:	e3530000 	cmp	r3, #0	; 0x0
  57eeac:	0affffd4 	beq	57ee04 <_ZN9Character12canSeeTargetEP11LevelObject+0x4e0>
  57eeb0:	e59d0030 	ldr	r0, [sp, #48]
  57eeb4:	e1a01007 	mov	r1, r7
  57eeb8:	e5973000 	ldr	r3, [r7]
  57eebc:	e1a0e00f 	mov	lr, pc
  57eec0:	e593f06c 	ldr	pc, [r3, #108]
  57eec4:	e5943000 	ldr	r3, [r4]
  57eec8:	e59d0034 	ldr	r0, [sp, #52]
  57eecc:	e1a01004 	mov	r1, r4
  57eed0:	e1a0e00f 	mov	lr, pc
  57eed4:	e593f06c 	ldr	pc, [r3, #108]
  57eed8:	e59d0030 	ldr	r0, [sp, #48]
  57eedc:	e59d1034 	ldr	r1, [sp, #52]
  57eee0:	ebf9d7ba 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  57eee4:	e5943884 	ldr	r3, [r4, #2180]
  57eee8:	e3530000 	cmp	r3, #0	; 0x0
  57eeec:	ee070a10 	fmsr	s14, r0
  57eef0:	0a000013 	beq	57ef44 <_ZN9Character12canSeeTargetEP11LevelObject+0x620>
  57eef4:	e30038b8 	movw	r3, #2232	; 0x8b8
  57eef8:	e18400d3 	ldrd	r0, [r4, r3]
  57eefc:	e1cd02f0 	strd	r0, [sp, #32]
  57ef00:	e3a00c01 	mov	r0, #256	; 0x100
  57ef04:	e1cd22d0 	ldrd	r2, [sp, #32]
  57ef08:	e3a01000 	mov	r1, #0	; 0x0
  57ef0c:	e0022000 	and	r2, r2, r0
  57ef10:	e0033001 	and	r3, r3, r1
  57ef14:	e3520c01 	cmp	r2, #256	; 0x100
  57ef18:	0a00001d 	beq	57ef94 <_ZN9Character12canSeeTargetEP11LevelObject+0x670>
  57ef1c:	e30038b8 	movw	r3, #2232	; 0x8b8
  57ef20:	e18400d3 	ldrd	r0, [r4, r3]
  57ef24:	e1cd02f0 	strd	r0, [sp, #32]
  57ef28:	e3a00c01 	mov	r0, #256	; 0x100
  57ef2c:	e1cd22d0 	ldrd	r2, [sp, #32]
  57ef30:	e3a01000 	mov	r1, #0	; 0x0
  57ef34:	e0022000 	and	r2, r2, r0
  57ef38:	e0033001 	and	r3, r3, r1
  57ef3c:	e3520c01 	cmp	r2, #256	; 0x100
  57ef40:	0a00000f 	beq	57ef84 <_ZN9Character12canSeeTargetEP11LevelObject+0x660>
  57ef44:	ed5f7a82 	flds	s15, [pc, #-520]
  57ef48:	eef47ac7 	fcmpes	s15, s14
  57ef4c:	eef1fa10 	fmstat
  57ef50:	baffffab 	blt	57ee04 <_ZN9Character12canSeeTargetEP11LevelObject+0x4e0>
  57ef54:	e1a05006 	mov	r5, r6
  57ef58:	e59d6028 	ldr	r6, [sp, #40]
  57ef5c:	e28d70cc 	add	r7, sp, #204	; 0xcc
  57ef60:	e5983000 	ldr	r3, [r8]
  57ef64:	e1a00007 	mov	r0, r7
  57ef68:	e1a01006 	mov	r1, r6
  57ef6c:	e1a0e00f 	mov	lr, pc
  57ef70:	e593f06c 	ldr	pc, [r3, #108]
  57ef74:	e1a00004 	mov	r0, r4
  57ef78:	e1a01007 	mov	r1, r7
  57ef7c:	eb005384 	bl	593d94 <_ZN9Character25setTargetLastKnowPositionEN6glitch4core8vector3dIfEE>
  57ef80:	eafffe7b 	b	57e974 <_ZN9Character12canSeeTargetEP11LevelObject+0x50>
  57ef84:	e3530000 	cmp	r3, #0	; 0x0
  57ef88:	1affffed 	bne	57ef44 <_ZN9Character12canSeeTargetEP11LevelObject+0x620>
  57ef8c:	ed5f7a93 	flds	s15, [pc, #-588]
  57ef90:	eaffffec 	b	57ef48 <_ZN9Character12canSeeTargetEP11LevelObject+0x624>
  57ef94:	e3530000 	cmp	r3, #0	; 0x0
  57ef98:	1affffdf 	bne	57ef1c <_ZN9Character12canSeeTargetEP11LevelObject+0x5f8>
  57ef9c:	ed5f7a96 	flds	s15, [pc, #-600]
  57efa0:	eaffffe8 	b	57ef48 <_ZN9Character12canSeeTargetEP11LevelObject+0x624>

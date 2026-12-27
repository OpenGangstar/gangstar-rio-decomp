/* _ZN11Application11LoadProfileEPKc
 * Application::LoadProfile(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32972
 * Address: 0x003926fc  Size: 0xb20
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 32972
 * Status: analysis listing
 */

003926fc <_ZN11Application11LoadProfileEPKc>:
  3926fc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  392700:	e24dde53 	sub	sp, sp, #1328	; 0x530
  392704:	e24dd004 	sub	sp, sp, #4	; 0x4
  392708:	e59f2ab0 	ldr	r2, [pc, #2736]	; 3931c0 <_ZN11Application11LoadProfileEPKc+0xac4>
  39270c:	e59fcab0 	ldr	ip, [pc, #2736]	; 3931c4 <_ZN11Application11LoadProfileEPKc+0xac8>
  392710:	e28dec01 	add	lr, sp, #256	; 0x100
  392714:	e08f2002 	add	r2, pc, r2
  392718:	e58d2038 	str	r2, [sp, #56]
  39271c:	e58de050 	str	lr, [sp, #80]
  392720:	e1a02001 	mov	r2, r1
  392724:	e59de038 	ldr	lr, [sp, #56]
  392728:	e1a04001 	mov	r4, r1
  39272c:	e3073abc 	movw	r3, #31420	; 0x7abc
  392730:	e58dc054 	str	ip, [sp, #84]
  392734:	e3403001 	movt	r3, #1	; 0x1
  392738:	e79e100c 	ldr	r1, [lr, ip]
  39273c:	e5911000 	ldr	r1, [r1]
  392740:	e58d152c 	str	r1, [sp, #1324]
  392744:	e7903003 	ldr	r3, [r0, r3]
  392748:	e59d1050 	ldr	r1, [sp, #80]
  39274c:	e593302c 	ldr	r3, [r3, #44]
  392750:	e2410008 	sub	r0, r1, #8	; 0x8
  392754:	e1a01003 	mov	r1, r3
  392758:	e5933000 	ldr	r3, [r3]
  39275c:	e1a0e00f 	mov	lr, pc
  392760:	e593f00c 	ldr	pc, [r3, #12]
  392764:	e59db0f8 	ldr	fp, [sp, #248]
  392768:	e35b0000 	cmp	fp, #0	; 0x0
  39276c:	0a000261 	beq	3930f8 <_ZN11Application11LoadProfileEPKc+0x9fc>
  392770:	eb06d263 	bl	547104 <_Z27AndroidGetPhoneManufacturerv>
  392774:	e59d3050 	ldr	r3, [sp, #80]
  392778:	e28d4e13 	add	r4, sp, #304	; 0x130
  39277c:	e2442008 	sub	r2, r4, #8	; 0x8
  392780:	e1a01000 	mov	r1, r0
  392784:	e243000c 	sub	r0, r3, #12	; 0xc
  392788:	eb237063 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  39278c:	e28dc0f0 	add	ip, sp, #240	; 0xf0
  392790:	e58dc044 	str	ip, [sp, #68]
  392794:	eb06d1f8 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  392798:	e244200c 	sub	r2, r4, #12	; 0xc
  39279c:	e28dee12 	add	lr, sp, #288	; 0x120
  3927a0:	e58de03c 	str	lr, [sp, #60]
  3927a4:	e1a01000 	mov	r1, r0
  3927a8:	e59d0044 	ldr	r0, [sp, #68]
  3927ac:	eb23705a 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  3927b0:	eb06d222 	bl	547040 <_Z18AndroidGetDeviceFWv>
  3927b4:	e59d3044 	ldr	r3, [sp, #68]
  3927b8:	e59d203c 	ldr	r2, [sp, #60]
  3927bc:	e1a01000 	mov	r1, r0
  3927c0:	e2430004 	sub	r0, r3, #4	; 0x4
  3927c4:	eb237054 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  3927c8:	e59f09f8 	ldr	r0, [pc, #2552]	; 3931c8 <_ZN11Application11LoadProfileEPKc+0xacc>
  3927cc:	e59d10f4 	ldr	r1, [sp, #244]
  3927d0:	e08f0000 	add	r0, pc, r0
  3927d4:	eb15c9cb 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3927d8:	e59f09ec 	ldr	r0, [pc, #2540]	; 3931cc <_ZN11Application11LoadProfileEPKc+0xad0>
  3927dc:	e59d10f0 	ldr	r1, [sp, #240]
  3927e0:	e08f0000 	add	r0, pc, r0
  3927e4:	eb15c9c7 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3927e8:	e59f09e0 	ldr	r0, [pc, #2528]	; 3931d0 <_ZN11Application11LoadProfileEPKc+0xad4>
  3927ec:	e59d10ec 	ldr	r1, [sp, #236]
  3927f0:	e08f0000 	add	r0, pc, r0
  3927f4:	eb15c9c3 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3927f8:	e3a0105f 	mov	r1, #95	; 0x5f
  3927fc:	e3a02020 	mov	r2, #32	; 0x20
  392800:	e59d00f4 	ldr	r0, [sp, #244]
  392804:	ebfff421 	bl	38f890 <_Z11ReplaceCharPccc>
  392808:	e3a0105f 	mov	r1, #95	; 0x5f
  39280c:	e3a02020 	mov	r2, #32	; 0x20
  392810:	e59d00f0 	ldr	r0, [sp, #240]
  392814:	ebfff41d 	bl	38f890 <_Z11ReplaceCharPccc>
  392818:	e59d00ec 	ldr	r0, [sp, #236]
  39281c:	e3a0105f 	mov	r1, #95	; 0x5f
  392820:	e3a02020 	mov	r2, #32	; 0x20
  392824:	ebfff419 	bl	38f890 <_Z11ReplaceCharPccc>
  392828:	e59d30f8 	ldr	r3, [sp, #248]
  39282c:	e3530000 	cmp	r3, #0	; 0x0
  392830:	0a00021a 	beq	3930a0 <_ZN11Application11LoadProfileEPKc+0x9a4>
  392834:	e1a00003 	mov	r0, r3
  392838:	e5933000 	ldr	r3, [r3]
  39283c:	e1a0e00f 	mov	lr, pc
  392840:	e593f020 	ldr	pc, [r3, #32]
  392844:	e59f3988 	ldr	r3, [pc, #2440]	; 3931d4 <_ZN11Application11LoadProfileEPKc+0xad8>
  392848:	e59fe988 	ldr	lr, [pc, #2440]	; 3931d8 <_ZN11Application11LoadProfileEPKc+0xadc>
  39284c:	e3a05000 	mov	r5, #0	; 0x0
  392850:	e08f3003 	add	r3, pc, r3
  392854:	e58d3058 	str	r3, [sp, #88]
  392858:	e59f397c 	ldr	r3, [pc, #2428]	; 3931dc <_ZN11Application11LoadProfileEPKc+0xae0>
  39285c:	e28dce13 	add	ip, sp, #304	; 0x130
  392860:	e24cc004 	sub	ip, ip, #4	; 0x4
  392864:	e1a04005 	mov	r4, r5
  392868:	e08f3003 	add	r3, pc, r3
  39286c:	e58d305c 	str	r3, [sp, #92]
  392870:	e59f3968 	ldr	r3, [pc, #2408]	; 3931e0 <_ZN11Application11LoadProfileEPKc+0xae4>
  392874:	e1a07005 	mov	r7, r5
  392878:	e58dc034 	str	ip, [sp, #52]
  39287c:	e08f3003 	add	r3, pc, r3
  392880:	e58d3060 	str	r3, [sp, #96]
  392884:	e59f3958 	ldr	r3, [pc, #2392]	; 3931e4 <_ZN11Application11LoadProfileEPKc+0xae8>
  392888:	e58d5030 	str	r5, [sp, #48]
  39288c:	e08f3003 	add	r3, pc, r3
  392890:	e58d304c 	str	r3, [sp, #76]
  392894:	e59d30f8 	ldr	r3, [sp, #248]
  392898:	e58de064 	str	lr, [sp, #100]
  39289c:	e3530000 	cmp	r3, #0	; 0x0
  3928a0:	e58d0048 	str	r0, [sp, #72]
  3928a4:	0a0000e9 	beq	392c50 <_ZN11Application11LoadProfileEPKc+0x554>
  3928a8:	e1a00003 	mov	r0, r3
  3928ac:	e59d1034 	ldr	r1, [sp, #52]
  3928b0:	e5933000 	ldr	r3, [r3]
  3928b4:	e3a02080 	mov	r2, #128	; 0x80
  3928b8:	e1a0e00f 	mov	lr, pc
  3928bc:	e593f00c 	ldr	pc, [r3, #12]
  3928c0:	e3500000 	cmp	r0, #0	; 0x0
  3928c4:	1a000068 	bne	392a6c <_ZN11Application11LoadProfileEPKc+0x370>
  3928c8:	e28d80e0 	add	r8, sp, #224	; 0xe0
  3928cc:	e28da0d0 	add	sl, sp, #208	; 0xd0
  3928d0:	e28d70c0 	add	r7, sp, #192	; 0xc0
  3928d4:	e1a06005 	mov	r6, r5
  3928d8:	e2488008 	sub	r8, r8, #8	; 0x8
  3928dc:	e24aa004 	sub	sl, sl, #4	; 0x4
  3928e0:	e247700c 	sub	r7, r7, #12	; 0xc
  3928e4:	e3a0b000 	mov	fp, #0	; 0x0
  3928e8:	e28d90c0 	add	r9, sp, #192	; 0xc0
  3928ec:	e89a0007 	ldm	sl, {r0, r1, r2}
  3928f0:	e1a0e00d 	mov	lr, sp
  3928f4:	e28d300c 	add	r3, sp, #12	; 0xc
  3928f8:	e28dc018 	add	ip, sp, #24	; 0x18
  3928fc:	e28d5e11 	add	r5, sp, #272	; 0x110
  392900:	e88e0007 	stm	lr, {r0, r1, r2}
  392904:	e8990007 	ldm	r9, {r0, r1, r2}
  392908:	e8830007 	stm	r3, {r0, r1, r2}
  39290c:	e8970007 	ldm	r7, {r0, r1, r2}
  392910:	e88c0007 	stm	ip, {r0, r1, r2}
  392914:	eddd7a3a 	flds	s15, [sp, #232]
  392918:	e28d0070 	add	r0, sp, #112	; 0x70
  39291c:	edcd7a09 	fsts	s15, [sp, #36]
  392920:	e2400008 	sub	r0, r0, #8	; 0x8
  392924:	e898000e 	ldm	r8, {r1, r2, r3}
  392928:	ebffed61 	bl	38deb4 <_ZN6MyMath24ComputeColorOffsetMatrixENS_6Vect3DES0_S0_S0_f>
  39292c:	e59d2038 	ldr	r2, [sp, #56]
  392930:	e59d00ec 	ldr	r0, [sp, #236]
  392934:	e2451008 	sub	r1, r5, #8	; 0x8
  392938:	e59f38a8 	ldr	r3, [pc, #2216]	; 3931e8 <_ZN11Application11LoadProfileEPKc+0xaec>
  39293c:	eddd7a1a 	flds	s15, [sp, #104]
  392940:	e240000c 	sub	r0, r0, #12	; 0xc
  392944:	e7923003 	ldr	r3, [r2, r3]
  392948:	edc37a00 	fsts	s15, [r3]
  39294c:	eddd7a1b 	flds	s15, [sp, #108]
  392950:	edc37a01 	fsts	s15, [r3, #4]
  392954:	eddd7a1c 	flds	s15, [sp, #112]
  392958:	edc37a02 	fsts	s15, [r3, #8]
  39295c:	eddd7a1d 	flds	s15, [sp, #116]
  392960:	edc37a03 	fsts	s15, [r3, #12]
  392964:	eddd7a1e 	flds	s15, [sp, #120]
  392968:	edc37a04 	fsts	s15, [r3, #16]
  39296c:	eddd7a1f 	flds	s15, [sp, #124]
  392970:	edc37a05 	fsts	s15, [r3, #20]
  392974:	eddd7a20 	flds	s15, [sp, #128]
  392978:	edc37a06 	fsts	s15, [r3, #24]
  39297c:	eddd7a21 	flds	s15, [sp, #132]
  392980:	edc37a07 	fsts	s15, [r3, #28]
  392984:	eddd7a22 	flds	s15, [sp, #136]
  392988:	edc37a08 	fsts	s15, [r3, #32]
  39298c:	eddd7a23 	flds	s15, [sp, #140]
  392990:	edc37a09 	fsts	s15, [r3, #36]
  392994:	eddd7a24 	flds	s15, [sp, #144]
  392998:	edc37a0a 	fsts	s15, [r3, #40]
  39299c:	eddd7a25 	flds	s15, [sp, #148]
  3929a0:	edc37a0b 	fsts	s15, [r3, #44]
  3929a4:	eddd7a26 	flds	s15, [sp, #152]
  3929a8:	edc37a0c 	fsts	s15, [r3, #48]
  3929ac:	eddd7a27 	flds	s15, [sp, #156]
  3929b0:	edc37a0d 	fsts	s15, [r3, #52]
  3929b4:	eddd7a28 	flds	s15, [sp, #160]
  3929b8:	edc37a0e 	fsts	s15, [r3, #56]
  3929bc:	eddd7a29 	flds	s15, [sp, #164]
  3929c0:	edc37a0f 	fsts	s15, [r3, #60]
  3929c4:	eb236d6b 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3929c8:	e59d00f0 	ldr	r0, [sp, #240]
  3929cc:	e245100c 	sub	r1, r5, #12	; 0xc
  3929d0:	e240000c 	sub	r0, r0, #12	; 0xc
  3929d4:	eb236d67 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3929d8:	e59d00f4 	ldr	r0, [sp, #244]
  3929dc:	e59d1050 	ldr	r1, [sp, #80]
  3929e0:	e240000c 	sub	r0, r0, #12	; 0xc
  3929e4:	eb236d63 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  3929e8:	e1560004 	cmp	r6, r4
  3929ec:	0a00000b 	beq	392a20 <_ZN11Application11LoadProfileEPKc+0x324>
  3929f0:	e59d3050 	ldr	r3, [sp, #80]
  3929f4:	e1a05006 	mov	r5, r6
  3929f8:	e59dc038 	ldr	ip, [sp, #56]
  3929fc:	e243a004 	sub	sl, r3, #4	; 0x4
  392a00:	e59f37e4 	ldr	r3, [pc, #2020]	; 3931ec <_ZN11Application11LoadProfileEPKc+0xaf0>
  392a04:	e79c8003 	ldr	r8, [ip, r3]
  392a08:	e4957004 	ldr	r7, [r5], #4
  392a0c:	e247700c 	sub	r7, r7, #12	; 0xc
  392a10:	e1570008 	cmp	r7, r8
  392a14:	1a0001d4 	bne	39316c <_ZN11Application11LoadProfileEPKc+0xa70>
  392a18:	e1540005 	cmp	r4, r5
  392a1c:	1afffff9 	bne	392a08 <_ZN11Application11LoadProfileEPKc+0x30c>
  392a20:	e3560000 	cmp	r6, #0	; 0x0
  392a24:	0a000001 	beq	392a30 <_ZN11Application11LoadProfileEPKc+0x334>
  392a28:	e1a00006 	mov	r0, r6
  392a2c:	ebffe70c 	bl	38c664 <_ZdlPv>
  392a30:	e59d00f8 	ldr	r0, [sp, #248]
  392a34:	e3500000 	cmp	r0, #0	; 0x0
  392a38:	0a000000 	beq	392a40 <_ZN11Application11LoadProfileEPKc+0x344>
  392a3c:	ebffdae6 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  392a40:	e59d2038 	ldr	r2, [sp, #56]
  392a44:	e1a0000b 	mov	r0, fp
  392a48:	e59d1054 	ldr	r1, [sp, #84]
  392a4c:	e7923001 	ldr	r3, [r2, r1]
  392a50:	e59d252c 	ldr	r2, [sp, #1324]
  392a54:	e5933000 	ldr	r3, [r3]
  392a58:	e1520003 	cmp	r2, r3
  392a5c:	1a0001d6 	bne	3931bc <_ZN11Application11LoadProfileEPKc+0xac0>
  392a60:	e28ddf4d 	add	sp, sp, #308	; 0x134
  392a64:	e28ddb01 	add	sp, sp, #1024	; 0x400
  392a68:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  392a6c:	e59de048 	ldr	lr, [sp, #72]
  392a70:	e15e0007 	cmp	lr, r7
  392a74:	9affff93 	bls	3928c8 <_ZN11Application11LoadProfileEPKc+0x1cc>
  392a78:	e59d0034 	ldr	r0, [sp, #52]
  392a7c:	e59d104c 	ldr	r1, [sp, #76]
  392a80:	ebff7a1d 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  392a84:	e2502000 	subs	r2, r0, #0	; 0x0
  392a88:	03a02080 	moveq	r2, #128	; 0x80
  392a8c:	159d1034 	ldrne	r1, [sp, #52]
  392a90:	12822002 	addne	r2, r2, #2	; 0x2
  392a94:	10612002 	rsbne	r2, r1, r2
  392a98:	e59d30f8 	ldr	r3, [sp, #248]
  392a9c:	e0877002 	add	r7, r7, r2
  392aa0:	e3530000 	cmp	r3, #0	; 0x0
  392aa4:	0a000140 	beq	392fac <_ZN11Application11LoadProfileEPKc+0x8b0>
  392aa8:	e1a00003 	mov	r0, r3
  392aac:	e1a01007 	mov	r1, r7
  392ab0:	e3a02000 	mov	r2, #0	; 0x0
  392ab4:	e5933000 	ldr	r3, [r3]
  392ab8:	e1a0e00f 	mov	lr, pc
  392abc:	e593f018 	ldr	pc, [r3, #24]
  392ac0:	e59d3044 	ldr	r3, [sp, #68]
  392ac4:	e59dc03c 	ldr	ip, [sp, #60]
  392ac8:	e1a0b005 	mov	fp, r5
  392acc:	e59f171c 	ldr	r1, [pc, #1820]	; 3931f0 <_ZN11Application11LoadProfileEPKc+0xaf4>
  392ad0:	e243600c 	sub	r6, r3, #12	; 0xc
  392ad4:	e24c2004 	sub	r2, ip, #4	; 0x4
  392ad8:	e1a00006 	mov	r0, r6
  392adc:	e08f1001 	add	r1, pc, r1
  392ae0:	eb236f8d 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  392ae4:	e28d00b0 	add	r0, sp, #176	; 0xb0
  392ae8:	e1a02006 	mov	r2, r6
  392aec:	e3a03001 	mov	r3, #1	; 0x1
  392af0:	e2400008 	sub	r0, r0, #8	; 0x8
  392af4:	e59d1034 	ldr	r1, [sp, #52]
  392af8:	ebfff257 	bl	38f45c <_Z9GetTokensPKcSsb>
  392afc:	e59d90a8 	ldr	r9, [sp, #168]
  392b00:	e59da0ac 	ldr	sl, [sp, #172]
  392b04:	e59de030 	ldr	lr, [sp, #48]
  392b08:	e1a08009 	mov	r8, r9
  392b0c:	e069600a 	rsb	r6, r9, sl
  392b10:	e065300e 	rsb	r3, r5, lr
  392b14:	e1a06146 	asr	r6, r6, #2
  392b18:	e58d6040 	str	r6, [sp, #64]
  392b1c:	e1560143 	cmp	r6, r3, asr #2
  392b20:	9a0000f9 	bls	392f0c <_ZN11Application11LoadProfileEPKc+0x810>
  392b24:	e3560000 	cmp	r6, #0	; 0x0
  392b28:	058d6030 	streq	r6, [sp, #48]
  392b2c:	0a000006 	beq	392b4c <_ZN11Application11LoadProfileEPKc+0x450>
  392b30:	e3760107 	cmn	r6, #-1073741823	; 0xc0000001
  392b34:	8a00019f 	bhi	3931b8 <_ZN11Application11LoadProfileEPKc+0xabc>
  392b38:	e1a06106 	lsl	r6, r6, #2
  392b3c:	e58d6030 	str	r6, [sp, #48]
  392b40:	e1a00006 	mov	r0, r6
  392b44:	ebffe6c4 	bl	38c65c <_Znwj>
  392b48:	e1a06000 	mov	r6, r0
  392b4c:	e15a0009 	cmp	sl, r9
  392b50:	0a000009 	beq	392b7c <_ZN11Application11LoadProfileEPKc+0x480>
  392b54:	e1a09006 	mov	r9, r6
  392b58:	e3590000 	cmp	r9, #0	; 0x0
  392b5c:	0a000002 	beq	392b6c <_ZN11Application11LoadProfileEPKc+0x470>
  392b60:	e1a00009 	mov	r0, r9
  392b64:	e1a01008 	mov	r1, r8
  392b68:	eb237293 	bl	c6f5bc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37480>
  392b6c:	e2888004 	add	r8, r8, #4	; 0x4
  392b70:	e2899004 	add	r9, r9, #4	; 0x4
  392b74:	e158000a 	cmp	r8, sl
  392b78:	1afffff6 	bne	392b58 <_ZN11Application11LoadProfileEPKc+0x45c>
  392b7c:	e1550004 	cmp	r5, r4
  392b80:	0a000136 	beq	393060 <_ZN11Application11LoadProfileEPKc+0x964>
  392b84:	e59f8660 	ldr	r8, [pc, #1632]	; 3931ec <_ZN11Application11LoadProfileEPKc+0xaf0>
  392b88:	e1a0a005 	mov	sl, r5
  392b8c:	e59d2038 	ldr	r2, [sp, #56]
  392b90:	e59d103c 	ldr	r1, [sp, #60]
  392b94:	e792b008 	ldr	fp, [r2, r8]
  392b98:	e2413008 	sub	r3, r1, #8	; 0x8
  392b9c:	e49a9004 	ldr	r9, [sl], #4
  392ba0:	e249900c 	sub	r9, r9, #12	; 0xc
  392ba4:	e159000b 	cmp	r9, fp
  392ba8:	1a000157 	bne	39310c <_ZN11Application11LoadProfileEPKc+0xa10>
  392bac:	e154000a 	cmp	r4, sl
  392bb0:	1afffff9 	bne	392b9c <_ZN11Application11LoadProfileEPKc+0x4a0>
  392bb4:	e3550000 	cmp	r5, #0	; 0x0
  392bb8:	0a000001 	beq	392bc4 <_ZN11Application11LoadProfileEPKc+0x4c8>
  392bbc:	e1a00005 	mov	r0, r5
  392bc0:	ebffe6a7 	bl	38c664 <_ZdlPv>
  392bc4:	e59dc038 	ldr	ip, [sp, #56]
  392bc8:	e1a0b006 	mov	fp, r6
  392bcc:	e59d3030 	ldr	r3, [sp, #48]
  392bd0:	e59da0ac 	ldr	sl, [sp, #172]
  392bd4:	e0863003 	add	r3, r6, r3
  392bd8:	e79c8008 	ldr	r8, [ip, r8]
  392bdc:	e59d90a8 	ldr	r9, [sp, #168]
  392be0:	e1a04003 	mov	r4, r3
  392be4:	e58d3030 	str	r3, [sp, #48]
  392be8:	e159000a 	cmp	r9, sl
  392bec:	e1a0000a 	mov	r0, sl
  392bf0:	0a000007 	beq	392c14 <_ZN11Application11LoadProfileEPKc+0x518>
  392bf4:	e28d3e11 	add	r3, sp, #272	; 0x110
  392bf8:	e4995004 	ldr	r5, [r9], #4
  392bfc:	e245500c 	sub	r5, r5, #12	; 0xc
  392c00:	e1550008 	cmp	r5, r8
  392c04:	1a00012f 	bne	3930c8 <_ZN11Application11LoadProfileEPKc+0x9cc>
  392c08:	e15a0009 	cmp	sl, r9
  392c0c:	1afffff9 	bne	392bf8 <_ZN11Application11LoadProfileEPKc+0x4fc>
  392c10:	e59d00a8 	ldr	r0, [sp, #168]
  392c14:	e3500000 	cmp	r0, #0	; 0x0
  392c18:	0a000000 	beq	392c20 <_ZN11Application11LoadProfileEPKc+0x524>
  392c1c:	ebffe690 	bl	38c664 <_ZdlPv>
  392c20:	e59d50e4 	ldr	r5, [sp, #228]
  392c24:	e245500c 	sub	r5, r5, #12	; 0xc
  392c28:	e1550008 	cmp	r5, r8
  392c2c:	1a000157 	bne	393190 <_ZN11Application11LoadProfileEPKc+0xa94>
  392c30:	e06bb004 	rsb	fp, fp, r4
  392c34:	e1a0b14b 	asr	fp, fp, #2
  392c38:	e35b0002 	cmp	fp, #2	; 0x2
  392c3c:	8a00000a 	bhi	392c6c <_ZN11Application11LoadProfileEPKc+0x570>
  392c40:	e59d30f8 	ldr	r3, [sp, #248]
  392c44:	e1a05006 	mov	r5, r6
  392c48:	e3530000 	cmp	r3, #0	; 0x0
  392c4c:	1affff15 	bne	3928a8 <_ZN11Application11LoadProfileEPKc+0x1ac>
  392c50:	e59d3060 	ldr	r3, [sp, #96]
  392c54:	e3a010a6 	mov	r1, #166	; 0xa6
  392c58:	e59d0058 	ldr	r0, [sp, #88]
  392c5c:	e59d205c 	ldr	r2, [sp, #92]
  392c60:	ebff79c6 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  392c64:	e59d30f8 	ldr	r3, [sp, #248]
  392c68:	eaffff0e 	b	3928a8 <_ZN11Application11LoadProfileEPKc+0x1ac>
  392c6c:	e1a05006 	mov	r5, r6
  392c70:	e3a0105f 	mov	r1, #95	; 0x5f
  392c74:	e3a02020 	mov	r2, #32	; 0x20
  392c78:	e4950004 	ldr	r0, [r5], #4
  392c7c:	ebfff303 	bl	38f890 <_Z11ReplaceCharPccc>
  392c80:	e3a0105f 	mov	r1, #95	; 0x5f
  392c84:	e3a02020 	mov	r2, #32	; 0x20
  392c88:	e5960004 	ldr	r0, [r6, #4]
  392c8c:	ebfff2ff 	bl	38f890 <_Z11ReplaceCharPccc>
  392c90:	e5960008 	ldr	r0, [r6, #8]
  392c94:	e3a0105f 	mov	r1, #95	; 0x5f
  392c98:	e3a02020 	mov	r2, #32	; 0x20
  392c9c:	ebfff2fb 	bl	38f890 <_Z11ReplaceCharPccc>
  392ca0:	e35b000f 	cmp	fp, #15	; 0xf
  392ca4:	9affffe5 	bls	392c40 <_ZN11Application11LoadProfileEPKc+0x544>
  392ca8:	e5968000 	ldr	r8, [r6]
  392cac:	e248300c 	sub	r3, r8, #12	; 0xc
  392cb0:	e5932008 	ldr	r2, [r3, #8]
  392cb4:	e3520000 	cmp	r2, #0	; 0x0
  392cb8:	ba0000b9 	blt	392fa4 <_ZN11Application11LoadProfileEPKc+0x8a8>
  392cbc:	e1a00006 	mov	r0, r6
  392cc0:	eb2373ab 	bl	c6fb74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37a38>
  392cc4:	e5968000 	ldr	r8, [r6]
  392cc8:	e248300c 	sub	r3, r8, #12	; 0xc
  392ccc:	e5932008 	ldr	r2, [r3, #8]
  392cd0:	e3520000 	cmp	r2, #0	; 0x0
  392cd4:	ba0000b2 	blt	392fa4 <_ZN11Application11LoadProfileEPKc+0x8a8>
  392cd8:	e1a00006 	mov	r0, r6
  392cdc:	eb2373a4 	bl	c6fb74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37a38>
  392ce0:	e596a000 	ldr	sl, [r6]
  392ce4:	e24a300c 	sub	r3, sl, #12	; 0xc
  392ce8:	e5932008 	ldr	r2, [r3, #8]
  392cec:	e5939000 	ldr	r9, [r3]
  392cf0:	e3520000 	cmp	r2, #0	; 0x0
  392cf4:	e08a9009 	add	r9, sl, r9
  392cf8:	ba000002 	blt	392d08 <_ZN11Application11LoadProfileEPKc+0x60c>
  392cfc:	e1a00006 	mov	r0, r6
  392d00:	eb23739b 	bl	c6fb74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37a38>
  392d04:	e596a000 	ldr	sl, [r6]
  392d08:	e1590008 	cmp	r9, r8
  392d0c:	0a000004 	beq	392d24 <_ZN11Application11LoadProfileEPKc+0x628>
  392d10:	e0d800d1 	ldrsb	r0, [r8], #1
  392d14:	ebff779e 	bl	370b94 <_ZN3glf11GlobalsBaseD1Ev-0x9b4>
  392d18:	e1580009 	cmp	r8, r9
  392d1c:	e4ca0001 	strb	r0, [sl], #1
  392d20:	1afffffa 	bne	392d10 <_ZN11Application11LoadProfileEPKc+0x614>
  392d24:	e5958000 	ldr	r8, [r5]
  392d28:	e248300c 	sub	r3, r8, #12	; 0xc
  392d2c:	e5932008 	ldr	r2, [r3, #8]
  392d30:	e3520000 	cmp	r2, #0	; 0x0
  392d34:	ba000098 	blt	392f9c <_ZN11Application11LoadProfileEPKc+0x8a0>
  392d38:	e1a00005 	mov	r0, r5
  392d3c:	eb23738c 	bl	c6fb74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37a38>
  392d40:	e5958000 	ldr	r8, [r5]
  392d44:	e248300c 	sub	r3, r8, #12	; 0xc
  392d48:	e5932008 	ldr	r2, [r3, #8]
  392d4c:	e3520000 	cmp	r2, #0	; 0x0
  392d50:	ba000091 	blt	392f9c <_ZN11Application11LoadProfileEPKc+0x8a0>
  392d54:	e1a00005 	mov	r0, r5
  392d58:	eb237385 	bl	c6fb74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37a38>
  392d5c:	e595a000 	ldr	sl, [r5]
  392d60:	e24a300c 	sub	r3, sl, #12	; 0xc
  392d64:	e5932008 	ldr	r2, [r3, #8]
  392d68:	e5939000 	ldr	r9, [r3]
  392d6c:	e3520000 	cmp	r2, #0	; 0x0
  392d70:	e08a9009 	add	r9, sl, r9
  392d74:	ba000002 	blt	392d84 <_ZN11Application11LoadProfileEPKc+0x688>
  392d78:	e1a00005 	mov	r0, r5
  392d7c:	eb23737c 	bl	c6fb74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37a38>
  392d80:	e595a000 	ldr	sl, [r5]
  392d84:	e1590008 	cmp	r9, r8
  392d88:	0a000004 	beq	392da0 <_ZN11Application11LoadProfileEPKc+0x6a4>
  392d8c:	e0d800d1 	ldrsb	r0, [r8], #1
  392d90:	ebff777f 	bl	370b94 <_ZN3glf11GlobalsBaseD1Ev-0x9b4>
  392d94:	e1580009 	cmp	r8, r9
  392d98:	e4ca0001 	strb	r0, [sl], #1
  392d9c:	1afffffa 	bne	392d8c <_ZN11Application11LoadProfileEPKc+0x690>
  392da0:	e5960000 	ldr	r0, [r6]
  392da4:	e59d10f4 	ldr	r1, [sp, #244]
  392da8:	e510200c 	ldr	r2, [r0, #-12]
  392dac:	e511300c 	ldr	r3, [r1, #-12]
  392db0:	e1520003 	cmp	r2, r3
  392db4:	1affffa1 	bne	392c40 <_ZN11Application11LoadProfileEPKc+0x544>
  392db8:	ebff77d5 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  392dbc:	e3500000 	cmp	r0, #0	; 0x0
  392dc0:	1affff9e 	bne	392c40 <_ZN11Application11LoadProfileEPKc+0x544>
  392dc4:	e5950000 	ldr	r0, [r5]
  392dc8:	e59d10f0 	ldr	r1, [sp, #240]
  392dcc:	e510200c 	ldr	r2, [r0, #-12]
  392dd0:	e511300c 	ldr	r3, [r1, #-12]
  392dd4:	e1520003 	cmp	r2, r3
  392dd8:	1affff98 	bne	392c40 <_ZN11Application11LoadProfileEPKc+0x544>
  392ddc:	ebff77cc 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  392de0:	e3500000 	cmp	r0, #0	; 0x0
  392de4:	1affff95 	bne	392c40 <_ZN11Application11LoadProfileEPKc+0x544>
  392de8:	e59f5404 	ldr	r5, [pc, #1028]	; 3931f4 <_ZN11Application11LoadProfileEPKc+0xaf8>
  392dec:	e28da0e0 	add	sl, sp, #224	; 0xe0
  392df0:	e24a8008 	sub	r8, sl, #8	; 0x8
  392df4:	e596000c 	ldr	r0, [r6, #12]
  392df8:	e08f5005 	add	r5, pc, r5
  392dfc:	e1a02008 	mov	r2, r8
  392e00:	e1a01005 	mov	r1, r5
  392e04:	e28d70d0 	add	r7, sp, #208	; 0xd0
  392e08:	ebff76e9 	bl	3709b4 <_ZN3glf11GlobalsBaseD1Ev-0xb94>
  392e0c:	e1a01005 	mov	r1, r5
  392e10:	e2882004 	add	r2, r8, #4	; 0x4
  392e14:	e5960010 	ldr	r0, [r6, #16]
  392e18:	ebff76e5 	bl	3709b4 <_ZN3glf11GlobalsBaseD1Ev-0xb94>
  392e1c:	e1a0200a 	mov	r2, sl
  392e20:	e1a01005 	mov	r1, r5
  392e24:	e247a004 	sub	sl, r7, #4	; 0x4
  392e28:	e5960014 	ldr	r0, [r6, #20]
  392e2c:	e28d90c0 	add	r9, sp, #192	; 0xc0
  392e30:	ebff76df 	bl	3709b4 <_ZN3glf11GlobalsBaseD1Ev-0xb94>
  392e34:	e1a01005 	mov	r1, r5
  392e38:	e1a0200a 	mov	r2, sl
  392e3c:	e5960018 	ldr	r0, [r6, #24]
  392e40:	ebff76db 	bl	3709b4 <_ZN3glf11GlobalsBaseD1Ev-0xb94>
  392e44:	e1a01005 	mov	r1, r5
  392e48:	e1a02007 	mov	r2, r7
  392e4c:	e596001c 	ldr	r0, [r6, #28]
  392e50:	ebff76d7 	bl	3709b4 <_ZN3glf11GlobalsBaseD1Ev-0xb94>
  392e54:	e2872004 	add	r2, r7, #4	; 0x4
  392e58:	e1a01005 	mov	r1, r5
  392e5c:	e5960020 	ldr	r0, [r6, #32]
  392e60:	ebff76d3 	bl	3709b4 <_ZN3glf11GlobalsBaseD1Ev-0xb94>
  392e64:	e1a01005 	mov	r1, r5
  392e68:	e1a02009 	mov	r2, r9
  392e6c:	e5960024 	ldr	r0, [r6, #36]
  392e70:	ebff76cf 	bl	3709b4 <_ZN3glf11GlobalsBaseD1Ev-0xb94>
  392e74:	e1a01005 	mov	r1, r5
  392e78:	e2892004 	add	r2, r9, #4	; 0x4
  392e7c:	e5960028 	ldr	r0, [r6, #40]
  392e80:	ebff76cb 	bl	3709b4 <_ZN3glf11GlobalsBaseD1Ev-0xb94>
  392e84:	e249700c 	sub	r7, r9, #12	; 0xc
  392e88:	e1a01005 	mov	r1, r5
  392e8c:	e2892008 	add	r2, r9, #8	; 0x8
  392e90:	e596002c 	ldr	r0, [r6, #44]
  392e94:	e3a0b001 	mov	fp, #1	; 0x1
  392e98:	ebff76c5 	bl	3709b4 <_ZN3glf11GlobalsBaseD1Ev-0xb94>
  392e9c:	e1a01005 	mov	r1, r5
  392ea0:	e1a02007 	mov	r2, r7
  392ea4:	e5960030 	ldr	r0, [r6, #48]
  392ea8:	ebff76c1 	bl	3709b4 <_ZN3glf11GlobalsBaseD1Ev-0xb94>
  392eac:	e1a01005 	mov	r1, r5
  392eb0:	e2872004 	add	r2, r7, #4	; 0x4
  392eb4:	e5960034 	ldr	r0, [r6, #52]
  392eb8:	ebff76bd 	bl	3709b4 <_ZN3glf11GlobalsBaseD1Ev-0xb94>
  392ebc:	e1a01005 	mov	r1, r5
  392ec0:	e2872008 	add	r2, r7, #8	; 0x8
  392ec4:	e5960038 	ldr	r0, [r6, #56]
  392ec8:	ebff76b9 	bl	3709b4 <_ZN3glf11GlobalsBaseD1Ev-0xb94>
  392ecc:	e59d3044 	ldr	r3, [sp, #68]
  392ed0:	e1a01005 	mov	r1, r5
  392ed4:	e596003c 	ldr	r0, [r6, #60]
  392ed8:	e2432008 	sub	r2, r3, #8	; 0x8
  392edc:	ebff76b4 	bl	3709b4 <_ZN3glf11GlobalsBaseD1Ev-0xb94>
  392ee0:	e59f0310 	ldr	r0, [pc, #784]	; 3931f8 <_ZN11Application11LoadProfileEPKc+0xafc>
  392ee4:	e08f0000 	add	r0, pc, r0
  392ee8:	eb15c806 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  392eec:	e59f3308 	ldr	r3, [pc, #776]	; 3931fc <_ZN11Application11LoadProfileEPKc+0xb00>
  392ef0:	e59dc038 	ldr	ip, [sp, #56]
  392ef4:	e3a0201a 	mov	r2, #26	; 0x1a
  392ef8:	e59f1300 	ldr	r1, [pc, #768]	; 393200 <_ZN11Application11LoadProfileEPKc+0xb04>
  392efc:	e79c0003 	ldr	r0, [ip, r3]
  392f00:	e08f1001 	add	r1, pc, r1
  392f04:	ebff782a 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  392f08:	eafffe77 	b	3928ec <_ZN11Application11LoadProfileEPKc+0x1f0>
  392f0c:	e0653004 	rsb	r3, r5, r4
  392f10:	e1a03143 	asr	r3, r3, #2
  392f14:	e1560003 	cmp	r6, r3
  392f18:	8a00002d 	bhi	392fd4 <_ZN11Application11LoadProfileEPKc+0x8d8>
  392f1c:	e3560000 	cmp	r6, #0	; 0x0
  392f20:	d1a09106 	lslle	r9, r6, #2
  392f24:	d1a06005 	movle	r6, r5
  392f28:	da000009 	ble	392f54 <_ZN11Application11LoadProfileEPKc+0x858>
  392f2c:	e3a08000 	mov	r8, #0	; 0x0
  392f30:	e0850008 	add	r0, r5, r8
  392f34:	e0891008 	add	r1, r9, r8
  392f38:	eb2371cf 	bl	c6f67c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37540>
  392f3c:	e2566001 	subs	r6, r6, #1	; 0x1
  392f40:	e2888004 	add	r8, r8, #4	; 0x4
  392f44:	1afffff9 	bne	392f30 <_ZN11Application11LoadProfileEPKc+0x834>
  392f48:	e59de040 	ldr	lr, [sp, #64]
  392f4c:	e1a0910e 	lsl	r9, lr, #2
  392f50:	e0856009 	add	r6, r5, r9
  392f54:	e1560004 	cmp	r6, r4
  392f58:	0a000042 	beq	393068 <_ZN11Application11LoadProfileEPKc+0x96c>
  392f5c:	e59f8288 	ldr	r8, [pc, #648]	; 3931ec <_ZN11Application11LoadProfileEPKc+0xaf0>
  392f60:	e59dc038 	ldr	ip, [sp, #56]
  392f64:	e59d203c 	ldr	r2, [sp, #60]
  392f68:	e79c8008 	ldr	r8, [ip, r8]
  392f6c:	e242300c 	sub	r3, r2, #12	; 0xc
  392f70:	e496a004 	ldr	sl, [r6], #4
  392f74:	e24aa00c 	sub	sl, sl, #12	; 0xc
  392f78:	e15a0008 	cmp	sl, r8
  392f7c:	1a00006e 	bne	39313c <_ZN11Application11LoadProfileEPKc+0xa40>
  392f80:	e1540006 	cmp	r4, r6
  392f84:	1afffff9 	bne	392f70 <_ZN11Application11LoadProfileEPKc+0x874>
  392f88:	e0854009 	add	r4, r5, r9
  392f8c:	e1a06005 	mov	r6, r5
  392f90:	e59da0ac 	ldr	sl, [sp, #172]
  392f94:	e59d90a8 	ldr	r9, [sp, #168]
  392f98:	eaffff12 	b	392be8 <_ZN11Application11LoadProfileEPKc+0x4ec>
  392f9c:	e1a0a008 	mov	sl, r8
  392fa0:	eaffff70 	b	392d68 <_ZN11Application11LoadProfileEPKc+0x66c>
  392fa4:	e1a0a008 	mov	sl, r8
  392fa8:	eaffff4f 	b	392cec <_ZN11Application11LoadProfileEPKc+0x5f0>
  392fac:	e59d2064 	ldr	r2, [sp, #100]
  392fb0:	e3a010a6 	mov	r1, #166	; 0xa6
  392fb4:	e59f3248 	ldr	r3, [pc, #584]	; 393204 <_ZN11Application11LoadProfileEPKc+0xb08>
  392fb8:	e08f0002 	add	r0, pc, r2
  392fbc:	e59f2244 	ldr	r2, [pc, #580]	; 393208 <_ZN11Application11LoadProfileEPKc+0xb0c>
  392fc0:	e08f3003 	add	r3, pc, r3
  392fc4:	e08f2002 	add	r2, pc, r2
  392fc8:	ebff78ec 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  392fcc:	e59d30f8 	ldr	r3, [sp, #248]
  392fd0:	eafffeb4 	b	392aa8 <_ZN11Application11LoadProfileEPKc+0x3ac>
  392fd4:	e1a03103 	lsl	r3, r3, #2
  392fd8:	e58d3040 	str	r3, [sp, #64]
  392fdc:	e1a08143 	asr	r8, r3, #2
  392fe0:	e3580000 	cmp	r8, #0	; 0x0
  392fe4:	da000008 	ble	39300c <_ZN11Application11LoadProfileEPKc+0x910>
  392fe8:	e3a0a000 	mov	sl, #0	; 0x0
  392fec:	e085000a 	add	r0, r5, sl
  392ff0:	e089100a 	add	r1, r9, sl
  392ff4:	eb2371a0 	bl	c6f67c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37540>
  392ff8:	e2588001 	subs	r8, r8, #1	; 0x1
  392ffc:	e28aa004 	add	sl, sl, #4	; 0x4
  393000:	1afffff9 	bne	392fec <_ZN11Application11LoadProfileEPKc+0x8f0>
  393004:	e59da0ac 	ldr	sl, [sp, #172]
  393008:	e59d90a8 	ldr	r9, [sp, #168]
  39300c:	e59de040 	ldr	lr, [sp, #64]
  393010:	e089800e 	add	r8, r9, lr
  393014:	e158000a 	cmp	r8, sl
  393018:	0a00001a 	beq	393088 <_ZN11Application11LoadProfileEPKc+0x98c>
  39301c:	e3540000 	cmp	r4, #0	; 0x0
  393020:	0a000002 	beq	393030 <_ZN11Application11LoadProfileEPKc+0x934>
  393024:	e1a00004 	mov	r0, r4
  393028:	e1a01008 	mov	r1, r8
  39302c:	eb237162 	bl	c6f5bc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37480>
  393030:	e2888004 	add	r8, r8, #4	; 0x4
  393034:	e2844004 	add	r4, r4, #4	; 0x4
  393038:	e15a0008 	cmp	sl, r8
  39303c:	1afffff6 	bne	39301c <_ZN11Application11LoadProfileEPKc+0x920>
  393040:	e59f81a4 	ldr	r8, [pc, #420]	; 3931ec <_ZN11Application11LoadProfileEPKc+0xaf0>
  393044:	e0854106 	add	r4, r5, r6, lsl #2
  393048:	e59d2038 	ldr	r2, [sp, #56]
  39304c:	e1a06005 	mov	r6, r5
  393050:	e59da0ac 	ldr	sl, [sp, #172]
  393054:	e59d90a8 	ldr	r9, [sp, #168]
  393058:	e7928008 	ldr	r8, [r2, r8]
  39305c:	eafffee1 	b	392be8 <_ZN11Application11LoadProfileEPKc+0x4ec>
  393060:	e59f8184 	ldr	r8, [pc, #388]	; 3931ec <_ZN11Application11LoadProfileEPKc+0xaf0>
  393064:	eafffed2 	b	392bb4 <_ZN11Application11LoadProfileEPKc+0x4b8>
  393068:	e59f817c 	ldr	r8, [pc, #380]	; 3931ec <_ZN11Application11LoadProfileEPKc+0xaf0>
  39306c:	e0854009 	add	r4, r5, r9
  393070:	e59d1038 	ldr	r1, [sp, #56]
  393074:	e1a06005 	mov	r6, r5
  393078:	e59da0ac 	ldr	sl, [sp, #172]
  39307c:	e59d90a8 	ldr	r9, [sp, #168]
  393080:	e7918008 	ldr	r8, [r1, r8]
  393084:	eafffed7 	b	392be8 <_ZN11Application11LoadProfileEPKc+0x4ec>
  393088:	e59f815c 	ldr	r8, [pc, #348]	; 3931ec <_ZN11Application11LoadProfileEPKc+0xaf0>
  39308c:	e0854106 	add	r4, r5, r6, lsl #2
  393090:	e59d1038 	ldr	r1, [sp, #56]
  393094:	e1a06005 	mov	r6, r5
  393098:	e7918008 	ldr	r8, [r1, r8]
  39309c:	eafffed1 	b	392be8 <_ZN11Application11LoadProfileEPKc+0x4ec>
  3930a0:	e59f0164 	ldr	r0, [pc, #356]	; 39320c <_ZN11Application11LoadProfileEPKc+0xb10>
  3930a4:	e3a010a6 	mov	r1, #166	; 0xa6
  3930a8:	e59f2160 	ldr	r2, [pc, #352]	; 393210 <_ZN11Application11LoadProfileEPKc+0xb14>
  3930ac:	e59f3160 	ldr	r3, [pc, #352]	; 393214 <_ZN11Application11LoadProfileEPKc+0xb18>
  3930b0:	e08f0000 	add	r0, pc, r0
  3930b4:	e08f2002 	add	r2, pc, r2
  3930b8:	e08f3003 	add	r3, pc, r3
  3930bc:	ebff78af 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3930c0:	e59d30f8 	ldr	r3, [sp, #248]
  3930c4:	eafffdda 	b	392834 <_ZN11Application11LoadProfileEPKc+0x138>
  3930c8:	e2850008 	add	r0, r5, #8	; 0x8
  3930cc:	e3e01000 	mvn	r1, #0	; 0x0
  3930d0:	e58d302c 	str	r3, [sp, #44]
  3930d4:	eb23c381 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3930d8:	e59d302c 	ldr	r3, [sp, #44]
  3930dc:	e3500000 	cmp	r0, #0	; 0x0
  3930e0:	cafffec8 	bgt	392c08 <_ZN11Application11LoadProfileEPKc+0x50c>
  3930e4:	e1a01003 	mov	r1, r3
  3930e8:	e1a00005 	mov	r0, r5
  3930ec:	eb236ba0 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  3930f0:	e59d302c 	ldr	r3, [sp, #44]
  3930f4:	eafffec3 	b	392c08 <_ZN11Application11LoadProfileEPKc+0x50c>
  3930f8:	e59f0118 	ldr	r0, [pc, #280]	; 393218 <_ZN11Application11LoadProfileEPKc+0xb1c>
  3930fc:	e1a01004 	mov	r1, r4
  393100:	e08f0000 	add	r0, pc, r0
  393104:	eb15c77f 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  393108:	eafffe48 	b	392a30 <_ZN11Application11LoadProfileEPKc+0x334>
  39310c:	e2890008 	add	r0, r9, #8	; 0x8
  393110:	e3e01000 	mvn	r1, #0	; 0x0
  393114:	e58d302c 	str	r3, [sp, #44]
  393118:	eb23c370 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  39311c:	e59d302c 	ldr	r3, [sp, #44]
  393120:	e3500000 	cmp	r0, #0	; 0x0
  393124:	cafffea0 	bgt	392bac <_ZN11Application11LoadProfileEPKc+0x4b0>
  393128:	e1a01003 	mov	r1, r3
  39312c:	e1a00009 	mov	r0, r9
  393130:	eb236b8f 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  393134:	e59d302c 	ldr	r3, [sp, #44]
  393138:	eafffe9b 	b	392bac <_ZN11Application11LoadProfileEPKc+0x4b0>
  39313c:	e28a0008 	add	r0, sl, #8	; 0x8
  393140:	e3e01000 	mvn	r1, #0	; 0x0
  393144:	e58d302c 	str	r3, [sp, #44]
  393148:	eb23c364 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  39314c:	e59d302c 	ldr	r3, [sp, #44]
  393150:	e3500000 	cmp	r0, #0	; 0x0
  393154:	caffff89 	bgt	392f80 <_ZN11Application11LoadProfileEPKc+0x884>
  393158:	e1a01003 	mov	r1, r3
  39315c:	e1a0000a 	mov	r0, sl
  393160:	eb236b83 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  393164:	e59d302c 	ldr	r3, [sp, #44]
  393168:	eaffff84 	b	392f80 <_ZN11Application11LoadProfileEPKc+0x884>
  39316c:	e2870008 	add	r0, r7, #8	; 0x8
  393170:	e3e01000 	mvn	r1, #0	; 0x0
  393174:	eb23c359 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  393178:	e3500000 	cmp	r0, #0	; 0x0
  39317c:	cafffe25 	bgt	392a18 <_ZN11Application11LoadProfileEPKc+0x31c>
  393180:	e1a00007 	mov	r0, r7
  393184:	e1a0100a 	mov	r1, sl
  393188:	eb236b79 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  39318c:	eafffe21 	b	392a18 <_ZN11Application11LoadProfileEPKc+0x31c>
  393190:	e2850008 	add	r0, r5, #8	; 0x8
  393194:	e3e01000 	mvn	r1, #0	; 0x0
  393198:	eb23c350 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  39319c:	e3500000 	cmp	r0, #0	; 0x0
  3931a0:	cafffea2 	bgt	392c30 <_ZN11Application11LoadProfileEPKc+0x534>
  3931a4:	e28d1e11 	add	r1, sp, #272	; 0x110
  3931a8:	e1a00005 	mov	r0, r5
  3931ac:	e2411004 	sub	r1, r1, #4	; 0x4
  3931b0:	eb236b6f 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  3931b4:	eafffe9d 	b	392c30 <_ZN11Application11LoadProfileEPKc+0x534>
  3931b8:	eb229740 	bl	c38ec0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0xd84>
  3931bc:	ebff761a 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  3931c0:	00af2d90 	.word	0x00af2d90
  3931c4:	00004038 	.word	0x00004038
  3931c8:	00997900 	.word	0x00997900
  3931cc:	008fd3dc 	.word	0x008fd3dc
  3931d0:	009978f4 	.word	0x009978f4
  3931d4:	00997544 	.word	0x00997544
  3931d8:	00996ddc 	.word	0x00996ddc
  3931dc:	0099f7a8 	.word	0x0099f7a8
  3931e0:	00997554 	.word	0x00997554
  3931e4:	00a03840 	.word	0x00a03840
  3931e8:	00003394 	.word	0x00003394
  3931ec:	00004b4c 	.word	0x00004b4c
  3931f0:	00a13a40 	.word	0x00a13a40
  3931f4:	009972fc 	.word	0x009972fc
  3931f8:	00997214 	.word	0x00997214
  3931fc:	00000ab8 	.word	0x00000ab8
  393200:	00997218 	.word	0x00997218
  393204:	00996e10 	.word	0x00996e10
  393208:	0099f04c 	.word	0x0099f04c
  39320c:	00996ce4 	.word	0x00996ce4
  393210:	0099ef5c 	.word	0x0099ef5c
  393214:	00996d18 	.word	0x00996d18
  393218:	00996fb8 	.word	0x00996fb8

/* _ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff
 * WorldPart::UpdateStreaming(glitch::core::vector3d<float>&, float, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8813
 * Address: 0x003ed8dc  Size: 0x664
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:WorldPart
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8813
 * Status: analysis listing
 */

003ed8dc <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff>:
  3ed8dc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3ed8e0:	ed2d8b02 	vstmdb	sp!, {d8}
  3ed8e4:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  3ed8e8:	eddd8a12 	flds	s17, [sp, #72]
  3ed8ec:	e59f5544 	ldr	r5, [pc, #1348]	; 3ede38 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x55c>
  3ed8f0:	e1a04000 	mov	r4, r0
  3ed8f4:	e58d2004 	str	r2, [sp, #4]
  3ed8f8:	e1a07001 	mov	r7, r1
  3ed8fc:	e5902024 	ldr	r2, [r0, #36]
  3ed900:	e08f5005 	add	r5, pc, r5
  3ed904:	e58d3008 	str	r3, [sp, #8]
  3ed908:	e3520000 	cmp	r2, #0	; 0x0
  3ed90c:	0a000079 	beq	3edaf8 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x21c>
  3ed910:	e590602c 	ldr	r6, [r0, #44]
  3ed914:	e3560000 	cmp	r6, #0	; 0x0
  3ed918:	0a000014 	beq	3ed970 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x94>
  3ed91c:	ebfe8f21 	bl	3915a8 <_Z9GetDevicev>
  3ed920:	e5903018 	ldr	r3, [r0, #24]
  3ed924:	e59380d8 	ldr	r8, [r3, #216]
  3ed928:	e3580000 	cmp	r8, #0	; 0x0
  3ed92c:	0a000005 	beq	3ed948 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x6c>
  3ed930:	e5983000 	ldr	r3, [r8]
  3ed934:	e3a01001 	mov	r1, #1	; 0x1
  3ed938:	e513000c 	ldr	r0, [r3, #-12]
  3ed93c:	e2800004 	add	r0, r0, #4	; 0x4
  3ed940:	e0880000 	add	r0, r8, r0
  3ed944:	ebfe64bd 	bl	386c40 <__aeabi_uwrite8+0x610>
  3ed948:	e5963074 	ldr	r3, [r6, #116]
  3ed94c:	e5868074 	str	r8, [r6, #116]
  3ed950:	e3530000 	cmp	r3, #0	; 0x0
  3ed954:	0a000003 	beq	3ed968 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x8c>
  3ed958:	e5932000 	ldr	r2, [r3]
  3ed95c:	e512000c 	ldr	r0, [r2, #-12]
  3ed960:	e0830000 	add	r0, r3, r0
  3ed964:	ebfe6f1c 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3ed968:	e594302c 	ldr	r3, [r4, #44]
  3ed96c:	edc38a1e 	fsts	s17, [r3, #120]
  3ed970:	e5940020 	ldr	r0, [r4, #32]
  3ed974:	e3500000 	cmp	r0, #0	; 0x0
  3ed978:	0a000123 	beq	3ede0c <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x530>
  3ed97c:	e2800010 	add	r0, r0, #16	; 0x10
  3ed980:	e1a0a004 	mov	sl, r4
  3ed984:	eb14362e 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  3ed988:	e1a00004 	mov	r0, r4
  3ed98c:	ebfffd72 	bl	3ecf5c <_ZN9WorldPart6RemoveEv>
  3ed990:	e5ba30cc 	ldr	r3, [sl, #204]!
  3ed994:	e2849060 	add	r9, r4, #96	; 0x60
  3ed998:	e2846074 	add	r6, r4, #116	; 0x74
  3ed99c:	e28d8014 	add	r8, sp, #20	; 0x14
  3ed9a0:	e59420dc 	ldr	r2, [r4, #220]
  3ed9a4:	e1520003 	cmp	r2, r3
  3ed9a8:	0a00001f 	beq	3eda2c <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x150>
  3ed9ac:	e59410d4 	ldr	r1, [r4, #212]
  3ed9b0:	e59420cc 	ldr	r2, [r4, #204]
  3ed9b4:	e593b000 	ldr	fp, [r3]
  3ed9b8:	e2413004 	sub	r3, r1, #4	; 0x4
  3ed9bc:	e1520003 	cmp	r2, r3
  3ed9c0:	12823004 	addne	r3, r2, #4	; 0x4
  3ed9c4:	e58db014 	str	fp, [sp, #20]
  3ed9c8:	158430cc 	strne	r3, [r4, #204]
  3ed9cc:	0a000089 	beq	3edbf8 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x31c>
  3ed9d0:	e1db10b0 	ldrh	r1, [fp]
  3ed9d4:	e6bf2071 	sxth	r2, r1
  3ed9d8:	e3520001 	cmp	r2, #1	; 0x1
  3ed9dc:	0a000048 	beq	3edb04 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x228>
  3ed9e0:	e3520002 	cmp	r2, #2	; 0x2
  3ed9e4:	0a000003 	beq	3ed9f8 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x11c>
  3ed9e8:	e3520003 	cmp	r2, #3	; 0x3
  3ed9ec:	0a000001 	beq	3ed9f8 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x11c>
  3ed9f0:	e3510000 	cmp	r1, #0	; 0x0
  3ed9f4:	1affffe9 	bne	3ed9a0 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0xc4>
  3ed9f8:	e59b201c 	ldr	r2, [fp, #28]
  3ed9fc:	e3520000 	cmp	r2, #0	; 0x0
  3eda00:	0affffe6 	beq	3ed9a0 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0xc4>
  3eda04:	e1db20f2 	ldrsh	r2, [fp, #2]
  3eda08:	e3120080 	tst	r2, #128	; 0x80
  3eda0c:	1affffe3 	bne	3ed9a0 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0xc4>
  3eda10:	e1a00006 	mov	r0, r6
  3eda14:	e1a01008 	mov	r1, r8
  3eda18:	eb0056cb 	bl	40354c <_ZNSt5dequeIP11SSegmentExtSaIS1_EE9push_backERKS1_>
  3eda1c:	e59430cc 	ldr	r3, [r4, #204]
  3eda20:	e59420dc 	ldr	r2, [r4, #220]
  3eda24:	e1520003 	cmp	r2, r3
  3eda28:	1affffdf 	bne	3ed9ac <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0xd0>
  3eda2c:	e1a01006 	mov	r1, r6
  3eda30:	e3a02000 	mov	r2, #0	; 0x0
  3eda34:	e1a00004 	mov	r0, r4
  3eda38:	ebfffd1a 	bl	3ecea8 <_ZN9WorldPart15buildCollisionsERSt5queueIP11SSegmentExtSt5dequeIS2_SaIS2_EEEb>
  3eda3c:	e1a00004 	mov	r0, r4
  3eda40:	e284109c 	add	r1, r4, #156	; 0x9c
  3eda44:	e3a02001 	mov	r2, #1	; 0x1
  3eda48:	ebfffd16 	bl	3ecea8 <_ZN9WorldPart15buildCollisionsERSt5queueIP11SSegmentExtSt5dequeIS2_SaIS2_EEEb>
  3eda4c:	e5940020 	ldr	r0, [r4, #32]
  3eda50:	e3500000 	cmp	r0, #0	; 0x0
  3eda54:	0a0000e2 	beq	3edde4 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x508>
  3eda58:	e2800010 	add	r0, r0, #16	; 0x10
  3eda5c:	eb143600 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  3eda60:	e5943024 	ldr	r3, [r4, #36]
  3eda64:	e3530000 	cmp	r3, #0	; 0x0
  3eda68:	0a0000c9 	beq	3edd94 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x4b8>
  3eda6c:	e59f23c8 	ldr	r2, [pc, #968]	; 3ede3c <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x560>
  3eda70:	e1a00003 	mov	r0, r3
  3eda74:	e5933000 	ldr	r3, [r3]
  3eda78:	ed9f8aed 	flds	s16, [pc, #948]
  3eda7c:	e7952002 	ldr	r2, [r5, r2]
  3eda80:	e5d21000 	ldrb	r1, [r2]
  3eda84:	e1a0e00f 	mov	lr, pc
  3eda88:	e593f054 	ldr	pc, [r3, #84]
  3eda8c:	ed947a49 	flds	s14, [r4, #292]
  3eda90:	edd77a01 	flds	s15, [r7, #4]
  3eda94:	ee777a67 	fsubs	s15, s14, s15
  3eda98:	edd46a48 	flds	s13, [r4, #288]
  3eda9c:	ed977a00 	flds	s14, [r7]
  3edaa0:	e5943020 	ldr	r3, [r4, #32]
  3edaa4:	e3530000 	cmp	r3, #0	; 0x0
  3edaa8:	ee677aa7 	fmuls	s15, s15, s15
  3edaac:	ee367ac7 	fsubs	s14, s13, s14
  3edab0:	ee477a07 	fmacs	s15, s14, s14
  3edab4:	ee378a88 	fadds	s16, s15, s16
  3edab8:	eeb18ac8 	fsqrts	s16, s16
  3edabc:	0a0000be 	beq	3eddbc <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x4e0>
  3edac0:	e5d3625d 	ldrb	r6, [r3, #605]
  3edac4:	ebfe664a 	bl	3873f4 <__aeabi_uwrite8+0xdc4>
  3edac8:	e3560000 	cmp	r6, #0	; 0x0
  3edacc:	1a000057 	bne	3edc30 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x354>
  3edad0:	e59f3368 	ldr	r3, [pc, #872]	; 3ede40 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x564>
  3edad4:	e7953003 	ldr	r3, [r5, r3]
  3edad8:	edd37a00 	flds	s15, [r3]
  3edadc:	eef47ac8 	fcmpes	s15, s16
  3edae0:	eef1fa10 	fmstat
  3edae4:	5a000051 	bpl	3edc30 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x354>
  3edae8:	e5940020 	ldr	r0, [r4, #32]
  3edaec:	e3500000 	cmp	r0, #0	; 0x0
  3edaf0:	0a0000f5 	beq	3edecc <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x5f0>
  3edaf4:	eb003f86 	bl	3fd914 <_ZN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS0_25SProactiveMemoryAllocatorEE9interruptEv>
  3edaf8:	e28dd01c 	add	sp, sp, #28	; 0x1c
  3edafc:	ecbd8b02 	vldmia	sp!, {d8}
  3edb00:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3edb04:	e28b0010 	add	r0, fp, #16	; 0x10
  3edb08:	eb05024b 	bl	52e43c <_ZNK13SegmentHandle7IsValidEv>
  3edb0c:	e3500000 	cmp	r0, #0	; 0x0
  3edb10:	0affffc1 	beq	3eda1c <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x140>
  3edb14:	e59d3014 	ldr	r3, [sp, #20]
  3edb18:	e1d320b2 	ldrh	r2, [r3, #2]
  3edb1c:	e3822c01 	orr	r2, r2, #256	; 0x100
  3edb20:	e1c320b2 	strh	r2, [r3, #2]
  3edb24:	e5943064 	ldr	r3, [r4, #100]
  3edb28:	e3530000 	cmp	r3, #0	; 0x0
  3edb2c:	0a0000e3 	beq	3edec0 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x5e4>
  3edb30:	e59d0014 	ldr	r0, [sp, #20]
  3edb34:	ea000000 	b	3edb3c <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x260>
  3edb38:	e1a03002 	mov	r3, r2
  3edb3c:	e5932010 	ldr	r2, [r3, #16]
  3edb40:	e3a01001 	mov	r1, #1	; 0x1
  3edb44:	e1a0b003 	mov	fp, r3
  3edb48:	e1520000 	cmp	r2, r0
  3edb4c:	93a01000 	movls	r1, #0	; 0x0
  3edb50:	85932008 	ldrhi	r2, [r3, #8]
  3edb54:	9593200c 	ldrls	r2, [r3, #12]
  3edb58:	e3520000 	cmp	r2, #0	; 0x0
  3edb5c:	1afffff5 	bne	3edb38 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x25c>
  3edb60:	e3510000 	cmp	r1, #0	; 0x0
  3edb64:	01a00003 	moveq	r0, r3
  3edb68:	0a000006 	beq	3edb88 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x2ac>
  3edb6c:	e5942068 	ldr	r2, [r4, #104]
  3edb70:	e152000b 	cmp	r2, fp
  3edb74:	0a0000df 	beq	3edef8 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x61c>
  3edb78:	e1a0000b 	mov	r0, fp
  3edb7c:	e58d3000 	str	r3, [sp]
  3edb80:	eb2145d0 	bl	c3f2c8 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x718c>
  3edb84:	e59d3000 	ldr	r3, [sp]
  3edb88:	e5901010 	ldr	r1, [r0, #16]
  3edb8c:	e59d2014 	ldr	r2, [sp, #20]
  3edb90:	e1510002 	cmp	r1, r2
  3edb94:	2affffa0 	bcs	3eda1c <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x140>
  3edb98:	e159000b 	cmp	r9, fp
  3edb9c:	03a03001 	moveq	r3, #1	; 0x1
  3edba0:	058d300c 	streq	r3, [sp, #12]
  3edba4:	0a000004 	beq	3edbbc <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x2e0>
  3edba8:	e5933010 	ldr	r3, [r3, #16]
  3edbac:	e1520003 	cmp	r2, r3
  3edbb0:	23a03000 	movcs	r3, #0	; 0x0
  3edbb4:	33a03001 	movcc	r3, #1	; 0x1
  3edbb8:	e58d300c 	str	r3, [sp, #12]
  3edbbc:	e3a00014 	mov	r0, #20	; 0x14
  3edbc0:	ebfe7aa5 	bl	38c65c <_Znwj>
  3edbc4:	e1a0200b 	mov	r2, fp
  3edbc8:	e3700010 	cmn	r0, #16	; 0x10
  3edbcc:	e1a01000 	mov	r1, r0
  3edbd0:	159d3014 	ldrne	r3, [sp, #20]
  3edbd4:	15803010 	strne	r3, [r0, #16]
  3edbd8:	e59d000c 	ldr	r0, [sp, #12]
  3edbdc:	e1a03009 	mov	r3, r9
  3edbe0:	eb2145fd 	bl	c3f3dc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x72a0>
  3edbe4:	e5942070 	ldr	r2, [r4, #112]
  3edbe8:	e59430cc 	ldr	r3, [r4, #204]
  3edbec:	e2822001 	add	r2, r2, #1	; 0x1
  3edbf0:	e5842070 	str	r2, [r4, #112]
  3edbf4:	eaffff69 	b	3ed9a0 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0xc4>
  3edbf8:	e59430d0 	ldr	r3, [r4, #208]
  3edbfc:	e3a00004 	mov	r0, #4	; 0x4
  3edc00:	e58d3000 	str	r3, [sp]
  3edc04:	ebfe6ecf 	bl	389748 <_ZSt16__deque_buf_sizej>
  3edc08:	e59d3000 	ldr	r3, [sp]
  3edc0c:	e1a00003 	mov	r0, r3
  3edc10:	ebfe7a93 	bl	38c664 <_ZdlPv>
  3edc14:	e59410d8 	ldr	r1, [r4, #216]
  3edc18:	e1a0000a 	mov	r0, sl
  3edc1c:	e2811004 	add	r1, r1, #4	; 0x4
  3edc20:	eb008676 	bl	40f600 <_ZNSt15_Deque_iteratorIP11SSegmentExtRS1_PS1_E11_M_set_nodeEPS3_>
  3edc24:	e59430d0 	ldr	r3, [r4, #208]
  3edc28:	e58430cc 	str	r3, [r4, #204]
  3edc2c:	eaffff67 	b	3ed9d0 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0xf4>
  3edc30:	e5943020 	ldr	r3, [r4, #32]
  3edc34:	e3530000 	cmp	r3, #0	; 0x0
  3edc38:	0a000096 	beq	3ede98 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x5bc>
  3edc3c:	e5d3625d 	ldrb	r6, [r3, #605]
  3edc40:	ebfe65eb 	bl	3873f4 <__aeabi_uwrite8+0xdc4>
  3edc44:	e3560000 	cmp	r6, #0	; 0x0
  3edc48:	0affffaa 	beq	3edaf8 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x21c>
  3edc4c:	ed977a00 	flds	s14, [r7]
  3edc50:	edd47a49 	flds	s15, [r4, #292]
  3edc54:	ed847a45 	fsts	s14, [r4, #276]
  3edc58:	edd76a01 	flds	s13, [r7, #4]
  3edc5c:	ee767ae7 	fsubs	s15, s13, s15
  3edc60:	ed946a48 	flds	s12, [r4, #288]
  3edc64:	e59f31d8 	ldr	r3, [pc, #472]	; 3ede44 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x568>
  3edc68:	edc46a46 	fsts	s13, [r4, #280]
  3edc6c:	edd76a02 	flds	s13, [r7, #8]
  3edc70:	edc46a47 	fsts	s13, [r4, #284]
  3edc74:	e7953003 	ldr	r3, [r5, r3]
  3edc78:	edd36a00 	flds	s13, [r3]
  3edc7c:	ee677aa7 	fmuls	s15, s15, s15
  3edc80:	ee377a46 	fsubs	s14, s14, s12
  3edc84:	ee477a07 	fmacs	s15, s14, s14
  3edc88:	ed9f7a69 	flds	s14, [pc, #420]
  3edc8c:	ee777a87 	fadds	s15, s15, s14
  3edc90:	eef17ae7 	fsqrts	s15, s15
  3edc94:	eef46ae7 	fcmpes	s13, s15
  3edc98:	eef1fa10 	fmstat
  3edc9c:	8a000020 	bhi	3edd24 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x448>
  3edca0:	e5940028 	ldr	r0, [r4, #40]
  3edca4:	e59d1004 	ldr	r1, [sp, #4]
  3edca8:	eb003351 	bl	3fa9f4 <_ZN6glitch5scene21CRegularGridStreamingItE12setRadiusAddEf>
  3edcac:	e5940028 	ldr	r0, [r4, #40]
  3edcb0:	e59d1008 	ldr	r1, [sp, #8]
  3edcb4:	eb003350 	bl	3fa9fc <_ZN6glitch5scene21CRegularGridStreamingItE13setRadiusSafeEf>
  3edcb8:	e1a01007 	mov	r1, r7
  3edcbc:	e5940028 	ldr	r0, [r4, #40]
  3edcc0:	eb003342 	bl	3fa9d0 <_ZN6glitch5scene21CRegularGridStreamingItE6setPosERKNS_4core8vector3dIfEE>
  3edcc4:	e59f317c 	ldr	r3, [pc, #380]	; 3ede48 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x56c>
  3edcc8:	edd77a00 	flds	s15, [r7]
  3edccc:	edc47a48 	fsts	s15, [r4, #288]
  3edcd0:	ed977a01 	flds	s14, [r7, #4]
  3edcd4:	ed847a49 	fsts	s14, [r4, #292]
  3edcd8:	ed977a02 	flds	s14, [r7, #8]
  3edcdc:	ed847a4a 	fsts	s14, [r4, #296]
  3edce0:	e7953003 	ldr	r3, [r5, r3]
  3edce4:	edc37a00 	fsts	s15, [r3]
  3edce8:	edd47a49 	flds	s15, [r4, #292]
  3edcec:	edc37a01 	fsts	s15, [r3, #4]
  3edcf0:	edd47a4a 	flds	s15, [r4, #296]
  3edcf4:	edc37a02 	fsts	s15, [r3, #8]
  3edcf8:	e59d3004 	ldr	r3, [sp, #4]
  3edcfc:	e2840020 	add	r0, r4, #32	; 0x20
  3edd00:	e584312c 	str	r3, [r4, #300]
  3edd04:	e59d3008 	ldr	r3, [sp, #8]
  3edd08:	edc48a4d 	fsts	s17, [r4, #308]
  3edd0c:	e5843130 	str	r3, [r4, #304]
  3edd10:	e3a03000 	mov	r3, #0	; 0x0
  3edd14:	e5c43138 	strb	r3, [r4, #312]
  3edd18:	eb005664 	bl	4036b0 <_ZNK5boost13intrusive_ptrIN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS2_25SProactiveMemoryAllocatorEEEEptEv>
  3edd1c:	eb003ef1 	bl	3fd8e8 <_ZN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS0_25SProactiveMemoryAllocatorEE7processEv>
  3edd20:	eaffff74 	b	3edaf8 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x21c>
  3edd24:	edd47a4b 	flds	s15, [r4, #300]
  3edd28:	ed9d7a01 	flds	s14, [sp, #4]
  3edd2c:	eef47a47 	fcmps	s15, s14
  3edd30:	eef1fa10 	fmstat
  3edd34:	1affffd9 	bne	3edca0 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x3c4>
  3edd38:	edd47a4c 	flds	s15, [r4, #304]
  3edd3c:	ed9d7a02 	flds	s14, [sp, #8]
  3edd40:	eef47a47 	fcmps	s15, s14
  3edd44:	eef1fa10 	fmstat
  3edd48:	1affffd4 	bne	3edca0 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x3c4>
  3edd4c:	edd47a4d 	flds	s15, [r4, #308]
  3edd50:	eef47a68 	fcmps	s15, s17
  3edd54:	eef1fa10 	fmstat
  3edd58:	1affffd0 	bne	3edca0 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x3c4>
  3edd5c:	e5d43138 	ldrb	r3, [r4, #312]
  3edd60:	e3530000 	cmp	r3, #0	; 0x0
  3edd64:	1affffcd 	bne	3edca0 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x3c4>
  3edd68:	e59f30dc 	ldr	r3, [pc, #220]	; 3ede4c <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x570>
  3edd6c:	e7953003 	ldr	r3, [r5, r3]
  3edd70:	e5d33000 	ldrb	r3, [r3]
  3edd74:	e3530000 	cmp	r3, #0	; 0x0
  3edd78:	1affffc8 	bne	3edca0 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x3c4>
  3edd7c:	e2840020 	add	r0, r4, #32	; 0x20
  3edd80:	eb00564a 	bl	4036b0 <_ZNK5boost13intrusive_ptrIN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS2_25SProactiveMemoryAllocatorEEEEptEv>
  3edd84:	e5903000 	ldr	r3, [r0]
  3edd88:	e1a0e00f 	mov	lr, pc
  3edd8c:	e593f07c 	ldr	pc, [r3, #124]
  3edd90:	eaffff58 	b	3edaf8 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x21c>
  3edd94:	e59f00b4 	ldr	r0, [pc, #180]	; 3ede50 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x574>
  3edd98:	e3a010a6 	mov	r1, #166	; 0xa6
  3edd9c:	e59f20b0 	ldr	r2, [pc, #176]	; 3ede54 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x578>
  3edda0:	e59f30b0 	ldr	r3, [pc, #176]	; 3ede58 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x57c>
  3edda4:	e08f0000 	add	r0, pc, r0
  3edda8:	e08f2002 	add	r2, pc, r2
  3eddac:	e08f3003 	add	r3, pc, r3
  3eddb0:	ebfe0d72 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3eddb4:	e5943024 	ldr	r3, [r4, #36]
  3eddb8:	eaffff2b 	b	3eda6c <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x190>
  3eddbc:	e59f0098 	ldr	r0, [pc, #152]	; 3ede5c <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x580>
  3eddc0:	e3a010a6 	mov	r1, #166	; 0xa6
  3eddc4:	e59f2094 	ldr	r2, [pc, #148]	; 3ede60 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x584>
  3eddc8:	e59f3094 	ldr	r3, [pc, #148]	; 3ede64 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x588>
  3eddcc:	e08f0000 	add	r0, pc, r0
  3eddd0:	e08f2002 	add	r2, pc, r2
  3eddd4:	e08f3003 	add	r3, pc, r3
  3eddd8:	ebfe0d68 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3edddc:	e5943020 	ldr	r3, [r4, #32]
  3edde0:	eaffff36 	b	3edac0 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x1e4>
  3edde4:	e59f007c 	ldr	r0, [pc, #124]	; 3ede68 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x58c>
  3edde8:	e3a010a6 	mov	r1, #166	; 0xa6
  3eddec:	e59f2078 	ldr	r2, [pc, #120]	; 3ede6c <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x590>
  3eddf0:	e59f3078 	ldr	r3, [pc, #120]	; 3ede70 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x594>
  3eddf4:	e08f0000 	add	r0, pc, r0
  3eddf8:	e08f2002 	add	r2, pc, r2
  3eddfc:	e08f3003 	add	r3, pc, r3
  3ede00:	ebfe0d5e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ede04:	e5940020 	ldr	r0, [r4, #32]
  3ede08:	eaffff12 	b	3eda58 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x17c>
  3ede0c:	e59f0060 	ldr	r0, [pc, #96]	; 3ede74 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x598>
  3ede10:	e3a010a6 	mov	r1, #166	; 0xa6
  3ede14:	e59f205c 	ldr	r2, [pc, #92]	; 3ede78 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x59c>
  3ede18:	e59f305c 	ldr	r3, [pc, #92]	; 3ede7c <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x5a0>
  3ede1c:	e08f0000 	add	r0, pc, r0
  3ede20:	e08f2002 	add	r2, pc, r2
  3ede24:	e08f3003 	add	r3, pc, r3
  3ede28:	ebfe0d54 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ede2c:	e5940020 	ldr	r0, [r4, #32]
  3ede30:	eafffed1 	b	3ed97c <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0xa0>
  3ede34:	00000000 	.word	0x00000000
  3ede38:	00a97ba4 	.word	0x00a97ba4
  3ede3c:	00000630 	.word	0x00000630
  3ede40:	000045f4 	.word	0x000045f4
  3ede44:	000027f8 	.word	0x000027f8
  3ede48:	00001998 	.word	0x00001998
  3ede4c:	000013e4 	.word	0x000013e4
  3ede50:	0093bff0 	.word	0x0093bff0
  3ede54:	00944f5c 	.word	0x00944f5c
  3ede58:	0093c024 	.word	0x0093c024
  3ede5c:	0093bfc8 	.word	0x0093bfc8
  3ede60:	00944de4 	.word	0x00944de4
  3ede64:	0093bffc 	.word	0x0093bffc
  3ede68:	0093bfa0 	.word	0x0093bfa0
  3ede6c:	00944dbc 	.word	0x00944dbc
  3ede70:	0093bfd4 	.word	0x0093bfd4
  3ede74:	0093bf78 	.word	0x0093bf78
  3ede78:	00944d94 	.word	0x00944d94
  3ede7c:	0093bfac 	.word	0x0093bfac
  3ede80:	0093beec 	.word	0x0093beec
  3ede84:	00944d08 	.word	0x00944d08
  3ede88:	0093bf20 	.word	0x0093bf20
  3ede8c:	0093beb8 	.word	0x0093beb8
  3ede90:	00944cd4 	.word	0x00944cd4
  3ede94:	0093beec 	.word	0x0093beec
  3ede98:	e51f0020 	ldr	r0, [pc, #-32]	; 3ede80 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x5a4>
  3ede9c:	e3a010a6 	mov	r1, #166	; 0xa6
  3edea0:	e51f2024 	ldr	r2, [pc, #-36]	; 3ede84 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x5a8>
  3edea4:	e51f3024 	ldr	r3, [pc, #-36]	; 3ede88 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x5ac>
  3edea8:	e08f0000 	add	r0, pc, r0
  3edeac:	e08f2002 	add	r2, pc, r2
  3edeb0:	e08f3003 	add	r3, pc, r3
  3edeb4:	ebfe0d31 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3edeb8:	e5943020 	ldr	r3, [r4, #32]
  3edebc:	eaffff5e 	b	3edc3c <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x360>
  3edec0:	e1a0b009 	mov	fp, r9
  3edec4:	e1a03009 	mov	r3, r9
  3edec8:	eaffff27 	b	3edb6c <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x290>
  3edecc:	e51f0048 	ldr	r0, [pc, #-72]	; 3ede8c <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x5b0>
  3eded0:	e3a010a6 	mov	r1, #166	; 0xa6
  3eded4:	e51f204c 	ldr	r2, [pc, #-76]	; 3ede90 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x5b4>
  3eded8:	e51f304c 	ldr	r3, [pc, #-76]	; 3ede94 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x5b8>
  3ededc:	e08f0000 	add	r0, pc, r0
  3edee0:	e08f2002 	add	r2, pc, r2
  3edee4:	e08f3003 	add	r3, pc, r3
  3edee8:	ebfe0d24 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3edeec:	e5940020 	ldr	r0, [r4, #32]
  3edef0:	eb003e87 	bl	3fd914 <_ZN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS0_25SProactiveMemoryAllocatorEE9interruptEv>
  3edef4:	eafffeff 	b	3edaf8 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x21c>
  3edef8:	e159000b 	cmp	r9, fp
  3edefc:	03a0b001 	moveq	fp, #1	; 0x1
  3edf00:	0a000004 	beq	3edf18 <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x63c>
  3edf04:	e5933010 	ldr	r3, [r3, #16]
  3edf08:	e59db014 	ldr	fp, [sp, #20]
  3edf0c:	e15b0003 	cmp	fp, r3
  3edf10:	23a0b000 	movcs	fp, #0	; 0x0
  3edf14:	33a0b001 	movcc	fp, #1	; 0x1
  3edf18:	e3a00014 	mov	r0, #20	; 0x14
  3edf1c:	e58d2000 	str	r2, [sp]
  3edf20:	ebfe79cd 	bl	38c65c <_Znwj>
  3edf24:	e59d2000 	ldr	r2, [sp]
  3edf28:	e3700010 	cmn	r0, #16	; 0x10
  3edf2c:	e1a01000 	mov	r1, r0
  3edf30:	159d3014 	ldrne	r3, [sp, #20]
  3edf34:	15803010 	strne	r3, [r0, #16]
  3edf38:	e1a0000b 	mov	r0, fp
  3edf3c:	eaffff26 	b	3edbdc <_ZN9WorldPart15UpdateStreamingERN6glitch4core8vector3dIfEEfff+0x300>

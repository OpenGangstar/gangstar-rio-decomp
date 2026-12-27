/* _ZN10Helicopter10spinWheelsEf
 * Helicopter::spinWheels(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12549
 * Address: 0x004ea760  Size: 0x5c8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 12549
 * Status: analysis listing
 */

004ea760 <_ZN10Helicopter10spinWheelsEf>:
  4ea760:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4ea764:	ed2d8b02 	vstmdb	sp!, {d8}
  4ea768:	e59f537c 	ldr	r5, [pc, #892]	; 4eaaec <_ZN10Helicopter10spinWheelsEf+0x38c>
  4ea76c:	ee081a90 	fmsr	s17, r1
  4ea770:	e59f3378 	ldr	r3, [pc, #888]	; 4eaaf0 <_ZN10Helicopter10spinWheelsEf+0x390>
  4ea774:	e24dd070 	sub	sp, sp, #112	; 0x70
  4ea778:	e08f5005 	add	r5, pc, r5
  4ea77c:	e1a04000 	mov	r4, r0
  4ea780:	e7957003 	ldr	r7, [r5, r3]
  4ea784:	e5976000 	ldr	r6, [r7]
  4ea788:	e3560000 	cmp	r6, #0	; 0x0
  4ea78c:	0a000120 	beq	4eac14 <_ZN10Helicopter10spinWheelsEf+0x4b4>
  4ea790:	e5943838 	ldr	r3, [r4, #2104]
  4ea794:	e3530001 	cmp	r3, #1	; 0x1
  4ea798:	0a0000e1 	beq	4eab24 <_ZN10Helicopter10spinWheelsEf+0x3c4>
  4ea79c:	e3530003 	cmp	r3, #3	; 0x3
  4ea7a0:	0a000091 	beq	4ea9ec <_ZN10Helicopter10spinWheelsEf+0x28c>
  4ea7a4:	e2843e83 	add	r3, r4, #2096	; 0x830
  4ea7a8:	e283300c 	add	r3, r3, #12	; 0xc
  4ea7ac:	edd37a00 	flds	s15, [r3]
  4ea7b0:	e5d466c2 	ldrb	r6, [r4, #1730]
  4ea7b4:	e3560000 	cmp	r6, #0	; 0x0
  4ea7b8:	1a000023 	bne	4ea84c <_ZN10Helicopter10spinWheelsEf+0xec>
  4ea7bc:	ed9f7ac8 	flds	s14, [pc, #800]
  4ea7c0:	ee878a87 	fdivs	s16, s15, s14
  4ea7c4:	e59f1328 	ldr	r1, [pc, #808]	; 4eaaf4 <_ZN10Helicopter10spinWheelsEf+0x394>
  4ea7c8:	e28d7064 	add	r7, sp, #100	; 0x64
  4ea7cc:	e28d206c 	add	r2, sp, #108	; 0x6c
  4ea7d0:	e1a00007 	mov	r0, r7
  4ea7d4:	e08f1001 	add	r1, pc, r1
  4ea7d8:	e5948024 	ldr	r8, [r4, #36]
  4ea7dc:	ebfc2a19 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  4ea7e0:	e1a01007 	mov	r1, r7
  4ea7e4:	e1a00008 	mov	r0, r8
  4ea7e8:	eef77a00 	fconsts	s15, #112
  4ea7ec:	ee777ac8 	fsubs	s15, s15, s16
  4ea7f0:	ee172a90 	fmrs	r2, s15
  4ea7f4:	ebfafbb0 	bl	3a96bc <_ZN9GS3DStuff8SetAlphaEPN6glitch5scene10ISceneNodeESbIcSt11char_traitsIcE13GameAllocatorIcEEf>
  4ea7f8:	e59f32f8 	ldr	r3, [pc, #760]	; 4eaaf8 <_ZN10Helicopter10spinWheelsEf+0x398>
  4ea7fc:	e59d7064 	ldr	r7, [sp, #100]
  4ea800:	e7955003 	ldr	r5, [r5, r3]
  4ea804:	e247700c 	sub	r7, r7, #12	; 0xc
  4ea808:	e1570005 	cmp	r7, r5
  4ea80c:	1a00013c 	bne	4ead04 <_ZN10Helicopter10spinWheelsEf+0x5a4>
  4ea810:	e59f12e4 	ldr	r1, [pc, #740]	; 4eaafc <_ZN10Helicopter10spinWheelsEf+0x39c>
  4ea814:	e28d6060 	add	r6, sp, #96	; 0x60
  4ea818:	e5947024 	ldr	r7, [r4, #36]
  4ea81c:	e1a00006 	mov	r0, r6
  4ea820:	e08f1001 	add	r1, pc, r1
  4ea824:	e28d2068 	add	r2, sp, #104	; 0x68
  4ea828:	ebfc2a06 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  4ea82c:	e1a01006 	mov	r1, r6
  4ea830:	e1a00007 	mov	r0, r7
  4ea834:	ee182a10 	fmrs	r2, s16
  4ea838:	ebfafb9f 	bl	3a96bc <_ZN9GS3DStuff8SetAlphaEPN6glitch5scene10ISceneNodeESbIcSt11char_traitsIcE13GameAllocatorIcEEf>
  4ea83c:	e59d6060 	ldr	r6, [sp, #96]
  4ea840:	e246600c 	sub	r6, r6, #12	; 0xc
  4ea844:	e1560005 	cmp	r6, r5
  4ea848:	1a000124 	bne	4eace0 <_ZN10Helicopter10spinWheelsEf+0x580>
  4ea84c:	edd47a52 	flds	s15, [r4, #328]
  4ea850:	ed944a4f 	flds	s8, [r4, #316]
  4ea854:	ee677aa7 	fmuls	s15, s15, s15
  4ea858:	edd44a51 	flds	s9, [r4, #324]
  4ea85c:	ed945a4e 	flds	s10, [r4, #312]
  4ea860:	edd45a53 	flds	s11, [r4, #332]
  4ea864:	ed946a50 	flds	s12, [r4, #320]
  4ea868:	edd43a6b 	flds	s7, [r4, #428]
  4ea86c:	ed943a6c 	flds	s6, [r4, #432]
  4ea870:	e2843e83 	add	r3, r4, #2096	; 0x830
  4ea874:	e283300c 	add	r3, r3, #12	; 0xc
  4ea878:	ed9f8aa8 	flds	s16, [pc, #672]
  4ea87c:	edd36a00 	flds	s13, [r3]
  4ea880:	ee247a04 	fmuls	s14, s8, s8
  4ea884:	ee447aa4 	fmacs	s15, s9, s9
  4ea888:	ee057a05 	fmacs	s14, s10, s10
  4ea88c:	ee457aa5 	fmacs	s15, s11, s11
  4ea890:	ee067a06 	fmacs	s14, s12, s12
  4ea894:	ee377ac7 	fsubs	s14, s15, s14
  4ea898:	ee737aa7 	fadds	s15, s7, s15
  4ea89c:	ee337a07 	fadds	s14, s6, s14
  4ea8a0:	edc47a6b 	fsts	s15, [r4, #428]
  4ea8a4:	eef46ac8 	fcmpes	s13, s16
  4ea8a8:	ed847a6c 	fsts	s14, [r4, #432]
  4ea8ac:	eef1fa10 	fmstat
  4ea8b0:	da00004a 	ble	4ea9e0 <_ZN10Helicopter10spinWheelsEf+0x280>
  4ea8b4:	e5943828 	ldr	r3, [r4, #2088]
  4ea8b8:	e3530000 	cmp	r3, #0	; 0x0
  4ea8bc:	0a000029 	beq	4ea968 <_ZN10Helicopter10spinWheelsEf+0x208>
  4ea8c0:	ed8d8a0d 	fsts	s16, [sp, #52]
  4ea8c4:	ed8d8a0e 	fsts	s16, [sp, #56]
  4ea8c8:	ed8d8a0f 	fsts	s16, [sp, #60]
  4ea8cc:	e1a00003 	mov	r0, r3
  4ea8d0:	e5933000 	ldr	r3, [r3]
  4ea8d4:	e28d5044 	add	r5, sp, #68	; 0x44
  4ea8d8:	e1a0e00f 	mov	lr, pc
  4ea8dc:	e593f09c 	ldr	pc, [r3, #156]
  4ea8e0:	e28d1034 	add	r1, sp, #52	; 0x34
  4ea8e4:	ebfee2fb 	bl	4a34d8 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  4ea8e8:	ed9d7a0f 	flds	s14, [sp, #60]
  4ea8ec:	ed9d6a0e 	flds	s12, [sp, #56]
  4ea8f0:	eddf7a7c 	flds	s15, [pc, #496]
  4ea8f4:	ee676a27 	fmuls	s13, s14, s15
  4ea8f8:	ed9d7a0d 	flds	s14, [sp, #52]
  4ea8fc:	e2843e83 	add	r3, r4, #2096	; 0x830
  4ea900:	e5946828 	ldr	r6, [r4, #2088]
  4ea904:	e283300c 	add	r3, r3, #12	; 0xc
  4ea908:	edd35a00 	flds	s11, [r3]
  4ea90c:	e1a00005 	mov	r0, r5
  4ea910:	ee277a27 	fmuls	s14, s14, s15
  4ea914:	edcd6a0f 	fsts	s13, [sp, #60]
  4ea918:	ee667a27 	fmuls	s15, s12, s15
  4ea91c:	ed8d7a0d 	fsts	s14, [sp, #52]
  4ea920:	eeb76a08 	fconsts	s12, #120
  4ea924:	edcd7a0e 	fsts	s15, [sp, #56]
  4ea928:	e5963000 	ldr	r3, [r6]
  4ea92c:	e59370a0 	ldr	r7, [r3, #160]
  4ea930:	ee256a86 	fmuls	s12, s11, s12
  4ea934:	ee067a28 	fmacs	s14, s12, s17
  4ea938:	ee766a88 	fadds	s13, s13, s16
  4ea93c:	ee171a10 	fmrs	r1, s14
  4ea940:	ee378a88 	fadds	s16, s15, s16
  4ea944:	ee163a90 	fmrs	r3, s13
  4ea948:	ee182a10 	fmrs	r2, s16
  4ea94c:	ebfee0df 	bl	4a2cd0 <_ZN6glitch4core10quaternion3setEfff>
  4ea950:	e1a00006 	mov	r0, r6
  4ea954:	e1a01005 	mov	r1, r5
  4ea958:	e12fff37 	blx	r7
  4ea95c:	e2843e83 	add	r3, r4, #2096	; 0x830
  4ea960:	e283300c 	add	r3, r3, #12	; 0xc
  4ea964:	edd36a00 	flds	s13, [r3]
  4ea968:	e2843d1b 	add	r3, r4, #1728	; 0x6c0
  4ea96c:	e2833004 	add	r3, r3, #4	; 0x4
  4ea970:	ed937a00 	flds	s14, [r3]
  4ea974:	ee087aa6 	fmacs	s14, s17, s13
  4ea978:	e5943824 	ldr	r3, [r4, #2084]
  4ea97c:	e3530000 	cmp	r3, #0	; 0x0
  4ea980:	ee173a10 	fmrs	r3, s14
  4ea984:	e58436c4 	str	r3, [r4, #1732]
  4ea988:	0a000014 	beq	4ea9e0 <_ZN10Helicopter10spinWheelsEf+0x280>
  4ea98c:	eef76a00 	fconsts	s13, #112
  4ea990:	e28d5034 	add	r5, sp, #52	; 0x34
  4ea994:	e1a00005 	mov	r0, r5
  4ea998:	e28d2054 	add	r2, sp, #84	; 0x54
  4ea99c:	eddf7a5f 	flds	s15, [pc, #380]
  4ea9a0:	edcd7a16 	fsts	s15, [sp, #88]
  4ea9a4:	edcd7a0d 	fsts	s15, [sp, #52]
  4ea9a8:	edcd7a0e 	fsts	s15, [sp, #56]
  4ea9ac:	edcd7a0f 	fsts	s15, [sp, #60]
  4ea9b0:	edcd7a15 	fsts	s15, [sp, #84]
  4ea9b4:	eeb17a47 	fnegs	s14, s14
  4ea9b8:	edcd6a17 	fsts	s13, [sp, #92]
  4ea9bc:	edcd6a10 	fsts	s13, [sp, #64]
  4ea9c0:	ee171a10 	fmrs	r1, s14
  4ea9c4:	ebfee2aa 	bl	4a3474 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  4ea9c8:	e5943824 	ldr	r3, [r4, #2084]
  4ea9cc:	e1a01005 	mov	r1, r5
  4ea9d0:	e1a00003 	mov	r0, r3
  4ea9d4:	e5933000 	ldr	r3, [r3]
  4ea9d8:	e1a0e00f 	mov	lr, pc
  4ea9dc:	e593f0a0 	ldr	pc, [r3, #160]
  4ea9e0:	e28dd070 	add	sp, sp, #112	; 0x70
  4ea9e4:	ecbd8b02 	vldmia	sp!, {d8}
  4ea9e8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4ea9ec:	eddf7a4a 	flds	s15, [pc, #296]
  4ea9f0:	eec86aa7 	fdivs	s13, s17, s15
  4ea9f4:	e2843e8b 	add	r3, r4, #2224	; 0x8b0
  4ea9f8:	e3a07000 	mov	r7, #0	; 0x0
  4ea9fc:	e2833008 	add	r3, r3, #8	; 0x8
  4eaa00:	ed937a00 	flds	s14, [r3]
  4eaa04:	e2843e83 	add	r3, r4, #2096	; 0x830
  4eaa08:	e283300c 	add	r3, r3, #12	; 0xc
  4eaa0c:	edd37a00 	flds	s15, [r3]
  4eaa10:	ee666a87 	fmuls	s13, s13, s14
  4eaa14:	eebe7a00 	fconsts	s14, #224
  4eaa18:	ee467a87 	fmacs	s15, s13, s14
  4eaa1c:	eef57ac0 	fcmpezs	s15
  4eaa20:	ee173a90 	fmrs	r3, s15
  4eaa24:	e584383c 	str	r3, [r4, #2108]
  4eaa28:	eef1fa10 	fmstat
  4eaa2c:	8affff5f 	bhi	4ea7b0 <_ZN10Helicopter10spinWheelsEf+0x50>
  4eaa30:	e1a00006 	mov	r0, r6
  4eaa34:	e2841e89 	add	r1, r4, #2192	; 0x890
  4eaa38:	e1a02007 	mov	r2, r7
  4eaa3c:	eb015aa0 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4eaa40:	e5d436c2 	ldrb	r3, [r4, #1730]
  4eaa44:	e584783c 	str	r7, [r4, #2108]
  4eaa48:	e3530000 	cmp	r3, #0	; 0x0
  4eaa4c:	e3a03000 	mov	r3, #0	; 0x0
  4eaa50:	e5843838 	str	r3, [r4, #2104]
  4eaa54:	1affff7c 	bne	4ea84c <_ZN10Helicopter10spinWheelsEf+0xec>
  4eaa58:	e5946024 	ldr	r6, [r4, #36]
  4eaa5c:	ebfa9ad9 	bl	3915c8 <_Z14GetVideoDriverv>
  4eaa60:	e59f2098 	ldr	r2, [pc, #152]	; 4eab00 <_ZN10Helicopter10spinWheelsEf+0x3a0>
  4eaa64:	e28d7034 	add	r7, sp, #52	; 0x34
  4eaa68:	e1a01006 	mov	r1, r6
  4eaa6c:	e08f2002 	add	r2, pc, r2
  4eaa70:	e1a03000 	mov	r3, r0
  4eaa74:	e1a00007 	mov	r0, r7
  4eaa78:	eb0b8db3 	bl	7ce14c <_ZN6glitch7collada14CRootSceneNode11getMaterialEPKcPNS_5video12IVideoDriverE>
  4eaa7c:	e59d3034 	ldr	r3, [sp, #52]
  4eaa80:	e3530000 	cmp	r3, #0	; 0x0
  4eaa84:	0a000013 	beq	4eaad8 <_ZN10Helicopter10spinWheelsEf+0x378>
  4eaa88:	e1a00007 	mov	r0, r7
  4eaa8c:	ebfc27fa 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  4eaa90:	e2800004 	add	r0, r0, #4	; 0x4
  4eaa94:	ebfe865b 	bl	48c408 <_ZNK5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEEptEv>
  4eaa98:	e59f1064 	ldr	r1, [pc, #100]	; 4eab04 <_ZN10Helicopter10spinWheelsEf+0x3a4>
  4eaa9c:	e08f1001 	add	r1, pc, r1
  4eaaa0:	eb098d89 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  4eaaa4:	e35000ff 	cmp	r0, #255	; 0xff
  4eaaa8:	e1a06000 	mov	r6, r0
  4eaaac:	0a000009 	beq	4eaad8 <_ZN10Helicopter10spinWheelsEf+0x378>
  4eaab0:	e59f3060 	ldr	r3, [pc, #96]	; 4eab18 <_ZN10Helicopter10spinWheelsEf+0x3b8>
  4eaab4:	e7953003 	ldr	r3, [r5, r3]
  4eaab8:	e5933000 	ldr	r3, [r3]
  4eaabc:	e5d33109 	ldrb	r3, [r3, #265]
  4eaac0:	e3530000 	cmp	r3, #0	; 0x0
  4eaac4:	02806006 	addeq	r6, r0, #6	; 0x6
  4eaac8:	e1a00007 	mov	r0, r7
  4eaacc:	06ef6076 	uxtbeq	r6, r6
  4eaad0:	ebfc27e9 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  4eaad4:	e5c06008 	strb	r6, [r0, #8]
  4eaad8:	e1a00007 	mov	r0, r7
  4eaadc:	ebfc27d0 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  4eaae0:	eaffff2f 	b	4ea7a4 <_ZN10Helicopter10spinWheelsEf+0x44>
  4eaae4:	3cf5c28f 	.word	0x3cf5c28f
  4eaae8:	3c8efa35 	.word	0x3c8efa35
  4eaaec:	0099ad2c 	.word	0x0099ad2c
  4eaaf0:	00001ad4 	.word	0x00001ad4
  4eaaf4:	00858d6c 	.word	0x00858d6c
  4eaaf8:	000041b8 	.word	0x000041b8
  4eaafc:	00858bfc 	.word	0x00858bfc
  4eab00:	00858ad4 	.word	0x00858ad4
  4eab04:	00858ac4 	.word	0x00858ac4
  4eab08:	00858e3c 	.word	0x00858e3c
  4eab0c:	0083f314 	.word	0x0083f314
  4eab10:	008588e4 	.word	0x008588e4
  4eab14:	008588c8 	.word	0x008588c8
  4eab18:	000019f8 	.word	0x000019f8
  4eab1c:	447a0000 	.word	0x447a0000
  4eab20:	00000000 	.word	0x00000000
  4eab24:	e2843e83 	add	r3, r4, #2096	; 0x830
  4eab28:	e283300c 	add	r3, r3, #12	; 0xc
  4eab2c:	edd37a00 	flds	s15, [r3]
  4eab30:	eef57ac0 	fcmpezs	s15
  4eab34:	eef1fa10 	fmstat
  4eab38:	8a000002 	bhi	4eab48 <_ZN10Helicopter10spinWheelsEf+0x3e8>
  4eab3c:	e5d436c2 	ldrb	r3, [r4, #1730]
  4eab40:	e3530000 	cmp	r3, #0	; 0x0
  4eab44:	0a00003f 	beq	4eac48 <_ZN10Helicopter10spinWheelsEf+0x4e8>
  4eab48:	e2843e8b 	add	r3, r4, #2224	; 0x8b0
  4eab4c:	ed5f6a0e 	flds	s13, [pc, #-56]
  4eab50:	e2833008 	add	r3, r3, #8	; 0x8
  4eab54:	ed937a00 	flds	s14, [r3]
  4eab58:	ee286a87 	fmuls	s12, s17, s14
  4eab5c:	ee866a26 	fdivs	s12, s12, s13
  4eab60:	eef66a00 	fconsts	s13, #96
  4eab64:	ee467a26 	fmacs	s15, s12, s13
  4eab68:	eef47ac7 	fcmpes	s15, s14
  4eab6c:	ee173a90 	fmrs	r3, s15
  4eab70:	e584383c 	str	r3, [r4, #2108]
  4eab74:	eef1fa10 	fmstat
  4eab78:	baffff0c 	blt	4ea7b0 <_ZN10Helicopter10spinWheelsEf+0x50>
  4eab7c:	e59437d0 	ldr	r3, [r4, #2000]
  4eab80:	e3530000 	cmp	r3, #0	; 0x0
  4eab84:	daffff09 	ble	4ea7b0 <_ZN10Helicopter10spinWheelsEf+0x50>
  4eab88:	e59437dc 	ldr	r3, [r4, #2012]
  4eab8c:	e5933000 	ldr	r3, [r3]
  4eab90:	e3530000 	cmp	r3, #0	; 0x0
  4eab94:	0affff05 	beq	4ea7b0 <_ZN10Helicopter10spinWheelsEf+0x50>
  4eab98:	e5d436d0 	ldrb	r3, [r4, #1744]
  4eab9c:	e3530000 	cmp	r3, #0	; 0x0
  4eaba0:	1affff02 	bne	4ea7b0 <_ZN10Helicopter10spinWheelsEf+0x50>
  4eaba4:	e2847e89 	add	r7, r4, #2192	; 0x890
  4eaba8:	ebfa9860 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4eabac:	e1a01007 	mov	r1, r7
  4eabb0:	eb015e0a 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4eabb4:	e3500000 	cmp	r0, #0	; 0x0
  4eabb8:	1a00000d 	bne	4eabf4 <_ZN10Helicopter10spinWheelsEf+0x494>
  4eabbc:	e51f20bc 	ldr	r2, [pc, #-188]	; 4eab08 <_ZN10Helicopter10spinWheelsEf+0x3a8>
  4eabc0:	e28d8008 	add	r8, sp, #8	; 0x8
  4eabc4:	e1a01006 	mov	r1, r6
  4eabc8:	e3a03001 	mov	r3, #1	; 0x1
  4eabcc:	e08f2002 	add	r2, pc, r2
  4eabd0:	e1a00008 	mov	r0, r8
  4eabd4:	ed5f7a2f 	flds	s15, [pc, #-188]
  4eabd8:	edcd7a00 	fsts	s15, [sp]
  4eabdc:	eb00c973 	bl	51d1b0 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x22f4>
  4eabe0:	e1a00007 	mov	r0, r7
  4eabe4:	e1a01008 	mov	r1, r8
  4eabe8:	eb10b765 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4eabec:	e1a00008 	mov	r0, r8
  4eabf0:	eb10b700 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4eabf4:	e2843e8b 	add	r3, r4, #2224	; 0x8b0
  4eabf8:	e2833008 	add	r3, r3, #8	; 0x8
  4eabfc:	edd37a00 	flds	s15, [r3]
  4eac00:	e3a03002 	mov	r3, #2	; 0x2
  4eac04:	e5843838 	str	r3, [r4, #2104]
  4eac08:	ee173a90 	fmrs	r3, s15
  4eac0c:	e584383c 	str	r3, [r4, #2108]
  4eac10:	eafffee6 	b	4ea7b0 <_ZN10Helicopter10spinWheelsEf+0x50>
  4eac14:	eb1096af 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  4eac18:	e51f1114 	ldr	r1, [pc, #-276]	; 4eab0c <_ZN10Helicopter10spinWheelsEf+0x3ac>
  4eac1c:	e30021df 	movw	r2, #479	; 0x1df
  4eac20:	e3a03001 	mov	r3, #1	; 0x1
  4eac24:	e08f1001 	add	r1, pc, r1
  4eac28:	e1a08000 	mov	r8, r0
  4eac2c:	e3a00f56 	mov	r0, #344	; 0x158
  4eac30:	ebfa859d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4eac34:	e1a01008 	mov	r1, r8
  4eac38:	e1a06000 	mov	r6, r0
  4eac3c:	eb015673 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  4eac40:	e5876000 	str	r6, [r7]
  4eac44:	eafffed1 	b	4ea790 <_ZN10Helicopter10spinWheelsEf+0x30>
  4eac48:	e5948024 	ldr	r8, [r4, #36]
  4eac4c:	ebfa9a5d 	bl	3915c8 <_Z14GetVideoDriverv>
  4eac50:	e51f2148 	ldr	r2, [pc, #-328]	; 4eab10 <_ZN10Helicopter10spinWheelsEf+0x3b0>
  4eac54:	e28d7034 	add	r7, sp, #52	; 0x34
  4eac58:	e1a01008 	mov	r1, r8
  4eac5c:	e08f2002 	add	r2, pc, r2
  4eac60:	e1a03000 	mov	r3, r0
  4eac64:	e1a00007 	mov	r0, r7
  4eac68:	eb0b8d37 	bl	7ce14c <_ZN6glitch7collada14CRootSceneNode11getMaterialEPKcPNS_5video12IVideoDriverE>
  4eac6c:	e59d3034 	ldr	r3, [sp, #52]
  4eac70:	e3530000 	cmp	r3, #0	; 0x0
  4eac74:	0a000013 	beq	4eacc8 <_ZN10Helicopter10spinWheelsEf+0x568>
  4eac78:	e1a00007 	mov	r0, r7
  4eac7c:	ebfc277e 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  4eac80:	e2800004 	add	r0, r0, #4	; 0x4
  4eac84:	ebfe85df 	bl	48c408 <_ZNK5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEEptEv>
  4eac88:	e51f117c 	ldr	r1, [pc, #-380]	; 4eab14 <_ZN10Helicopter10spinWheelsEf+0x3b4>
  4eac8c:	e08f1001 	add	r1, pc, r1
  4eac90:	eb098d0d 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  4eac94:	e35000ff 	cmp	r0, #255	; 0xff
  4eac98:	e1a08000 	mov	r8, r0
  4eac9c:	0a000009 	beq	4eacc8 <_ZN10Helicopter10spinWheelsEf+0x568>
  4eaca0:	e51f3190 	ldr	r3, [pc, #-400]	; 4eab18 <_ZN10Helicopter10spinWheelsEf+0x3b8>
  4eaca4:	e7953003 	ldr	r3, [r5, r3]
  4eaca8:	e5933000 	ldr	r3, [r3]
  4eacac:	e5d33109 	ldrb	r3, [r3, #265]
  4eacb0:	e3530000 	cmp	r3, #0	; 0x0
  4eacb4:	02808006 	addeq	r8, r0, #6	; 0x6
  4eacb8:	e1a00007 	mov	r0, r7
  4eacbc:	06ef8078 	uxtbeq	r8, r8
  4eacc0:	ebfc276d 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  4eacc4:	e5c08008 	strb	r8, [r0, #8]
  4eacc8:	e1a00007 	mov	r0, r7
  4eaccc:	ebfc2754 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  4eacd0:	e2843e83 	add	r3, r4, #2096	; 0x830
  4eacd4:	e283300c 	add	r3, r3, #12	; 0xc
  4eacd8:	edd37a00 	flds	s15, [r3]
  4eacdc:	eaffff99 	b	4eab48 <_ZN10Helicopter10spinWheelsEf+0x3e8>
  4eace0:	e2860008 	add	r0, r6, #8	; 0x8
  4eace4:	e3e01000 	mvn	r1, #0	; 0x0
  4eace8:	eb1e647c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4eacec:	e3500000 	cmp	r0, #0	; 0x0
  4eacf0:	cafffed5 	bgt	4ea84c <_ZN10Helicopter10spinWheelsEf+0xec>
  4eacf4:	e1a00006 	mov	r0, r6
  4eacf8:	e3a01000 	mov	r1, #0	; 0x0
  4eacfc:	ebfa859f 	bl	38c380 <_Z10CustomFreePvi>
  4ead00:	eafffed1 	b	4ea84c <_ZN10Helicopter10spinWheelsEf+0xec>
  4ead04:	e2870008 	add	r0, r7, #8	; 0x8
  4ead08:	e3e01000 	mvn	r1, #0	; 0x0
  4ead0c:	eb1e6473 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4ead10:	e3500000 	cmp	r0, #0	; 0x0
  4ead14:	cafffebd 	bgt	4ea810 <_ZN10Helicopter10spinWheelsEf+0xb0>
  4ead18:	e1a00007 	mov	r0, r7
  4ead1c:	e1a01006 	mov	r1, r6
  4ead20:	ebfa8596 	bl	38c380 <_Z10CustomFreePvi>
  4ead24:	eafffeb9 	b	4ea810 <_ZN10Helicopter10spinWheelsEf+0xb0>

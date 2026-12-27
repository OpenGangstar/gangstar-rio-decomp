/* _ZN12ParentMarker11SetRotationERKN6glitch4core10quaternionE
 * ParentMarker::SetRotation(glitch::core::quaternion const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8257
 * Address: 0x004ac894  Size: 0x654
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ParentMarker; source candidate from embedded path
 * Source file candidate: ParentMarker.cpp
 * Section: .text
 * Alias symbol indices: 8257
 * Status: analysis listing
 */

004ac894 <_ZN12ParentMarker11SetRotationERKN6glitch4core10quaternionE>:
  4ac894:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4ac898:	ed2d8b10 	vstmdb	sp!, {d8-d15}
  4ac89c:	eef78a00 	fconsts	s17, #112
  4ac8a0:	e24ddf43 	sub	sp, sp, #268	; 0x10c
  4ac8a4:	e1a06000 	mov	r6, r0
  4ac8a8:	e3a04000 	mov	r4, #0	; 0x0
  4ac8ac:	e28d509c 	add	r5, sp, #156	; 0x9c
  4ac8b0:	eb00702a 	bl	4c8960 <_ZN14Transformation11SetRotationERKN6glitch4core10quaternionE>
  4ac8b4:	e3a02040 	mov	r2, #64	; 0x40
  4ac8b8:	e1a01004 	mov	r1, r4
  4ac8bc:	e1a00005 	mov	r0, r5
  4ac8c0:	ebfb10aa 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  4ac8c4:	e3a0b001 	mov	fp, #1	; 0x1
  4ac8c8:	e1a00006 	mov	r0, r6
  4ac8cc:	e5cdb0dc 	strb	fp, [sp, #220]
  4ac8d0:	e5963000 	ldr	r3, [r6]
  4ac8d4:	edcd8a27 	fsts	s17, [sp, #156]
  4ac8d8:	edcd8a2c 	fsts	s17, [sp, #176]
  4ac8dc:	edcd8a31 	fsts	s17, [sp, #196]
  4ac8e0:	edcd8a36 	fsts	s17, [sp, #216]
  4ac8e4:	e1a0e00f 	mov	lr, pc
  4ac8e8:	e593f070 	ldr	pc, [r3, #112]
  4ac8ec:	e1a01005 	mov	r1, r5
  4ac8f0:	ebffda24 	bl	4a3188 <_ZNK6glitch4core10quaternion9getMatrixERNS0_8CMatrix4IfEE>
  4ac8f4:	e5963000 	ldr	r3, [r6]
  4ac8f8:	e28d00fc 	add	r0, sp, #252	; 0xfc
  4ac8fc:	e1a01006 	mov	r1, r6
  4ac900:	e1a0e00f 	mov	lr, pc
  4ac904:	e593f06c 	ldr	pc, [r3, #108]
  4ac908:	e5963098 	ldr	r3, [r6, #152]
  4ac90c:	eddd7a3f 	flds	s15, [sp, #252]
  4ac910:	e5cd40dc 	strb	r4, [sp, #220]
  4ac914:	e1530004 	cmp	r3, r4
  4ac918:	edcd7a33 	fsts	s15, [sp, #204]
  4ac91c:	eddd7a40 	flds	s15, [sp, #256]
  4ac920:	edcd7a34 	fsts	s15, [sp, #208]
  4ac924:	eddd7a41 	flds	s15, [sp, #260]
  4ac928:	edcd7a35 	fsts	s15, [sp, #212]
  4ac92c:	da00016a 	ble	4acedc <_ZN12ParentMarker11SetRotationERKN6glitch4core10quaternionE+0x648>
  4ac930:	e28d30e0 	add	r3, sp, #224	; 0xe0
  4ac934:	e28d20f0 	add	r2, sp, #240	; 0xf0
  4ac938:	eeb69a00 	fconsts	s18, #96
  4ac93c:	e28da058 	add	sl, sp, #88	; 0x58
  4ac940:	e28d9014 	add	r9, sp, #20	; 0x14
  4ac944:	e58d3008 	str	r3, [sp, #8]
  4ac948:	e58d200c 	str	r2, [sp, #12]
  4ac94c:	e1a08004 	mov	r8, r4
  4ac950:	ed9f8afa 	flds	s16, [pc, #1000]
  4ac954:	ea000013 	b	4ac9a8 <_ZN12ParentMarker11SetRotationERKN6glitch4core10quaternionE+0x114>
  4ac958:	e1a00003 	mov	r0, r3
  4ac95c:	e59d1008 	ldr	r1, [sp, #8]
  4ac960:	e12fff37 	blx	r7
  4ac964:	e5963094 	ldr	r3, [r6, #148]
  4ac968:	eddd7a22 	flds	s15, [sp, #136]
  4ac96c:	e59d100c 	ldr	r1, [sp, #12]
  4ac970:	e2844001 	add	r4, r4, #1	; 0x1
  4ac974:	e7933005 	ldr	r3, [r3, r5]
  4ac978:	e1a00003 	mov	r0, r3
  4ac97c:	e5933000 	ldr	r3, [r3]
  4ac980:	e593307c 	ldr	r3, [r3, #124]
  4ac984:	edcd7a3c 	fsts	s15, [sp, #240]
  4ac988:	eddd7a23 	flds	s15, [sp, #140]
  4ac98c:	edcd7a3d 	fsts	s15, [sp, #244]
  4ac990:	eddd7a24 	flds	s15, [sp, #144]
  4ac994:	edcd7a3e 	fsts	s15, [sp, #248]
  4ac998:	e12fff33 	blx	r3
  4ac99c:	e5963098 	ldr	r3, [r6, #152]
  4ac9a0:	e1530004 	cmp	r3, r4
  4ac9a4:	da00014c 	ble	4acedc <_ZN12ParentMarker11SetRotationERKN6glitch4core10quaternionE+0x648>
  4ac9a8:	e3a02040 	mov	r2, #64	; 0x40
  4ac9ac:	e1a0000a 	mov	r0, sl
  4ac9b0:	e3a01000 	mov	r1, #0	; 0x0
  4ac9b4:	e1a05284 	lsl	r5, r4, #5
  4ac9b8:	ebfb106c 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  4ac9bc:	e5967094 	ldr	r7, [r6, #148]
  4ac9c0:	edcd8a16 	fsts	s17, [sp, #88]
  4ac9c4:	edcd8a1b 	fsts	s17, [sp, #108]
  4ac9c8:	edcd8a20 	fsts	s17, [sp, #128]
  4ac9cc:	e5cdb098 	strb	fp, [sp, #152]
  4ac9d0:	edcd8a25 	fsts	s17, [sp, #148]
  4ac9d4:	e0873005 	add	r3, r7, r5
  4ac9d8:	ed935a04 	flds	s10, [r3, #16]
  4ac9dc:	ee357a05 	fadds	s14, s10, s10
  4ac9e0:	edd36a05 	flds	s13, [r3, #20]
  4ac9e4:	edd37a06 	flds	s15, [r3, #24]
  4ac9e8:	ed936a07 	flds	s12, [r3, #28]
  4ac9ec:	e5dd20dc 	ldrb	r2, [sp, #220]
  4ac9f0:	ed8d8a22 	fsts	s16, [sp, #136]
  4ac9f4:	ed8d8a23 	fsts	s16, [sp, #140]
  4ac9f8:	e3520000 	cmp	r2, #0	; 0x0
  4ac9fc:	ed8d8a24 	fsts	s16, [sp, #144]
  4aca00:	e5cd8098 	strb	r8, [sp, #152]
  4aca04:	ed8d8a19 	fsts	s16, [sp, #100]
  4aca08:	ed8d8a1d 	fsts	s16, [sp, #116]
  4aca0c:	ed8d8a21 	fsts	s16, [sp, #132]
  4aca10:	ee765aa6 	fadds	s11, s13, s13
  4aca14:	eef0aa68 	fcpys	s21, s17
  4aca18:	ee651a07 	fmuls	s3, s10, s14
  4aca1c:	ee374aa7 	fadds	s8, s15, s15
  4aca20:	ee46aae5 	fnmacs	s21, s13, s11
  4aca24:	ee654aa7 	fmuls	s9, s11, s15
  4aca28:	ee673a84 	fmuls	s7, s15, s8
  4aca2c:	ee670a27 	fmuls	s1, s14, s15
  4aca30:	ee245a06 	fmuls	s10, s8, s12
  4aca34:	ee271a06 	fmuls	s2, s14, s12
  4aca38:	ee274a26 	fmuls	s8, s14, s13
  4aca3c:	ee657a86 	fmuls	s15, s11, s12
  4aca40:	ee785ae1 	fsubs	s11, s17, s3
  4aca44:	ee34aa45 	fsubs	s20, s8, s10
  4aca48:	ee709aa7 	fadds	s19, s1, s15
  4aca4c:	ed8daa1a 	fsts	s20, [sp, #104]
  4aca50:	ee746ac1 	fsubs	s13, s9, s2
  4aca54:	edcd9a1e 	fsts	s19, [sp, #120]
  4aca58:	ee7a1ae1 	fsubs	s3, s21, s3
  4aca5c:	edcd6a1f 	fsts	s13, [sp, #124]
  4aca60:	ee755ae3 	fsubs	s11, s11, s7
  4aca64:	edcd1a20 	fsts	s3, [sp, #128]
  4aca68:	ee7aaae3 	fsubs	s21, s21, s7
  4aca6c:	edcd5a1b 	fsts	s11, [sp, #108]
  4aca70:	ee345a05 	fadds	s10, s8, s10
  4aca74:	edcdaa16 	fsts	s21, [sp, #88]
  4aca78:	ee700ae7 	fsubs	s1, s1, s15
  4aca7c:	ed8d5a17 	fsts	s10, [sp, #92]
  4aca80:	ee311a24 	fadds	s2, s2, s9
  4aca84:	edcd0a18 	fsts	s1, [sp, #96]
  4aca88:	ed8d1a1c 	fsts	s2, [sp, #112]
  4aca8c:	ed93ba01 	flds	s22, [r3, #4]
  4aca90:	ed8dba22 	fsts	s22, [sp, #136]
  4aca94:	ed937a02 	flds	s14, [r3, #8]
  4aca98:	ed8d7a23 	fsts	s14, [sp, #140]
  4aca9c:	ed930a03 	flds	s0, [r3, #12]
  4acaa0:	e5cd8054 	strb	r8, [sp, #84]
  4acaa4:	ed8d0a24 	fsts	s0, [sp, #144]
  4acaa8:	1a0000e5 	bne	4ace44 <_ZN12ParentMarker11SetRotationERKN6glitch4core10quaternionE+0x5b0>
  4acaac:	eddd4a2d 	flds	s9, [sp, #180]
  4acab0:	ed9dfa2b 	flds	s30, [sp, #172]
  4acab4:	edddea2c 	flds	s29, [sp, #176]
  4acab8:	ee677a24 	fmuls	s15, s14, s9
  4acabc:	edddda27 	flds	s27, [sp, #156]
  4acac0:	ed9dda28 	flds	s26, [sp, #160]
  4acac4:	ed9dea29 	flds	s28, [sp, #164]
  4acac8:	ed9dca2f 	flds	s24, [sp, #188]
  4acacc:	edddba30 	flds	s23, [sp, #192]
  4acad0:	edddca31 	flds	s25, [sp, #196]
  4acad4:	ed8d8a08 	fsts	s16, [sp, #32]
  4acad8:	ed8d8a0c 	fsts	s16, [sp, #48]
  4acadc:	ed8d8a10 	fsts	s16, [sp, #64]
  4acae0:	edcd8a14 	fsts	s17, [sp, #80]
  4acae4:	ee242a85 	fmuls	s4, s9, s10
  4acae8:	ee642aa5 	fmuls	s5, s9, s11
  4acaec:	ee243aa6 	fmuls	s6, s9, s13
  4acaf0:	ee276a0f 	fmuls	s12, s14, s30
  4acaf4:	ee6f3a05 	fmuls	s7, s30, s10
  4acaf8:	ee2e4a85 	fmuls	s8, s29, s10
  4acafc:	ee6f4a25 	fmuls	s9, s30, s11
  4acb00:	ee2e5aa5 	fmuls	s10, s29, s11
  4acb04:	ee277a2e 	fmuls	s14, s14, s29
  4acb08:	ee6f5a26 	fmuls	s11, s30, s13
  4acb0c:	ee6e6aa6 	fmuls	s13, s29, s13
  4acb10:	ee4b7a0e 	fmacs	s15, s22, s28
  4acb14:	ee0b6a2d 	fmacs	s12, s22, s27
  4acb18:	ee0b7a0d 	fmacs	s14, s22, s26
  4acb1c:	ee4d5aa9 	fmacs	s11, s27, s19
  4acb20:	ee4d6a29 	fmacs	s13, s26, s19
  4acb24:	ee0e2a2a 	fmacs	s4, s28, s21
  4acb28:	ee4e2a0a 	fmacs	s5, s28, s20
  4acb2c:	ee0e3a29 	fmacs	s6, s28, s19
  4acb30:	ee4d3aaa 	fmacs	s7, s27, s21
  4acb34:	ee0d4a2a 	fmacs	s8, s26, s21
  4acb38:	ee4d4a8a 	fmacs	s9, s27, s20
  4acb3c:	ee0d5a0a 	fmacs	s10, s26, s20
  4acb40:	ee4c5a21 	fmacs	s11, s24, s3
  4acb44:	ee4b6aa1 	fmacs	s13, s23, s3
  4acb48:	edcd5a0d 	fsts	s11, [sp, #52]
  4acb4c:	eddd5a33 	flds	s11, [sp, #204]
  4acb50:	ee407a2c 	fmacs	s15, s0, s25
  4acb54:	edcd6a0e 	fsts	s13, [sp, #56]
  4acb58:	eddd6a34 	flds	s13, [sp, #208]
  4acb5c:	ee006a0c 	fmacs	s12, s0, s24
  4acb60:	ee007a2b 	fmacs	s14, s0, s23
  4acb64:	ee0c2aa0 	fmacs	s4, s25, s1
  4acb68:	ee4c2a81 	fmacs	s5, s25, s2
  4acb6c:	ed8d2a07 	fsts	s4, [sp, #28]
  4acb70:	ee0c3aa1 	fmacs	s6, s25, s3
  4acb74:	edcd2a0b 	fsts	s5, [sp, #44]
  4acb78:	ee4c3a20 	fmacs	s7, s24, s1
  4acb7c:	ed8d3a0f 	fsts	s6, [sp, #60]
  4acb80:	ee0b4aa0 	fmacs	s8, s23, s1
  4acb84:	edcd3a05 	fsts	s7, [sp, #20]
  4acb88:	ee4c4a01 	fmacs	s9, s24, s2
  4acb8c:	ed8d4a06 	fsts	s8, [sp, #24]
  4acb90:	ee0b5a81 	fmacs	s10, s23, s2
  4acb94:	edcd4a09 	fsts	s9, [sp, #36]
  4acb98:	ee377a26 	fadds	s14, s14, s13
  4acb9c:	eddd6a35 	flds	s13, [sp, #212]
  4acba0:	ed8d5a0a 	fsts	s10, [sp, #40]
  4acba4:	ee366a25 	fadds	s12, s12, s11
  4acba8:	ed8d7a12 	fsts	s14, [sp, #72]
  4acbac:	ee777aa6 	fadds	s15, s15, s13
  4acbb0:	ed8d6a11 	fsts	s12, [sp, #68]
  4acbb4:	edcd7a13 	fsts	s15, [sp, #76]
  4acbb8:	e1a0e009 	mov	lr, r9
  4acbbc:	e1a0c00a 	mov	ip, sl
  4acbc0:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  4acbc4:	e5cd8098 	strb	r8, [sp, #152]
  4acbc8:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  4acbcc:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  4acbd0:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  4acbd4:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  4acbd8:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  4acbdc:	e89e000f 	ldm	lr, {r0, r1, r2, r3}
  4acbe0:	e88c000f 	stm	ip, {r0, r1, r2, r3}
  4acbe4:	e5dd3054 	ldrb	r3, [sp, #84]
  4acbe8:	e5cd3098 	strb	r3, [sp, #152]
  4acbec:	ed9d7a16 	flds	s14, [sp, #88]
  4acbf0:	eddd7a1b 	flds	s15, [sp, #108]
  4acbf4:	ee376a27 	fadds	s12, s14, s15
  4acbf8:	eddd6a20 	flds	s13, [sp, #128]
  4acbfc:	e7973005 	ldr	r3, [r7, r5]
  4acc00:	e5932000 	ldr	r2, [r3]
  4acc04:	e5927084 	ldr	r7, [r2, #132]
  4acc08:	ee366a26 	fadds	s12, s12, s13
  4acc0c:	eeb56ac0 	fcmpezs	s12
  4acc10:	eef1fa10 	fmstat
  4acc14:	ca00006c 	bgt	4acdcc <_ZN12ParentMarker11SetRotationERKN6glitch4core10quaternionE+0x538>
  4acc18:	eeb47ae7 	fcmpes	s14, s15
  4acc1c:	eef1fa10 	fmstat
  4acc20:	da000047 	ble	4acd44 <_ZN12ParentMarker11SetRotationERKN6glitch4core10quaternionE+0x4b0>
  4acc24:	eeb47ae6 	fcmpes	s14, s13
  4acc28:	eef1fa10 	fmstat
  4acc2c:	da000044 	ble	4acd44 <_ZN12ParentMarker11SetRotationERKN6glitch4core10quaternionE+0x4b0>
  4acc30:	ee377a28 	fadds	s14, s14, s17
  4acc34:	ee777a67 	fsubs	s15, s14, s15
  4acc38:	ee776ae6 	fsubs	s13, s15, s13
  4acc3c:	eeb16ae6 	fsqrts	s12, s13
  4acc40:	eeb46a46 	fcmps	s12, s12
  4acc44:	eef1fa10 	fmstat
  4acc48:	0a000004 	beq	4acc60 <_ZN12ParentMarker11SetRotationERKN6glitch4core10quaternionE+0x3cc>
  4acc4c:	ee160a90 	fmrs	r0, s13
  4acc50:	e58d3004 	str	r3, [sp, #4]
  4acc54:	ebfb0ef3 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4acc58:	e59d3004 	ldr	r3, [sp, #4]
  4acc5c:	ee060a10 	fmsr	s12, r0
  4acc60:	eec97a06 	fdivs	s15, s18, s12
  4acc64:	eddd6a17 	flds	s13, [sp, #92]
  4acc68:	eddd5a1e 	flds	s11, [sp, #120]
  4acc6c:	ed9d7a1a 	flds	s14, [sp, #104]
  4acc70:	ed9d5a1f 	flds	s10, [sp, #124]
  4acc74:	ee367a87 	fadds	s14, s13, s14
  4acc78:	eddd6a18 	flds	s13, [sp, #96]
  4acc7c:	ee756aa6 	fadds	s13, s11, s13
  4acc80:	eddd5a1c 	flds	s11, [sp, #112]
  4acc84:	ee755a65 	fsubs	s11, s10, s11
  4acc88:	ee277a87 	fmuls	s14, s15, s14
  4acc8c:	ee675aa5 	fmuls	s11, s15, s11
  4acc90:	ed8d7a39 	fsts	s14, [sp, #228]
  4acc94:	ee677aa6 	fmuls	s15, s15, s13
  4acc98:	edcd5a3b 	fsts	s11, [sp, #236]
  4acc9c:	eddd6a39 	flds	s13, [sp, #228]
  4acca0:	ee267a09 	fmuls	s14, s12, s18
  4acca4:	edcd7a3a 	fsts	s15, [sp, #232]
  4acca8:	eeb06a65 	fcpys	s12, s11
  4accac:	eef16a66 	fnegs	s13, s13
  4accb0:	ee667aa6 	fmuls	s15, s13, s13
  4accb4:	edcd6a39 	fsts	s13, [sp, #228]
  4accb8:	eeb17a47 	fnegs	s14, s14
  4accbc:	ee477a07 	fmacs	s15, s14, s14
  4accc0:	ed8d7a38 	fsts	s14, [sp, #224]
  4accc4:	ed9d7a3a 	flds	s14, [sp, #232]
  4accc8:	eeb17a47 	fnegs	s14, s14
  4acccc:	ee477a07 	fmacs	s15, s14, s14
  4accd0:	ed8d7a3a 	fsts	s14, [sp, #232]
  4accd4:	ee467a06 	fmacs	s15, s12, s12
  4accd8:	eef57a40 	fcmpzs	s15
  4accdc:	eef1fa10 	fmstat
  4acce0:	0affff1c 	beq	4ac958 <_ZN12ParentMarker11SetRotationERKN6glitch4core10quaternionE+0xc4>
  4acce4:	eeb17ae7 	fsqrts	s14, s15
  4acce8:	eeb47a47 	fcmps	s14, s14
  4accec:	eef1fa10 	fmstat
  4accf0:	0a000005 	beq	4acd0c <_ZN12ParentMarker11SetRotationERKN6glitch4core10quaternionE+0x478>
  4accf4:	ee170a90 	fmrs	r0, s15
  4accf8:	e58d3004 	str	r3, [sp, #4]
  4accfc:	ebfb0ec9 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4acd00:	e59d3004 	ldr	r3, [sp, #4]
  4acd04:	ed9d6a3b 	flds	s12, [sp, #236]
  4acd08:	ee070a10 	fmsr	s14, r0
  4acd0c:	eec87a87 	fdivs	s15, s17, s14
  4acd10:	eddd6a38 	flds	s13, [sp, #224]
  4acd14:	ee267a27 	fmuls	s14, s12, s15
  4acd18:	ee666aa7 	fmuls	s13, s13, s15
  4acd1c:	ed8d7a3b 	fsts	s14, [sp, #236]
  4acd20:	ed9d7a39 	flds	s14, [sp, #228]
  4acd24:	edcd6a38 	fsts	s13, [sp, #224]
  4acd28:	ee277a27 	fmuls	s14, s14, s15
  4acd2c:	eddd6a3a 	flds	s13, [sp, #232]
  4acd30:	ee667aa7 	fmuls	s15, s13, s15
  4acd34:	ed8d7a39 	fsts	s14, [sp, #228]
  4acd38:	edcd7a3a 	fsts	s15, [sp, #232]
  4acd3c:	eaffff05 	b	4ac958 <_ZN12ParentMarker11SetRotationERKN6glitch4core10quaternionE+0xc4>
  4acd40:	00000000 	.word	0x00000000
  4acd44:	eef47ae6 	fcmpes	s15, s13
  4acd48:	eef1fa10 	fmstat
  4acd4c:	da000042 	ble	4ace5c <_ZN12ParentMarker11SetRotationERKN6glitch4core10quaternionE+0x5c8>
  4acd50:	ee777aa8 	fadds	s15, s15, s17
  4acd54:	ee377ac7 	fsubs	s14, s15, s14
  4acd58:	ee776a66 	fsubs	s13, s14, s13
  4acd5c:	eeb16ae6 	fsqrts	s12, s13
  4acd60:	eeb46a46 	fcmps	s12, s12
  4acd64:	eef1fa10 	fmstat
  4acd68:	0a000004 	beq	4acd80 <_ZN12ParentMarker11SetRotationERKN6glitch4core10quaternionE+0x4ec>
  4acd6c:	ee160a90 	fmrs	r0, s13
  4acd70:	e58d3004 	str	r3, [sp, #4]
  4acd74:	ebfb0eab 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4acd78:	e59d3004 	ldr	r3, [sp, #4]
  4acd7c:	ee060a10 	fmsr	s12, r0
  4acd80:	eec97a06 	fdivs	s15, s18, s12
  4acd84:	eddd6a1c 	flds	s13, [sp, #112]
  4acd88:	ed9d7a1f 	flds	s14, [sp, #124]
  4acd8c:	eddd5a18 	flds	s11, [sp, #96]
  4acd90:	ee367a87 	fadds	s14, s13, s14
  4acd94:	eddd6a1e 	flds	s13, [sp, #120]
  4acd98:	ee756ae6 	fsubs	s13, s11, s13
  4acd9c:	ee676aa6 	fmuls	s13, s15, s13
  4acda0:	ee277a87 	fmuls	s14, s15, s14
  4acda4:	edcd6a3b 	fsts	s13, [sp, #236]
  4acda8:	ee666a09 	fmuls	s13, s12, s18
  4acdac:	ed8d7a3a 	fsts	s14, [sp, #232]
  4acdb0:	ed9d6a17 	flds	s12, [sp, #92]
  4acdb4:	ed9d7a1a 	flds	s14, [sp, #104]
  4acdb8:	ee367a07 	fadds	s14, s12, s14
  4acdbc:	edcd6a39 	fsts	s13, [sp, #228]
  4acdc0:	ed9d6a3b 	flds	s12, [sp, #236]
  4acdc4:	ee277a87 	fmuls	s14, s15, s14
  4acdc8:	eaffffb7 	b	4accac <_ZN12ParentMarker11SetRotationERKN6glitch4core10quaternionE+0x418>
  4acdcc:	ee366a28 	fadds	s12, s12, s17
  4acdd0:	eef17ac6 	fsqrts	s15, s12
  4acdd4:	eef47a67 	fcmps	s15, s15
  4acdd8:	eef1fa10 	fmstat
  4acddc:	0a000004 	beq	4acdf4 <_ZN12ParentMarker11SetRotationERKN6glitch4core10quaternionE+0x560>
  4acde0:	ee160a10 	fmrs	r0, s12
  4acde4:	e58d3004 	str	r3, [sp, #4]
  4acde8:	ebfb0e8e 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4acdec:	e59d3004 	ldr	r3, [sp, #4]
  4acdf0:	ee070a90 	fmsr	s15, r0
  4acdf4:	ee897a27 	fdivs	s14, s18, s15
  4acdf8:	eddd6a1e 	flds	s13, [sp, #120]
  4acdfc:	ed9d6a18 	flds	s12, [sp, #96]
  4ace00:	eddd5a1a 	flds	s11, [sp, #104]
  4ace04:	ee366a66 	fsubs	s12, s12, s13
  4ace08:	eddd6a17 	flds	s13, [sp, #92]
  4ace0c:	ee756ae6 	fsubs	s13, s11, s13
  4ace10:	ee676a26 	fmuls	s13, s14, s13
  4ace14:	ee276a06 	fmuls	s12, s14, s12
  4ace18:	edcd6a3a 	fsts	s13, [sp, #232]
  4ace1c:	ee676a89 	fmuls	s13, s15, s18
  4ace20:	ed8d6a39 	fsts	s12, [sp, #228]
  4ace24:	eddd7a1c 	flds	s15, [sp, #112]
  4ace28:	ed9d6a1f 	flds	s12, [sp, #124]
  4ace2c:	ee767a67 	fsubs	s15, s12, s15
  4ace30:	edcd6a3b 	fsts	s13, [sp, #236]
  4ace34:	eeb06a66 	fcpys	s12, s13
  4ace38:	eddd6a39 	flds	s13, [sp, #228]
  4ace3c:	ee277a27 	fmuls	s14, s14, s15
  4ace40:	eaffff99 	b	4accac <_ZN12ParentMarker11SetRotationERKN6glitch4core10quaternionE+0x418>
  4ace44:	e1a00009 	mov	r0, r9
  4ace48:	e1a0100a 	mov	r1, sl
  4ace4c:	e3a02041 	mov	r2, #65	; 0x41
  4ace50:	ebfb1057 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4ace54:	e5967094 	ldr	r7, [r6, #148]
  4ace58:	eaffff56 	b	4acbb8 <_ZN12ParentMarker11SetRotationERKN6glitch4core10quaternionE+0x324>
  4ace5c:	ee766aa8 	fadds	s13, s13, s17
  4ace60:	ee367ac7 	fsubs	s14, s13, s14
  4ace64:	ee777a67 	fsubs	s15, s14, s15
  4ace68:	eeb16ae7 	fsqrts	s12, s15
  4ace6c:	eeb46a46 	fcmps	s12, s12
  4ace70:	eef1fa10 	fmstat
  4ace74:	0a000004 	beq	4ace8c <_ZN12ParentMarker11SetRotationERKN6glitch4core10quaternionE+0x5f8>
  4ace78:	ee170a90 	fmrs	r0, s15
  4ace7c:	e58d3004 	str	r3, [sp, #4]
  4ace80:	ebfb0e68 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4ace84:	e59d3004 	ldr	r3, [sp, #4]
  4ace88:	ee060a10 	fmsr	s12, r0
  4ace8c:	eec97a06 	fdivs	s15, s18, s12
  4ace90:	eddd6a18 	flds	s13, [sp, #96]
  4ace94:	ed9d7a1e 	flds	s14, [sp, #120]
  4ace98:	eddd5a1c 	flds	s11, [sp, #112]
  4ace9c:	ed9d5a1a 	flds	s10, [sp, #104]
  4acea0:	ee367a87 	fadds	s14, s13, s14
  4acea4:	eddd6a1f 	flds	s13, [sp, #124]
  4acea8:	ee755aa6 	fadds	s11, s11, s13
  4aceac:	eddd6a17 	flds	s13, [sp, #92]
  4aceb0:	ee756a66 	fsubs	s13, s10, s13
  4aceb4:	ee676aa6 	fmuls	s13, s15, s13
  4aceb8:	ee675aa5 	fmuls	s11, s15, s11
  4acebc:	edcd6a3b 	fsts	s13, [sp, #236]
  4acec0:	ee666a09 	fmuls	s13, s12, s18
  4acec4:	edcd5a39 	fsts	s11, [sp, #228]
  4acec8:	ed9d6a3b 	flds	s12, [sp, #236]
  4acecc:	edcd6a3a 	fsts	s13, [sp, #232]
  4aced0:	ee277a87 	fmuls	s14, s15, s14
  4aced4:	eef06a65 	fcpys	s13, s11
  4aced8:	eaffff73 	b	4accac <_ZN12ParentMarker11SetRotationERKN6glitch4core10quaternionE+0x418>
  4acedc:	e28ddf43 	add	sp, sp, #268	; 0x10c
  4acee0:	ecbd8b10 	vldmia	sp!, {d8-d15}
  4acee4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

/* _ZN3Car10spinWheelsEf
 * Car::spinWheels(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4731
 * Address: 0x004e47a8  Size: 0x524
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car; source candidate from embedded path
 * Source file candidate: Car.cpp
 * Section: .text
 * Alias symbol indices: 4731
 * Status: analysis listing
 */

004e47a8 <_ZN3Car10spinWheelsEf>:
  4e47a8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4e47ac:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  4e47b0:	edd04a4f 	flds	s9, [r0, #316]
  4e47b4:	edd07a52 	flds	s15, [r0, #328]
  4e47b8:	ee247aa4 	fmuls	s14, s9, s9
  4e47bc:	ed905a51 	flds	s10, [r0, #324]
  4e47c0:	edd05a4e 	flds	s11, [r0, #312]
  4e47c4:	ed906a53 	flds	s12, [r0, #332]
  4e47c8:	edd06a50 	flds	s13, [r0, #320]
  4e47cc:	ed904a6b 	flds	s8, [r0, #428]
  4e47d0:	edd03a6c 	flds	s7, [r0, #432]
  4e47d4:	e5902488 	ldr	r2, [r0, #1160]
  4e47d8:	ee032a10 	fmsr	s6, r2
  4e47dc:	e24dd098 	sub	sp, sp, #152	; 0x98
  4e47e0:	e59032e0 	ldr	r3, [r0, #736]
  4e47e4:	ed9f8ac8 	flds	s16, [pc, #800]
  4e47e8:	ee091a90 	fmsr	s19, r1
  4e47ec:	ed8d8a23 	fsts	s16, [sp, #140]
  4e47f0:	ed8d8a24 	fsts	s16, [sp, #144]
  4e47f4:	ed8d8a25 	fsts	s16, [sp, #148]
  4e47f8:	ed8d8a20 	fsts	s16, [sp, #128]
  4e47fc:	ed8d8a21 	fsts	s16, [sp, #132]
  4e4800:	ed8d8a22 	fsts	s16, [sp, #136]
  4e4804:	e1a04000 	mov	r4, r0
  4e4808:	eddf8ac0 	flds	s17, [pc, #768]
  4e480c:	ee677aa7 	fmuls	s15, s15, s15
  4e4810:	ee057aa5 	fmacs	s14, s11, s11
  4e4814:	ee457a05 	fmacs	s15, s10, s10
  4e4818:	ee067aa6 	fmacs	s14, s13, s13
  4e481c:	ee467a06 	fmacs	s15, s12, s12
  4e4820:	ee377ac7 	fsubs	s14, s15, s14
  4e4824:	ee747a27 	fadds	s15, s8, s15
  4e4828:	ee337a87 	fadds	s14, s7, s14
  4e482c:	edc07a6b 	fsts	s15, [r0, #428]
  4e4830:	eddf7ab7 	flds	s15, [pc, #732]
  4e4834:	eef86a43 	fuitos	s13, s6
  4e4838:	ed807a6c 	fsts	s14, [r0, #432]
  4e483c:	ed9f7ab5 	flds	s14, [pc, #724]
  4e4840:	e59330a0 	ldr	r3, [r3, #160]
  4e4844:	e1a00003 	mov	r0, r3
  4e4848:	e5933000 	ldr	r3, [r3]
  4e484c:	ee267a87 	fmuls	s14, s13, s14
  4e4850:	ee697aa7 	fmuls	s15, s19, s15
  4e4854:	ee879a87 	fdivs	s18, s15, s14
  4e4858:	e1a0e00f 	mov	lr, pc
  4e485c:	e593f09c 	ldr	pc, [r3, #156]
  4e4860:	e28d108c 	add	r1, sp, #140	; 0x8c
  4e4864:	ebfefb1b 	bl	4a34d8 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  4e4868:	eddd7a23 	flds	s15, [sp, #140]
  4e486c:	e59432e0 	ldr	r3, [r4, #736]
  4e4870:	ed9d7a24 	flds	s14, [sp, #144]
  4e4874:	ee677aa8 	fmuls	s15, s15, s17
  4e4878:	ee277a28 	fmuls	s14, s14, s17
  4e487c:	edcd7a23 	fsts	s15, [sp, #140]
  4e4880:	eddd7a25 	flds	s15, [sp, #148]
  4e4884:	ee677aa8 	fmuls	s15, s15, s17
  4e4888:	ed8d7a24 	fsts	s14, [sp, #144]
  4e488c:	edcd7a25 	fsts	s15, [sp, #148]
  4e4890:	e59330f0 	ldr	r3, [r3, #240]
  4e4894:	e1a00003 	mov	r0, r3
  4e4898:	e5933000 	ldr	r3, [r3]
  4e489c:	e1a0e00f 	mov	lr, pc
  4e48a0:	e593f09c 	ldr	pc, [r3, #156]
  4e48a4:	e28d1080 	add	r1, sp, #128	; 0x80
  4e48a8:	ebfefb0a 	bl	4a34d8 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  4e48ac:	eddd7a20 	flds	s15, [sp, #128]
  4e48b0:	ee677aa8 	fmuls	s15, s15, s17
  4e48b4:	e5d43350 	ldrb	r3, [r4, #848]
  4e48b8:	ed9d7a22 	flds	s14, [sp, #136]
  4e48bc:	e3530000 	cmp	r3, #0	; 0x0
  4e48c0:	ee277a28 	fmuls	s14, s14, s17
  4e48c4:	edcd7a20 	fsts	s15, [sp, #128]
  4e48c8:	eddd7a21 	flds	s15, [sp, #132]
  4e48cc:	ee677aa8 	fmuls	s15, s15, s17
  4e48d0:	ed8d7a22 	fsts	s14, [sp, #136]
  4e48d4:	edcd7a21 	fsts	s15, [sp, #132]
  4e48d8:	0a000092 	beq	4e4b28 <_ZN3Car10spinWheelsEf+0x380>
  4e48dc:	eddf7a8e 	flds	s15, [pc, #568]
  4e48e0:	ee698aa7 	fmuls	s17, s19, s15
  4e48e4:	eddd7a24 	flds	s15, [sp, #144]
  4e48e8:	e59432e0 	ldr	r3, [r4, #736]
  4e48ec:	e28d5070 	add	r5, sp, #112	; 0x70
  4e48f0:	e28d8060 	add	r8, sp, #96	; 0x60
  4e48f4:	e1a00005 	mov	r0, r5
  4e48f8:	e59360a0 	ldr	r6, [r3, #160]
  4e48fc:	e5963000 	ldr	r3, [r6]
  4e4900:	e59370a0 	ldr	r7, [r3, #160]
  4e4904:	ee777a88 	fadds	s15, s15, s16
  4e4908:	ee172a90 	fmrs	r2, s15
  4e490c:	eddd7a25 	flds	s15, [sp, #148]
  4e4910:	ee777a88 	fadds	s15, s15, s16
  4e4914:	ee173a90 	fmrs	r3, s15
  4e4918:	eddd7a23 	flds	s15, [sp, #140]
  4e491c:	ee787aa7 	fadds	s15, s17, s15
  4e4920:	ee171a90 	fmrs	r1, s15
  4e4924:	ebfef8e9 	bl	4a2cd0 <_ZN6glitch4core10quaternion3setEfff>
  4e4928:	e1a00006 	mov	r0, r6
  4e492c:	e1a01005 	mov	r1, r5
  4e4930:	e12fff37 	blx	r7
  4e4934:	eddd7a20 	flds	s15, [sp, #128]
  4e4938:	ee788aa7 	fadds	s17, s17, s15
  4e493c:	eddd7a22 	flds	s15, [sp, #136]
  4e4940:	e59432e0 	ldr	r3, [r4, #736]
  4e4944:	e1a00008 	mov	r0, r8
  4e4948:	e59350f0 	ldr	r5, [r3, #240]
  4e494c:	e5953000 	ldr	r3, [r5]
  4e4950:	ee777a88 	fadds	s15, s15, s16
  4e4954:	e59360a0 	ldr	r6, [r3, #160]
  4e4958:	ee181a90 	fmrs	r1, s17
  4e495c:	ee173a90 	fmrs	r3, s15
  4e4960:	eddd7a21 	flds	s15, [sp, #132]
  4e4964:	ee378a88 	fadds	s16, s15, s16
  4e4968:	eddf9a67 	flds	s19, [pc, #412]
  4e496c:	ee182a10 	fmrs	r2, s16
  4e4970:	ebfef8d6 	bl	4a2cd0 <_ZN6glitch4core10quaternion3setEfff>
  4e4974:	e1a01008 	mov	r1, r8
  4e4978:	e1a00005 	mov	r0, r5
  4e497c:	e12fff36 	blx	r6
  4e4980:	e59452e0 	ldr	r5, [r4, #736]
  4e4984:	eef67a00 	fconsts	s15, #96
  4e4988:	edd51a03 	flds	s3, [r5, #12]
  4e498c:	e2853050 	add	r3, r5, #80	; 0x50
  4e4990:	ed933a03 	flds	s6, [r3, #12]
  4e4994:	ed952a04 	flds	s4, [r5, #16]
  4e4998:	edd32a04 	flds	s5, [r3, #16]
  4e499c:	ed9f5a60 	flds	s10, [pc, #384]
  4e49a0:	e5943184 	ldr	r3, [r4, #388]
  4e49a4:	edd33a11 	flds	s7, [r3, #68]
  4e49a8:	edd35a17 	flds	s11, [r3, #92]
  4e49ac:	ed936a16 	flds	s12, [r3, #88]
  4e49b0:	ed934a12 	flds	s8, [r3, #72]
  4e49b4:	edd36a15 	flds	s13, [r3, #84]
  4e49b8:	e59432c4 	ldr	r3, [r4, #708]
  4e49bc:	e2842d1b 	add	r2, r4, #1728	; 0x6c0
  4e49c0:	edd44a66 	flds	s9, [r4, #408]
  4e49c4:	e3530003 	cmp	r3, #3	; 0x3
  4e49c8:	e2822004 	add	r2, r2, #4	; 0x4
  4e49cc:	ed927a00 	flds	s14, [r2]
  4e49d0:	ee313a83 	fadds	s6, s3, s6
  4e49d4:	ee233a27 	fmuls	s6, s6, s15
  4e49d8:	ee722a22 	fadds	s5, s4, s5
  4e49dc:	ee833a05 	fdivs	s6, s6, s10
  4e49e0:	ee622aa7 	fmuls	s5, s5, s15
  4e49e4:	ee825a85 	fdivs	s10, s5, s10
  4e49e8:	ee733a63 	fsubs	s7, s6, s7
  4e49ec:	ee056aa3 	fmacs	s12, s11, s7
  4e49f0:	ee355a44 	fsubs	s10, s10, s8
  4e49f4:	ee456ac5 	fnmacs	s13, s11, s10
  4e49f8:	ee266a06 	fmuls	s12, s12, s12
  4e49fc:	ee066aa6 	fmacs	s12, s13, s13
  4e4a00:	eeb16ac6 	fsqrts	s12, s12
  4e4a04:	eeff5a00 	fconsts	s11, #240
  4e4a08:	eef76a00 	fconsts	s13, #112
  4e4a0c:	1ef06a65 	fcpysne	s13, s11
  4e4a10:	ee666a86 	fmuls	s13, s13, s12
  4e4a14:	ee067a89 	fmacs	s14, s13, s18
  4e4a18:	ee648aa7 	fmuls	s17, s9, s15
  4e4a1c:	ee173a10 	fmrs	r3, s14
  4e4a20:	e58436c4 	str	r3, [r4, #1732]
  4e4a24:	ee180a90 	fmrs	r0, s17
  4e4a28:	ee279a67 	fnmuls	s18, s14, s15
  4e4a2c:	ebfa3205 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  4e4a30:	ee080a10 	fmsr	s16, r0
  4e4a34:	ee180a90 	fmrs	r0, s17
  4e4a38:	ebfa3115 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  4e4a3c:	ee687a29 	fmuls	s15, s16, s19
  4e4a40:	ed8d8a0e 	fsts	s16, [sp, #56]
  4e4a44:	edcd7a0d 	fsts	s15, [sp, #52]
  4e4a48:	edcd7a0c 	fsts	s15, [sp, #48]
  4e4a4c:	e58d003c 	str	r0, [sp, #60]
  4e4a50:	ee190a10 	fmrs	r0, s18
  4e4a54:	ebfa31fb 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  4e4a58:	ee080a90 	fmsr	s17, r0
  4e4a5c:	ee190a10 	fmrs	r0, s18
  4e4a60:	ebfa310b 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  4e4a64:	edd47a52 	flds	s15, [r4, #328]
  4e4a68:	ee677aa7 	fmuls	s15, s15, s15
  4e4a6c:	edd46a51 	flds	s13, [r4, #324]
  4e4a70:	ed947a53 	flds	s14, [r4, #332]
  4e4a74:	edcd8a08 	fsts	s17, [sp, #32]
  4e4a78:	ee467aa6 	fmacs	s15, s13, s13
  4e4a7c:	e58d002c 	str	r0, [sp, #44]
  4e4a80:	ee477a07 	fmacs	s15, s14, s14
  4e4a84:	ee288aa9 	fmuls	s16, s17, s19
  4e4a88:	eef47ae9 	fcmpes	s15, s19
  4e4a8c:	ed8d8a0a 	fsts	s16, [sp, #40]
  4e4a90:	ed8d8a09 	fsts	s16, [sp, #36]
  4e4a94:	eef1fa10 	fmstat
  4e4a98:	da000072 	ble	4e4c68 <_ZN3Car10spinWheelsEf+0x4c0>
  4e4a9c:	e5958000 	ldr	r8, [r5]
  4e4aa0:	e28d7010 	add	r7, sp, #16	; 0x10
  4e4aa4:	e28d5020 	add	r5, sp, #32	; 0x20
  4e4aa8:	e28d6030 	add	r6, sp, #48	; 0x30
  4e4aac:	e1a02005 	mov	r2, r5
  4e4ab0:	e1a00007 	mov	r0, r7
  4e4ab4:	e5983000 	ldr	r3, [r8]
  4e4ab8:	e1a01006 	mov	r1, r6
  4e4abc:	e1a0900d 	mov	r9, sp
  4e4ac0:	e593a0a0 	ldr	sl, [r3, #160]
  4e4ac4:	ebfef992 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  4e4ac8:	e1a00008 	mov	r0, r8
  4e4acc:	e1a01007 	mov	r1, r7
  4e4ad0:	e12fff3a 	blx	sl
  4e4ad4:	e59432e0 	ldr	r3, [r4, #736]
  4e4ad8:	e1a01006 	mov	r1, r6
  4e4adc:	e1a02005 	mov	r2, r5
  4e4ae0:	e1a0000d 	mov	r0, sp
  4e4ae4:	e5934050 	ldr	r4, [r3, #80]
  4e4ae8:	e5943000 	ldr	r3, [r4]
  4e4aec:	e59350a0 	ldr	r5, [r3, #160]
  4e4af0:	ebfef987 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  4e4af4:	e1a00004 	mov	r0, r4
  4e4af8:	e1a0100d 	mov	r1, sp
  4e4afc:	e12fff35 	blx	r5
  4e4b00:	e28dd098 	add	sp, sp, #152	; 0x98
  4e4b04:	ecbd8b06 	vldmia	sp!, {d8-d10}
  4e4b08:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4e4b0c:	00000000 	.word	0x00000000
  4e4b10:	3c8efa35 	.word	0x3c8efa35
  4e4b14:	3a83126f 	.word	0x3a83126f
  4e4b18:	3c23d70a 	.word	0x3c23d70a
  4e4b1c:	42480000 	.word	0x42480000
  4e4b20:	009a3f78 	.word	0x009a3f78
  4e4b24:	42c80000 	.word	0x42c80000
  4e4b28:	e59422e0 	ldr	r2, [r4, #736]
  4e4b2c:	ed5f8a04 	flds	s17, [pc, #-16]
  4e4b30:	e5943184 	ldr	r3, [r4, #388]
  4e4b34:	ed935a11 	flds	s10, [r3, #68]
  4e4b38:	e28210a0 	add	r1, r2, #160	; 0xa0
  4e4b3c:	edd17a03 	flds	s15, [r1, #12]
  4e4b40:	eec74aa8 	fdivs	s9, s15, s17
  4e4b44:	edd15a04 	flds	s11, [r1, #16]
  4e4b48:	edd36a17 	flds	s13, [r3, #92]
  4e4b4c:	ed937a16 	flds	s14, [r3, #88]
  4e4b50:	ed936a12 	flds	s12, [r3, #72]
  4e4b54:	edd37a15 	flds	s15, [r3, #84]
  4e4b58:	e59432c4 	ldr	r3, [r4, #708]
  4e4b5c:	e28d5050 	add	r5, sp, #80	; 0x50
  4e4b60:	e59260a0 	ldr	r6, [r2, #160]
  4e4b64:	e1a00005 	mov	r0, r5
  4e4b68:	e3530003 	cmp	r3, #3	; 0x3
  4e4b6c:	e28d8040 	add	r8, sp, #64	; 0x40
  4e4b70:	e5963000 	ldr	r3, [r6]
  4e4b74:	e59370a0 	ldr	r7, [r3, #160]
  4e4b78:	eec55aa8 	fdivs	s11, s11, s17
  4e4b7c:	ee345ac5 	fsubs	s10, s9, s10
  4e4b80:	ee067a85 	fmacs	s14, s13, s10
  4e4b84:	ee356ac6 	fsubs	s12, s11, s12
  4e4b88:	ee467ac6 	fnmacs	s15, s13, s12
  4e4b8c:	ee277a07 	fmuls	s14, s14, s14
  4e4b90:	ee077aa7 	fmacs	s14, s15, s15
  4e4b94:	eeb17ac7 	fsqrts	s14, s14
  4e4b98:	eef79a00 	fconsts	s19, #112
  4e4b9c:	eebfaa00 	fconsts	s20, #240
  4e4ba0:	0ef07a4a 	fcpyseq	s15, s20
  4e4ba4:	1ef07a69 	fcpysne	s15, s19
  4e4ba8:	ee277a87 	fmuls	s14, s15, s14
  4e4bac:	eddd7a23 	flds	s15, [sp, #140]
  4e4bb0:	ee477a09 	fmacs	s15, s14, s18
  4e4bb4:	ee171a90 	fmrs	r1, s15
  4e4bb8:	eddd7a24 	flds	s15, [sp, #144]
  4e4bbc:	ee777a88 	fadds	s15, s15, s16
  4e4bc0:	ee172a90 	fmrs	r2, s15
  4e4bc4:	eddd7a25 	flds	s15, [sp, #148]
  4e4bc8:	ee777a88 	fadds	s15, s15, s16
  4e4bcc:	ee173a90 	fmrs	r3, s15
  4e4bd0:	ebfef83e 	bl	4a2cd0 <_ZN6glitch4core10quaternion3setEfff>
  4e4bd4:	e1a00006 	mov	r0, r6
  4e4bd8:	e1a01005 	mov	r1, r5
  4e4bdc:	e12fff37 	blx	r7
  4e4be0:	e59422e0 	ldr	r2, [r4, #736]
  4e4be4:	e5943184 	ldr	r3, [r4, #388]
  4e4be8:	ed935a11 	flds	s10, [r3, #68]
  4e4bec:	e28210f0 	add	r1, r2, #240	; 0xf0
  4e4bf0:	edd14a03 	flds	s9, [r1, #12]
  4e4bf4:	eec44aa8 	fdivs	s9, s9, s17
  4e4bf8:	edd15a04 	flds	s11, [r1, #16]
  4e4bfc:	edd36a17 	flds	s13, [r3, #92]
  4e4c00:	ed937a16 	flds	s14, [r3, #88]
  4e4c04:	ed936a12 	flds	s12, [r3, #72]
  4e4c08:	edd37a15 	flds	s15, [r3, #84]
  4e4c0c:	e59432c4 	ldr	r3, [r4, #708]
  4e4c10:	e1a00008 	mov	r0, r8
  4e4c14:	e59250f0 	ldr	r5, [r2, #240]
  4e4c18:	e3530003 	cmp	r3, #3	; 0x3
  4e4c1c:	e5953000 	ldr	r3, [r5]
  4e4c20:	e59360a0 	ldr	r6, [r3, #160]
  4e4c24:	eec55aa8 	fdivs	s11, s11, s17
  4e4c28:	ee345ac5 	fsubs	s10, s9, s10
  4e4c2c:	ee067a85 	fmacs	s14, s13, s10
  4e4c30:	ee356ac6 	fsubs	s12, s11, s12
  4e4c34:	ee467ac6 	fnmacs	s15, s13, s12
  4e4c38:	ee277a07 	fmuls	s14, s14, s14
  4e4c3c:	ee077aa7 	fmacs	s14, s15, s15
  4e4c40:	eddd7a22 	flds	s15, [sp, #136]
  4e4c44:	eeb17ac7 	fsqrts	s14, s14
  4e4c48:	0ef09a4a 	fcpyseq	s19, s20
  4e4c4c:	ee297a87 	fmuls	s14, s19, s14
  4e4c50:	ee777a88 	fadds	s15, s15, s16
  4e4c54:	ee173a90 	fmrs	r3, s15
  4e4c58:	eddd7a20 	flds	s15, [sp, #128]
  4e4c5c:	ee477a09 	fmacs	s15, s14, s18
  4e4c60:	ee171a90 	fmrs	r1, s15
  4e4c64:	eaffff3d 	b	4e4960 <_ZN3Car10spinWheelsEf+0x1b8>
  4e4c68:	e59437d0 	ldr	r3, [r4, #2000]
  4e4c6c:	e51f2154 	ldr	r2, [pc, #-340]	; 4e4b20 <_ZN3Car10spinWheelsEf+0x378>
  4e4c70:	e3530000 	cmp	r3, #0	; 0x0
  4e4c74:	e79f2002 	ldr	r2, [pc, r2]
  4e4c78:	d3a03000 	movle	r3, #0	; 0x0
  4e4c7c:	c59437dc 	ldrgt	r3, [r4, #2012]
  4e4c80:	e5922000 	ldr	r2, [r2]
  4e4c84:	c5933000 	ldrgt	r3, [r3]
  4e4c88:	e1520003 	cmp	r2, r3
  4e4c8c:	0affff82 	beq	4e4a9c <_ZN3Car10spinWheelsEf+0x2f4>
  4e4c90:	e5953000 	ldr	r3, [r5]
  4e4c94:	e28d5020 	add	r5, sp, #32	; 0x20
  4e4c98:	e1a01005 	mov	r1, r5
  4e4c9c:	e1a00003 	mov	r0, r3
  4e4ca0:	e5933000 	ldr	r3, [r3]
  4e4ca4:	e1a0e00f 	mov	lr, pc
  4e4ca8:	e593f0a0 	ldr	pc, [r3, #160]
  4e4cac:	e59432e0 	ldr	r3, [r4, #736]
  4e4cb0:	e1a01005 	mov	r1, r5
  4e4cb4:	e5933050 	ldr	r3, [r3, #80]
  4e4cb8:	e1a00003 	mov	r0, r3
  4e4cbc:	e5933000 	ldr	r3, [r3]
  4e4cc0:	e1a0e00f 	mov	lr, pc
  4e4cc4:	e593f0a0 	ldr	pc, [r3, #160]
  4e4cc8:	eaffff8c 	b	4e4b00 <_ZN3Car10spinWheelsEf+0x358>

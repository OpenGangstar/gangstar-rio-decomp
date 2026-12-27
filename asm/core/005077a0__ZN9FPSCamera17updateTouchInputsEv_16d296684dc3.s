/* _ZN9FPSCamera17updateTouchInputsEv
 * FPSCamera::updateTouchInputs()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2517
 * Address: 0x005077a0  Size: 0x30c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FPSCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2517
 * Status: analysis listing
 */

005077a0 <_ZN9FPSCamera17updateTouchInputsEv>:
  5077a0:	e59f32fc 	ldr	r3, [pc, #764]	; 507aa4 <_ZN9FPSCamera17updateTouchInputsEv+0x304>
  5077a4:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5077a8:	e79f3003 	ldr	r3, [pc, r3]
  5077ac:	e24dd014 	sub	sp, sp, #20	; 0x14
  5077b0:	e1a0a000 	mov	sl, r0
  5077b4:	e5935000 	ldr	r5, [r3]
  5077b8:	e28d7008 	add	r7, sp, #8	; 0x8
  5077bc:	e1a00007 	mov	r0, r7
  5077c0:	e1a0600d 	mov	r6, sp
  5077c4:	e1a01005 	mov	r1, r5
  5077c8:	e5953000 	ldr	r3, [r5]
  5077cc:	e1a0e00f 	mov	lr, pc
  5077d0:	e593f054 	ldr	pc, [r3, #84]
  5077d4:	e58dd000 	str	sp, [sp]
  5077d8:	e58dd004 	str	sp, [sp, #4]
  5077dc:	e59d4008 	ldr	r4, [sp, #8]
  5077e0:	ea000011 	b	50782c <_ZN9FPSCamera17updateTouchInputsEv+0x8c>
  5077e4:	e5941008 	ldr	r1, [r4, #8]
  5077e8:	e5953000 	ldr	r3, [r5]
  5077ec:	e1a0e00f 	mov	lr, pc
  5077f0:	e593f044 	ldr	pc, [r3, #68]
  5077f4:	e5941008 	ldr	r1, [r4, #8]
  5077f8:	e5953000 	ldr	r3, [r5]
  5077fc:	e1a00005 	mov	r0, r5
  507800:	e1a0e00f 	mov	lr, pc
  507804:	e593f03c 	ldr	pc, [r3, #60]
  507808:	e1a08000 	mov	r8, r0
  50780c:	e3a0000c 	mov	r0, #12	; 0xc
  507810:	ebfa12d4 	bl	38c368 <_Z11CustomAllocj>
  507814:	e1a0100d 	mov	r1, sp
  507818:	e1a03000 	mov	r3, r0
  50781c:	e3730008 	cmn	r3, #8	; 0x8
  507820:	15838008 	strne	r8, [r3, #8]
  507824:	eb1ccefd 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  507828:	e5944000 	ldr	r4, [r4]
  50782c:	e1540007 	cmp	r4, r7
  507830:	e1a00005 	mov	r0, r5
  507834:	1affffea 	bne	5077e4 <_ZN9FPSCamera17updateTouchInputsEv+0x44>
  507838:	e59f3268 	ldr	r3, [pc, #616]	; 507aa8 <_ZN9FPSCamera17updateTouchInputsEv+0x308>
  50783c:	e79f3003 	ldr	r3, [pc, r3]
  507840:	e5d32000 	ldrb	r2, [r3]
  507844:	e3520000 	cmp	r2, #0	; 0x0
  507848:	0a00001a 	beq	5078b8 <_ZN9FPSCamera17updateTouchInputsEv+0x118>
  50784c:	e59d0000 	ldr	r0, [sp]
  507850:	e3a03000 	mov	r3, #0	; 0x0
  507854:	e3e02000 	mvn	r2, #0	; 0x0
  507858:	e58a3060 	str	r3, [sl, #96]
  50785c:	e1500006 	cmp	r0, r6
  507860:	e58a204c 	str	r2, [sl, #76]
  507864:	e58a3054 	str	r3, [sl, #84]
  507868:	e58a3058 	str	r3, [sl, #88]
  50786c:	e58a305c 	str	r3, [sl, #92]
  507870:	0a000005 	beq	50788c <_ZN9FPSCamera17updateTouchInputsEv+0xec>
  507874:	e5904000 	ldr	r4, [r0]
  507878:	e3a01000 	mov	r1, #0	; 0x0
  50787c:	ebfa12bf 	bl	38c380 <_Z10CustomFreePvi>
  507880:	e1540006 	cmp	r4, r6
  507884:	e1a00004 	mov	r0, r4
  507888:	1afffff9 	bne	507874 <_ZN9FPSCamera17updateTouchInputsEv+0xd4>
  50788c:	e59d0008 	ldr	r0, [sp, #8]
  507890:	e1500007 	cmp	r0, r7
  507894:	0a000005 	beq	5078b0 <_ZN9FPSCamera17updateTouchInputsEv+0x110>
  507898:	e5904000 	ldr	r4, [r0]
  50789c:	e3a01000 	mov	r1, #0	; 0x0
  5078a0:	ebfa12b6 	bl	38c380 <_Z10CustomFreePvi>
  5078a4:	e1540007 	cmp	r4, r7
  5078a8:	e1a00004 	mov	r0, r4
  5078ac:	1afffff9 	bne	507898 <_ZN9FPSCamera17updateTouchInputsEv+0xf8>
  5078b0:	e28dd014 	add	sp, sp, #20	; 0x14
  5078b4:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  5078b8:	edda7a1c 	flds	s15, [sl, #112]
  5078bc:	ee677aa7 	fmuls	s15, s15, s15
  5078c0:	ed9a7a1b 	flds	s14, [sl, #108]
  5078c4:	ee477a07 	fmacs	s15, s14, s14
  5078c8:	eeb76ae7 	fcvtds	d6, s15
  5078cc:	ed9f7b71 	vldr	d7, [pc, #452]	; 507a98 <_ZN9FPSCamera17updateTouchInputsEv+0x2f8>
  5078d0:	eeb46bc7 	fcmped	d6, d7
  5078d4:	eef1fa10 	fmstat
  5078d8:	caffffdb 	bgt	50784c <_ZN9FPSCamera17updateTouchInputsEv+0xac>
  5078dc:	e59d1000 	ldr	r1, [sp]
  5078e0:	e1510006 	cmp	r1, r6
  5078e4:	e1a00001 	mov	r0, r1
  5078e8:	11a03001 	movne	r3, r1
  5078ec:	0a000003 	beq	507900 <_ZN9FPSCamera17updateTouchInputsEv+0x160>
  5078f0:	e5933000 	ldr	r3, [r3]
  5078f4:	e2822001 	add	r2, r2, #1	; 0x1
  5078f8:	e1530006 	cmp	r3, r6
  5078fc:	1afffffb 	bne	5078f0 <_ZN9FPSCamera17updateTouchInputsEv+0x150>
  507900:	e59a304c 	ldr	r3, [sl, #76]
  507904:	e1530002 	cmp	r3, r2
  507908:	0a00003b 	beq	5079fc <_ZN9FPSCamera17updateTouchInputsEv+0x25c>
  50790c:	e1510006 	cmp	r1, r6
  507910:	0a000057 	beq	507a74 <_ZN9FPSCamera17updateTouchInputsEv+0x2d4>
  507914:	e3a03000 	mov	r3, #0	; 0x0
  507918:	e5900000 	ldr	r0, [r0]
  50791c:	e2833001 	add	r3, r3, #1	; 0x1
  507920:	e1500006 	cmp	r0, r6
  507924:	1afffffb 	bne	507918 <_ZN9FPSCamera17updateTouchInputsEv+0x178>
  507928:	e3530001 	cmp	r3, #1	; 0x1
  50792c:	e58a304c 	str	r3, [sl, #76]
  507930:	0a00003a 	beq	507a20 <_ZN9FPSCamera17updateTouchInputsEv+0x280>
  507934:	e3530002 	cmp	r3, #2	; 0x2
  507938:	0a000015 	beq	507994 <_ZN9FPSCamera17updateTouchInputsEv+0x1f4>
  50793c:	e1a00001 	mov	r0, r1
  507940:	e3a03000 	mov	r3, #0	; 0x0
  507944:	e58a3058 	str	r3, [sl, #88]
  507948:	e58a3054 	str	r3, [sl, #84]
  50794c:	e1500006 	cmp	r0, r6
  507950:	0a000005 	beq	50796c <_ZN9FPSCamera17updateTouchInputsEv+0x1cc>
  507954:	e5904000 	ldr	r4, [r0]
  507958:	e3a01000 	mov	r1, #0	; 0x0
  50795c:	ebfa1287 	bl	38c380 <_Z10CustomFreePvi>
  507960:	e1540006 	cmp	r4, r6
  507964:	e1a00004 	mov	r0, r4
  507968:	1afffff9 	bne	507954 <_ZN9FPSCamera17updateTouchInputsEv+0x1b4>
  50796c:	e59d0008 	ldr	r0, [sp, #8]
  507970:	e1500007 	cmp	r0, r7
  507974:	0affffcd 	beq	5078b0 <_ZN9FPSCamera17updateTouchInputsEv+0x110>
  507978:	e5904000 	ldr	r4, [r0]
  50797c:	e3a01000 	mov	r1, #0	; 0x0
  507980:	ebfa127e 	bl	38c380 <_Z10CustomFreePvi>
  507984:	e1540007 	cmp	r4, r7
  507988:	e1a00004 	mov	r0, r4
  50798c:	1afffff9 	bne	507978 <_ZN9FPSCamera17updateTouchInputsEv+0x1d8>
  507990:	eaffffc6 	b	5078b0 <_ZN9FPSCamera17updateTouchInputsEv+0x110>
  507994:	e59d3004 	ldr	r3, [sp, #4]
  507998:	e5912008 	ldr	r2, [r1, #8]
  50799c:	e5933008 	ldr	r3, [r3, #8]
  5079a0:	e1d2c0f2 	ldrsh	ip, [r2, #2]
  5079a4:	e1d220f0 	ldrsh	r2, [r2]
  5079a8:	e1d300f2 	ldrsh	r0, [r3, #2]
  5079ac:	e1d330f0 	ldrsh	r3, [r3]
  5079b0:	e060000c 	rsb	r0, r0, ip
  5079b4:	ee060a10 	fmsr	s12, r0
  5079b8:	eeb86bc6 	fsitod	d6, s12
  5079bc:	e0633002 	rsb	r3, r3, r2
  5079c0:	ee073a10 	fmsr	s14, r3
  5079c4:	ee266b06 	fmuld	d6, d6, d6
  5079c8:	eeb87bc7 	fsitod	d7, s14
  5079cc:	ee076b07 	fmacd	d6, d7, d7
  5079d0:	eeb17bc6 	fsqrtd	d7, d6
  5079d4:	eeb47b47 	fcmpd	d7, d7
  5079d8:	eef1fa10 	fmstat
  5079dc:	1a00001f 	bne	507a60 <_ZN9FPSCamera17updateTouchInputsEv+0x2c0>
  5079e0:	eebd7bc7 	ftosizd	s14, d7
  5079e4:	e1a00001 	mov	r0, r1
  5079e8:	eddf7a2c 	flds	s15, [pc, #176]
  5079ec:	edca7a1a 	fsts	s15, [sl, #104]
  5079f0:	edca7a19 	fsts	s15, [sl, #100]
  5079f4:	ed8a7a14 	fsts	s14, [sl, #80]
  5079f8:	eaffffd3 	b	50794c <_ZN9FPSCamera17updateTouchInputsEv+0x1ac>
  5079fc:	e3520001 	cmp	r2, #1	; 0x1
  507a00:	0a00001e 	beq	507a80 <_ZN9FPSCamera17updateTouchInputsEv+0x2e0>
  507a04:	e3520002 	cmp	r2, #2	; 0x2
  507a08:	1affffcf 	bne	50794c <_ZN9FPSCamera17updateTouchInputsEv+0x1ac>
  507a0c:	e1a0000a 	mov	r0, sl
  507a10:	e1a0100d 	mov	r1, sp
  507a14:	eb0000d1 	bl	507d60 <_ZN9FPSCamera4zoomERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE>
  507a18:	e59d0000 	ldr	r0, [sp]
  507a1c:	eaffffca 	b	50794c <_ZN9FPSCamera17updateTouchInputsEv+0x1ac>
  507a20:	e5913008 	ldr	r3, [r1, #8]
  507a24:	e1a00001 	mov	r0, r1
  507a28:	eddf7a1c 	flds	s15, [pc, #112]
  507a2c:	e1d320f0 	ldrsh	r2, [r3]
  507a30:	e1d310f2 	ldrsh	r1, [r3, #2]
  507a34:	e58a2054 	str	r2, [sl, #84]
  507a38:	e58a1058 	str	r1, [sl, #88]
  507a3c:	e1d320f0 	ldrsh	r2, [r3]
  507a40:	e1d330f2 	ldrsh	r3, [r3, #2]
  507a44:	edca7a1a 	fsts	s15, [sl, #104]
  507a48:	edca7a1b 	fsts	s15, [sl, #108]
  507a4c:	edca7a1c 	fsts	s15, [sl, #112]
  507a50:	e58a205c 	str	r2, [sl, #92]
  507a54:	edca7a19 	fsts	s15, [sl, #100]
  507a58:	e58a3060 	str	r3, [sl, #96]
  507a5c:	eaffffba 	b	50794c <_ZN9FPSCamera17updateTouchInputsEv+0x1ac>
  507a60:	ec510b16 	vmov	r0, r1, d6
  507a64:	ebf9a39f 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  507a68:	ec410b17 	vmov	d7, r0, r1
  507a6c:	e59d1000 	ldr	r1, [sp]
  507a70:	eaffffda 	b	5079e0 <_ZN9FPSCamera17updateTouchInputsEv+0x240>
  507a74:	e3a03000 	mov	r3, #0	; 0x0
  507a78:	e58a304c 	str	r3, [sl, #76]
  507a7c:	eaffffae 	b	50793c <_ZN9FPSCamera17updateTouchInputsEv+0x19c>
  507a80:	e1a0000a 	mov	r0, sl
  507a84:	e1a0100d 	mov	r1, sp
  507a88:	eb0000ad 	bl	507d44 <_ZN9FPSCamera6scrollERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE>
  507a8c:	e59d0000 	ldr	r0, [sp]
  507a90:	eaffffad 	b	50794c <_ZN9FPSCamera17updateTouchInputsEv+0x1ac>
  507a94:	e320f000 	nop	{0}
  507a98:	9999999a 	.word	0x9999999a
  507a9c:	3fb99999 	.word	0x3fb99999
  507aa0:	00000000 	.word	0x00000000
  507aa4:	0097e350 	.word	0x0097e350
  507aa8:	00981ec8 	.word	0x00981ec8

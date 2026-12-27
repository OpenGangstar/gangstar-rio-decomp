/* _ZN11DebugCamera6updateEf
 * DebugCamera::update(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6344
 * Address: 0x00504840  Size: 0x328
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6344
 * Status: analysis listing
 */

00504840 <_ZN11DebugCamera6updateEf>:
  504840:	e92d4030 	push	{r4, r5, lr}
  504844:	ed2d8b08 	vstmdb	sp!, {d8-d11}
  504848:	e5d03020 	ldrb	r3, [r0, #32]
  50484c:	e24dd064 	sub	sp, sp, #100	; 0x64
  504850:	e1a04000 	mov	r4, r0
  504854:	e3530000 	cmp	r3, #0	; 0x0
  504858:	1a000002 	bne	504868 <_ZN11DebugCamera6updateEf+0x28>
  50485c:	e28dd064 	add	sp, sp, #100	; 0x64
  504860:	ecbd8b08 	vldmia	sp!, {d8-d11}
  504864:	e8bd8030 	pop	{r4, r5, pc}
  504868:	eb0000bf 	bl	504b6c <_ZN11DebugCamera17updateTouchInputsEv>
  50486c:	e5943004 	ldr	r3, [r4, #4]
  504870:	e3530000 	cmp	r3, #0	; 0x0
  504874:	0afffff8 	beq	50485c <_ZN11DebugCamera6updateEf+0x1c>
  504878:	ebfff349 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  50487c:	e590301c 	ldr	r3, [r0, #28]
  504880:	e28d0054 	add	r0, sp, #84	; 0x54
  504884:	e1a01003 	mov	r1, r3
  504888:	e5933000 	ldr	r3, [r3]
  50488c:	e1a0e00f 	mov	lr, pc
  504890:	e593f024 	ldr	pc, [r3, #36]
  504894:	e28d0048 	add	r0, sp, #72	; 0x48
  504898:	eddf7aae 	flds	s15, [pc, #696]
  50489c:	edcd7a14 	fsts	s15, [sp, #80]
  5048a0:	eddd7a16 	flds	s15, [sp, #88]
  5048a4:	edcd7a13 	fsts	s15, [sp, #76]
  5048a8:	eddd7a15 	flds	s15, [sp, #84]
  5048ac:	edcd7a12 	fsts	s15, [sp, #72]
  5048b0:	ebfbbfc8 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  5048b4:	eddd6a16 	flds	s13, [sp, #88]
  5048b8:	eddd7a13 	flds	s15, [sp, #76]
  5048bc:	ee667aa7 	fmuls	s15, s13, s15
  5048c0:	ed9d6a15 	flds	s12, [sp, #84]
  5048c4:	eddd6a12 	flds	s13, [sp, #72]
  5048c8:	ee467a26 	fmacs	s15, s12, s13
  5048cc:	eddd6a14 	flds	s13, [sp, #80]
  5048d0:	ed9d6a17 	flds	s12, [sp, #92]
  5048d4:	ee467a26 	fmacs	s15, s12, s13
  5048d8:	eeb77a00 	fconsts	s14, #112
  5048dc:	eef47ac7 	fcmpes	s15, s14
  5048e0:	eef1fa10 	fmstat
  5048e4:	cef07a47 	fcpysgt	s15, s14
  5048e8:	ca000003 	bgt	5048fc <_ZN11DebugCamera6updateEf+0xbc>
  5048ec:	eebf7a00 	fconsts	s14, #240
  5048f0:	eef47a47 	fcmps	s15, s14
  5048f4:	eef1fa10 	fmstat
  5048f8:	4ef07a47 	fcpysmi	s15, s14
  5048fc:	eeb75ae7 	fcvtds	d5, s15
  504900:	ec510b15 	vmov	r0, r1, d5
  504904:	ebf9b192 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  504908:	eddd7a17 	flds	s15, [sp, #92]
  50490c:	eef57ac0 	fcmpezs	s15
  504910:	ed9f7b8e 	vldr	d7, [pc, #568]	; 504b50 <_ZN11DebugCamera6updateEf+0x310>
  504914:	eef1fa10 	fmstat
  504918:	ec410b16 	vmov	d6, r0, r1
  50491c:	ee268b07 	fmuld	d8, d6, d7
  504920:	ed9f7a8c 	flds	s14, [pc, #560]
  504924:	ed9d6a12 	flds	s12, [sp, #72]
  504928:	eddd7a13 	flds	s15, [sp, #76]
  50492c:	ee467a07 	fmacs	s15, s12, s14
  504930:	ed9d6a14 	flds	s12, [sp, #80]
  504934:	ee467a07 	fmacs	s15, s12, s14
  504938:	eef76a00 	fconsts	s13, #112
  50493c:	eeb78bc8 	fcvtsd	s16, d8
  504940:	eef47ae6 	fcmpes	s15, s13
  504944:	4eb18a48 	fnegsmi	s16, s16
  504948:	eef1fa10 	fmstat
  50494c:	cef07a66 	fcpysgt	s15, s13
  504950:	ca000003 	bgt	504964 <_ZN11DebugCamera6updateEf+0x124>
  504954:	eebf7a00 	fconsts	s14, #240
  504958:	eef47a47 	fcmps	s15, s14
  50495c:	eef1fa10 	fmstat
  504960:	4ef07a47 	fcpysmi	s15, s14
  504964:	eeb75ae7 	fcvtds	d5, s15
  504968:	ec510b15 	vmov	r0, r1, d5
  50496c:	ebf9b178 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  504970:	ed9f7a78 	flds	s14, [pc, #480]
  504974:	eddd6a13 	flds	s13, [sp, #76]
  504978:	eddd7a12 	flds	s15, [sp, #72]
  50497c:	ee567a87 	fmscs	s15, s13, s14
  504980:	ed9f6b72 	vldr	d6, [pc, #456]	; 504b50 <_ZN11DebugCamera6updateEf+0x310>
  504984:	ee777a87 	fadds	s15, s15, s14
  504988:	ec410b15 	vmov	d5, r0, r1
  50498c:	ee256b06 	fmuld	d6, d5, d6
  504990:	eef47ac7 	fcmpes	s15, s14
  504994:	edd47a12 	flds	s15, [r4, #72]
  504998:	ed9f7a6f 	flds	s14, [pc, #444]
  50499c:	ee787a67 	fsubs	s15, s16, s15
  5049a0:	eef1fa10 	fmstat
  5049a4:	eef78bc6 	fcvtsd	s17, d6
  5049a8:	eef47ac7 	fcmpes	s15, s14
  5049ac:	4ef18a68 	fnegsmi	s17, s17
  5049b0:	eef1fa10 	fmstat
  5049b4:	cef07a47 	fcpysgt	s15, s14
  5049b8:	ca000003 	bgt	5049cc <_ZN11DebugCamera6updateEf+0x18c>
  5049bc:	ed9f7a67 	flds	s14, [pc, #412]
  5049c0:	eef47a47 	fcmps	s15, s14
  5049c4:	eef1fa10 	fmstat
  5049c8:	4ef07a47 	fcpysmi	s15, s14
  5049cc:	eeb76ae7 	fcvtds	d6, s15
  5049d0:	e28d503c 	add	r5, sp, #60	; 0x3c
  5049d4:	e28d3030 	add	r3, sp, #48	; 0x30
  5049d8:	e1a00005 	mov	r0, r5
  5049dc:	e58d3000 	str	r3, [sp]
  5049e0:	ed9f8a5c 	flds	s16, [pc, #368]
  5049e4:	ed8d8a0f 	fsts	s16, [sp, #60]
  5049e8:	ed8d8a11 	fsts	s16, [sp, #68]
  5049ec:	ed8d8a0c 	fsts	s16, [sp, #48]
  5049f0:	ed8d8a0d 	fsts	s16, [sp, #52]
  5049f4:	ed8d8a0e 	fsts	s16, [sp, #56]
  5049f8:	eef77a00 	fconsts	s15, #112
  5049fc:	ec532b16 	vmov	r2, r3, d6
  504a00:	edcd7a10 	fsts	s15, [sp, #64]
  504a04:	eb00406d 	bl	514bc0 <_ZN6glitch4core8vector3dIfE10rotateYZByEdRKS2_>
  504a08:	edd47a13 	flds	s15, [r4, #76]
  504a0c:	ee788aa7 	fadds	s17, s17, s15
  504a10:	e28d3024 	add	r3, sp, #36	; 0x24
  504a14:	e1a00005 	mov	r0, r5
  504a18:	e58d3000 	str	r3, [sp]
  504a1c:	ed8d8a09 	fsts	s16, [sp, #36]
  504a20:	ed8d8a0a 	fsts	s16, [sp, #40]
  504a24:	ed8d8a0b 	fsts	s16, [sp, #44]
  504a28:	eeb77ae8 	fcvtds	d7, s17
  504a2c:	ec532b17 	vmov	r2, r3, d7
  504a30:	eb00408a 	bl	514c60 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_>
  504a34:	e1a00005 	mov	r0, r5
  504a38:	ebfbbf66 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  504a3c:	ed9d9a13 	flds	s18, [sp, #76]
  504a40:	ed9daa14 	flds	s20, [sp, #80]
  504a44:	ed848a13 	fsts	s16, [r4, #76]
  504a48:	eddd9a12 	flds	s19, [sp, #72]
  504a4c:	e5943000 	ldr	r3, [r4]
  504a50:	ed848a12 	fsts	s16, [r4, #72]
  504a54:	e1a00004 	mov	r0, r4
  504a58:	e1a0e00f 	mov	lr, pc
  504a5c:	e593f008 	ldr	pc, [r3, #8]
  504a60:	ee698a08 	fmuls	s17, s18, s16
  504a64:	edd45a14 	flds	s11, [r4, #80]
  504a68:	ed946a15 	flds	s12, [r4, #84]
  504a6c:	ed945a16 	flds	s10, [r4, #88]
  504a70:	e28d1018 	add	r1, sp, #24	; 0x18
  504a74:	eef85ae5 	fsitos	s11, s11
  504a78:	ee6aaa08 	fmuls	s21, s20, s16
  504a7c:	ee598a88 	fmscs	s17, s19, s16
  504a80:	edd06a02 	flds	s13, [r0, #8]
  504a84:	edd07a00 	flds	s15, [r0]
  504a88:	ed907a01 	flds	s14, [r0, #4]
  504a8c:	e1a00004 	mov	r0, r4
  504a90:	ee456a8a 	fmacs	s13, s11, s20
  504a94:	ee457aa9 	fmacs	s15, s11, s19
  504a98:	ee057a89 	fmacs	s14, s11, s18
  504a9c:	ee3abae9 	fsubs	s22, s21, s19
  504aa0:	ee79aa6a 	fsubs	s21, s18, s21
  504aa4:	eeb86ac6 	fsitos	s12, s12
  504aa8:	ee466a28 	fmacs	s13, s12, s17
  504aac:	ee467a2a 	fmacs	s15, s12, s21
  504ab0:	ee067a0b 	fmacs	s14, s12, s22
  504ab4:	eef85ac5 	fsitos	s11, s10
  504ab8:	ee256a88 	fmuls	s12, s11, s16
  504abc:	ee756aa6 	fadds	s13, s11, s13
  504ac0:	ee377a06 	fadds	s14, s14, s12
  504ac4:	edcd6a08 	fsts	s13, [sp, #32]
  504ac8:	ee777a86 	fadds	s15, s15, s12
  504acc:	ed8d7a07 	fsts	s14, [sp, #28]
  504ad0:	edcd7a06 	fsts	s15, [sp, #24]
  504ad4:	ebfff174 	bl	5010ac <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  504ad8:	e3a03000 	mov	r3, #0	; 0x0
  504adc:	e1a00004 	mov	r0, r4
  504ae0:	e5843058 	str	r3, [r4, #88]
  504ae4:	e5843050 	str	r3, [r4, #80]
  504ae8:	e5843054 	str	r3, [r4, #84]
  504aec:	e5943000 	ldr	r3, [r4]
  504af0:	e1a0e00f 	mov	lr, pc
  504af4:	e593f008 	ldr	pc, [r3, #8]
  504af8:	ed9f7a19 	flds	s14, [pc, #100]
  504afc:	ed9d6a0f 	flds	s12, [sp, #60]
  504b00:	eddd5a11 	flds	s11, [sp, #68]
  504b04:	e28d100c 	add	r1, sp, #12	; 0xc
  504b08:	edd07a00 	flds	s15, [r0]
  504b0c:	eeb05a67 	fcpys	s10, s15
  504b10:	e1a03000 	mov	r3, r0
  504b14:	edcd7a03 	fsts	s15, [sp, #12]
  504b18:	edd36a01 	flds	s13, [r3, #4]
  504b1c:	edcd6a04 	fsts	s13, [sp, #16]
  504b20:	edd37a02 	flds	s15, [r3, #8]
  504b24:	e1a00004 	mov	r0, r4
  504b28:	ee065a07 	fmacs	s10, s12, s14
  504b2c:	ed9d6a10 	flds	s12, [sp, #64]
  504b30:	ee457a87 	fmacs	s15, s11, s14
  504b34:	ed8d5a03 	fsts	s10, [sp, #12]
  504b38:	ee466a07 	fmacs	s13, s12, s14
  504b3c:	edcd7a05 	fsts	s15, [sp, #20]
  504b40:	edcd6a04 	fsts	s13, [sp, #16]
  504b44:	ebfff15f 	bl	5010c8 <_ZN6Camera9setLookAtERKN6glitch4core8vector3dIfEE>
  504b48:	eaffff43 	b	50485c <_ZN11DebugCamera6updateEf+0x1c>
  504b4c:	e320f000 	nop	{0}
  504b50:	00000000 	.word	0x00000000
  504b54:	404ca5dc 	.word	0x404ca5dc
  504b58:	00000000 	.word	0x00000000
  504b5c:	42b20000 	.word	0x42b20000
  504b60:	c2b20000 	.word	0xc2b20000
  504b64:	43960000 	.word	0x43960000

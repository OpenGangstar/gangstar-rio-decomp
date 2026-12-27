/* _ZN16JetpackingCamera6updateEf
 * JetpackingCamera::update(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17056
 * Address: 0x00508818  Size: 0xa04
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackingCamera; source candidate from embedded path
 * Source file candidate: JetpackingCamera.cpp
 * Section: .text
 * Alias symbol indices: 17056
 * Status: analysis listing
 */

00508818 <_ZN16JetpackingCamera6updateEf>:
  508818:	e92d4df0 	push	{r4, r5, r6, r7, r8, sl, fp, lr}
  50881c:	ed2d8b08 	vstmdb	sp!, {d8-d11}
  508820:	e5903004 	ldr	r3, [r0, #4]
  508824:	ee091a10 	fmsr	s18, r1
  508828:	e1a04000 	mov	r4, r0
  50882c:	e24dde12 	sub	sp, sp, #288	; 0x120
  508830:	e1a00003 	mov	r0, r3
  508834:	e59f5570 	ldr	r5, [pc, #1392]	; 508dac <_ZN16JetpackingCamera6updateEf+0x594>
  508838:	e5933000 	ldr	r3, [r3]
  50883c:	e1a0e00f 	mov	lr, pc
  508840:	e593f068 	ldr	pc, [r3, #104]
  508844:	e08f5005 	add	r5, pc, r5
  508848:	e3500000 	cmp	r0, #0	; 0x0
  50884c:	03a03001 	moveq	r3, #1	; 0x1
  508850:	05c43050 	strbeq	r3, [r4, #80]
  508854:	0a000191 	beq	508ea0 <_ZN16JetpackingCamera6updateEf+0x688>
  508858:	e5d43050 	ldrb	r3, [r4, #80]
  50885c:	e3530000 	cmp	r3, #0	; 0x0
  508860:	1a000219 	bne	5090cc <_ZN16JetpackingCamera6updateEf+0x8b4>
  508864:	e5d43020 	ldrb	r3, [r4, #32]
  508868:	e3530000 	cmp	r3, #0	; 0x0
  50886c:	0a000202 	beq	50907c <_ZN16JetpackingCamera6updateEf+0x864>
  508870:	e5943004 	ldr	r3, [r4, #4]
  508874:	e3530000 	cmp	r3, #0	; 0x0
  508878:	0a000188 	beq	508ea0 <_ZN16JetpackingCamera6updateEf+0x688>
  50887c:	e28d7010 	add	r7, sp, #16	; 0x10
  508880:	e3a08000 	mov	r8, #0	; 0x0
  508884:	e1a00007 	mov	r0, r7
  508888:	e5cd8050 	strb	r8, [sp, #80]
  50888c:	ebfbb13f 	bl	3f4d90 <_ZN6glitch4core8CMatrix4IfE12makeIdentityEv>
  508890:	e59f2518 	ldr	r2, [pc, #1304]	; 508db0 <_ZN16JetpackingCamera6updateEf+0x598>
  508894:	e59f6518 	ldr	r6, [pc, #1304]	; 508db4 <_ZN16JetpackingCamera6updateEf+0x59c>
  508898:	e7952002 	ldr	r2, [r5, r2]
  50889c:	edd27a00 	flds	s15, [r2]
  5088a0:	e59f2510 	ldr	r2, [pc, #1296]	; 508db8 <_ZN16JetpackingCamera6updateEf+0x5a0>
  5088a4:	eef17a67 	fnegs	s15, s15
  5088a8:	e7953006 	ldr	r3, [r5, r6]
  5088ac:	e7952002 	ldr	r2, [r5, r2]
  5088b0:	ed927a00 	flds	s14, [r2]
  5088b4:	ed837a00 	fsts	s14, [r3]
  5088b8:	e5940070 	ldr	r0, [r4, #112]
  5088bc:	e59f34f8 	ldr	r3, [pc, #1272]	; 508dbc <_ZN16JetpackingCamera6updateEf+0x5a4>
  5088c0:	edcd7a11 	fsts	s15, [sp, #68]
  5088c4:	e1500008 	cmp	r0, r8
  5088c8:	e5cd8050 	strb	r8, [sp, #80]
  5088cc:	028d80a8 	addeq	r8, sp, #168	; 0xa8
  5088d0:	e7953003 	ldr	r3, [r5, r3]
  5088d4:	edd37a00 	flds	s15, [r3]
  5088d8:	edcd7a12 	fsts	s15, [sp, #72]
  5088dc:	0a0000bc 	beq	508bd4 <_ZN16JetpackingCamera6updateEf+0x3bc>
  5088e0:	ebffa174 	bl	4f0eb8 <_ZNK7Jetpack21getRelativeUpVelocityEv>
  5088e4:	ee080a10 	fmsr	s16, r0
  5088e8:	eeb58ac0 	fcmpezs	s16
  5088ec:	eef1fa10 	fmstat
  5088f0:	ca0001ff 	bgt	5090f4 <_ZN16JetpackingCamera6updateEf+0x8dc>
  5088f4:	eeb18a48 	fnegs	s16, s16
  5088f8:	e3003000 	movw	r3, #0	; 0x0
  5088fc:	e3443008 	movt	r3, #16392	; 0x4008
  508900:	e3a02000 	mov	r2, #0	; 0x0
  508904:	eeb78ac8 	fcvtds	d8, s16
  508908:	ec510b18 	vmov	r0, r1, d8
  50890c:	ebf9a1f3 	bl	3710e0 <_ZN3glf11GlobalsBaseD1Ev-0x468>
  508910:	ee284b08 	fmuld	d4, d8, d8
  508914:	e59f34a4 	ldr	r3, [pc, #1188]	; 508dc0 <_ZN16JetpackingCamera6updateEf+0x5a8>
  508918:	e7953003 	ldr	r3, [r5, r3]
  50891c:	ed936a00 	flds	s12, [r3]
  508920:	eeb76ac6 	fcvtds	d6, s12
  508924:	ec410b15 	vmov	d5, r0, r1
  508928:	ec410b13 	vmov	d3, r0, r1
  50892c:	ee357b03 	faddd	d7, d5, d3
  508930:	eeb85b08 	fconstd	d5, #136
  508934:	ee047b05 	fmacd	d7, d4, d5
  508938:	ee27bb06 	fmuld	d11, d7, d6
  50893c:	eeb7bbcb 	fcvtsd	s22, d11
  508940:	e5943070 	ldr	r3, [r4, #112]
  508944:	e28d80a8 	add	r8, sp, #168	; 0xa8
  508948:	e1a00003 	mov	r0, r3
  50894c:	e5933000 	ldr	r3, [r3]
  508950:	e1a0e00f 	mov	lr, pc
  508954:	e593f0a0 	ldr	pc, [r3, #160]
  508958:	e5943070 	ldr	r3, [r4, #112]
  50895c:	ee080a10 	fmsr	s16, r0
  508960:	e1a00003 	mov	r0, r3
  508964:	e5933000 	ldr	r3, [r3]
  508968:	e1a0e00f 	mov	lr, pc
  50896c:	e593f1c0 	ldr	pc, [r3, #448]
  508970:	e59f244c 	ldr	r2, [pc, #1100]	; 508dc4 <_ZN16JetpackingCamera6updateEf+0x5ac>
  508974:	e5943000 	ldr	r3, [r4]
  508978:	e7952002 	ldr	r2, [r5, r2]
  50897c:	edd27a00 	flds	s15, [r2]
  508980:	ee030a90 	fmsr	s7, r0
  508984:	ee888a23 	fdivs	s16, s16, s7
  508988:	e1a00004 	mov	r0, r4
  50898c:	ee688a27 	fmuls	s17, s16, s15
  508990:	e1a0e00f 	mov	lr, pc
  508994:	e593f008 	ldr	pc, [r3, #8]
  508998:	e1a01004 	mov	r1, r4
  50899c:	e5943000 	ldr	r3, [r4]
  5089a0:	e1a0a000 	mov	sl, r0
  5089a4:	e28d0f45 	add	r0, sp, #276	; 0x114
  5089a8:	e1a0e00f 	mov	lr, pc
  5089ac:	e593f00c 	ldr	pc, [r3, #12]
  5089b0:	edda7a00 	flds	s15, [sl]
  5089b4:	ed9f7af9 	flds	s14, [pc, #996]
  5089b8:	edcd7a42 	fsts	s15, [sp, #264]
  5089bc:	edda6a01 	flds	s13, [sl, #4]
  5089c0:	ed8d7a44 	fsts	s14, [sp, #272]
  5089c4:	ed9d7a45 	flds	s14, [sp, #276]
  5089c8:	ee777ac7 	fsubs	s15, s15, s14
  5089cc:	ed9d7a46 	flds	s14, [sp, #280]
  5089d0:	e28d0f42 	add	r0, sp, #264	; 0x108
  5089d4:	ee367ac7 	fsubs	s14, s13, s14
  5089d8:	edcd7a42 	fsts	s15, [sp, #264]
  5089dc:	ed8d7a43 	fsts	s14, [sp, #268]
  5089e0:	ebfbaf7c 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  5089e4:	e5943070 	ldr	r3, [r4, #112]
  5089e8:	e1a01003 	mov	r1, r3
  5089ec:	e5933000 	ldr	r3, [r3]
  5089f0:	e1a02000 	mov	r2, r0
  5089f4:	e1a00008 	mov	r0, r8
  5089f8:	edd2aa02 	flds	s21, [r2, #8]
  5089fc:	ed92aa00 	flds	s20, [r2]
  508a00:	edd29a01 	flds	s19, [r2, #4]
  508a04:	e1a0e00f 	mov	lr, pc
  508a08:	e593f078 	ldr	pc, [r3, #120]
  508a0c:	eddd7a2c 	flds	s15, [sp, #176]
  508a10:	eef57ac0 	fcmpezs	s15
  508a14:	eef1fa10 	fmstat
  508a18:	5a000005 	bpl	508a34 <_ZN16JetpackingCamera6updateEf+0x21c>
  508a1c:	ed9d7a2a 	flds	s14, [sp, #168]
  508a20:	eddd7a2b 	flds	s15, [sp, #172]
  508a24:	eeb17a47 	fnegs	s14, s14
  508a28:	eef17a67 	fnegs	s15, s15
  508a2c:	ed8d7a2a 	fsts	s14, [sp, #168]
  508a30:	edcd7a2b 	fsts	s15, [sp, #172]
  508a34:	e1a00008 	mov	r0, r8
  508a38:	eddf7ad8 	flds	s15, [pc, #864]
  508a3c:	edcd7a2c 	fsts	s15, [sp, #176]
  508a40:	ebfbaf64 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  508a44:	eddd7a2b 	flds	s15, [sp, #172]
  508a48:	ee697aa7 	fmuls	s15, s19, s15
  508a4c:	eddd6a2a 	flds	s13, [sp, #168]
  508a50:	ed9f7ad3 	flds	s14, [pc, #844]
  508a54:	ee4a7a26 	fmacs	s15, s20, s13
  508a58:	eddd6a2c 	flds	s13, [sp, #176]
  508a5c:	ee4a7aa6 	fmacs	s15, s21, s13
  508a60:	eef47ac7 	fcmpes	s15, s14
  508a64:	eef1fa10 	fmstat
  508a68:	da0001c9 	ble	509194 <_ZN16JetpackingCamera6updateEf+0x97c>
  508a6c:	eeb48ac7 	fcmpes	s16, s14
  508a70:	eef1fa10 	fmstat
  508a74:	da0001c6 	ble	509194 <_ZN16JetpackingCamera6updateEf+0x97c>
  508a78:	e5943074 	ldr	r3, [r4, #116]
  508a7c:	ee043a10 	fmsr	s8, r3
  508a80:	eef87ac4 	fsitos	s15, s8
  508a84:	ed9f7ac7 	flds	s14, [pc, #796]
  508a88:	eef47ac7 	fcmpes	s15, s14
  508a8c:	eef1fa10 	fmstat
  508a90:	5a000009 	bpl	508abc <_ZN16JetpackingCamera6updateEf+0x2a4>
  508a94:	ee497a07 	fmacs	s15, s18, s14
  508a98:	eefd7ae7 	ftosizs	s15, s15
  508a9c:	ee173a90 	fmrs	r3, s15
  508aa0:	eef87ae7 	fsitos	s15, s15
  508aa4:	e5843074 	str	r3, [r4, #116]
  508aa8:	eef47ac7 	fcmpes	s15, s14
  508aac:	eef1fa10 	fmstat
  508ab0:	cef07a47 	fcpysgt	s15, s14
  508ab4:	c3a03ffa 	movgt	r3, #1000	; 0x3e8
  508ab8:	c5843074 	strgt	r3, [r4, #116]
  508abc:	ed9f7ab9 	flds	s14, [pc, #740]
  508ac0:	eec76a87 	fdivs	s13, s15, s14
  508ac4:	e59f22fc 	ldr	r2, [pc, #764]	; 508dc8 <_ZN16JetpackingCamera6updateEf+0x5b0>
  508ac8:	e1a00004 	mov	r0, r4
  508acc:	e7953006 	ldr	r3, [r5, r6]
  508ad0:	edd37a00 	flds	s15, [r3]
  508ad4:	e7952002 	ldr	r2, [r5, r2]
  508ad8:	ed927a00 	flds	s14, [r2]
  508adc:	ee467a87 	fmacs	s15, s13, s14
  508ae0:	edc37a00 	fsts	s15, [r3]
  508ae4:	e5943000 	ldr	r3, [r4]
  508ae8:	e1a0e00f 	mov	lr, pc
  508aec:	e593f008 	ldr	pc, [r3, #8]
  508af0:	e1a01004 	mov	r1, r4
  508af4:	e5943000 	ldr	r3, [r4]
  508af8:	eeb7bacb 	fcvtds	d11, s22
  508afc:	e1a0a000 	mov	sl, r0
  508b00:	e28d00fc 	add	r0, sp, #252	; 0xfc
  508b04:	e1a0e00f 	mov	lr, pc
  508b08:	e593f00c 	ldr	pc, [r3, #12]
  508b0c:	edda7a00 	flds	s15, [sl]
  508b10:	ed9d7a3f 	flds	s14, [sp, #252]
  508b14:	ee377ac7 	fsubs	s14, s15, s14
  508b18:	edcd7a3c 	fsts	s15, [sp, #240]
  508b1c:	ed9d6a40 	flds	s12, [sp, #256]
  508b20:	edda7a01 	flds	s15, [sl, #4]
  508b24:	edcd7a3d 	fsts	s15, [sp, #244]
  508b28:	edda6a02 	flds	s13, [sl, #8]
  508b2c:	e28d00f0 	add	r0, sp, #240	; 0xf0
  508b30:	ee777ac6 	fsubs	s15, s15, s12
  508b34:	ed8d7a3c 	fsts	s14, [sp, #240]
  508b38:	ed9d7a41 	flds	s14, [sp, #260]
  508b3c:	ee367ac7 	fsubs	s14, s13, s14
  508b40:	edcd7a3d 	fsts	s15, [sp, #244]
  508b44:	ed8d7a3e 	fsts	s14, [sp, #248]
  508b48:	ebfbaf22 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  508b4c:	ed9f7a93 	flds	s14, [pc, #588]
  508b50:	e5943070 	ldr	r3, [r4, #112]
  508b54:	e2833e89 	add	r3, r3, #2192	; 0x890
  508b58:	ed939a00 	flds	s18, [r3]
  508b5c:	eeb79ac9 	fcvtds	d9, s18
  508b60:	e3a03000 	mov	r3, #0	; 0x0
  508b64:	edd07a01 	flds	s15, [r0, #4]
  508b68:	ee677a87 	fmuls	s15, s15, s14
  508b6c:	ed906a00 	flds	s12, [r0]
  508b70:	edd06a02 	flds	s13, [r0, #8]
  508b74:	ec510b19 	vmov	r0, r1, d9
  508b78:	e5cd3050 	strb	r3, [sp, #80]
  508b7c:	ee467a07 	fmacs	s15, s12, s14
  508b80:	eeb77a00 	fconsts	s14, #112
  508b84:	ee777aa6 	fadds	s15, s15, s13
  508b88:	ee777a67 	fsubs	s15, s14, s15
  508b8c:	ee278aa8 	fmuls	s16, s15, s17
  508b90:	ebf99f2d 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  508b94:	ed9d7a11 	flds	s14, [sp, #68]
  508b98:	eeb78ac8 	fcvtds	d8, s16
  508b9c:	eeb77ac7 	fcvtds	d7, s14
  508ba0:	ec410b16 	vmov	d6, r0, r1
  508ba4:	ee067b48 	fnmacd	d7, d6, d8
  508ba8:	ec510b19 	vmov	r0, r1, d9
  508bac:	eeb77bc7 	fcvtsd	s14, d7
  508bb0:	ed8d7a11 	fsts	s14, [sp, #68]
  508bb4:	ebf99ed0 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  508bb8:	ed9d7a12 	flds	s14, [sp, #72]
  508bbc:	eeb77ac7 	fcvtds	d7, s14
  508bc0:	ec410b13 	vmov	d3, r0, r1
  508bc4:	ee08bb03 	fmacd	d11, d8, d3
  508bc8:	ee37bb0b 	faddd	d11, d7, d11
  508bcc:	eeb7bbcb 	fcvtsd	s22, d11
  508bd0:	ed8dba12 	fsts	s22, [sp, #72]
  508bd4:	e5943040 	ldr	r3, [r4, #64]
  508bd8:	e1a01007 	mov	r1, r7
  508bdc:	e5930000 	ldr	r0, [r3]
  508be0:	eb063c97 	bl	697e44 <_ZN6glitch5scene10ISceneNode25setRelativeTransformationERKNS_4core8CMatrix4IfEE>
  508be4:	e5943004 	ldr	r3, [r4, #4]
  508be8:	e3a01001 	mov	r1, #1	; 0x1
  508bec:	e5930024 	ldr	r0, [r3, #36]
  508bf0:	eb064042 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  508bf4:	ebfa07bf 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  508bf8:	e59030bc 	ldr	r3, [r0, #188]
  508bfc:	e5d3706a 	ldrb	r7, [r3, #106]
  508c00:	e3570000 	cmp	r7, #0	; 0x0
  508c04:	0a0000a8 	beq	508eac <_ZN16JetpackingCamera6updateEf+0x694>
  508c08:	e28d00e4 	add	r0, sp, #228	; 0xe4
  508c0c:	e1a01004 	mov	r1, r4
  508c10:	e5943000 	ldr	r3, [r4]
  508c14:	e1a0e00f 	mov	lr, pc
  508c18:	e593f00c 	ldr	pc, [r3, #12]
  508c1c:	eddd7a3b 	flds	s15, [sp, #236]
  508c20:	e1a00008 	mov	r0, r8
  508c24:	edc47a13 	fsts	s15, [r4, #76]
  508c28:	edd47a16 	flds	s15, [r4, #88]
  508c2c:	edcd7a2b 	fsts	s15, [sp, #172]
  508c30:	edd47a15 	flds	s15, [r4, #84]
  508c34:	edcd7a2a 	fsts	s15, [sp, #168]
  508c38:	eddf7a58 	flds	s15, [pc, #352]
  508c3c:	edcd7a2c 	fsts	s15, [sp, #176]
  508c40:	ebfbaee4 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  508c44:	ed947a16 	flds	s14, [r4, #88]
  508c48:	eddd7a2b 	flds	s15, [sp, #172]
  508c4c:	ee677a27 	fmuls	s15, s14, s15
  508c50:	ed946a15 	flds	s12, [r4, #84]
  508c54:	ed9d7a2a 	flds	s14, [sp, #168]
  508c58:	edd46a17 	flds	s13, [r4, #92]
  508c5c:	ee467a07 	fmacs	s15, s12, s14
  508c60:	ed9d7a2c 	flds	s14, [sp, #176]
  508c64:	ee467a87 	fmacs	s15, s13, s14
  508c68:	eeb77a00 	fconsts	s14, #112
  508c6c:	eef47ac7 	fcmpes	s15, s14
  508c70:	eef1fa10 	fmstat
  508c74:	cef07a47 	fcpysgt	s15, s14
  508c78:	ca000003 	bgt	508c8c <_ZN16JetpackingCamera6updateEf+0x474>
  508c7c:	eebf7a00 	fconsts	s14, #240
  508c80:	eef47a47 	fcmps	s15, s14
  508c84:	eef1fa10 	fmstat
  508c88:	4ef07a47 	fcpysmi	s15, s14
  508c8c:	eeb74ae7 	fcvtds	d4, s15
  508c90:	ec510b14 	vmov	r0, r1, d4
  508c94:	ebf9a0ae 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  508c98:	edd47a17 	flds	s15, [r4, #92]
  508c9c:	eef57ac0 	fcmpezs	s15
  508ca0:	ed9f7b3c 	vldr	d7, [pc, #240]	; 508d98 <_ZN16JetpackingCamera6updateEf+0x580>
  508ca4:	e59f3120 	ldr	r3, [pc, #288]	; 508dcc <_ZN16JetpackingCamera6updateEf+0x5b4>
  508ca8:	eef1fa10 	fmstat
  508cac:	e7953003 	ldr	r3, [r5, r3]
  508cb0:	ec410b15 	vmov	d5, r0, r1
  508cb4:	ee257b07 	fmuld	d7, d5, d7
  508cb8:	eef78bc7 	fcvtsd	s17, d7
  508cbc:	edd47a0c 	flds	s15, [r4, #48]
  508cc0:	4ef18a68 	fnegsmi	s17, s17
  508cc4:	ee788ae7 	fsubs	s17, s17, s15
  508cc8:	edd37a00 	flds	s15, [r3]
  508ccc:	eef48ae7 	fcmpes	s17, s15
  508cd0:	eef1fa10 	fmstat
  508cd4:	cef08a67 	fcpysgt	s17, s15
  508cd8:	ca000005 	bgt	508cf4 <_ZN16JetpackingCamera6updateEf+0x4dc>
  508cdc:	e59f30ec 	ldr	r3, [pc, #236]	; 508dd0 <_ZN16JetpackingCamera6updateEf+0x5b8>
  508ce0:	e7953003 	ldr	r3, [r5, r3]
  508ce4:	edd37a00 	flds	s15, [r3]
  508ce8:	eef48a67 	fcmps	s17, s15
  508cec:	eef1fa10 	fmstat
  508cf0:	4ef08a67 	fcpysmi	s17, s15
  508cf4:	ed9f7a29 	flds	s14, [pc, #164]
  508cf8:	ed9d6a2a 	flds	s12, [sp, #168]
  508cfc:	eddd7a2b 	flds	s15, [sp, #172]
  508d00:	ee467a07 	fmacs	s15, s12, s14
  508d04:	ed9d6a2c 	flds	s12, [sp, #176]
  508d08:	ee467a07 	fmacs	s15, s12, s14
  508d0c:	eef76a00 	fconsts	s13, #112
  508d10:	eef47ae6 	fcmpes	s15, s13
  508d14:	eef1fa10 	fmstat
  508d18:	cef07a66 	fcpysgt	s15, s13
  508d1c:	ca000003 	bgt	508d30 <_ZN16JetpackingCamera6updateEf+0x518>
  508d20:	eebf7a00 	fconsts	s14, #240
  508d24:	eef47a47 	fcmps	s15, s14
  508d28:	eef1fa10 	fmstat
  508d2c:	4ef07a47 	fcpysmi	s15, s14
  508d30:	eeb76ae7 	fcvtds	d6, s15
  508d34:	e28d60b4 	add	r6, sp, #180	; 0xb4
  508d38:	ed9f8a18 	flds	s16, [pc, #96]
  508d3c:	ec510b16 	vmov	r0, r1, d6
  508d40:	ebf9a083 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  508d44:	ed9f7a15 	flds	s14, [pc, #84]
  508d48:	eddd6a2b 	flds	s13, [sp, #172]
  508d4c:	eddd7a2a 	flds	s15, [sp, #168]
  508d50:	ee567a87 	fmscs	s15, s13, s14
  508d54:	ed9f6b0f 	vldr	d6, [pc, #60]	; 508d98 <_ZN16JetpackingCamera6updateEf+0x580>
  508d58:	e28d30d8 	add	r3, sp, #216	; 0xd8
  508d5c:	e58d3000 	str	r3, [sp]
  508d60:	ed8d8a2d 	fsts	s16, [sp, #180]
  508d64:	ed8d8a2f 	fsts	s16, [sp, #188]
  508d68:	ed8d8a36 	fsts	s16, [sp, #216]
  508d6c:	ed8d8a37 	fsts	s16, [sp, #220]
  508d70:	ed8d8a38 	fsts	s16, [sp, #224]
  508d74:	ee777a87 	fadds	s15, s15, s14
  508d78:	ec410b13 	vmov	d3, r0, r1
  508d7c:	e1a00006 	mov	r0, r6
  508d80:	ee239b06 	fmuld	d9, d3, d6
  508d84:	eeb79bc9 	fcvtsd	s18, d9
  508d88:	eef47ac7 	fcmpes	s15, s14
  508d8c:	eef77a00 	fconsts	s15, #112
  508d90:	ea000012 	b	508de0 <_ZN16JetpackingCamera6updateEf+0x5c8>
  508d94:	e320f000 	nop	{0}
  508d98:	00000000 	.word	0x00000000
  508d9c:	404ca5dc 	.word	0x404ca5dc
  508da0:	00000000 	.word	0x00000000
  508da4:	3f333333 	.word	0x3f333333
  508da8:	447a0000 	.word	0x447a0000
  508dac:	0097cc60 	.word	0x0097cc60
  508db0:	0000359c 	.word	0x0000359c
  508db4:	00000bb0 	.word	0x00000bb0
  508db8:	000041b4 	.word	0x000041b4
  508dbc:	000019bc 	.word	0x000019bc
  508dc0:	00002250 	.word	0x00002250
  508dc4:	000040f8 	.word	0x000040f8
  508dc8:	00003fd4 	.word	0x00003fd4
  508dcc:	00002660 	.word	0x00002660
  508dd0:	00000fc0 	.word	0x00000fc0
  508dd4:	00002b4c 	.word	0x00002b4c
  508dd8:	00004568 	.word	0x00004568
  508ddc:	00000000 	.word	0x00000000
  508de0:	eef1fa10 	fmstat
  508de4:	eeb74ae8 	fcvtds	d4, s17
  508de8:	edcd7a2e 	fsts	s15, [sp, #184]
  508dec:	4eb19a49 	fnegsmi	s18, s18
  508df0:	ec532b14 	vmov	r2, r3, d4
  508df4:	eb002f71 	bl	514bc0 <_ZN6glitch4core8vector3dIfE10rotateYZByEdRKS2_>
  508df8:	edd47a0b 	flds	s15, [r4, #44]
  508dfc:	e28d30cc 	add	r3, sp, #204	; 0xcc
  508e00:	e1a00006 	mov	r0, r6
  508e04:	e58d3000 	str	r3, [sp]
  508e08:	ed8d8a33 	fsts	s16, [sp, #204]
  508e0c:	ee399a67 	fsubs	s18, s18, s15
  508e10:	ed8d8a34 	fsts	s16, [sp, #208]
  508e14:	ed8d8a35 	fsts	s16, [sp, #212]
  508e18:	eeb75ac9 	fcvtds	d5, s18
  508e1c:	ec532b15 	vmov	r2, r3, d5
  508e20:	eb002f8e 	bl	514c60 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_>
  508e24:	e1a00006 	mov	r0, r6
  508e28:	ebfbae6a 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  508e2c:	ed9d7a2e 	flds	s14, [sp, #184]
  508e30:	ed9d6a2f 	flds	s12, [sp, #188]
  508e34:	eddd6a2d 	flds	s13, [sp, #180]
  508e38:	edd47a18 	flds	s15, [r4, #96]
  508e3c:	ed848a0c 	fsts	s16, [r4, #48]
  508e40:	ed848a0b 	fsts	s16, [r4, #44]
  508e44:	ee278a86 	fmuls	s16, s15, s12
  508e48:	e51f307c 	ldr	r3, [pc, #-124]	; 508dd4 <_ZN16JetpackingCamera6updateEf+0x5bc>
  508e4c:	ed847a16 	fsts	s14, [r4, #88]
  508e50:	edc46a15 	fsts	s13, [r4, #84]
  508e54:	ed846a17 	fsts	s12, [r4, #92]
  508e58:	e28d00c0 	add	r0, sp, #192	; 0xc0
  508e5c:	e1a01004 	mov	r1, r4
  508e60:	e7953003 	ldr	r3, [r5, r3]
  508e64:	ee279a87 	fmuls	s18, s15, s14
  508e68:	ed838a00 	fsts	s16, [r3]
  508e6c:	e5943000 	ldr	r3, [r4]
  508e70:	ee678aa6 	fmuls	s17, s15, s13
  508e74:	e1a0e00f 	mov	lr, pc
  508e78:	e593f00c 	ldr	pc, [r3, #12]
  508e7c:	ed9d7a30 	flds	s14, [sp, #192]
  508e80:	eddd7a32 	flds	s15, [sp, #200]
  508e84:	ee788a87 	fadds	s17, s17, s14
  508e88:	ed9d7a31 	flds	s14, [sp, #196]
  508e8c:	ee388a27 	fadds	s16, s16, s15
  508e90:	edc48a02 	fsts	s17, [r4, #8]
  508e94:	ee399a07 	fadds	s18, s18, s14
  508e98:	ed848a04 	fsts	s16, [r4, #16]
  508e9c:	ed849a03 	fsts	s18, [r4, #12]
  508ea0:	e28dde12 	add	sp, sp, #288	; 0x120
  508ea4:	ecbd8b08 	vldmia	sp!, {d8-d11}
  508ea8:	e8bd8df0 	pop	{r4, r5, r6, r7, r8, sl, fp, pc}
  508eac:	e1a00004 	mov	r0, r4
  508eb0:	ebffe055 	bl	50100c <_ZNK6Camera13getPhysicAttrEv>
  508eb4:	e5903094 	ldr	r3, [r0, #148]
  508eb8:	e5933000 	ldr	r3, [r3]
  508ebc:	e3730001 	cmn	r3, #1	; 0x1
  508ec0:	0a0000cc 	beq	5091f8 <_ZN16JetpackingCamera6updateEf+0x9e0>
  508ec4:	ed5f7a3c 	flds	s15, [pc, #-240]
  508ec8:	e1a01004 	mov	r1, r4
  508ecc:	edcd7a2f 	fsts	s15, [sp, #188]
  508ed0:	edcd7a2d 	fsts	s15, [sp, #180]
  508ed4:	edcd7a2e 	fsts	s15, [sp, #184]
  508ed8:	e1a00008 	mov	r0, r8
  508edc:	e5943000 	ldr	r3, [r4]
  508ee0:	e1a0e00f 	mov	lr, pc
  508ee4:	e593f00c 	ldr	pc, [r3, #12]
  508ee8:	e5941004 	ldr	r1, [r4, #4]
  508eec:	e591304c 	ldr	r3, [r1, #76]
  508ef0:	e1c3a1d8 	ldrd	sl, [r3, #24]
  508ef4:	e1cda0f8 	strd	sl, [sp, #8]
  508ef8:	e3a0b000 	mov	fp, #0	; 0x0
  508efc:	e1cd20d8 	ldrd	r2, [sp, #8]
  508f00:	e3a0a002 	mov	sl, #2	; 0x2
  508f04:	e002200a 	and	r2, r2, sl
  508f08:	e003300b 	and	r3, r3, fp
  508f0c:	e192b003 	orrs	fp, r2, r3
  508f10:	1a00008a 	bne	509140 <_ZN16JetpackingCamera6updateEf+0x928>
  508f14:	e5943000 	ldr	r3, [r4]
  508f18:	e1a00004 	mov	r0, r4
  508f1c:	e1a0e00f 	mov	lr, pc
  508f20:	e593f008 	ldr	pc, [r3, #8]
  508f24:	e1a02008 	mov	r2, r8
  508f28:	e1a01000 	mov	r1, r0
  508f2c:	e28d0084 	add	r0, sp, #132	; 0x84
  508f30:	ebfbae4e 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  508f34:	eddd7a21 	flds	s15, [sp, #132]
  508f38:	edcd7a2d 	fsts	s15, [sp, #180]
  508f3c:	eddd7a22 	flds	s15, [sp, #136]
  508f40:	edcd7a2e 	fsts	s15, [sp, #184]
  508f44:	e28d00b4 	add	r0, sp, #180	; 0xb4
  508f48:	ed5f7a5d 	flds	s15, [pc, #-372]
  508f4c:	edcd7a2f 	fsts	s15, [sp, #188]
  508f50:	ebfbae20 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  508f54:	e7953006 	ldr	r3, [r5, r6]
  508f58:	ed937a00 	flds	s14, [r3]
  508f5c:	e51f3190 	ldr	r3, [pc, #-400]	; 508dd4 <_ZN16JetpackingCamera6updateEf+0x5bc>
  508f60:	eeb77ac7 	fcvtds	d7, s14
  508f64:	e7953003 	ldr	r3, [r5, r3]
  508f68:	edd38a00 	flds	s17, [r3]
  508f6c:	eeb76ae8 	fcvtds	d6, s17
  508f70:	ee266b06 	fmuld	d6, d6, d6
  508f74:	ee176b07 	fmscd	d6, d7, d7
  508f78:	eeb17bc6 	fsqrtd	d7, d6
  508f7c:	eeb47b47 	fcmpd	d7, d7
  508f80:	eef1fa10 	fmstat
  508f84:	0a000002 	beq	508f94 <_ZN16JetpackingCamera6updateEf+0x77c>
  508f88:	ec510b16 	vmov	r0, r1, d6
  508f8c:	ebf99e55 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  508f90:	ec410b17 	vmov	d7, r0, r1
  508f94:	eeb78bc7 	fcvtsd	s16, d7
  508f98:	e5943000 	ldr	r3, [r4]
  508f9c:	e28d006c 	add	r0, sp, #108	; 0x6c
  508fa0:	e1a01004 	mov	r1, r4
  508fa4:	e1a0e00f 	mov	lr, pc
  508fa8:	e593f00c 	ldr	pc, [r3, #12]
  508fac:	eddd7a2f 	flds	s15, [sp, #188]
  508fb0:	ed9d7a1d 	flds	s14, [sp, #116]
  508fb4:	ed9d6a2d 	flds	s12, [sp, #180]
  508fb8:	eddd6a1b 	flds	s13, [sp, #108]
  508fbc:	e1a00004 	mov	r0, r4
  508fc0:	e28d1078 	add	r1, sp, #120	; 0x78
  508fc4:	e2846054 	add	r6, r4, #84	; 0x54
  508fc8:	ee087a27 	fmacs	s14, s16, s15
  508fcc:	eddd7a1c 	flds	s15, [sp, #112]
  508fd0:	ee486a06 	fmacs	s13, s16, s12
  508fd4:	ed9d6a2e 	flds	s12, [sp, #184]
  508fd8:	ee487a06 	fmacs	s15, s16, s12
  508fdc:	edcd6a1e 	fsts	s13, [sp, #120]
  508fe0:	ee788a87 	fadds	s17, s17, s14
  508fe4:	edcd7a1f 	fsts	s15, [sp, #124]
  508fe8:	edcd8a20 	fsts	s17, [sp, #128]
  508fec:	ebffe02e 	bl	5010ac <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  508ff0:	e1a01004 	mov	r1, r4
  508ff4:	e28d0060 	add	r0, sp, #96	; 0x60
  508ff8:	e5943000 	ldr	r3, [r4]
  508ffc:	e1a0e00f 	mov	lr, pc
  509000:	e593f00c 	ldr	pc, [r3, #12]
  509004:	eddd7a1a 	flds	s15, [sp, #104]
  509008:	e5943000 	ldr	r3, [r4]
  50900c:	edc47a13 	fsts	s15, [r4, #76]
  509010:	e1a00004 	mov	r0, r4
  509014:	e1a0e00f 	mov	lr, pc
  509018:	e593f008 	ldr	pc, [r3, #8]
  50901c:	e1a01004 	mov	r1, r4
  509020:	e5943000 	ldr	r3, [r4]
  509024:	e1a05000 	mov	r5, r0
  509028:	e28d0054 	add	r0, sp, #84	; 0x54
  50902c:	e1a0e00f 	mov	lr, pc
  509030:	e593f00c 	ldr	pc, [r3, #12]
  509034:	ed9d7a16 	flds	s14, [sp, #88]
  509038:	edd55a02 	flds	s11, [r5, #8]
  50903c:	eddd7a15 	flds	s15, [sp, #84]
  509040:	edd56a00 	flds	s13, [r5]
  509044:	ed956a01 	flds	s12, [r5, #4]
  509048:	ee767ae7 	fsubs	s15, s13, s15
  50904c:	e1a00006 	mov	r0, r6
  509050:	ee366a47 	fsubs	s12, s12, s14
  509054:	ed9d7a17 	flds	s14, [sp, #92]
  509058:	edc47a15 	fsts	s15, [r4, #84]
  50905c:	ee357ac7 	fsubs	s14, s11, s14
  509060:	ed846a16 	fsts	s12, [r4, #88]
  509064:	ed847a17 	fsts	s14, [r4, #92]
  509068:	ebfbb65d 	bl	3f69e4 <_ZNK6glitch4core8vector3dIfE9getLengthEv>
  50906c:	e5840060 	str	r0, [r4, #96]
  509070:	e1a00006 	mov	r0, r6
  509074:	ebfbadd7 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  509078:	eaffff88 	b	508ea0 <_ZN16JetpackingCamera6updateEf+0x688>
  50907c:	e5943004 	ldr	r3, [r4, #4]
  509080:	e1a00003 	mov	r0, r3
  509084:	e5933000 	ldr	r3, [r3]
  509088:	e1a0e00f 	mov	lr, pc
  50908c:	e593f068 	ldr	pc, [r3, #104]
  509090:	e2506000 	subs	r6, r0, #0	; 0x0
  509094:	1afffdf5 	bne	508870 <_ZN16JetpackingCamera6updateEf+0x58>
  509098:	ebffe141 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  50909c:	eef57a00 	fconsts	s15, #80
  5090a0:	ed907a17 	flds	s14, [r0, #92]
  5090a4:	eeb47ae7 	fcmpes	s14, s15
  5090a8:	eef1fa10 	fmstat
  5090ac:	bafffdef 	blt	508870 <_ZN16JetpackingCamera6updateEf+0x58>
  5090b0:	e5943004 	ldr	r3, [r4, #4]
  5090b4:	e1a01006 	mov	r1, r6
  5090b8:	e1a00003 	mov	r0, r3
  5090bc:	e5933000 	ldr	r3, [r3]
  5090c0:	e1a0e00f 	mov	lr, pc
  5090c4:	e593f0e0 	ldr	pc, [r3, #224]
  5090c8:	eafffde8 	b	508870 <_ZN16JetpackingCamera6updateEf+0x58>
  5090cc:	e1a00004 	mov	r0, r4
  5090d0:	e5941004 	ldr	r1, [r4, #4]
  5090d4:	e3a02000 	mov	r2, #0	; 0x0
  5090d8:	ebfffc12 	bl	508128 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE>
  5090dc:	e3a03000 	mov	r3, #0	; 0x0
  5090e0:	e5c43050 	strb	r3, [r4, #80]
  5090e4:	e5d43020 	ldrb	r3, [r4, #32]
  5090e8:	e3530000 	cmp	r3, #0	; 0x0
  5090ec:	1afffddf 	bne	508870 <_ZN16JetpackingCamera6updateEf+0x58>
  5090f0:	eaffffe1 	b	50907c <_ZN16JetpackingCamera6updateEf+0x864>
  5090f4:	eeb78ac8 	fcvtds	d8, s16
  5090f8:	e3003000 	movw	r3, #0	; 0x0
  5090fc:	e3443008 	movt	r3, #16392	; 0x4008
  509100:	e3a02000 	mov	r2, #0	; 0x0
  509104:	ec510b18 	vmov	r0, r1, d8
  509108:	ebf99ff4 	bl	3710e0 <_ZN3glf11GlobalsBaseD1Ev-0x468>
  50910c:	ee285b08 	fmuld	d5, d8, d8
  509110:	e51f3340 	ldr	r3, [pc, #-832]	; 508dd8 <_ZN16JetpackingCamera6updateEf+0x5c0>
  509114:	e7953003 	ldr	r3, [r5, r3]
  509118:	ed936a00 	flds	s12, [r3]
  50911c:	eeb07b08 	fconstd	d7, #8
  509120:	ee257b07 	fmuld	d7, d5, d7
  509124:	ec410b13 	vmov	d3, r0, r1
  509128:	eeb85b00 	fconstd	d5, #128
  50912c:	ee037b05 	fmacd	d7, d3, d5
  509130:	eeb76ac6 	fcvtds	d6, s12
  509134:	ee27bb06 	fmuld	d11, d7, d6
  509138:	eeb7bbcb 	fcvtsd	s22, d11
  50913c:	eafffdff 	b	508940 <_ZN16JetpackingCamera6updateEf+0x128>
  509140:	e5d139b4 	ldrb	r3, [r1, #2484]
  509144:	e3530000 	cmp	r3, #0	; 0x0
  509148:	0affff71 	beq	508f14 <_ZN16JetpackingCamera6updateEf+0x6fc>
  50914c:	e5913960 	ldr	r3, [r1, #2400]
  509150:	e3530000 	cmp	r3, #0	; 0x0
  509154:	0affff6e 	beq	508f14 <_ZN16JetpackingCamera6updateEf+0x6fc>
  509158:	e28d709c 	add	r7, sp, #156	; 0x9c
  50915c:	e1a01003 	mov	r1, r3
  509160:	e1a00007 	mov	r0, r7
  509164:	e5933000 	ldr	r3, [r3]
  509168:	e1a0e00f 	mov	lr, pc
  50916c:	e593f06c 	ldr	pc, [r3, #108]
  509170:	e1a01008 	mov	r1, r8
  509174:	e1a02007 	mov	r2, r7
  509178:	e28d0090 	add	r0, sp, #144	; 0x90
  50917c:	ebfbadbb 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  509180:	eddd7a24 	flds	s15, [sp, #144]
  509184:	edcd7a2d 	fsts	s15, [sp, #180]
  509188:	eddd7a25 	flds	s15, [sp, #148]
  50918c:	edcd7a2e 	fsts	s15, [sp, #184]
  509190:	eaffff6b 	b	508f44 <_ZN16JetpackingCamera6updateEf+0x72c>
  509194:	ed9f7a1c 	flds	s14, [pc, #112]
  509198:	eef47ac7 	fcmpes	s15, s14
  50919c:	eef1fa10 	fmstat
  5091a0:	9a000006 	bls	5091c0 <_ZN16JetpackingCamera6updateEf+0x9a8>
  5091a4:	eddf7a19 	flds	s15, [pc, #100]
  5091a8:	eeb48ae7 	fcmpes	s16, s15
  5091ac:	eef1fa10 	fmstat
  5091b0:	55943074 	ldrpl	r3, [r4, #116]
  5091b4:	5e043a90 	fmsrpl	s9, r3
  5091b8:	5ef87ae4 	fsitospl	s15, s9
  5091bc:	5afffe3e 	bpl	508abc <_ZN16JetpackingCamera6updateEf+0x2a4>
  5091c0:	edd47a1d 	flds	s15, [r4, #116]
  5091c4:	eef87ae7 	fsitos	s15, s15
  5091c8:	ed9f7a11 	flds	s14, [pc, #68]
  5091cc:	ee497a07 	fmacs	s15, s18, s14
  5091d0:	eefd7ae7 	ftosizs	s15, s15
  5091d4:	ee173a90 	fmrs	r3, s15
  5091d8:	e3530000 	cmp	r3, #0	; 0x0
  5091dc:	edc47a1d 	fsts	s15, [r4, #116]
  5091e0:	ae053a10 	fmsrge	s10, r3
  5091e4:	b3a03000 	movlt	r3, #0	; 0x0
  5091e8:	aef87ac5 	fsitosge	s15, s10
  5091ec:	b5843074 	strlt	r3, [r4, #116]
  5091f0:	bddf7a08 	fldslt	s15, [pc, #32]
  5091f4:	eafffe30 	b	508abc <_ZN16JetpackingCamera6updateEf+0x2a4>
  5091f8:	e1a02007 	mov	r2, r7
  5091fc:	e1a00004 	mov	r0, r4
  509200:	e5941004 	ldr	r1, [r4, #4]
  509204:	ebfffbc7 	bl	508128 <_ZN16JetpackingCamera5_initEP11LevelObjectNS_13eCamDirectionE>
  509208:	eaffff2d 	b	508ec4 <_ZN16JetpackingCamera6updateEf+0x6ac>
  50920c:	3f333333 	.word	0x3f333333
  509210:	3f19999a 	.word	0x3f19999a
  509214:	c47a0000 	.word	0xc47a0000
  509218:	00000000 	.word	0x00000000

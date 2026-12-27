/* _ZN9Character10computeAimEv
 * Character::computeAim()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33865
 * Address: 0x00577878  Size: 0x4a8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 33865
 * Status: analysis listing
 */

00577878 <_ZN9Character10computeAimEv>:
  577878:	e92d43d0 	push	{r4, r6, r7, r8, r9, lr}
  57787c:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  577880:	e5903960 	ldr	r3, [r0, #2400]
  577884:	e24dd058 	sub	sp, sp, #88	; 0x58
  577888:	e1a04000 	mov	r4, r0
  57788c:	e3530000 	cmp	r3, #0	; 0x0
  577890:	0a000115 	beq	577cec <_ZN9Character10computeAimEv+0x474>
  577894:	e593204c 	ldr	r2, [r3, #76]
  577898:	e3a06002 	mov	r6, #2	; 0x2
  57789c:	e3a07000 	mov	r7, #0	; 0x0
  5778a0:	e1c281d8 	ldrd	r8, [r2, #24]
  5778a4:	e0080006 	and	r0, r8, r6
  5778a8:	e0091007 	and	r1, r9, r7
  5778ac:	e1902001 	orrs	r2, r0, r1
  5778b0:	1a0000a5 	bne	577b4c <_ZN9Character10computeAimEv+0x2d4>
  5778b4:	e1a01003 	mov	r1, r3
  5778b8:	e28d0034 	add	r0, sp, #52	; 0x34
  5778bc:	e5933000 	ldr	r3, [r3]
  5778c0:	e1a0e00f 	mov	lr, pc
  5778c4:	e593f06c 	ldr	pc, [r3, #108]
  5778c8:	e5943000 	ldr	r3, [r4]
  5778cc:	e28d0028 	add	r0, sp, #40	; 0x28
  5778d0:	e1a01004 	mov	r1, r4
  5778d4:	e1a0e00f 	mov	lr, pc
  5778d8:	e593f06c 	ldr	pc, [r3, #108]
  5778dc:	eddd7a0a 	flds	s15, [sp, #40]
  5778e0:	eddd8a0d 	flds	s17, [sp, #52]
  5778e4:	ed9d8a0e 	flds	s16, [sp, #56]
  5778e8:	ee788ae7 	fsubs	s17, s17, s15
  5778ec:	eddd7a0b 	flds	s15, [sp, #44]
  5778f0:	eddd6a0c 	flds	s13, [sp, #48]
  5778f4:	ed9d9a0f 	flds	s18, [sp, #60]
  5778f8:	ee388a67 	fsubs	s16, s16, s15
  5778fc:	ee287aa8 	fmuls	s14, s17, s17
  577900:	ee687a08 	fmuls	s15, s16, s16
  577904:	ee399a66 	fsubs	s18, s18, s13
  577908:	ee776a27 	fadds	s13, s14, s15
  57790c:	ee496a09 	fmacs	s13, s18, s18
  577910:	eef56a40 	fcmpzs	s13
  577914:	eef1fa10 	fmstat
  577918:	1a0000a1 	bne	577ba4 <_ZN9Character10computeAimEv+0x32c>
  57791c:	ee777a27 	fadds	s15, s14, s15
  577920:	eddf6aee 	flds	s13, [pc, #952]
  577924:	ee183a90 	fmrs	r3, s17
  577928:	e584398c 	str	r3, [r4, #2444]
  57792c:	ee163a90 	fmrs	r3, s13
  577930:	ee182a10 	fmrs	r2, s16
  577934:	e5843994 	str	r3, [r4, #2452]
  577938:	e5842990 	str	r2, [r4, #2448]
  57793c:	ee776aa6 	fadds	s13, s15, s13
  577940:	eef56a40 	fcmpzs	s13
  577944:	eef1fa10 	fmstat
  577948:	0ef06a68 	fcpyseq	s13, s17
  57794c:	0ef07a48 	fcpyseq	s15, s16
  577950:	1a0000b7 	bne	577c34 <_ZN9Character10computeAimEv+0x3bc>
  577954:	eef16a66 	fnegs	s13, s13
  577958:	ed9f6ae0 	flds	s12, [pc, #896]
  57795c:	ee172a90 	fmrs	r2, s15
  577960:	ee163a10 	fmrs	r3, s12
  577964:	e5842998 	str	r2, [r4, #2456]
  577968:	e58439a0 	str	r3, [r4, #2464]
  57796c:	ee267aa6 	fmuls	s14, s13, s13
  577970:	ee162a90 	fmrs	r2, s13
  577974:	e584299c 	str	r2, [r4, #2460]
  577978:	ee077aa7 	fmacs	s14, s15, s15
  57797c:	ee377a06 	fadds	s14, s14, s12
  577980:	eeb47a46 	fcmps	s14, s12
  577984:	eef1fa10 	fmstat
  577988:	1a000091 	bne	577bd4 <_ZN9Character10computeAimEv+0x35c>
  57798c:	e2843e99 	add	r3, r4, #2448	; 0x990
  577990:	edd37a00 	flds	s15, [r3]
  577994:	ee687a27 	fmuls	s15, s16, s15
  577998:	e2842d26 	add	r2, r4, #2432	; 0x980
  57799c:	e282200c 	add	r2, r2, #12	; 0xc
  5779a0:	ed926a00 	flds	s12, [r2]
  5779a4:	e2843e99 	add	r3, r4, #2448	; 0x990
  5779a8:	e2833004 	add	r3, r3, #4	; 0x4
  5779ac:	edd36a00 	flds	s13, [r3]
  5779b0:	ee487a86 	fmacs	s15, s17, s12
  5779b4:	ee497a26 	fmacs	s15, s18, s13
  5779b8:	eeb77a00 	fconsts	s14, #112
  5779bc:	eef47ac7 	fcmpes	s15, s14
  5779c0:	eef1fa10 	fmstat
  5779c4:	cef07a47 	fcpysgt	s15, s14
  5779c8:	ca000003 	bgt	5779dc <_ZN9Character10computeAimEv+0x164>
  5779cc:	eebf7a00 	fconsts	s14, #240
  5779d0:	eef47a47 	fcmps	s15, s14
  5779d4:	eef1fa10 	fmstat
  5779d8:	4ef07a47 	fcpysmi	s15, s14
  5779dc:	eeb76ae7 	fcvtds	d6, s15
  5779e0:	ec510b16 	vmov	r0, r1, d6
  5779e4:	ebf7e55a 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  5779e8:	eeb59ac0 	fcmpezs	s18
  5779ec:	eef1fa10 	fmstat
  5779f0:	ec410b16 	vmov	d6, r0, r1
  5779f4:	eef77bc6 	fcvtsd	s15, d6
  5779f8:	e28d0010 	add	r0, sp, #16	; 0x10
  5779fc:	e1a01004 	mov	r1, r4
  577a00:	ee172a90 	fmrs	r2, s15
  577a04:	4ef17a67 	fnegsmi	s15, s15
  577a08:	e5842984 	str	r2, [r4, #2436]
  577a0c:	4e173a90 	fmrsmi	r3, s15
  577a10:	45843984 	strmi	r3, [r4, #2436]
  577a14:	e5943000 	ldr	r3, [r4]
  577a18:	e1a0e00f 	mov	lr, pc
  577a1c:	e593f078 	ldr	pc, [r3, #120]
  577a20:	e2842e99 	add	r2, r4, #2448	; 0x990
  577a24:	eddd7a05 	flds	s15, [sp, #20]
  577a28:	edd26a00 	flds	s13, [r2]
  577a2c:	ee667aa7 	fmuls	s15, s13, s15
  577a30:	e2843d26 	add	r3, r4, #2432	; 0x980
  577a34:	eddd6a04 	flds	s13, [sp, #16]
  577a38:	e283300c 	add	r3, r3, #12	; 0xc
  577a3c:	edd35a00 	flds	s11, [r3]
  577a40:	e2842e99 	add	r2, r4, #2448	; 0x990
  577a44:	e2822004 	add	r2, r2, #4	; 0x4
  577a48:	ed926a00 	flds	s12, [r2]
  577a4c:	ee457aa6 	fmacs	s15, s11, s13
  577a50:	eddd6a06 	flds	s13, [sp, #24]
  577a54:	ee467a26 	fmacs	s15, s12, s13
  577a58:	eeb77a00 	fconsts	s14, #112
  577a5c:	eef47ac7 	fcmpes	s15, s14
  577a60:	eef1fa10 	fmstat
  577a64:	cef07a47 	fcpysgt	s15, s14
  577a68:	ca000003 	bgt	577a7c <_ZN9Character10computeAimEv+0x204>
  577a6c:	eebf7a00 	fconsts	s14, #240
  577a70:	eef47a47 	fcmps	s15, s14
  577a74:	eef1fa10 	fmstat
  577a78:	4ef07a47 	fcpysmi	s15, s14
  577a7c:	eeb76ae7 	fcvtds	d6, s15
  577a80:	ec510b16 	vmov	r0, r1, d6
  577a84:	ebf7e532 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  577a88:	e5943000 	ldr	r3, [r4]
  577a8c:	ec410b16 	vmov	d6, r0, r1
  577a90:	eef77bc6 	fcvtsd	s15, d6
  577a94:	e28d0004 	add	r0, sp, #4	; 0x4
  577a98:	e1a01004 	mov	r1, r4
  577a9c:	ee172a90 	fmrs	r2, s15
  577aa0:	e5842988 	str	r2, [r4, #2440]
  577aa4:	e1a0e00f 	mov	lr, pc
  577aa8:	e593f078 	ldr	pc, [r3, #120]
  577aac:	e2843e99 	add	r3, r4, #2448	; 0x990
  577ab0:	e283300c 	add	r3, r3, #12	; 0xc
  577ab4:	eddd7a02 	flds	s15, [sp, #8]
  577ab8:	ed937a00 	flds	s14, [r3]
  577abc:	ee677a27 	fmuls	s15, s14, s15
  577ac0:	e2842e99 	add	r2, r4, #2448	; 0x990
  577ac4:	ed9d7a01 	flds	s14, [sp, #4]
  577ac8:	e2822008 	add	r2, r2, #8	; 0x8
  577acc:	ed926a00 	flds	s12, [r2]
  577ad0:	e2843e9a 	add	r3, r4, #2464	; 0x9a0
  577ad4:	edd36a00 	flds	s13, [r3]
  577ad8:	ee467a07 	fmacs	s15, s12, s14
  577adc:	ed9d7a03 	flds	s14, [sp, #12]
  577ae0:	ee467a87 	fmacs	s15, s13, s14
  577ae4:	eef57ac0 	fcmpezs	s15
  577ae8:	eef1fa10 	fmstat
  577aec:	ba000005 	blt	577b08 <_ZN9Character10computeAimEv+0x290>
  577af0:	e2842d26 	add	r2, r4, #2432	; 0x980
  577af4:	e2822008 	add	r2, r2, #8	; 0x8
  577af8:	edd27a00 	flds	s15, [r2]
  577afc:	eef17a67 	fnegs	s15, s15
  577b00:	ee173a90 	fmrs	r3, s15
  577b04:	e5843988 	str	r3, [r4, #2440]
  577b08:	e2842d26 	add	r2, r4, #2432	; 0x980
  577b0c:	ed9f7a74 	flds	s14, [pc, #464]
  577b10:	e2822004 	add	r2, r2, #4	; 0x4
  577b14:	edd27a00 	flds	s15, [r2]
  577b18:	eef47ac7 	fcmpes	s15, s14
  577b1c:	eef1fa10 	fmstat
  577b20:	ce173a10 	fmrsgt	r3, s14
  577b24:	c5843984 	strgt	r3, [r4, #2436]
  577b28:	ca000004 	bgt	577b40 <_ZN9Character10computeAimEv+0x2c8>
  577b2c:	ed9f7a6d 	flds	s14, [pc, #436]
  577b30:	eef47ac7 	fcmpes	s15, s14
  577b34:	eef1fa10 	fmstat
  577b38:	4e172a10 	fmrsmi	r2, s14
  577b3c:	45842984 	strmi	r2, [r4, #2436]
  577b40:	e28dd058 	add	sp, sp, #88	; 0x58
  577b44:	ecbd8b04 	vldmia	sp!, {d8-d9}
  577b48:	e8bd83d0 	pop	{r4, r6, r7, r8, r9, pc}
  577b4c:	e5931440 	ldr	r1, [r3, #1088]
  577b50:	e28d004c 	add	r0, sp, #76	; 0x4c
  577b54:	eb048361 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  577b58:	e28d0040 	add	r0, sp, #64	; 0x40
  577b5c:	e5941440 	ldr	r1, [r4, #1088]
  577b60:	eb04835e 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  577b64:	eddd7a10 	flds	s15, [sp, #64]
  577b68:	eddd8a13 	flds	s17, [sp, #76]
  577b6c:	ed9d8a14 	flds	s16, [sp, #80]
  577b70:	ee788ae7 	fsubs	s17, s17, s15
  577b74:	eddd7a11 	flds	s15, [sp, #68]
  577b78:	eddd6a12 	flds	s13, [sp, #72]
  577b7c:	ed9d9a15 	flds	s18, [sp, #84]
  577b80:	ee388a67 	fsubs	s16, s16, s15
  577b84:	ee287aa8 	fmuls	s14, s17, s17
  577b88:	ee687a08 	fmuls	s15, s16, s16
  577b8c:	ee399a66 	fsubs	s18, s18, s13
  577b90:	ee776a27 	fadds	s13, s14, s15
  577b94:	ee496a09 	fmacs	s13, s18, s18
  577b98:	eef56a40 	fcmpzs	s13
  577b9c:	eef1fa10 	fmstat
  577ba0:	0affff5d 	beq	57791c <_ZN9Character10computeAimEv+0xa4>
  577ba4:	eef17ae6 	fsqrts	s15, s13
  577ba8:	eef47a67 	fcmps	s15, s15
  577bac:	eef1fa10 	fmstat
  577bb0:	1a00003f 	bne	577cb4 <_ZN9Character10computeAimEv+0x43c>
  577bb4:	eeb77a00 	fconsts	s14, #112
  577bb8:	eec77a27 	fdivs	s15, s14, s15
  577bbc:	ee688aa7 	fmuls	s17, s17, s15
  577bc0:	ee288a27 	fmuls	s16, s16, s15
  577bc4:	ee299a27 	fmuls	s18, s18, s15
  577bc8:	ee287aa8 	fmuls	s14, s17, s17
  577bcc:	ee687a08 	fmuls	s15, s16, s16
  577bd0:	eaffff51 	b	57791c <_ZN9Character10computeAimEv+0xa4>
  577bd4:	eef17ac7 	fsqrts	s15, s14
  577bd8:	eef47a67 	fcmps	s15, s15
  577bdc:	eef1fa10 	fmstat
  577be0:	1a00002f 	bne	577ca4 <_ZN9Character10computeAimEv+0x42c>
  577be4:	eef75a00 	fconsts	s11, #112
  577be8:	e2843e99 	add	r3, r4, #2448	; 0x990
  577bec:	e2842e99 	add	r2, r4, #2448	; 0x990
  577bf0:	e2833008 	add	r3, r3, #8	; 0x8
  577bf4:	e282200c 	add	r2, r2, #12	; 0xc
  577bf8:	ed937a00 	flds	s14, [r3]
  577bfc:	edd26a00 	flds	s13, [r2]
  577c00:	e2843e9a 	add	r3, r4, #2464	; 0x9a0
  577c04:	ed936a00 	flds	s12, [r3]
  577c08:	eec57aa7 	fdivs	s15, s11, s15
  577c0c:	ee266a27 	fmuls	s12, s12, s15
  577c10:	ee277a27 	fmuls	s14, s14, s15
  577c14:	ee162a10 	fmrs	r2, s12
  577c18:	e58429a0 	str	r2, [r4, #2464]
  577c1c:	ee667aa7 	fmuls	s15, s13, s15
  577c20:	ee173a10 	fmrs	r3, s14
  577c24:	e5843998 	str	r3, [r4, #2456]
  577c28:	ee172a90 	fmrs	r2, s15
  577c2c:	e584299c 	str	r2, [r4, #2460]
  577c30:	eaffff55 	b	57798c <_ZN9Character10computeAimEv+0x114>
  577c34:	eef17ae6 	fsqrts	s15, s13
  577c38:	eef47a67 	fcmps	s15, s15
  577c3c:	eef1fa10 	fmstat
  577c40:	1a000013 	bne	577c94 <_ZN9Character10computeAimEv+0x41c>
  577c44:	eef75a00 	fconsts	s11, #112
  577c48:	e2842d26 	add	r2, r4, #2432	; 0x980
  577c4c:	e282200c 	add	r2, r2, #12	; 0xc
  577c50:	edd26a00 	flds	s13, [r2]
  577c54:	e2842e99 	add	r2, r4, #2448	; 0x990
  577c58:	e2843e99 	add	r3, r4, #2448	; 0x990
  577c5c:	e2822004 	add	r2, r2, #4	; 0x4
  577c60:	ed937a00 	flds	s14, [r3]
  577c64:	ed926a00 	flds	s12, [r2]
  577c68:	eec57aa7 	fdivs	s15, s11, s15
  577c6c:	ee266a27 	fmuls	s12, s12, s15
  577c70:	ee676aa6 	fmuls	s13, s15, s13
  577c74:	ee163a10 	fmrs	r3, s12
  577c78:	e5843994 	str	r3, [r4, #2452]
  577c7c:	ee677a87 	fmuls	s15, s15, s14
  577c80:	ee162a90 	fmrs	r2, s13
  577c84:	e584298c 	str	r2, [r4, #2444]
  577c88:	ee173a90 	fmrs	r3, s15
  577c8c:	e5843990 	str	r3, [r4, #2448]
  577c90:	eaffff2f 	b	577954 <_ZN9Character10computeAimEv+0xdc>
  577c94:	ee160a90 	fmrs	r0, s13
  577c98:	ebf7e2e2 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  577c9c:	ee070a90 	fmsr	s15, r0
  577ca0:	eaffffe7 	b	577c44 <_ZN9Character10computeAimEv+0x3cc>
  577ca4:	ee170a10 	fmrs	r0, s14
  577ca8:	ebf7e2de 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  577cac:	ee070a90 	fmsr	s15, r0
  577cb0:	eaffffcb 	b	577be4 <_ZN9Character10computeAimEv+0x36c>
  577cb4:	ee160a90 	fmrs	r0, s13
  577cb8:	ebf7e2da 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  577cbc:	eeb77a00 	fconsts	s14, #112
  577cc0:	ee070a90 	fmsr	s15, r0
  577cc4:	eec77a27 	fdivs	s15, s14, s15
  577cc8:	ee688aa7 	fmuls	s17, s17, s15
  577ccc:	ee288a27 	fmuls	s16, s16, s15
  577cd0:	ee299a27 	fmuls	s18, s18, s15
  577cd4:	ee287aa8 	fmuls	s14, s17, s17
  577cd8:	ee687a08 	fmuls	s15, s16, s16
  577cdc:	eaffff0e 	b	57791c <_ZN9Character10computeAimEv+0xa4>
  577ce0:	00000000 	.word	0x00000000
  577ce4:	3ec90fdb 	.word	0x3ec90fdb
  577ce8:	bec90fdb 	.word	0xbec90fdb
  577cec:	ebfe262c 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  577cf0:	e590301c 	ldr	r3, [r0, #28]
  577cf4:	e28d001c 	add	r0, sp, #28	; 0x1c
  577cf8:	e1a01003 	mov	r1, r3
  577cfc:	e5933000 	ldr	r3, [r3]
  577d00:	e1a0e00f 	mov	lr, pc
  577d04:	e593f024 	ldr	pc, [r3, #36]
  577d08:	eddd8a07 	flds	s17, [sp, #28]
  577d0c:	ed9d8a08 	flds	s16, [sp, #32]
  577d10:	ed9d9a09 	flds	s18, [sp, #36]
  577d14:	ee287aa8 	fmuls	s14, s17, s17
  577d18:	ee687a08 	fmuls	s15, s16, s16
  577d1c:	eafffefe 	b	57791c <_ZN9Character10computeAimEv+0xa4>

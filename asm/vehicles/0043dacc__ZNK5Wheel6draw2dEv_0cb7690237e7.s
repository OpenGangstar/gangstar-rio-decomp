/* _ZNK5Wheel6draw2dEv
 * Wheel::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14430
 * Address: 0x0043dacc  Size: 0x1f8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Wheel
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14430
 * Status: analysis listing
 */

0043dacc <_ZNK5Wheel6draw2dEv>:
  43dacc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  43dad0:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  43dad4:	e5903024 	ldr	r3, [r0, #36]
  43dad8:	e24dd0ac 	sub	sp, sp, #172	; 0xac
  43dadc:	e1a06000 	mov	r6, r0
  43dae0:	e3130001 	tst	r3, #1	; 0x1
  43dae4:	0a00006f 	beq	43dca8 <_ZNK5Wheel6draw2dEv+0x1dc>
  43dae8:	e3130002 	tst	r3, #2	; 0x2
  43daec:	0a000070 	beq	43dcb4 <_ZNK5Wheel6draw2dEv+0x1e8>
  43daf0:	e5d03068 	ldrb	r3, [r0, #104]
  43daf4:	edd09a1b 	flds	s19, [r0, #108]
  43daf8:	e5901030 	ldr	r1, [r0, #48]
  43dafc:	e3a04000 	mov	r4, #0	; 0x0
  43db00:	e3530000 	cmp	r3, #0	; 0x0
  43db04:	e590002c 	ldr	r0, [r0, #44]
  43db08:	e28d8058 	add	r8, sp, #88	; 0x58
  43db0c:	ed9f8a6a 	flds	s16, [pc, #424]
  43db10:	0ef19a69 	fnegseq	s19, s19
  43db14:	eb06b5b8 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  43db18:	e28d5014 	add	r5, sp, #20	; 0x14
  43db1c:	e1a03000 	mov	r3, r0
  43db20:	e596002c 	ldr	r0, [r6, #44]
  43db24:	e5d31015 	ldrb	r1, [r3, #21]
  43db28:	e5d33014 	ldrb	r3, [r3, #20]
  43db2c:	e1831401 	orr	r1, r3, r1, lsl #8
  43db30:	e6bf1071 	sxth	r1, r1
  43db34:	eb06b5b7 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  43db38:	e1a07000 	mov	r7, r0
  43db3c:	e596002c 	ldr	r0, [r6, #44]
  43db40:	e5d71001 	ldrb	r1, [r7, #1]
  43db44:	e5d73000 	ldrb	r3, [r7]
  43db48:	e1831401 	orr	r1, r3, r1, lsl #8
  43db4c:	eb06b5b6 	bl	5eb22c <_ZNK7ASprite9GetModuleEi>
  43db50:	e5d72005 	ldrb	r2, [r7, #5]
  43db54:	e1a01004 	mov	r1, r4
  43db58:	e58d200c 	str	r2, [sp, #12]
  43db5c:	e3a02040 	mov	r2, #64	; 0x40
  43db60:	e5d7b003 	ldrb	fp, [r7, #3]
  43db64:	e5d7a002 	ldrb	sl, [r7, #2]
  43db68:	e18aa40b 	orr	sl, sl, fp, lsl #8
  43db6c:	e1a03000 	mov	r3, r0
  43db70:	e5d0e007 	ldrb	lr, [r0, #7]
  43db74:	e5d09009 	ldrb	r9, [r0, #9]
  43db78:	e1a00008 	mov	r0, r8
  43db7c:	e5d3c006 	ldrb	ip, [r3, #6]
  43db80:	e5d33008 	ldrb	r3, [r3, #8]
  43db84:	e18cc40e 	orr	ip, ip, lr, lsl #8
  43db88:	e5d7e004 	ldrb	lr, [r7, #4]
  43db8c:	e59d700c 	ldr	r7, [sp, #12]
  43db90:	e1833409 	orr	r3, r3, r9, lsl #8
  43db94:	e7aec0dc 	sbfx	ip, ip, #1, #15
  43db98:	e7ae30d3 	sbfx	r3, r3, #1, #15
  43db9c:	e6bca07a 	sxtah	sl, ip, sl
  43dba0:	ee08aa90 	fmsr	s17, sl
  43dba4:	e18ee407 	orr	lr, lr, r7, lsl #8
  43dba8:	eef88ae8 	fsitos	s17, s17
  43dbac:	e6b3e07e 	sxtah	lr, r3, lr
  43dbb0:	ee09ea10 	fmsr	s18, lr
  43dbb4:	ebfccbed 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  43dbb8:	e28d109c 	add	r1, sp, #156	; 0x9c
  43dbbc:	e1a00008 	mov	r0, r8
  43dbc0:	e3a03001 	mov	r3, #1	; 0x1
  43dbc4:	ed8d8a27 	fsts	s16, [sp, #156]
  43dbc8:	e5cd3098 	strb	r3, [sp, #152]
  43dbcc:	ed8d8a28 	fsts	s16, [sp, #160]
  43dbd0:	edcd9a29 	fsts	s19, [sp, #164]
  43dbd4:	eef77a00 	fconsts	s15, #112
  43dbd8:	eeb89ac9 	fsitos	s18, s18
  43dbdc:	edcd7a25 	fsts	s15, [sp, #148]
  43dbe0:	edcd7a16 	fsts	s15, [sp, #88]
  43dbe4:	edcd7a1b 	fsts	s15, [sp, #108]
  43dbe8:	edcd7a20 	fsts	s15, [sp, #128]
  43dbec:	eb0054c7 	bl	452f10 <_ZN6glitch4core8CMatrix4IfE18setRotationRadiansERKNS0_8vector3dIfEE>
  43dbf0:	eddd7a1a 	flds	s15, [sp, #104]
  43dbf4:	ed9d6a1b 	flds	s12, [sp, #108]
  43dbf8:	eddd5a18 	flds	s11, [sp, #96]
  43dbfc:	e59f30bc 	ldr	r3, [pc, #188]	; 43dcc0 <_ZNK5Wheel6draw2dEv+0x1f4>
  43dc00:	e1a01008 	mov	r1, r8
  43dc04:	e3a02041 	mov	r2, #65	; 0x41
  43dc08:	e79f7003 	ldr	r7, [pc, r3]
  43dc0c:	e5cd4098 	strb	r4, [sp, #152]
  43dc10:	eeb17a49 	fnegs	s14, s18
  43dc14:	e1a00007 	mov	r0, r7
  43dc18:	ee676a27 	fmuls	s13, s14, s15
  43dc1c:	eddd7a1c 	flds	s15, [sp, #112]
  43dc20:	ee677a27 	fmuls	s15, s14, s15
  43dc24:	ee277a06 	fmuls	s14, s14, s12
  43dc28:	eeb16a68 	fnegs	s12, s17
  43dc2c:	ee467a25 	fmacs	s15, s12, s11
  43dc30:	eddd5a16 	flds	s11, [sp, #88]
  43dc34:	ee466a25 	fmacs	s13, s12, s11
  43dc38:	eddd5a17 	flds	s11, [sp, #92]
  43dc3c:	ee067a25 	fmacs	s14, s12, s11
  43dc40:	ed9d6a1e 	flds	s12, [sp, #120]
  43dc44:	ee466a08 	fmacs	s13, s12, s16
  43dc48:	ed9d6a1f 	flds	s12, [sp, #124]
  43dc4c:	ee067a08 	fmacs	s14, s12, s16
  43dc50:	ed9d6a20 	flds	s12, [sp, #128]
  43dc54:	ee467a08 	fmacs	s15, s12, s16
  43dc58:	ee788aa6 	fadds	s17, s17, s13
  43dc5c:	ee399a07 	fadds	s18, s18, s14
  43dc60:	edcd8a22 	fsts	s17, [sp, #136]
  43dc64:	ee378a88 	fadds	s16, s15, s16
  43dc68:	ed8d9a23 	fsts	s18, [sp, #140]
  43dc6c:	ed8d8a24 	fsts	s16, [sp, #144]
  43dc70:	ebfccccf 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  43dc74:	e5961030 	ldr	r1, [r6, #48]
  43dc78:	e1a02004 	mov	r2, r4
  43dc7c:	e596002c 	ldr	r0, [r6, #44]
  43dc80:	e1a03004 	mov	r3, r4
  43dc84:	e58d4000 	str	r4, [sp]
  43dc88:	eb06b75d 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  43dc8c:	e1a00005 	mov	r0, r5
  43dc90:	e5cd4054 	strb	r4, [sp, #84]
  43dc94:	ebfedc3d 	bl	3f4d90 <_ZN6glitch4core8CMatrix4IfE12makeIdentityEv>
  43dc98:	e1a00007 	mov	r0, r7
  43dc9c:	e1a01005 	mov	r1, r5
  43dca0:	e3a02041 	mov	r2, #65	; 0x41
  43dca4:	ebfcccc2 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  43dca8:	e28dd0ac 	add	sp, sp, #172	; 0xac
  43dcac:	ecbd8b04 	vldmia	sp!, {d8-d9}
  43dcb0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  43dcb4:	ebffd3b2 	bl	432b84 <_ZNK10HudElement6draw2dEv>
  43dcb8:	eafffffa 	b	43dca8 <_ZNK5Wheel6draw2dEv+0x1dc>
  43dcbc:	00000000 	.word	0x00000000
  43dcc0:	00a48e20 	.word	0x00a48e20

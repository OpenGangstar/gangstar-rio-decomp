/* _ZN9Character12correctCrashEv
 * Character::correctCrash()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33302
 * Address: 0x00576aa8  Size: 0x4bc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 33302
 * Status: analysis listing
 */

00576aa8 <_ZN9Character12correctCrashEv>:
  576aa8:	e30038b8 	movw	r3, #2232	; 0x8b8
  576aac:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  576ab0:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  576ab4:	e18080d3 	ldrd	r8, [r0, r3]
  576ab8:	e3a06004 	mov	r6, #4	; 0x4
  576abc:	e59f535c 	ldr	r5, [pc, #860]	; 576e20 <_ZN9Character12correctCrashEv+0x378>
  576ac0:	e0082006 	and	r2, r8, r6
  576ac4:	e3a07000 	mov	r7, #0	; 0x0
  576ac8:	e3520004 	cmp	r2, #4	; 0x4
  576acc:	e1a04000 	mov	r4, r0
  576ad0:	e08f5005 	add	r5, pc, r5
  576ad4:	e24dd05c 	sub	sp, sp, #92	; 0x5c
  576ad8:	e5900884 	ldr	r0, [r0, #2180]
  576adc:	e0093007 	and	r3, r9, r7
  576ae0:	0a0000b6 	beq	576dc0 <_ZN9Character12correctCrashEv+0x318>
  576ae4:	e3a0143f 	mov	r1, #1056964608	; 0x3f000000
  576ae8:	eb02a848 	bl	620c10 <_ZN7Vehicle7reverseEf>
  576aec:	e5943884 	ldr	r3, [r4, #2180]
  576af0:	e28d004c 	add	r0, sp, #76	; 0x4c
  576af4:	e1a01003 	mov	r1, r3
  576af8:	e5933000 	ldr	r3, [r3]
  576afc:	e1a0e00f 	mov	lr, pc
  576b00:	e593f06c 	ldr	pc, [r3, #108]
  576b04:	e2842e85 	add	r2, r4, #2128	; 0x850
  576b08:	eddd7a13 	flds	s15, [sp, #76]
  576b0c:	e282200c 	add	r2, r2, #12	; 0xc
  576b10:	ed928a00 	flds	s16, [r2]
  576b14:	ee388a67 	fsubs	s16, s16, s15
  576b18:	e2843e86 	add	r3, r4, #2144	; 0x860
  576b1c:	eddd7a14 	flds	s15, [sp, #80]
  576b20:	edd38a00 	flds	s17, [r3]
  576b24:	e5943884 	ldr	r3, [r4, #2180]
  576b28:	e28d0040 	add	r0, sp, #64	; 0x40
  576b2c:	e2842e86 	add	r2, r4, #2144	; 0x860
  576b30:	e1a01003 	mov	r1, r3
  576b34:	e2822004 	add	r2, r2, #4	; 0x4
  576b38:	e5933000 	ldr	r3, [r3]
  576b3c:	edd29a00 	flds	s19, [r2]
  576b40:	ee788ae7 	fsubs	s17, s17, s15
  576b44:	eddd7a15 	flds	s15, [sp, #84]
  576b48:	ee799ae7 	fsubs	s19, s19, s15
  576b4c:	e1a0e00f 	mov	lr, pc
  576b50:	e593f078 	ldr	pc, [r3, #120]
  576b54:	ed9f7aaf 	flds	s14, [pc, #700]
  576b58:	eddf7aaf 	flds	s15, [pc, #700]
  576b5c:	e5943884 	ldr	r3, [r4, #2180]
  576b60:	e28d0034 	add	r0, sp, #52	; 0x34
  576b64:	e1a01003 	mov	r1, r3
  576b68:	e5933000 	ldr	r3, [r3]
  576b6c:	eef06a48 	fcpys	s13, s16
  576b70:	ee486a87 	fmacs	s13, s17, s14
  576b74:	ee588a07 	fmscs	s17, s16, s14
  576b78:	ed9d7a11 	flds	s14, [sp, #68]
  576b7c:	ee766aa7 	fadds	s13, s13, s15
  576b80:	ee269a87 	fmuls	s18, s13, s14
  576b84:	eddd6a10 	flds	s13, [sp, #64]
  576b88:	ee787aa7 	fadds	s15, s17, s15
  576b8c:	ee079aa6 	fmacs	s18, s15, s13
  576b90:	eddd7a12 	flds	s15, [sp, #72]
  576b94:	ee099aa7 	fmacs	s18, s19, s15
  576b98:	e1a0e00f 	mov	lr, pc
  576b9c:	e593f06c 	ldr	pc, [r3, #108]
  576ba0:	eddd7a0e 	flds	s15, [sp, #56]
  576ba4:	e2843e86 	add	r3, r4, #2144	; 0x860
  576ba8:	edd38a00 	flds	s17, [r3]
  576bac:	e2842e85 	add	r2, r4, #2128	; 0x850
  576bb0:	e282200c 	add	r2, r2, #12	; 0xc
  576bb4:	ed92aa00 	flds	s20, [r2]
  576bb8:	e2843e86 	add	r3, r4, #2144	; 0x860
  576bbc:	e28d0028 	add	r0, sp, #40	; 0x28
  576bc0:	e2833004 	add	r3, r3, #4	; 0x4
  576bc4:	edd3aa00 	flds	s21, [r3]
  576bc8:	e5943884 	ldr	r3, [r4, #2180]
  576bcc:	e1a01003 	mov	r1, r3
  576bd0:	e5933000 	ldr	r3, [r3]
  576bd4:	ee788ae7 	fsubs	s17, s17, s15
  576bd8:	eddd7a0d 	flds	s15, [sp, #52]
  576bdc:	ee288aa8 	fmuls	s16, s17, s17
  576be0:	ee3aaa67 	fsubs	s20, s20, s15
  576be4:	eddd7a0f 	flds	s15, [sp, #60]
  576be8:	ee0a8a0a 	fmacs	s16, s20, s20
  576bec:	ee7aaae7 	fsubs	s21, s21, s15
  576bf0:	e1a0e00f 	mov	lr, pc
  576bf4:	e593f078 	ldr	pc, [r3, #120]
  576bf8:	eddd7a0b 	flds	s15, [sp, #44]
  576bfc:	ee0a8aaa 	fmacs	s16, s21, s21
  576c00:	eef19ac8 	fsqrts	s19, s16
  576c04:	ee678ae8 	fnmuls	s17, s15, s17
  576c08:	eddd7a0a 	flds	s15, [sp, #40]
  576c0c:	ee478aca 	fnmacs	s17, s15, s20
  576c10:	eddd7a0c 	flds	s15, [sp, #48]
  576c14:	eef49a69 	fcmps	s19, s19
  576c18:	ee478aea 	fnmacs	s17, s15, s21
  576c1c:	eef1fa10 	fmstat
  576c20:	0a000002 	beq	576c30 <_ZN9Character12correctCrashEv+0x188>
  576c24:	ee180a10 	fmrs	r0, s16
  576c28:	ebf7e6fe 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  576c2c:	ee090a90 	fmsr	s19, r0
  576c30:	e5943884 	ldr	r3, [r4, #2180]
  576c34:	e28d001c 	add	r0, sp, #28	; 0x1c
  576c38:	e1a01003 	mov	r1, r3
  576c3c:	e5933000 	ldr	r3, [r3]
  576c40:	e1a0e00f 	mov	lr, pc
  576c44:	e593f078 	ldr	pc, [r3, #120]
  576c48:	eddd7a08 	flds	s15, [sp, #32]
  576c4c:	ee677aa7 	fmuls	s15, s15, s15
  576c50:	eddd6a07 	flds	s13, [sp, #28]
  576c54:	ed9d7a09 	flds	s14, [sp, #36]
  576c58:	ee467aa6 	fmacs	s15, s13, s13
  576c5c:	ee477a07 	fmacs	s15, s14, s14
  576c60:	eef17ae7 	fsqrts	s15, s15
  576c64:	ee677ae9 	fnmuls	s15, s15, s19
  576c68:	eec87aa7 	fdivs	s15, s17, s15
  576c6c:	eeb76a00 	fconsts	s12, #112
  576c70:	eef47ac6 	fcmpes	s15, s12
  576c74:	eef1fa10 	fmstat
  576c78:	cef07a46 	fcpysgt	s15, s12
  576c7c:	ca000003 	bgt	576c90 <_ZN9Character12correctCrashEv+0x1e8>
  576c80:	eebf7a00 	fconsts	s14, #240
  576c84:	eef47a47 	fcmps	s15, s14
  576c88:	eef1fa10 	fmstat
  576c8c:	4ef07a47 	fcpysmi	s15, s14
  576c90:	eeb76ae7 	fcvtds	d6, s15
  576c94:	ec510b16 	vmov	r0, r1, d6
  576c98:	eeb78ac8 	fcvtds	d8, s16
  576c9c:	ebf7e8ac 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  576ca0:	ed9f7b5a 	vldr	d7, [pc, #360]	; 576e10 <_ZN9Character12correctCrashEv+0x368>
  576ca4:	e59436d4 	ldr	r3, [r4, #1748]
  576ca8:	eeb48bc7 	fcmped	d8, d7
  576cac:	eef1fa10 	fmstat
  576cb0:	4d9f8a59 	fldsmi	s16, [pc, #356]
  576cb4:	ec410b16 	vmov	d6, r0, r1
  576cb8:	5eb78bc6 	fcvtsdpl	s16, d6
  576cbc:	e3530000 	cmp	r3, #0	; 0x0
  576cc0:	1a000059 	bne	576e2c <_ZN9Character12correctCrashEv+0x384>
  576cc4:	eeb59ac0 	fcmpezs	s18
  576cc8:	eef1fa10 	fmstat
  576ccc:	da00003f 	ble	576dd0 <_ZN9Character12correctCrashEv+0x328>
  576cd0:	e59466d0 	ldr	r6, [r4, #1744]
  576cd4:	e3560002 	cmp	r6, #2	; 0x2
  576cd8:	03a03001 	moveq	r3, #1	; 0x1
  576cdc:	03a06000 	moveq	r6, #0	; 0x0
  576ce0:	058436d0 	streq	r3, [r4, #1744]
  576ce4:	0a000001 	beq	576cf0 <_ZN9Character12correctCrashEv+0x248>
  576ce8:	e2766001 	rsbs	r6, r6, #1	; 0x1
  576cec:	33a06000 	movcc	r6, #0	; 0x0
  576cf0:	e5943884 	ldr	r3, [r4, #2180]
  576cf4:	e3a01000 	mov	r1, #0	; 0x0
  576cf8:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  576cfc:	e1a00003 	mov	r0, r3
  576d00:	e5933000 	ldr	r3, [r3]
  576d04:	e1a0e00f 	mov	lr, pc
  576d08:	e593f128 	ldr	pc, [r3, #296]
  576d0c:	e5947884 	ldr	r7, [r4, #2180]
  576d10:	e28d0010 	add	r0, sp, #16	; 0x10
  576d14:	e1a01007 	mov	r1, r7
  576d18:	e5973000 	ldr	r3, [r7]
  576d1c:	e1a0e00f 	mov	lr, pc
  576d20:	e593f078 	ldr	pc, [r3, #120]
  576d24:	e2872e53 	add	r2, r7, #1328	; 0x530
  576d28:	e2822008 	add	r2, r2, #8	; 0x8
  576d2c:	eddd7a05 	flds	s15, [sp, #20]
  576d30:	ed927a00 	flds	s14, [r2]
  576d34:	ee677a27 	fmuls	s15, s14, s15
  576d38:	e2873e53 	add	r3, r7, #1328	; 0x530
  576d3c:	ed9d7a04 	flds	s14, [sp, #16]
  576d40:	e2833004 	add	r3, r3, #4	; 0x4
  576d44:	ed936a00 	flds	s12, [r3]
  576d48:	e2877e53 	add	r7, r7, #1328	; 0x530
  576d4c:	e287700c 	add	r7, r7, #12	; 0xc
  576d50:	edd76a00 	flds	s13, [r7]
  576d54:	ee467a07 	fmacs	s15, s12, s14
  576d58:	ed9d7a06 	flds	s14, [sp, #24]
  576d5c:	ee467a87 	fmacs	s15, s13, s14
  576d60:	eef57ac0 	fcmpezs	s15
  576d64:	eef1fa10 	fmstat
  576d68:	5a00006d 	bpl	576f24 <_ZN9Character12correctCrashEv+0x47c>
  576d6c:	e59f10b0 	ldr	r1, [pc, #176]	; 576e24 <_ZN9Character12correctCrashEv+0x37c>
  576d70:	e3073abc 	movw	r3, #31420	; 0x7abc
  576d74:	e5942884 	ldr	r2, [r4, #2180]
  576d78:	e3403001 	movt	r3, #1	; 0x1
  576d7c:	e7951001 	ldr	r1, [r5, r1]
  576d80:	e5920518 	ldr	r0, [r2, #1304]
  576d84:	e3c00702 	bic	r0, r0, #524288	; 0x80000
  576d88:	e5820518 	str	r0, [r2, #1304]
  576d8c:	e3a02002 	mov	r2, #2	; 0x2
  576d90:	e58426d0 	str	r2, [r4, #1744]
  576d94:	e5912000 	ldr	r2, [r1]
  576d98:	e7923003 	ldr	r3, [r2, r3]
  576d9c:	e593301c 	ldr	r3, [r3, #28]
  576da0:	e1a00003 	mov	r0, r3
  576da4:	e5933000 	ldr	r3, [r3]
  576da8:	e1a0e00f 	mov	lr, pc
  576dac:	e593f010 	ldr	pc, [r3, #16]
  576db0:	e58406d4 	str	r0, [r4, #1748]
  576db4:	e28dd05c 	add	sp, sp, #92	; 0x5c
  576db8:	ecbd8b06 	vldmia	sp!, {d8-d10}
  576dbc:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  576dc0:	e3530000 	cmp	r3, #0	; 0x0
  576dc4:	03a015fe 	moveq	r1, #1065353216	; 0x3f800000
  576dc8:	0affff46 	beq	576ae8 <_ZN9Character12correctCrashEv+0x40>
  576dcc:	eaffff44 	b	576ae4 <_ZN9Character12correctCrashEv+0x3c>
  576dd0:	e59466d0 	ldr	r6, [r4, #1744]
  576dd4:	e3560002 	cmp	r6, #2	; 0x2
  576dd8:	03a06000 	moveq	r6, #0	; 0x0
  576ddc:	058466d0 	streq	r6, [r4, #1744]
  576de0:	0a000001 	beq	576dec <_ZN9Character12correctCrashEv+0x344>
  576de4:	e3560001 	cmp	r6, #1	; 0x1
  576de8:	13a06000 	movne	r6, #0	; 0x0
  576dec:	e5943884 	ldr	r3, [r4, #2180]
  576df0:	e3a01001 	mov	r1, #1	; 0x1
  576df4:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  576df8:	e1a00003 	mov	r0, r3
  576dfc:	e5933000 	ldr	r3, [r3]
  576e00:	e1a0e00f 	mov	lr, pc
  576e04:	e593f128 	ldr	pc, [r3, #296]
  576e08:	eaffffbf 	b	576d0c <_ZN9Character12correctCrashEv+0x264>
  576e0c:	e320f000 	nop	{0}
  576e10:	9999999a 	.word	0x9999999a
  576e14:	3fb99999 	.word	0x3fb99999
  576e18:	248d3132 	.word	0x248d3132
  576e1c:	00000000 	.word	0x00000000
  576e20:	0090e9d4 	.word	0x0090e9d4
  576e24:	000047e0 	.word	0x000047e0
  576e28:	3e4ccccd 	.word	0x3e4ccccd
  576e2c:	e51f6010 	ldr	r6, [pc, #-16]	; 576e24 <_ZN9Character12correctCrashEv+0x37c>
  576e30:	e3073abc 	movw	r3, #31420	; 0x7abc
  576e34:	e3403001 	movt	r3, #1	; 0x1
  576e38:	e7952006 	ldr	r2, [r5, r6]
  576e3c:	e5922000 	ldr	r2, [r2]
  576e40:	e7923003 	ldr	r3, [r2, r3]
  576e44:	e593301c 	ldr	r3, [r3, #28]
  576e48:	e1a00003 	mov	r0, r3
  576e4c:	e5933000 	ldr	r3, [r3]
  576e50:	e1a0e00f 	mov	lr, pc
  576e54:	e593f010 	ldr	pc, [r3, #16]
  576e58:	e59436d4 	ldr	r3, [r4, #1748]
  576e5c:	e3002bb8 	movw	r2, #3000	; 0xbb8
  576e60:	e0633000 	rsb	r3, r3, r0
  576e64:	e1530002 	cmp	r3, r2
  576e68:	8affff95 	bhi	576cc4 <_ZN9Character12correctCrashEv+0x21c>
  576e6c:	e59416d0 	ldr	r1, [r4, #1744]
  576e70:	e3510002 	cmp	r1, #2	; 0x2
  576e74:	1a000031 	bne	576f40 <_ZN9Character12correctCrashEv+0x498>
  576e78:	eeb59ac0 	fcmpezs	s18
  576e7c:	e5943884 	ldr	r3, [r4, #2180]
  576e80:	e1a00003 	mov	r0, r3
  576e84:	eef1fa10 	fmstat
  576e88:	c3a02001 	movgt	r2, #1	; 0x1
  576e8c:	d3a02000 	movle	r2, #0	; 0x0
  576e90:	c58426d0 	strgt	r2, [r4, #1744]
  576e94:	d58426d0 	strle	r2, [r4, #1744]
  576e98:	c3a01000 	movgt	r1, #0	; 0x0
  576e9c:	d3a01001 	movle	r1, #1	; 0x1
  576ea0:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  576ea4:	e5933000 	ldr	r3, [r3]
  576ea8:	e1a0e00f 	mov	lr, pc
  576eac:	e593f128 	ldr	pc, [r3, #296]
  576eb0:	e5947884 	ldr	r7, [r4, #2180]
  576eb4:	e28d0004 	add	r0, sp, #4	; 0x4
  576eb8:	e1a01007 	mov	r1, r7
  576ebc:	e5973000 	ldr	r3, [r7]
  576ec0:	e1a0e00f 	mov	lr, pc
  576ec4:	e593f078 	ldr	pc, [r3, #120]
  576ec8:	e2872e53 	add	r2, r7, #1328	; 0x530
  576ecc:	e2822008 	add	r2, r2, #8	; 0x8
  576ed0:	eddd7a02 	flds	s15, [sp, #8]
  576ed4:	ed927a00 	flds	s14, [r2]
  576ed8:	ee677a27 	fmuls	s15, s14, s15
  576edc:	e2873e53 	add	r3, r7, #1328	; 0x530
  576ee0:	ed9d7a01 	flds	s14, [sp, #4]
  576ee4:	e2833004 	add	r3, r3, #4	; 0x4
  576ee8:	ed936a00 	flds	s12, [r3]
  576eec:	e2877e53 	add	r7, r7, #1328	; 0x530
  576ef0:	e287700c 	add	r7, r7, #12	; 0xc
  576ef4:	edd76a00 	flds	s13, [r7]
  576ef8:	ee467a07 	fmacs	s15, s12, s14
  576efc:	ed9d7a03 	flds	s14, [sp, #12]
  576f00:	ee467a87 	fmacs	s15, s13, s14
  576f04:	eef57ac0 	fcmpezs	s15
  576f08:	eef1fa10 	fmstat
  576f0c:	5affffa8 	bpl	576db4 <_ZN9Character12correctCrashEv+0x30c>
  576f10:	e3073abc 	movw	r3, #31420	; 0x7abc
  576f14:	e5942884 	ldr	r2, [r4, #2180]
  576f18:	e7951006 	ldr	r1, [r5, r6]
  576f1c:	e3403001 	movt	r3, #1	; 0x1
  576f20:	eaffff96 	b	576d80 <_ZN9Character12correctCrashEv+0x2d8>
  576f24:	ed5f7a41 	flds	s15, [pc, #-260]
  576f28:	eeb48ae7 	fcmpes	s16, s15
  576f2c:	eef1fa10 	fmstat
  576f30:	4affff8d 	bmi	576d6c <_ZN9Character12correctCrashEv+0x2c4>
  576f34:	e3560000 	cmp	r6, #0	; 0x0
  576f38:	0affff9d 	beq	576db4 <_ZN9Character12correctCrashEv+0x30c>
  576f3c:	eaffff8a 	b	576d6c <_ZN9Character12correctCrashEv+0x2c4>
  576f40:	e5943884 	ldr	r3, [r4, #2180]
  576f44:	e2711001 	rsbs	r1, r1, #1	; 0x1
  576f48:	33a01000 	movcc	r1, #0	; 0x0
  576f4c:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  576f50:	e1a00003 	mov	r0, r3
  576f54:	e5933000 	ldr	r3, [r3]
  576f58:	e1a0e00f 	mov	lr, pc
  576f5c:	e593f128 	ldr	pc, [r3, #296]
  576f60:	eaffffd2 	b	576eb0 <_ZN9Character12correctCrashEv+0x408>

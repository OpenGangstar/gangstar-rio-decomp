/* _ZN9Character8applyAimEv
 * Character::applyAim()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28414
 * Address: 0x00577d20  Size: 0x1c8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 28414
 * Status: analysis listing
 */

00577d20 <_ZN9Character8applyAimEv>:
  577d20:	e92d4010 	push	{r4, lr}
  577d24:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  577d28:	eeb69a00 	fconsts	s18, #96
  577d2c:	ed9faa6c 	flds	s20, [pc, #432]
  577d30:	e2803d26 	add	r3, r0, #2432	; 0x980
  577d34:	e24dd010 	sub	sp, sp, #16	; 0x10
  577d38:	e2833008 	add	r3, r3, #8	; 0x8
  577d3c:	edd37a00 	flds	s15, [r3]
  577d40:	e1a04000 	mov	r4, r0
  577d44:	ee278ac9 	fnmuls	s16, s15, s18
  577d48:	ee180a10 	fmrs	r0, s16
  577d4c:	ebf7e53d 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  577d50:	ee090a90 	fmsr	s19, r0
  577d54:	ee180a10 	fmrs	r0, s16
  577d58:	ebf7e44d 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  577d5c:	e2843d26 	add	r3, r4, #2432	; 0x980
  577d60:	e2833004 	add	r3, r3, #4	; 0x4
  577d64:	edd37a00 	flds	s15, [r3]
  577d68:	ee278ac9 	fnmuls	s16, s15, s18
  577d6c:	ee698a8a 	fmuls	s17, s19, s20
  577d70:	ee0a0a90 	fmsr	s21, r0
  577d74:	ee180a10 	fmrs	r0, s16
  577d78:	ebf7e532 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  577d7c:	ee090a10 	fmsr	s18, r0
  577d80:	ee180a10 	fmrs	r0, s16
  577d84:	ebf7e442 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  577d88:	e5943440 	ldr	r3, [r4, #1088]
  577d8c:	ee298a0a 	fmuls	s16, s18, s20
  577d90:	ee0a0a10 	fmsr	s20, r0
  577d94:	e1a00003 	mov	r0, r3
  577d98:	e5933000 	ldr	r3, [r3]
  577d9c:	e1a0e00f 	mov	lr, pc
  577da0:	e593f09c 	ldr	pc, [r3, #156]
  577da4:	e5d43522 	ldrb	r3, [r4, #1314]
  577da8:	e3530000 	cmp	r3, #0	; 0x0
  577dac:	ed905a00 	flds	s10, [r0]
  577db0:	ed904a01 	flds	s8, [r0, #4]
  577db4:	edd04a02 	flds	s9, [r0, #8]
  577db8:	edd03a03 	flds	s7, [r0, #12]
  577dbc:	0a000020 	beq	577e44 <_ZN9Character8applyAimEv+0x124>
  577dc0:	ee287a8a 	fmuls	s14, s17, s20
  577dc4:	ee296a88 	fmuls	s12, s19, s16
  577dc8:	eef06a47 	fcpys	s13, s14
  577dcc:	ee6a5a88 	fmuls	s11, s21, s16
  577dd0:	ee4a6a89 	fmacs	s13, s21, s18
  577dd4:	eeb05a46 	fcpys	s10, s12
  577dd8:	ee687a88 	fmuls	s15, s17, s16
  577ddc:	ee1a5a8a 	fmscs	s10, s21, s20
  577de0:	ee357a87 	fadds	s14, s11, s14
  577de4:	ee495a8a 	fmacs	s11, s19, s20
  577de8:	eef0aa66 	fcpys	s21, s13
  577dec:	ee686a89 	fmuls	s13, s17, s18
  577df0:	ee377a87 	fadds	s14, s15, s14
  577df4:	ee097ac9 	fnmacs	s14, s19, s18
  577df8:	ee355a67 	fsubs	s10, s10, s15
  577dfc:	ed8d7a01 	fsts	s14, [sp, #4]
  577e00:	ee755aa6 	fadds	s11, s11, s13
  577e04:	ee3a6a86 	fadds	s12, s21, s12
  577e08:	ee755ae7 	fsubs	s11, s11, s15
  577e0c:	ee756a66 	fsubs	s13, s10, s13
  577e10:	edcd5a00 	fsts	s11, [sp]
  577e14:	ee767a67 	fsubs	s15, s12, s15
  577e18:	edcd6a03 	fsts	s13, [sp, #12]
  577e1c:	edcd7a02 	fsts	s15, [sp, #8]
  577e20:	e5943440 	ldr	r3, [r4, #1088]
  577e24:	e1a0100d 	mov	r1, sp
  577e28:	e1a00003 	mov	r0, r3
  577e2c:	e5933000 	ldr	r3, [r3]
  577e30:	e1a0e00f 	mov	lr, pc
  577e34:	e593f0a0 	ldr	pc, [r3, #160]
  577e38:	e28dd010 	add	sp, sp, #16	; 0x10
  577e3c:	ecbd8b06 	vldmia	sp!, {d8-d10}
  577e40:	e8bd8010 	pop	{r4, pc}
  577e44:	ee685a8a 	fmuls	s11, s17, s20
  577e48:	ee2a3a88 	fmuls	s6, s21, s16
  577e4c:	ee297a88 	fmuls	s14, s19, s16
  577e50:	eef02a65 	fcpys	s5, s11
  577e54:	ee687a88 	fmuls	s15, s17, s16
  577e58:	ee735a25 	fadds	s11, s6, s11
  577e5c:	ee4a2a89 	fmacs	s5, s21, s18
  577e60:	ee093a8a 	fmacs	s6, s19, s20
  577e64:	eef06a47 	fcpys	s13, s14
  577e68:	ee282a89 	fmuls	s4, s17, s18
  577e6c:	ee775aa5 	fadds	s11, s15, s11
  577e70:	ee5a6a8a 	fmscs	s13, s21, s20
  577e74:	ee495ac9 	fnmacs	s11, s19, s18
  577e78:	ee722a87 	fadds	s5, s5, s14
  577e7c:	ee333a02 	fadds	s6, s6, s4
  577e80:	ee722ae7 	fsubs	s5, s5, s15
  577e84:	ee333a67 	fsubs	s6, s6, s15
  577e88:	ee36aae7 	fsubs	s20, s13, s15
  577e8c:	ee236a05 	fmuls	s12, s6, s10
  577e90:	ee636a23 	fmuls	s13, s6, s7
  577e94:	ee257aa3 	fmuls	s14, s11, s7
  577e98:	ee627aa3 	fmuls	s15, s5, s7
  577e9c:	ee3aaa42 	fsubs	s20, s20, s4
  577ea0:	ee1a6a23 	fmscs	s12, s20, s7
  577ea4:	ee4a6a05 	fmacs	s13, s20, s10
  577ea8:	ee0a7a04 	fmacs	s14, s20, s8
  577eac:	ee4a7a24 	fmacs	s15, s20, s9
  577eb0:	ee056ac4 	fnmacs	s12, s11, s8
  577eb4:	ee456aa4 	fmacs	s13, s11, s9
  577eb8:	ee027a85 	fmacs	s14, s5, s10
  577ebc:	ee437a04 	fmacs	s15, s6, s8
  577ec0:	ee026ae4 	fnmacs	s12, s5, s9
  577ec4:	ee426ac4 	fnmacs	s13, s5, s8
  577ec8:	ed8d6a03 	fsts	s12, [sp, #12]
  577ecc:	ee037a64 	fnmacs	s14, s6, s9
  577ed0:	edcd6a00 	fsts	s13, [sp]
  577ed4:	ee457ac5 	fnmacs	s15, s11, s10
  577ed8:	ed8d7a01 	fsts	s14, [sp, #4]
  577edc:	edcd7a02 	fsts	s15, [sp, #8]
  577ee0:	eaffffce 	b	577e20 <_ZN9Character8applyAimEv+0x100>
  577ee4:	00000000 	.word	0x00000000

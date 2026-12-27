/* _ZN9Character10turnTowardEN6glitch4core8vector3dIfEEf
 * Character::turnToward(glitch::core::vector3d<float>, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34969
 * Address: 0x00570978  Size: 0x1b0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 34969
 * Status: analysis listing
 */

00570978 <_ZN9Character10turnTowardEN6glitch4core8vector3dIfEEf>:
  570978:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  57097c:	ed2d8b02 	vstmdb	sp!, {d8}
  570980:	e1a05000 	mov	r5, r0
  570984:	ee082a10 	fmsr	s16, r2
  570988:	e24dd038 	sub	sp, sp, #56	; 0x38
  57098c:	e1a04001 	mov	r4, r1
  570990:	e28d002c 	add	r0, sp, #44	; 0x2c
  570994:	e1a01005 	mov	r1, r5
  570998:	e5953000 	ldr	r3, [r5]
  57099c:	e1a0e00f 	mov	lr, pc
  5709a0:	e593f074 	ldr	pc, [r3, #116]
  5709a4:	ed9d7a0c 	flds	s14, [sp, #48]
  5709a8:	edd47a01 	flds	s15, [r4, #4]
  5709ac:	ee677a27 	fmuls	s15, s14, s15
  5709b0:	edd46a00 	flds	s13, [r4]
  5709b4:	ed9d6a0b 	flds	s12, [sp, #44]
  5709b8:	ed947a02 	flds	s14, [r4, #8]
  5709bc:	e5956024 	ldr	r6, [r5, #36]
  5709c0:	ee467a26 	fmacs	s15, s12, s13
  5709c4:	eddd6a0d 	flds	s13, [sp, #52]
  5709c8:	ee467a87 	fmacs	s15, s13, s14
  5709cc:	eeb77a00 	fconsts	s14, #112
  5709d0:	eef57ac0 	fcmpezs	s15
  5709d4:	eeff7a00 	fconsts	s15, #240
  5709d8:	eef1fa10 	fmstat
  5709dc:	cef07a47 	fcpysgt	s15, s14
  5709e0:	e3560000 	cmp	r6, #0	; 0x0
  5709e4:	ee278a88 	fmuls	s16, s15, s16
  5709e8:	0a00003f 	beq	570aec <_ZN9Character10turnTowardEN6glitch4core8vector3dIfEEf+0x174>
  5709ec:	e5963000 	ldr	r3, [r6]
  5709f0:	e1a00006 	mov	r0, r6
  5709f4:	e59380a0 	ldr	r8, [r3, #160]
  5709f8:	e1a0e00f 	mov	lr, pc
  5709fc:	e593f09c 	ldr	pc, [r3, #156]
  570a00:	eddf7a43 	flds	s15, [pc, #268]
  570a04:	ee287a27 	fmuls	s14, s16, s15
  570a08:	ee171a10 	fmrs	r1, s14
  570a0c:	e1a07000 	mov	r7, r0
  570a10:	e28d0010 	add	r0, sp, #16	; 0x10
  570a14:	eb00a115 	bl	598e70 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xbfc>
  570a18:	ed973a02 	flds	s6, [r7, #8]
  570a1c:	ed974a00 	flds	s8, [r7]
  570a20:	edd75a01 	flds	s11, [r7, #4]
  570a24:	ed9d5a04 	flds	s10, [sp, #16]
  570a28:	ed9d2a07 	flds	s4, [sp, #28]
  570a2c:	ee256a04 	fmuls	s12, s10, s8
  570a30:	edd72a03 	flds	s5, [r7, #12]
  570a34:	eddd4a06 	flds	s9, [sp, #24]
  570a38:	eddd3a05 	flds	s7, [sp, #20]
  570a3c:	e1a00006 	mov	r0, r6
  570a40:	e1a0100d 	mov	r1, sp
  570a44:	ee646a02 	fmuls	s13, s8, s4
  570a48:	ee227a25 	fmuls	s14, s4, s11
  570a4c:	ee627a03 	fmuls	s15, s4, s6
  570a50:	ee126a82 	fmscs	s12, s5, s4
  570a54:	ee426a85 	fmacs	s13, s5, s10
  570a58:	ee027aa3 	fmacs	s14, s5, s7
  570a5c:	ee427aa4 	fmacs	s15, s5, s9
  570a60:	ee056ae3 	fnmacs	s12, s11, s7
  570a64:	ee456aa4 	fmacs	s13, s11, s9
  570a68:	ee057a03 	fmacs	s14, s10, s6
  570a6c:	ee447a23 	fmacs	s15, s8, s7
  570a70:	ee046ac3 	fnmacs	s12, s9, s6
  570a74:	ee436a63 	fnmacs	s13, s6, s7
  570a78:	ed8d6a03 	fsts	s12, [sp, #12]
  570a7c:	ee047a64 	fnmacs	s14, s8, s9
  570a80:	edcd6a00 	fsts	s13, [sp]
  570a84:	ee457a65 	fnmacs	s15, s10, s11
  570a88:	ed8d7a01 	fsts	s14, [sp, #4]
  570a8c:	edcd7a02 	fsts	s15, [sp, #8]
  570a90:	e12fff38 	blx	r8
  570a94:	e28d0020 	add	r0, sp, #32	; 0x20
  570a98:	e1a01005 	mov	r1, r5
  570a9c:	e5953000 	ldr	r3, [r5]
  570aa0:	e1a0e00f 	mov	lr, pc
  570aa4:	e593f078 	ldr	pc, [r3, #120]
  570aa8:	ed9d7a09 	flds	s14, [sp, #36]
  570aac:	edd47a01 	flds	s15, [r4, #4]
  570ab0:	ee677a27 	fmuls	s15, s14, s15
  570ab4:	edd46a00 	flds	s13, [r4]
  570ab8:	ed9d6a08 	flds	s12, [sp, #32]
  570abc:	ed947a02 	flds	s14, [r4, #8]
  570ac0:	ee467a26 	fmacs	s15, s12, s13
  570ac4:	eddd6a0a 	flds	s13, [sp, #40]
  570ac8:	ee467a87 	fmacs	s15, s13, s14
  570acc:	ed9f7a11 	flds	s14, [pc, #68]
  570ad0:	eef47ac7 	fcmpes	s15, s14
  570ad4:	eef1fa10 	fmstat
  570ad8:	53a00000 	movpl	r0, #0	; 0x0
  570adc:	43a00001 	movmi	r0, #1	; 0x1
  570ae0:	e28dd038 	add	sp, sp, #56	; 0x38
  570ae4:	ecbd8b02 	vldmia	sp!, {d8}
  570ae8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  570aec:	e59f0028 	ldr	r0, [pc, #40]	; 570b1c <_ZN9Character10turnTowardEN6glitch4core8vector3dIfEEf+0x1a4>
  570af0:	e3a010a6 	mov	r1, #166	; 0xa6
  570af4:	e59f2024 	ldr	r2, [pc, #36]	; 570b20 <_ZN9Character10turnTowardEN6glitch4core8vector3dIfEEf+0x1a8>
  570af8:	e59f3024 	ldr	r3, [pc, #36]	; 570b24 <_ZN9Character10turnTowardEN6glitch4core8vector3dIfEEf+0x1ac>
  570afc:	e08f0000 	add	r0, pc, r0
  570b00:	e08f2002 	add	r2, pc, r2
  570b04:	e08f3003 	add	r3, pc, r3
  570b08:	ebf8021c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  570b0c:	e5956024 	ldr	r6, [r5, #36]
  570b10:	eaffffb5 	b	5709ec <_ZN9Character10turnTowardEN6glitch4core8vector3dIfEEf+0x74>
  570b14:	3c8efa35 	.word	0x3c8efa35
  570b18:	bf7d70a4 	.word	0xbf7d70a4
  570b1c:	007b9298 	.word	0x007b9298
  570b20:	007dee80 	.word	0x007dee80
  570b24:	007b92cc 	.word	0x007b92cc

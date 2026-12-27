/* _ZN9Character12resetTurningEb
 * Character::resetTurning(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14437
 * Address: 0x00570b28  Size: 0x160
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 14437
 * Status: analysis listing
 */

00570b28 <_ZN9Character12resetTurningEb>:
  570b28:	e3510000 	cmp	r1, #0	; 0x0
  570b2c:	e92d4030 	push	{r4, r5, lr}
  570b30:	e1a04000 	mov	r4, r0
  570b34:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  570b38:	1a000009 	bne	570b64 <_ZN9Character12resetTurningEb+0x3c>
  570b3c:	eddf7a50 	flds	s15, [pc, #320]
  570b40:	ee173a90 	fmrs	r3, s15
  570b44:	e5843974 	str	r3, [r4, #2420]
  570b48:	e584396c 	str	r3, [r4, #2412]
  570b4c:	e3a03000 	mov	r3, #0	; 0x0
  570b50:	e5c4397c 	strb	r3, [r4, #2428]
  570b54:	ee173a90 	fmrs	r3, s15
  570b58:	e5843970 	str	r3, [r4, #2416]
  570b5c:	e28dd02c 	add	sp, sp, #44	; 0x2c
  570b60:	e8bd8030 	pop	{r4, r5, pc}
  570b64:	e2803e97 	add	r3, r0, #2416	; 0x970
  570b68:	ed936a00 	flds	s12, [r3]
  570b6c:	e2803e97 	add	r3, r0, #2416	; 0x970
  570b70:	eddf7a43 	flds	s15, [pc, #268]
  570b74:	e2833004 	add	r3, r3, #4	; 0x4
  570b78:	ed937a00 	flds	s14, [r3]
  570b7c:	e2803e96 	add	r3, r0, #2400	; 0x960
  570b80:	eeb17a47 	fnegs	s14, s14
  570b84:	e283300c 	add	r3, r3, #12	; 0xc
  570b88:	edd36a00 	flds	s13, [r3]
  570b8c:	edcd7a06 	fsts	s15, [sp, #24]
  570b90:	edcd7a00 	fsts	s15, [sp]
  570b94:	edcd7a01 	fsts	s15, [sp, #4]
  570b98:	edcd7a02 	fsts	s15, [sp, #8]
  570b9c:	edcd7a04 	fsts	s15, [sp, #16]
  570ba0:	eef77a00 	fconsts	s15, #112
  570ba4:	e1a0000d 	mov	r0, sp
  570ba8:	e28d1010 	add	r1, sp, #16	; 0x10
  570bac:	e28d201c 	add	r2, sp, #28	; 0x1c
  570bb0:	ed8d7a09 	fsts	s14, [sp, #36]
  570bb4:	e1a0500d 	mov	r5, sp
  570bb8:	edcd7a03 	fsts	s15, [sp, #12]
  570bbc:	eef17a46 	fnegs	s15, s12
  570bc0:	eebf6a00 	fconsts	s12, #240
  570bc4:	edcd7a08 	fsts	s15, [sp, #32]
  570bc8:	eef17a66 	fnegs	s15, s13
  570bcc:	ed8d6a05 	fsts	s12, [sp, #20]
  570bd0:	edcd7a07 	fsts	s15, [sp, #28]
  570bd4:	ebf861dc 	bl	38934c <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  570bd8:	eddd6a01 	flds	s13, [sp, #4]
  570bdc:	ee667aa6 	fmuls	s15, s13, s13
  570be0:	ed9d6a00 	flds	s12, [sp]
  570be4:	ed9d7a02 	flds	s14, [sp, #8]
  570be8:	eddd5a03 	flds	s11, [sp, #12]
  570bec:	ee467a06 	fmacs	s15, s12, s12
  570bf0:	ee477a07 	fmacs	s15, s14, s14
  570bf4:	ee457aa5 	fmacs	s15, s11, s11
  570bf8:	eef57a40 	fcmpzs	s15
  570bfc:	eef1fa10 	fmstat
  570c00:	1a000009 	bne	570c2c <_ZN9Character12resetTurningEb+0x104>
  570c04:	e5943024 	ldr	r3, [r4, #36]
  570c08:	e1a0100d 	mov	r1, sp
  570c0c:	e1a00003 	mov	r0, r3
  570c10:	e5933000 	ldr	r3, [r3]
  570c14:	e1a0e00f 	mov	lr, pc
  570c18:	e593f0a0 	ldr	pc, [r3, #160]
  570c1c:	e5940024 	ldr	r0, [r4, #36]
  570c20:	e3a01000 	mov	r1, #0	; 0x0
  570c24:	eb04a035 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  570c28:	eaffffc3 	b	570b3c <_ZN9Character12resetTurningEb+0x14>
  570c2c:	eeb15ae7 	fsqrts	s10, s15
  570c30:	eeb45a45 	fcmps	s10, s10
  570c34:	eef1fa10 	fmstat
  570c38:	0a000006 	beq	570c58 <_ZN9Character12resetTurningEb+0x130>
  570c3c:	ee170a90 	fmrs	r0, s15
  570c40:	ebf7fef8 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  570c44:	ed9d6a00 	flds	s12, [sp]
  570c48:	eddd6a01 	flds	s13, [sp, #4]
  570c4c:	ed9d7a02 	flds	s14, [sp, #8]
  570c50:	eddd5a03 	flds	s11, [sp, #12]
  570c54:	ee050a10 	fmsr	s10, r0
  570c58:	eef77a00 	fconsts	s15, #112
  570c5c:	eec77a85 	fdivs	s15, s15, s10
  570c60:	ee655aa7 	fmuls	s11, s11, s15
  570c64:	ee266a27 	fmuls	s12, s12, s15
  570c68:	edcd5a03 	fsts	s11, [sp, #12]
  570c6c:	ee666aa7 	fmuls	s13, s13, s15
  570c70:	ed8d6a00 	fsts	s12, [sp]
  570c74:	ee677a27 	fmuls	s15, s14, s15
  570c78:	edcd6a01 	fsts	s13, [sp, #4]
  570c7c:	edcd7a02 	fsts	s15, [sp, #8]
  570c80:	eaffffdf 	b	570c04 <_ZN9Character12resetTurningEb+0xdc>
  570c84:	00000000 	.word	0x00000000

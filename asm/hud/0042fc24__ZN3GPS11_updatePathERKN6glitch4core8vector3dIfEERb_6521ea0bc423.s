/* _ZN3GPS11_updatePathERKN6glitch4core8vector3dIfEERb
 * GPS::_updatePath(glitch::core::vector3d<float> const&, bool&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7560
 * Address: 0x0042fc24  Size: 0x1f4
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPS; source candidate from embedded path
 * Source file candidate: GPS.cpp
 * Section: .text
 * Alias symbol indices: 7560
 * Status: analysis listing
 */

0042fc24 <_ZN3GPS11_updatePathERKN6glitch4core8vector3dIfEERb>:
  42fc24:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  42fc28:	e3a03000 	mov	r3, #0	; 0x0
  42fc2c:	e1a06002 	mov	r6, r2
  42fc30:	e5c23000 	strb	r3, [r2]
  42fc34:	e5902050 	ldr	r2, [r0, #80]
  42fc38:	e24dd018 	sub	sp, sp, #24	; 0x18
  42fc3c:	e590304c 	ldr	r3, [r0, #76]
  42fc40:	e1a04000 	mov	r4, r0
  42fc44:	e1a07001 	mov	r7, r1
  42fc48:	e0633002 	rsb	r3, r3, r2
  42fc4c:	e1a03143 	asr	r3, r3, #2
  42fc50:	e0832103 	add	r2, r3, r3, lsl #2
  42fc54:	e0822202 	add	r2, r2, r2, lsl #4
  42fc58:	e0822402 	add	r2, r2, r2, lsl #8
  42fc5c:	e0822802 	add	r2, r2, r2, lsl #16
  42fc60:	e0833082 	add	r3, r3, r2, lsl #1
  42fc64:	e3530001 	cmp	r3, #1	; 0x1
  42fc68:	9a000055 	bls	42fdc4 <_ZN3GPS11_updatePathERKN6glitch4core8vector3dIfEERb+0x1a0>
  42fc6c:	e280504c 	add	r5, r0, #76	; 0x4c
  42fc70:	e28d8008 	add	r8, sp, #8	; 0x8
  42fc74:	e1a02005 	mov	r2, r5
  42fc78:	e1a03008 	mov	r3, r8
  42fc7c:	eddf7a62 	flds	s15, [pc, #392]
  42fc80:	e28dc014 	add	ip, sp, #20	; 0x14
  42fc84:	edcd7a04 	fsts	s15, [sp, #16]
  42fc88:	edcd7a02 	fsts	s15, [sp, #8]
  42fc8c:	e58dc000 	str	ip, [sp]
  42fc90:	edcd7a03 	fsts	s15, [sp, #12]
  42fc94:	eb0002af 	bl	430758 <_ZN3GPS20_getClosestPointFromERKN6glitch4core8vector3dIfEERKSt6vectorIS3_13GameAllocatorIS3_EERS3_Rj>
  42fc98:	e594304c 	ldr	r3, [r4, #76]
  42fc9c:	e5942050 	ldr	r2, [r4, #80]
  42fca0:	eddd7a02 	flds	s15, [sp, #8]
  42fca4:	e0631002 	rsb	r1, r3, r2
  42fca8:	e1a01141 	asr	r1, r1, #2
  42fcac:	e0810101 	add	r0, r1, r1, lsl #2
  42fcb0:	e0800200 	add	r0, r0, r0, lsl #4
  42fcb4:	e0800400 	add	r0, r0, r0, lsl #8
  42fcb8:	e0800800 	add	r0, r0, r0, lsl #16
  42fcbc:	e0810080 	add	r0, r1, r0, lsl #1
  42fcc0:	e2400001 	sub	r0, r0, #1	; 0x1
  42fcc4:	e0801080 	add	r1, r0, r0, lsl #1
  42fcc8:	e083c101 	add	ip, r3, r1, lsl #2
  42fccc:	ed9c7a00 	flds	s14, [ip]
  42fcd0:	eef47a47 	fcmps	s15, s14
  42fcd4:	eef1fa10 	fmstat
  42fcd8:	0a00003b 	beq	42fdcc <_ZN3GPS11_updatePathERKN6glitch4core8vector3dIfEERb+0x1a8>
  42fcdc:	ed9d7a03 	flds	s14, [sp, #12]
  42fce0:	eddd6a04 	flds	s13, [sp, #16]
  42fce4:	ed976a01 	flds	s12, [r7, #4]
  42fce8:	ee377a46 	fsubs	s14, s14, s12
  42fcec:	edd75a00 	flds	s11, [r7]
  42fcf0:	ed976a02 	flds	s12, [r7, #8]
  42fcf4:	ee277a07 	fmuls	s14, s14, s14
  42fcf8:	ee777ae5 	fsubs	s15, s15, s11
  42fcfc:	ee077aa7 	fmacs	s14, s15, s15
  42fd00:	eddf7a42 	flds	s15, [pc, #264]
  42fd04:	ee766ac6 	fsubs	s13, s13, s12
  42fd08:	ee067aa6 	fmacs	s14, s13, s13
  42fd0c:	eeb47ae7 	fcmpes	s14, s15
  42fd10:	eef1fa10 	fmstat
  42fd14:	5a00002a 	bpl	42fdc4 <_ZN3GPS11_updatePathERKN6glitch4core8vector3dIfEERb+0x1a0>
  42fd18:	e59d1014 	ldr	r1, [sp, #20]
  42fd1c:	e1500001 	cmp	r0, r1
  42fd20:	9a000035 	bls	42fdfc <_ZN3GPS11_updatePathERKN6glitch4core8vector3dIfEERb+0x1d8>
  42fd24:	e0811081 	add	r1, r1, r1, lsl #1
  42fd28:	e1a00005 	mov	r0, r5
  42fd2c:	e0833101 	add	r3, r3, r1, lsl #2
  42fd30:	e283100c 	add	r1, r3, #12	; 0xc
  42fd34:	eb008b6d 	bl	452af0 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE5eraseEN9__gnu_cxx17__normal_iteratorIPS3_S6_EESA_>
  42fd38:	e3a03001 	mov	r3, #1	; 0x1
  42fd3c:	e5c63000 	strb	r3, [r6]
  42fd40:	e5942050 	ldr	r2, [r4, #80]
  42fd44:	e594304c 	ldr	r3, [r4, #76]
  42fd48:	e0632002 	rsb	r2, r3, r2
  42fd4c:	e1a00008 	mov	r0, r8
  42fd50:	e1a02142 	asr	r2, r2, #2
  42fd54:	e0821102 	add	r1, r2, r2, lsl #2
  42fd58:	e0811201 	add	r1, r1, r1, lsl #4
  42fd5c:	e0811401 	add	r1, r1, r1, lsl #8
  42fd60:	e0811801 	add	r1, r1, r1, lsl #16
  42fd64:	e0822081 	add	r2, r2, r1, lsl #1
  42fd68:	e2422001 	sub	r2, r2, #1	; 0x1
  42fd6c:	e0822082 	add	r2, r2, r2, lsl #1
  42fd70:	e0831102 	add	r1, r3, r2, lsl #2
  42fd74:	ebff1415 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  42fd78:	eddf7a25 	flds	s15, [pc, #148]
  42fd7c:	ee070a10 	fmsr	s14, r0
  42fd80:	eeb47a67 	fcmps	s14, s15
  42fd84:	eef1fa10 	fmstat
  42fd88:	da000002 	ble	42fd98 <_ZN3GPS11_updatePathERKN6glitch4core8vector3dIfEERb+0x174>
  42fd8c:	e1a01008 	mov	r1, r8
  42fd90:	e1a00005 	mov	r0, r5
  42fd94:	ebff1a9a 	bl	3f6804 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE9push_backERKS3_>
  42fd98:	e1a00004 	mov	r0, r4
  42fd9c:	e2841008 	add	r1, r4, #8	; 0x8
  42fda0:	e1a02005 	mov	r2, r5
  42fda4:	ebfff0d0 	bl	42c0ec <_ZN3GPS11_filterPathERKN6glitch4core8vector3dIfEERSt6vectorIS3_13GameAllocatorIS3_EE>
  42fda8:	e1a00004 	mov	r0, r4
  42fdac:	e2842058 	add	r2, r4, #88	; 0x58
  42fdb0:	e2843064 	add	r3, r4, #100	; 0x64
  42fdb4:	e1a01005 	mov	r1, r5
  42fdb8:	e2844070 	add	r4, r4, #112	; 0x70
  42fdbc:	e58d4000 	str	r4, [sp]
  42fdc0:	ebfff44e 	bl	42cf00 <_ZN3GPS15_createGeometryERKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS4_EERS7_RS0_INS1_5video6SColorES5_ISC_EERS0_ItS5_ItEE>
  42fdc4:	e28dd018 	add	sp, sp, #24	; 0x18
  42fdc8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  42fdcc:	eddc6a01 	flds	s13, [ip, #4]
  42fdd0:	ed9d7a03 	flds	s14, [sp, #12]
  42fdd4:	eeb47a66 	fcmps	s14, s13
  42fdd8:	eef1fa10 	fmstat
  42fddc:	1ddd6a04 	fldsne	s13, [sp, #16]
  42fde0:	1affffbf 	bne	42fce4 <_ZN3GPS11_updatePathERKN6glitch4core8vector3dIfEERb+0xc0>
  42fde4:	eddd6a04 	flds	s13, [sp, #16]
  42fde8:	ed9c6a02 	flds	s12, [ip, #8]
  42fdec:	eef46a46 	fcmps	s13, s12
  42fdf0:	eef1fa10 	fmstat
  42fdf4:	0afffff2 	beq	42fdc4 <_ZN3GPS11_updatePathERKN6glitch4core8vector3dIfEERb+0x1a0>
  42fdf8:	eaffffb9 	b	42fce4 <_ZN3GPS11_updatePathERKN6glitch4core8vector3dIfEERb+0xc0>
  42fdfc:	e5d61000 	ldrb	r1, [r6]
  42fe00:	e3510000 	cmp	r1, #0	; 0x0
  42fe04:	0affffe3 	beq	42fd98 <_ZN3GPS11_updatePathERKN6glitch4core8vector3dIfEERb+0x174>
  42fe08:	eaffffce 	b	42fd48 <_ZN3GPS11_updatePathERKN6glitch4core8vector3dIfEERb+0x124>
  42fe0c:	00000000 	.word	0x00000000
  42fe10:	4a095440 	.word	0x4a095440
  42fe14:	48742400 	.word	0x48742400

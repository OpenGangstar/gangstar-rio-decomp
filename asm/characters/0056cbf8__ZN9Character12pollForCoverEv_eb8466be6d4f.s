/* _ZN9Character12pollForCoverEv
 * Character::pollForCover()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16244
 * Address: 0x0056cbf8  Size: 0x560
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 16244
 * Status: analysis listing
 */

0056cbf8 <_ZN9Character12pollForCoverEv>:
  56cbf8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  56cbfc:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  56cc00:	e5903880 	ldr	r3, [r0, #2176]
  56cc04:	e24dd0f8 	sub	sp, sp, #248	; 0xf8
  56cc08:	e1a04000 	mov	r4, r0
  56cc0c:	e3530000 	cmp	r3, #0	; 0x0
  56cc10:	0a0000ca 	beq	56cf40 <_ZN9Character12pollForCoverEv+0x348>
  56cc14:	eeb08a0c 	fconsts	s16, #12
  56cc18:	e5902000 	ldr	r2, [r0]
  56cc1c:	edd38a03 	flds	s17, [r3, #12]
  56cc20:	ed939a04 	flds	s18, [r3, #16]
  56cc24:	e1a0e00f 	mov	lr, pc
  56cc28:	e592f144 	ldr	pc, [r2, #324]
  56cc2c:	e5943000 	ldr	r3, [r4]
  56cc30:	e28d00ec 	add	r0, sp, #236	; 0xec
  56cc34:	e1a01004 	mov	r1, r4
  56cc38:	eddf9acd 	flds	s19, [pc, #820]
  56cc3c:	ee387a88 	fadds	s14, s17, s16
  56cc40:	ee797a08 	fadds	s15, s18, s16
  56cc44:	ed8d7a2b 	fsts	s14, [sp, #172]
  56cc48:	ee788ac8 	fsubs	s17, s17, s16
  56cc4c:	edcd7a2c 	fsts	s15, [sp, #176]
  56cc50:	ee399a48 	fsubs	s18, s18, s16
  56cc54:	edcd8a29 	fsts	s17, [sp, #164]
  56cc58:	ed8d9a2a 	fsts	s18, [sp, #168]
  56cc5c:	e1a0e00f 	mov	lr, pc
  56cc60:	e593f06c 	ldr	pc, [r3, #108]
  56cc64:	eddd7a3d 	flds	s15, [sp, #244]
  56cc68:	eec77aa9 	fdivs	s15, s15, s19
  56cc6c:	e5943000 	ldr	r3, [r4]
  56cc70:	e28d00e0 	add	r0, sp, #224	; 0xe0
  56cc74:	e1a01004 	mov	r1, r4
  56cc78:	ee777ac8 	fsubs	s15, s15, s16
  56cc7c:	edcd7a2d 	fsts	s15, [sp, #180]
  56cc80:	e1a0e00f 	mov	lr, pc
  56cc84:	e593f06c 	ldr	pc, [r3, #108]
  56cc88:	eddd7a3a 	flds	s15, [sp, #232]
  56cc8c:	eec77aa9 	fdivs	s15, s15, s19
  56cc90:	e5d43738 	ldrb	r3, [r4, #1848]
  56cc94:	e3530000 	cmp	r3, #0	; 0x0
  56cc98:	028d60a4 	addeq	r6, sp, #164	; 0xa4
  56cc9c:	ee378a88 	fadds	s16, s15, s16
  56cca0:	ed8d8a2e 	fsts	s16, [sp, #184]
  56cca4:	1a0000a8 	bne	56cf4c <_ZN9Character12pollForCoverEv+0x354>
  56cca8:	e28d500c 	add	r5, sp, #12	; 0xc
  56ccac:	e3a01003 	mov	r1, #3	; 0x3
  56ccb0:	e1a00005 	mov	r0, r5
  56ccb4:	ebf9a1cd 	bl	3d53f0 <_ZN17AABBQueryCallbackC1E14EAABBQueryType>
  56ccb8:	e59f32bc 	ldr	r3, [pc, #700]	; 56cf7c <_ZN9Character12pollForCoverEv+0x384>
  56ccbc:	e1a01005 	mov	r1, r5
  56ccc0:	e1a02006 	mov	r2, r6
  56ccc4:	e79f3003 	ldr	r3, [pc, r3]
  56ccc8:	e58d4014 	str	r4, [sp, #20]
  56cccc:	e5930000 	ldr	r0, [r3]
  56ccd0:	eb100072 	bl	96cea0 <_ZNK7b2World9QueryAABBEP15b2QueryCallbackRK6b2AABB>
  56ccd4:	e59d503c 	ldr	r5, [sp, #60]
  56ccd8:	e3550000 	cmp	r5, #0	; 0x0
  56ccdc:	0a0000e8 	beq	56d084 <_ZN9Character12pollForCoverEv+0x48c>
  56cce0:	eeb35a0e 	fconsts	s10, #62
  56cce4:	ed9d6a17 	flds	s12, [sp, #92]
  56cce8:	eddd6a18 	flds	s13, [sp, #96]
  56ccec:	eddd7a14 	flds	s15, [sp, #80]
  56ccf0:	ed9d7a15 	flds	s14, [sp, #84]
  56ccf4:	e28d2048 	add	r2, sp, #72	; 0x48
  56ccf8:	e2843e5a 	add	r3, r4, #1440	; 0x5a0
  56ccfc:	eddd4a16 	flds	s9, [sp, #88]
  56cd00:	e8920003 	ldm	r2, {r0, r1}
  56cd04:	e2833004 	add	r3, r3, #4	; 0x4
  56cd08:	eddf5a9c 	flds	s11, [pc, #624]
  56cd0c:	ee162a10 	fmrs	r2, s12
  56cd10:	e8830003 	stm	r3, {r0, r1}
  56cd14:	ee163a90 	fmrs	r3, s13
  56cd18:	e5842574 	str	r2, [r4, #1396]
  56cd1c:	ee152a90 	fmrs	r2, s11
  56cd20:	e5843578 	str	r3, [r4, #1400]
  56cd24:	ee067a85 	fmacs	s14, s13, s10
  56cd28:	e584257c 	str	r2, [r4, #1404]
  56cd2c:	ee467a05 	fmacs	s15, s12, s10
  56cd30:	ee173a10 	fmrs	r3, s14
  56cd34:	e584356c 	str	r3, [r4, #1388]
  56cd38:	ee745aa5 	fadds	s11, s9, s11
  56cd3c:	ee172a90 	fmrs	r2, s15
  56cd40:	e5842568 	str	r2, [r4, #1384]
  56cd44:	ee153a90 	fmrs	r3, s11
  56cd48:	e5843570 	str	r3, [r4, #1392]
  56cd4c:	e5957024 	ldr	r7, [r5, #36]
  56cd50:	e5973004 	ldr	r3, [r7, #4]
  56cd54:	e3530000 	cmp	r3, #0	; 0x0
  56cd58:	1a000089 	bne	56cf84 <_ZN9Character12pollForCoverEv+0x38c>
  56cd5c:	e5d42554 	ldrb	r2, [r4, #1364]
  56cd60:	e3520000 	cmp	r2, #0	; 0x0
  56cd64:	0a000021 	beq	56cdf0 <_ZN9Character12pollForCoverEv+0x1f8>
  56cd68:	e5942560 	ldr	r2, [r4, #1376]
  56cd6c:	e3720002 	cmn	r2, #2	; 0x2
  56cd70:	0a000009 	beq	56cd9c <_ZN9Character12pollForCoverEv+0x1a4>
  56cd74:	e5c43559 	strb	r3, [r4, #1369]
  56cd78:	eddf7a7e 	flds	s15, [pc, #504]
  56cd7c:	e3a03001 	mov	r3, #1	; 0x1
  56cd80:	ee172a90 	fmrs	r2, s15
  56cd84:	e5c43558 	strb	r3, [r4, #1368]
  56cd88:	ee163a10 	fmrs	r3, s12
  56cd8c:	e5842564 	str	r2, [r4, #1380]
  56cd90:	ee162a90 	fmrs	r2, s13
  56cd94:	e584358c 	str	r3, [r4, #1420]
  56cd98:	e5842590 	str	r2, [r4, #1424]
  56cd9c:	e594355c 	ldr	r3, [r4, #1372]
  56cda0:	e3530001 	cmp	r3, #1	; 0x1
  56cda4:	da000011 	ble	56cdf0 <_ZN9Character12pollForCoverEv+0x1f8>
  56cda8:	e2843e59 	add	r3, r4, #1424	; 0x590
  56cdac:	edd37a00 	flds	s15, [r3]
  56cdb0:	ee667aa7 	fmuls	s15, s13, s15
  56cdb4:	e2842d16 	add	r2, r4, #1408	; 0x580
  56cdb8:	e282200c 	add	r2, r2, #12	; 0xc
  56cdbc:	edd24a00 	flds	s9, [r2]
  56cdc0:	e2843e59 	add	r3, r4, #1424	; 0x590
  56cdc4:	ed9f7a6d 	flds	s14, [pc, #436]
  56cdc8:	e2833004 	add	r3, r3, #4	; 0x4
  56cdcc:	ed935a00 	flds	s10, [r3]
  56cdd0:	e2842e56 	add	r2, r4, #1376	; 0x560
  56cdd4:	e2822004 	add	r2, r2, #4	; 0x4
  56cdd8:	edd25a00 	flds	s11, [r2]
  56cddc:	ee467a24 	fmacs	s15, s12, s9
  56cde0:	ee457a07 	fmacs	s15, s10, s14
  56cde4:	eef45ae7 	fcmpes	s11, s15
  56cde8:	eef1fa10 	fmstat
  56cdec:	aa0000c1 	bge	56d0f8 <_ZN9Character12pollForCoverEv+0x500>
  56cdf0:	e59d6064 	ldr	r6, [sp, #100]
  56cdf4:	e5d43738 	ldrb	r3, [r4, #1848]
  56cdf8:	e5846560 	str	r6, [r4, #1376]
  56cdfc:	e3530000 	cmp	r3, #0	; 0x0
  56ce00:	e58455ac 	str	r5, [r4, #1452]
  56ce04:	e3a03001 	mov	r3, #1	; 0x1
  56ce08:	e5c43555 	strb	r3, [r4, #1365]
  56ce0c:	0a000047 	beq	56cf30 <_ZN9Character12pollForCoverEv+0x338>
  56ce10:	e5953024 	ldr	r3, [r5, #36]
  56ce14:	e5932004 	ldr	r2, [r3, #4]
  56ce18:	e3520000 	cmp	r2, #0	; 0x0
  56ce1c:	0dd37a06 	fldseq	s15, [r3, #24]
  56ce20:	1a000093 	bne	56d074 <_ZN9Character12pollForCoverEv+0x47c>
  56ce24:	e5953020 	ldr	r3, [r5, #32]
  56ce28:	ed937a09 	flds	s14, [r3, #36]
  56ce2c:	ee377a27 	fadds	s14, s14, s15
  56ce30:	eddf7a4f 	flds	s15, [pc, #316]
  56ce34:	ee278a27 	fmuls	s16, s14, s15
  56ce38:	eef77a00 	fconsts	s15, #112
  56ce3c:	e3a010ff 	mov	r1, #255	; 0xff
  56ce40:	e7cf141f 	bfc	r1, #8, #8
  56ce44:	e1a00005 	mov	r0, r5
  56ce48:	e7d7181f 	bfc	r1, #16, #8
  56ce4c:	eddf8a4b 	flds	s17, [pc, #300]
  56ce50:	e38114ff 	orr	r1, r1, #-16777216	; 0xff000000
  56ce54:	ee388a27 	fadds	s16, s16, s15
  56ce58:	ebf9151d 	bl	3b22d4 <_ZN9GS3DStuff9drawShapeEP9b2FixtureN6glitch5video6SColorE>
  56ce5c:	e28d3040 	add	r3, sp, #64	; 0x40
  56ce60:	e3a0c0ff 	mov	ip, #255	; 0xff
  56ce64:	e7cfc41f 	bfc	ip, #8, #8
  56ce68:	e893000f 	ldm	r3, {r0, r1, r2, r3}
  56ce6c:	e7d7c81f 	bfc	ip, #16, #8
  56ce70:	e38cc4ff 	orr	ip, ip, #-16777216	; 0xff000000
  56ce74:	e58dc004 	str	ip, [sp, #4]
  56ce78:	ed8d8a00 	fsts	s16, [sp]
  56ce7c:	ebf91915 	bl	3b32d8 <_ZN9GS3DStuff11drawSegmentE9b2SegmentfN6glitch5video6SColorE>
  56ce80:	e3a030ff 	mov	r3, #255	; 0xff
  56ce84:	e3002000 	movw	r2, #0	; 0x0
  56ce88:	e7cf341f 	bfc	r3, #8, #8
  56ce8c:	e28d00d4 	add	r0, sp, #212	; 0xd4
  56ce90:	e7d7381f 	bfc	r3, #16, #8
  56ce94:	ee181a10 	fmrs	r1, s16
  56ce98:	e38334ff 	orr	r3, r3, #-16777216	; 0xff000000
  56ce9c:	e34420a0 	movt	r2, #16544	; 0x40a0
  56cea0:	eddd7a14 	flds	s15, [sp, #80]
  56cea4:	edcd8a37 	fsts	s17, [sp, #220]
  56cea8:	edcd7a35 	fsts	s15, [sp, #212]
  56ceac:	eddd7a15 	flds	s15, [sp, #84]
  56ceb0:	edcd7a36 	fsts	s15, [sp, #216]
  56ceb4:	ebf91937 	bl	3b3398 <_ZN9GS3DStuff9drawPointEN6glitch4core8vector3dIfEEffNS0_5video6SColorE>
  56ceb8:	eddd6a14 	flds	s13, [sp, #80]
  56cebc:	eef04a66 	fcpys	s9, s13
  56cec0:	e2842e57 	add	r2, r4, #1392	; 0x570
  56cec4:	eddf7a2a 	flds	s15, [pc, #168]
  56cec8:	e2822004 	add	r2, r2, #4	; 0x4
  56cecc:	edd25a00 	flds	s11, [r2]
  56ced0:	e2842e57 	add	r2, r4, #1392	; 0x570
  56ced4:	ed9d7a15 	flds	s14, [sp, #84]
  56ced8:	e2822008 	add	r2, r2, #8	; 0x8
  56cedc:	ed926a00 	flds	s12, [r2]
  56cee0:	e2842e57 	add	r2, r4, #1392	; 0x570
  56cee4:	ee454aa7 	fmacs	s9, s11, s15
  56cee8:	e282200c 	add	r2, r2, #12	; 0xc
  56ceec:	ed925a00 	flds	s10, [r2]
  56cef0:	ed8d7a33 	fsts	s14, [sp, #204]
  56cef4:	edcd8a34 	fsts	s17, [sp, #208]
  56cef8:	e3a030ff 	mov	r3, #255	; 0xff
  56cefc:	ee182a10 	fmrs	r2, s16
  56cf00:	e7cf341f 	bfc	r3, #8, #8
  56cf04:	e28d00c8 	add	r0, sp, #200	; 0xc8
  56cf08:	e7d7381f 	bfc	r3, #16, #8
  56cf0c:	e28d10bc 	add	r1, sp, #188	; 0xbc
  56cf10:	e38334ff 	orr	r3, r3, #-16777216	; 0xff000000
  56cf14:	edcd6a32 	fsts	s13, [sp, #200]
  56cf18:	ee458a27 	fmacs	s17, s10, s15
  56cf1c:	edcd4a2f 	fsts	s9, [sp, #188]
  56cf20:	ee067a27 	fmacs	s14, s12, s15
  56cf24:	edcd8a31 	fsts	s17, [sp, #196]
  56cf28:	ed8d7a30 	fsts	s14, [sp, #192]
  56cf2c:	ebf91906 	bl	3b334c <_ZN9GS3DStuff8drawLineEN6glitch4core8vector3dIfEES3_fNS0_5video6SColorE>
  56cf30:	e5d435b0 	ldrb	r3, [r4, #1456]
  56cf34:	e3530000 	cmp	r3, #0	; 0x0
  56cf38:	13a03000 	movne	r3, #0	; 0x0
  56cf3c:	15c435b0 	strbne	r3, [r4, #1456]
  56cf40:	e28dd0f8 	add	sp, sp, #248	; 0xf8
  56cf44:	ecbd8b04 	vldmia	sp!, {d8-d9}
  56cf48:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  56cf4c:	e3a03014 	mov	r3, #20	; 0x14
  56cf50:	e3a010ff 	mov	r1, #255	; 0xff
  56cf54:	e7cf1413 	bfi	r1, r3, #8, #8
  56cf58:	e3e0306c 	mvn	r3, #108	; 0x6c
  56cf5c:	e7d71813 	bfi	r1, r3, #16, #8
  56cf60:	e28d60a4 	add	r6, sp, #164	; 0xa4
  56cf64:	e38114ff 	orr	r1, r1, #-16777216	; 0xff000000
  56cf68:	e1a00006 	mov	r0, r6
  56cf6c:	ebf916b2 	bl	3b2a3c <_ZN9GS3DStuff8drawAABBERK6b2AABBN6glitch5video6SColorE>
  56cf70:	eaffff4c 	b	56cca8 <_ZN9Character12pollForCoverEv+0xb0>
  56cf74:	42c80000 	.word	0x42c80000
  56cf78:	3f333333 	.word	0x3f333333
  56cf7c:	0091a10c 	.word	0x0091a10c
  56cf80:	00000000 	.word	0x00000000
  56cf84:	e3530001 	cmp	r3, #1	; 0x1
  56cf88:	1affff98 	bne	56cdf0 <_ZN9Character12pollForCoverEv+0x1f8>
  56cf8c:	e59485ac 	ldr	r8, [r4, #1452]
  56cf90:	e1550008 	cmp	r5, r8
  56cf94:	159d6064 	ldrne	r6, [sp, #100]
  56cf98:	0a000062 	beq	56d128 <_ZN9Character12pollForCoverEv+0x530>
  56cf9c:	e5971074 	ldr	r1, [r7, #116]
  56cfa0:	e2860001 	add	r0, r6, #1	; 0x1
  56cfa4:	e2877014 	add	r7, r7, #20	; 0x14
  56cfa8:	e0873186 	add	r3, r7, r6, lsl #3
  56cfac:	ed938a01 	flds	s16, [r3, #4]
  56cfb0:	ebf85195 	bl	38160c <__aeabi_idivmod>
  56cfb4:	e0873186 	add	r3, r7, r6, lsl #3
  56cfb8:	eeb67a00 	fconsts	s14, #96
  56cfbc:	edd36a00 	flds	s13, [r3]
  56cfc0:	e5d43554 	ldrb	r3, [r4, #1364]
  56cfc4:	e3530000 	cmp	r3, #0	; 0x0
  56cfc8:	e0872181 	add	r2, r7, r1, lsl #3
  56cfcc:	ed926a00 	flds	s12, [r2]
  56cfd0:	edd27a01 	flds	s15, [r2, #4]
  56cfd4:	ee366a66 	fsubs	s12, s12, s13
  56cfd8:	e1a07002 	mov	r7, r2
  56cfdc:	ee777ac8 	fsubs	s15, s15, s16
  56cfe0:	ee677a87 	fmuls	s15, s15, s14
  56cfe4:	ee267a07 	fmuls	s14, s12, s14
  56cfe8:	ee378a88 	fadds	s16, s15, s16
  56cfec:	ee776a26 	fadds	s13, s14, s13
  56cff0:	ee378a08 	fadds	s16, s14, s16
  56cff4:	ee766ae7 	fsubs	s13, s13, s15
  56cff8:	ee183a10 	fmrs	r3, s16
  56cffc:	e58435a8 	str	r3, [r4, #1448]
  56d000:	ee162a90 	fmrs	r2, s13
  56d004:	e58425a4 	str	r2, [r4, #1444]
  56d008:	e5953020 	ldr	r3, [r5, #32]
  56d00c:	ed937a05 	flds	s14, [r3, #20]
  56d010:	edd37a03 	flds	s15, [r3, #12]
  56d014:	ed935a06 	flds	s10, [r3, #24]
  56d018:	ee467a87 	fmacs	s15, s13, s14
  56d01c:	ed937a04 	flds	s14, [r3, #16]
  56d020:	edd35a08 	flds	s11, [r3, #32]
  56d024:	ed936a07 	flds	s12, [r3, #28]
  56d028:	ee067a85 	fmacs	s14, s13, s10
  56d02c:	ee487a06 	fmacs	s15, s16, s12
  56d030:	ee087a25 	fmacs	s14, s16, s11
  56d034:	ee172a90 	fmrs	r2, s15
  56d038:	e58425a4 	str	r2, [r4, #1444]
  56d03c:	ee173a10 	fmrs	r3, s14
  56d040:	e58435a8 	str	r3, [r4, #1448]
  56d044:	0affff6a 	beq	56cdf4 <_ZN9Character12pollForCoverEv+0x1fc>
  56d048:	e5943560 	ldr	r3, [r4, #1376]
  56d04c:	e3730002 	cmn	r3, #2	; 0x2
  56d050:	0a00003c 	beq	56d148 <_ZN9Character12pollForCoverEv+0x550>
  56d054:	e5983020 	ldr	r3, [r8, #32]
  56d058:	e5952020 	ldr	r2, [r5, #32]
  56d05c:	e1520003 	cmp	r2, r3
  56d060:	03a03000 	moveq	r3, #0	; 0x0
  56d064:	0584355c 	streq	r3, [r4, #1372]
  56d068:	05c43558 	strbeq	r3, [r4, #1368]
  56d06c:	05c43559 	strbeq	r3, [r4, #1369]
  56d070:	eaffff5f 	b	56cdf4 <_ZN9Character12pollForCoverEv+0x1fc>
  56d074:	e3520001 	cmp	r2, #1	; 0x1
  56d078:	0a00001c 	beq	56d0f0 <_ZN9Character12pollForCoverEv+0x4f8>
  56d07c:	ed1f8a41 	flds	s16, [pc, #-260]
  56d080:	eaffff6c 	b	56ce38 <_ZN9Character12pollForCoverEv+0x240>
  56d084:	e5d43554 	ldrb	r3, [r4, #1364]
  56d088:	e3530000 	cmp	r3, #0	; 0x0
  56d08c:	0a000007 	beq	56d0b0 <_ZN9Character12pollForCoverEv+0x4b8>
  56d090:	e59435ac 	ldr	r3, [r4, #1452]
  56d094:	e3530000 	cmp	r3, #0	; 0x0
  56d098:	0a000004 	beq	56d0b0 <_ZN9Character12pollForCoverEv+0x4b8>
  56d09c:	e5d3203a 	ldrb	r2, [r3, #58]
  56d0a0:	e3520000 	cmp	r2, #0	; 0x0
  56d0a4:	05933020 	ldreq	r3, [r3, #32]
  56d0a8:	059330a4 	ldreq	r3, [r3, #164]
  56d0ac:	0583200c 	streq	r2, [r3, #12]
  56d0b0:	e3a03000 	mov	r3, #0	; 0x0
  56d0b4:	e3a02001 	mov	r2, #1	; 0x1
  56d0b8:	ed5f7a50 	flds	s15, [pc, #-320]
  56d0bc:	e5c42557 	strb	r2, [r4, #1367]
  56d0c0:	e5c435b0 	strb	r3, [r4, #1456]
  56d0c4:	e3a02004 	mov	r2, #4	; 0x4
  56d0c8:	e5c43554 	strb	r3, [r4, #1364]
  56d0cc:	e584255c 	str	r2, [r4, #1372]
  56d0d0:	e3e02000 	mvn	r2, #0	; 0x0
  56d0d4:	e5c43558 	strb	r3, [r4, #1368]
  56d0d8:	e5842560 	str	r2, [r4, #1376]
  56d0dc:	ee172a90 	fmrs	r2, s15
  56d0e0:	e5c43559 	strb	r3, [r4, #1369]
  56d0e4:	e5842564 	str	r2, [r4, #1380]
  56d0e8:	e58435ac 	str	r3, [r4, #1452]
  56d0ec:	eaffff93 	b	56cf40 <_ZN9Character12pollForCoverEv+0x348>
  56d0f0:	edd37a15 	flds	s15, [r3, #84]
  56d0f4:	eaffff4a 	b	56ce24 <_ZN9Character12pollForCoverEv+0x22c>
  56d0f8:	e5d43559 	ldrb	r3, [r4, #1369]
  56d0fc:	ee162a10 	fmrs	r2, s12
  56d100:	e584258c 	str	r2, [r4, #1420]
  56d104:	e3a02000 	mov	r2, #0	; 0x0
  56d108:	e2233001 	eor	r3, r3, #1	; 0x1
  56d10c:	e584255c 	str	r2, [r4, #1372]
  56d110:	e5c43559 	strb	r3, [r4, #1369]
  56d114:	ee162a90 	fmrs	r2, s13
  56d118:	e5842590 	str	r2, [r4, #1424]
  56d11c:	ee172a10 	fmrs	r2, s14
  56d120:	e5842564 	str	r2, [r4, #1380]
  56d124:	eaffff31 	b	56cdf0 <_ZN9Character12pollForCoverEv+0x1f8>
  56d128:	e59d6064 	ldr	r6, [sp, #100]
  56d12c:	e5943560 	ldr	r3, [r4, #1376]
  56d130:	e1560003 	cmp	r6, r3
  56d134:	1affff98 	bne	56cf9c <_ZN9Character12pollForCoverEv+0x3a4>
  56d138:	e5d435b0 	ldrb	r3, [r4, #1456]
  56d13c:	e3530000 	cmp	r3, #0	; 0x0
  56d140:	0affff2b 	beq	56cdf4 <_ZN9Character12pollForCoverEv+0x1fc>
  56d144:	eaffff94 	b	56cf9c <_ZN9Character12pollForCoverEv+0x3a4>
  56d148:	e5d43559 	ldrb	r3, [r4, #1369]
  56d14c:	e3530000 	cmp	r3, #0	; 0x0
  56d150:	0affff27 	beq	56cdf4 <_ZN9Character12pollForCoverEv+0x1fc>
  56d154:	eaffffbe 	b	56d054 <_ZN9Character12pollForCoverEv+0x45c>

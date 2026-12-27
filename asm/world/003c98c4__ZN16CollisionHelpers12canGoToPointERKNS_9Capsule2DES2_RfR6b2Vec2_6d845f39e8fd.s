/* _ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2
 * CollisionHelpers::canGoToPoint(CollisionHelpers::Capsule2D const&, CollisionHelpers::Capsule2D const&, float&, b2Vec2&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20243
 * Address: 0x003c98c4  Size: 0x5bc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionHelpers
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20243
 * Status: analysis listing
 */

003c98c4 <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2>:
  3c98c4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3c98c8:	ed2d8b0c 	vstmdb	sp!, {d8-d13}
  3c98cc:	e24dd0fc 	sub	sp, sp, #252	; 0xfc
  3c98d0:	ed91aa05 	flds	s20, [r1, #20]
  3c98d4:	ed90ca02 	flds	s24, [r0, #8]
  3c98d8:	edd0aa01 	flds	s21, [r0, #4]
  3c98dc:	edd0ba04 	flds	s23, [r0, #16]
  3c98e0:	ed90ba03 	flds	s22, [r0, #12]
  3c98e4:	edd0ca05 	flds	s25, [r0, #20]
  3c98e8:	ed918a02 	flds	s16, [r1, #8]
  3c98ec:	edd18a01 	flds	s17, [r1, #4]
  3c98f0:	ed919a04 	flds	s18, [r1, #16]
  3c98f4:	edd19a03 	flds	s19, [r1, #12]
  3c98f8:	e1a07003 	mov	r7, r3
  3c98fc:	e1a03002 	mov	r3, r2
  3c9900:	ed879a01 	fsts	s18, [r7, #4]
  3c9904:	edc79a00 	fsts	s19, [r7]
  3c9908:	e28d20f4 	add	r2, sp, #244	; 0xf4
  3c990c:	e28dc0e4 	add	ip, sp, #228	; 0xe4
  3c9910:	e1a04000 	mov	r4, r0
  3c9914:	e58dc000 	str	ip, [sp]
  3c9918:	ebffff09 	bl	3c9544 <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2>
  3c991c:	e59f53e4 	ldr	r5, [pc, #996]	; 3c9d08 <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x444>
  3c9920:	e08f5005 	add	r5, pc, r5
  3c9924:	e3500000 	cmp	r0, #0	; 0x0
  3c9928:	03a03001 	moveq	r3, #1	; 0x1
  3c992c:	1a000003 	bne	3c9940 <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x7c>
  3c9930:	e1a00003 	mov	r0, r3
  3c9934:	e28dd0fc 	add	sp, sp, #252	; 0xfc
  3c9938:	ecbd8b0c 	vldmia	sp!, {d8-d13}
  3c993c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3c9940:	eddf7aef 	flds	s15, [pc, #956]
  3c9944:	ee3c7a48 	fsubs	s14, s24, s16
  3c9948:	edcd7a1d 	fsts	s15, [sp, #116]
  3c994c:	edcd7a11 	fsts	s15, [sp, #68]
  3c9950:	edcd7a15 	fsts	s15, [sp, #84]
  3c9954:	edcd7a19 	fsts	s15, [sp, #100]
  3c9958:	e28d00dc 	add	r0, sp, #220	; 0xdc
  3c995c:	e3a03000 	mov	r3, #0	; 0x0
  3c9960:	e5cd3078 	strb	r3, [sp, #120]
  3c9964:	e28d603c 	add	r6, sp, #60	; 0x3c
  3c9968:	e5cd3048 	strb	r3, [sp, #72]
  3c996c:	e28d90d4 	add	r9, sp, #212	; 0xd4
  3c9970:	e5cd3058 	strb	r3, [sp, #88]
  3c9974:	e28db088 	add	fp, sp, #136	; 0x88
  3c9978:	e5cd3068 	strb	r3, [sp, #104]
  3c997c:	e28d80f0 	add	r8, sp, #240	; 0xf0
  3c9980:	e28da0ec 	add	sl, sp, #236	; 0xec
  3c9984:	ee7b7ac8 	fsubs	s15, s23, s16
  3c9988:	ee27da07 	fmuls	s26, s14, s14
  3c998c:	ee67daa7 	fmuls	s27, s15, s15
  3c9990:	ee3a7ae8 	fsubs	s14, s21, s17
  3c9994:	ee7b7a68 	fsubs	s15, s22, s17
  3c9998:	ee07da07 	fmacs	s26, s14, s14
  3c999c:	ee47daa7 	fmacs	s27, s15, s15
  3c99a0:	eeb1dacd 	fsqrts	s26, s26
  3c99a4:	eef1daed 	fsqrts	s27, s27
  3c99a8:	ee3b7a6a 	fsubs	s14, s22, s21
  3c99ac:	ee7b7acc 	fsubs	s15, s23, s24
  3c99b0:	ed8d7a37 	fsts	s14, [sp, #220]
  3c99b4:	ee7cca8a 	fadds	s25, s25, s20
  3c99b8:	edcd7a38 	fsts	s15, [sp, #224]
  3c99bc:	ebff005a 	bl	389b2c <_ZN6b2Vec29NormalizeEv>
  3c99c0:	ed9d7a37 	flds	s14, [sp, #220]
  3c99c4:	eddd7a38 	flds	s15, [sp, #224]
  3c99c8:	e28de0a4 	add	lr, sp, #164	; 0xa4
  3c99cc:	e58de020 	str	lr, [sp, #32]
  3c99d0:	e28de094 	add	lr, sp, #148	; 0x94
  3c99d4:	e58de028 	str	lr, [sp, #40]
  3c99d8:	e28d30c4 	add	r3, sp, #196	; 0xc4
  3c99dc:	e59fe328 	ldr	lr, [pc, #808]	; 3c9d0c <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x448>
  3c99e0:	e3a0c000 	mov	ip, #0	; 0x0
  3c99e4:	e28d20b4 	add	r2, sp, #180	; 0xb4
  3c99e8:	e5cdc0d0 	strb	ip, [sp, #208]
  3c99ec:	e58d200c 	str	r2, [sp, #12]
  3c99f0:	e2862010 	add	r2, r6, #16	; 0x10
  3c99f4:	e58de034 	str	lr, [sp, #52]
  3c99f8:	e28de07c 	add	lr, sp, #124	; 0x7c
  3c99fc:	e58d2018 	str	r2, [sp, #24]
  3c9a00:	e2862020 	add	r2, r6, #32	; 0x20
  3c9a04:	ee6c6a87 	fmuls	s13, s25, s14
  3c9a08:	e58d201c 	str	r2, [sp, #28]
  3c9a0c:	e58de02c 	str	lr, [sp, #44]
  3c9a10:	e2862030 	add	r2, r6, #48	; 0x30
  3c9a14:	e58d2024 	str	r2, [sp, #36]
  3c9a18:	e28d204c 	add	r2, sp, #76	; 0x4c
  3c9a1c:	e58d2030 	str	r2, [sp, #48]
  3c9a20:	e1a0e006 	mov	lr, r6
  3c9a24:	ee6c7aa7 	fmuls	s15, s25, s15
  3c9a28:	eeb4daed 	fcmpes	s26, s27
  3c9a2c:	eef1fa10 	fmstat
  3c9a30:	5e3a6ae6 	fsubspl	s12, s21, s13
  3c9a34:	4e3b6a26 	faddsmi	s12, s22, s13
  3c9a38:	4e7aaae6 	fsubsmi	s21, s21, s13
  3c9a3c:	5e7baa26 	faddspl	s21, s22, s13
  3c9a40:	ee676a6c 	fnmuls	s13, s14, s25
  3c9a44:	ed9f7aae 	flds	s14, [pc, #696]
  3c9a48:	ed8d7a33 	fsts	s14, [sp, #204]
  3c9a4c:	5e7b5aa7 	faddspl	s11, s23, s15
  3c9a50:	4e7c5a67 	fsubsmi	s11, s24, s15
  3c9a54:	ee3a5aa7 	fadds	s10, s21, s15
  3c9a58:	ee754aa6 	fadds	s9, s11, s13
  3c9a5c:	ed8d5a31 	fsts	s10, [sp, #196]
  3c9a60:	4e7bbaa7 	faddsmi	s23, s23, s15
  3c9a64:	edcd4a32 	fsts	s9, [sp, #200]
  3c9a68:	e893000f 	ldm	r3, {r0, r1, r2, r3}
  3c9a6c:	e8ae0007 	stmia	lr!, {r0, r1, r2}
  3c9a70:	e5ce3000 	strb	r3, [lr]
  3c9a74:	ed8d7a2f 	fsts	s14, [sp, #188]
  3c9a78:	e59de00c 	ldr	lr, [sp, #12]
  3c9a7c:	e5cdc0c0 	strb	ip, [sp, #192]
  3c9a80:	5e7cba67 	fsubspl	s23, s24, s15
  3c9a84:	ee755ae6 	fsubs	s11, s11, s13
  3c9a88:	ee7aaae7 	fsubs	s21, s21, s15
  3c9a8c:	edcd5a2e 	fsts	s11, [sp, #184]
  3c9a90:	ee3b5aa6 	fadds	s10, s23, s13
  3c9a94:	edcdaa2d 	fsts	s21, [sp, #180]
  3c9a98:	e89e000f 	ldm	lr, {r0, r1, r2, r3}
  3c9a9c:	e59de018 	ldr	lr, [sp, #24]
  3c9aa0:	e8ae0007 	stmia	lr!, {r0, r1, r2}
  3c9aa4:	e5ce3000 	strb	r3, [lr]
  3c9aa8:	ed8d7a2b 	fsts	s14, [sp, #172]
  3c9aac:	e59de020 	ldr	lr, [sp, #32]
  3c9ab0:	e5cdc0b0 	strb	ip, [sp, #176]
  3c9ab4:	ee765a27 	fadds	s11, s12, s15
  3c9ab8:	ed8d5a2a 	fsts	s10, [sp, #168]
  3c9abc:	edcd5a29 	fsts	s11, [sp, #164]
  3c9ac0:	ee7bbae6 	fsubs	s23, s23, s13
  3c9ac4:	e89e000f 	ldm	lr, {r0, r1, r2, r3}
  3c9ac8:	ed8d8a21 	fsts	s16, [sp, #132]
  3c9acc:	e59de01c 	ldr	lr, [sp, #28]
  3c9ad0:	edcd8a20 	fsts	s17, [sp, #128]
  3c9ad4:	ed8daa24 	fsts	s20, [sp, #144]
  3c9ad8:	e8ae0007 	stmia	lr!, {r0, r1, r2}
  3c9adc:	e59d2034 	ldr	r2, [sp, #52]
  3c9ae0:	e5ce3000 	strb	r3, [lr]
  3c9ae4:	ed8d7a27 	fsts	s14, [sp, #156]
  3c9ae8:	e59de028 	ldr	lr, [sp, #40]
  3c9aec:	ee767a67 	fsubs	s15, s12, s15
  3c9af0:	e5cdc0a0 	strb	ip, [sp, #160]
  3c9af4:	e795c002 	ldr	ip, [r5, r2]
  3c9af8:	edcdba26 	fsts	s23, [sp, #152]
  3c9afc:	e58d9000 	str	r9, [sp]
  3c9b00:	e28cc008 	add	ip, ip, #8	; 0x8
  3c9b04:	e58dc07c 	str	ip, [sp, #124]
  3c9b08:	edcd7a25 	fsts	s15, [sp, #148]
  3c9b0c:	e89e000f 	ldm	lr, {r0, r1, r2, r3}
  3c9b10:	e59de024 	ldr	lr, [sp, #36]
  3c9b14:	e8ae0007 	stmia	lr!, {r0, r1, r2}
  3c9b18:	e5ce3000 	strb	r3, [lr]
  3c9b1c:	e8960003 	ldm	r6, {r0, r1}
  3c9b20:	e1a02008 	mov	r2, r8
  3c9b24:	e1a0300a 	mov	r3, sl
  3c9b28:	e88b0003 	stm	fp, {r0, r1}
  3c9b2c:	e1a00004 	mov	r0, r4
  3c9b30:	e59d102c 	ldr	r1, [sp, #44]
  3c9b34:	e58dc014 	str	ip, [sp, #20]
  3c9b38:	ebfffe81 	bl	3c9544 <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2>
  3c9b3c:	e59d2030 	ldr	r2, [sp, #48]
  3c9b40:	e1a0e000 	mov	lr, r0
  3c9b44:	e8920003 	ldm	r2, {r0, r1}
  3c9b48:	e5cde048 	strb	lr, [sp, #72]
  3c9b4c:	e22e3001 	eor	r3, lr, #1	; 0x1
  3c9b50:	e1a02008 	mov	r2, r8
  3c9b54:	e58d3018 	str	r3, [sp, #24]
  3c9b58:	e88b0003 	stm	fp, {r0, r1}
  3c9b5c:	e1a0300a 	mov	r3, sl
  3c9b60:	e59dc014 	ldr	ip, [sp, #20]
  3c9b64:	e1a00004 	mov	r0, r4
  3c9b68:	e59d102c 	ldr	r1, [sp, #44]
  3c9b6c:	ed8d8a21 	fsts	s16, [sp, #132]
  3c9b70:	edcd8a20 	fsts	s17, [sp, #128]
  3c9b74:	ed8daa24 	fsts	s20, [sp, #144]
  3c9b78:	e58dc07c 	str	ip, [sp, #124]
  3c9b7c:	e58d9000 	str	r9, [sp]
  3c9b80:	ebfffe6f 	bl	3c9544 <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2>
  3c9b84:	e59de018 	ldr	lr, [sp, #24]
  3c9b88:	e59dc014 	ldr	ip, [sp, #20]
  3c9b8c:	e35e0000 	cmp	lr, #0	; 0x0
  3c9b90:	e5cd0058 	strb	r0, [sp, #88]
  3c9b94:	0a00005e 	beq	3c9d14 <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x450>
  3c9b98:	e28de05c 	add	lr, sp, #92	; 0x5c
  3c9b9c:	e58dc07c 	str	ip, [sp, #124]
  3c9ba0:	e58de01c 	str	lr, [sp, #28]
  3c9ba4:	ed8d8a21 	fsts	s16, [sp, #132]
  3c9ba8:	edcd8a20 	fsts	s17, [sp, #128]
  3c9bac:	e89e0003 	ldm	lr, {r0, r1}
  3c9bb0:	e1a02008 	mov	r2, r8
  3c9bb4:	e58d9000 	str	r9, [sp]
  3c9bb8:	e1a0300a 	mov	r3, sl
  3c9bbc:	ed8daa24 	fsts	s20, [sp, #144]
  3c9bc0:	e88b0003 	stm	fp, {r0, r1}
  3c9bc4:	e1a00004 	mov	r0, r4
  3c9bc8:	e59d102c 	ldr	r1, [sp, #44]
  3c9bcc:	ebfffe5c 	bl	3c9544 <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2>
  3c9bd0:	e5cd0068 	strb	r0, [sp, #104]
  3c9bd4:	e28de06c 	add	lr, sp, #108	; 0x6c
  3c9bd8:	e59d2034 	ldr	r2, [sp, #52]
  3c9bdc:	e58de020 	str	lr, [sp, #32]
  3c9be0:	e1a0300a 	mov	r3, sl
  3c9be4:	e89e0003 	ldm	lr, {r0, r1}
  3c9be8:	ed8d8a21 	fsts	s16, [sp, #132]
  3c9bec:	e795c002 	ldr	ip, [r5, r2]
  3c9bf0:	e1a02008 	mov	r2, r8
  3c9bf4:	edcd8a20 	fsts	s17, [sp, #128]
  3c9bf8:	ed8daa24 	fsts	s20, [sp, #144]
  3c9bfc:	e88b0003 	stm	fp, {r0, r1}
  3c9c00:	e1a00004 	mov	r0, r4
  3c9c04:	e59d102c 	ldr	r1, [sp, #44]
  3c9c08:	e28cc008 	add	ip, ip, #8	; 0x8
  3c9c0c:	e58d9000 	str	r9, [sp]
  3c9c10:	e58dc07c 	str	ip, [sp, #124]
  3c9c14:	ebfffe4a 	bl	3c9544 <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2>
  3c9c18:	e59d3018 	ldr	r3, [sp, #24]
  3c9c1c:	e3530000 	cmp	r3, #0	; 0x0
  3c9c20:	e5cd0078 	strb	r0, [sp, #120]
  3c9c24:	1a000051 	bne	3c9d70 <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x4ac>
  3c9c28:	e3500001 	cmp	r0, #1	; 0x1
  3c9c2c:	1a00004f 	bne	3c9d70 <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x4ac>
  3c9c30:	eddd6a10 	flds	s13, [sp, #64]
  3c9c34:	ee796a66 	fsubs	s13, s18, s13
  3c9c38:	ed9f7a34 	flds	s14, [pc, #208]
  3c9c3c:	ee667aa6 	fmuls	s15, s13, s13
  3c9c40:	eddd6a0f 	flds	s13, [sp, #60]
  3c9c44:	ee796ae6 	fsubs	s13, s19, s13
  3c9c48:	ee467aa6 	fmacs	s15, s13, s13
  3c9c4c:	eef47ac7 	fcmpes	s15, s14
  3c9c50:	edcd7a11 	fsts	s15, [sp, #68]
  3c9c54:	eef1fa10 	fmstat
  3c9c58:	48960003 	ldmmi	r6, {r0, r1}
  3c9c5c:	4eb07a67 	fcpysmi	s14, s15
  3c9c60:	48870003 	stmmi	r7, {r0, r1}
  3c9c64:	eddd7a14 	flds	s15, [sp, #80]
  3c9c68:	eddd6a13 	flds	s13, [sp, #76]
  3c9c6c:	ee797a67 	fsubs	s15, s18, s15
  3c9c70:	ee677aa7 	fmuls	s15, s15, s15
  3c9c74:	ee796ae6 	fsubs	s13, s19, s13
  3c9c78:	ee467aa6 	fmacs	s15, s13, s13
  3c9c7c:	eeb47ae7 	fcmpes	s14, s15
  3c9c80:	edcd7a15 	fsts	s15, [sp, #84]
  3c9c84:	eef1fa10 	fmstat
  3c9c88:	c59d2030 	ldrgt	r2, [sp, #48]
  3c9c8c:	ceb07a67 	fcpysgt	s14, s15
  3c9c90:	c8920003 	ldmgt	r2, {r0, r1}
  3c9c94:	c8870003 	stmgt	r7, {r0, r1}
  3c9c98:	eddd7a18 	flds	s15, [sp, #96]
  3c9c9c:	ee797a67 	fsubs	s15, s18, s15
  3c9ca0:	eddd6a17 	flds	s13, [sp, #92]
  3c9ca4:	ee677aa7 	fmuls	s15, s15, s15
  3c9ca8:	ee796ae6 	fsubs	s13, s19, s13
  3c9cac:	ee467aa6 	fmacs	s15, s13, s13
  3c9cb0:	eeb47ae7 	fcmpes	s14, s15
  3c9cb4:	edcd7a19 	fsts	s15, [sp, #100]
  3c9cb8:	eef1fa10 	fmstat
  3c9cbc:	c59d301c 	ldrgt	r3, [sp, #28]
  3c9cc0:	ceb07a67 	fcpysgt	s14, s15
  3c9cc4:	c8930003 	ldmgt	r3, {r0, r1}
  3c9cc8:	c8870003 	stmgt	r7, {r0, r1}
  3c9ccc:	eddd7a1c 	flds	s15, [sp, #112]
  3c9cd0:	ee399a67 	fsubs	s18, s18, s15
  3c9cd4:	eddd6a1b 	flds	s13, [sp, #108]
  3c9cd8:	ee697a09 	fmuls	s15, s18, s18
  3c9cdc:	ee799ae6 	fsubs	s19, s19, s13
  3c9ce0:	ee497aa9 	fmacs	s15, s19, s19
  3c9ce4:	eef47ac7 	fcmpes	s15, s14
  3c9ce8:	eef1fa10 	fmstat
  3c9cec:	5a00005a 	bpl	3c9e5c <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x598>
  3c9cf0:	e59dc020 	ldr	ip, [sp, #32]
  3c9cf4:	e3a03000 	mov	r3, #0	; 0x0
  3c9cf8:	e89c0003 	ldm	ip, {r0, r1}
  3c9cfc:	e8870003 	stm	r7, {r0, r1}
  3c9d00:	eaffff0a 	b	3c9930 <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x6c>
  3c9d04:	00000000 	.word	0x00000000
  3c9d08:	00abbb84 	.word	0x00abbb84
  3c9d0c:	00002da4 	.word	0x00002da4
  3c9d10:	497423f0 	.word	0x497423f0
  3c9d14:	e28d205c 	add	r2, sp, #92	; 0x5c
  3c9d18:	e58d201c 	str	r2, [sp, #28]
  3c9d1c:	e59d301c 	ldr	r3, [sp, #28]
  3c9d20:	ed8d8a21 	fsts	s16, [sp, #132]
  3c9d24:	e58dc07c 	str	ip, [sp, #124]
  3c9d28:	e2200001 	eor	r0, r0, #1	; 0x1
  3c9d2c:	edcd8a20 	fsts	s17, [sp, #128]
  3c9d30:	e58d0018 	str	r0, [sp, #24]
  3c9d34:	e8930003 	ldm	r3, {r0, r1}
  3c9d38:	e1a02008 	mov	r2, r8
  3c9d3c:	e58d9000 	str	r9, [sp]
  3c9d40:	e1a0300a 	mov	r3, sl
  3c9d44:	ed8daa24 	fsts	s20, [sp, #144]
  3c9d48:	e88b0003 	stm	fp, {r0, r1}
  3c9d4c:	e1a00004 	mov	r0, r4
  3c9d50:	e59d102c 	ldr	r1, [sp, #44]
  3c9d54:	ebfffdfa 	bl	3c9544 <_ZN16CollisionHelpers9intersectERKNS_9Capsule2DES2_RfS3_R6b2Vec2>
  3c9d58:	e59dc018 	ldr	ip, [sp, #24]
  3c9d5c:	e35c0000 	cmp	ip, #0	; 0x0
  3c9d60:	e5cd0068 	strb	r0, [sp, #104]
  3c9d64:	02200001 	eoreq	r0, r0, #1	; 0x1
  3c9d68:	058d0018 	streq	r0, [sp, #24]
  3c9d6c:	eaffff98 	b	3c9bd4 <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x310>
  3c9d70:	e5dd3048 	ldrb	r3, [sp, #72]
  3c9d74:	e3530000 	cmp	r3, #0	; 0x0
  3c9d78:	1a00000a 	bne	3c9da8 <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x4e4>
  3c9d7c:	eddd7a10 	flds	s15, [sp, #64]
  3c9d80:	ee797a67 	fsubs	s15, s18, s15
  3c9d84:	ed9d7a0f 	flds	s14, [sp, #60]
  3c9d88:	ee677aa7 	fmuls	s15, s15, s15
  3c9d8c:	ee397ac7 	fsubs	s14, s19, s14
  3c9d90:	ee477a07 	fmacs	s15, s14, s14
  3c9d94:	ed1f7a23 	flds	s14, [pc, #-140]
  3c9d98:	eef47ac7 	fcmpes	s15, s14
  3c9d9c:	edcd7a11 	fsts	s15, [sp, #68]
  3c9da0:	eef1fa10 	fmstat
  3c9da4:	4a000032 	bmi	3c9e74 <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x5b0>
  3c9da8:	ed5f7a28 	flds	s15, [pc, #-160]
  3c9dac:	e5dd3058 	ldrb	r3, [sp, #88]
  3c9db0:	e3530000 	cmp	r3, #0	; 0x0
  3c9db4:	1a00000c 	bne	3c9dec <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x528>
  3c9db8:	ed9d7a14 	flds	s14, [sp, #80]
  3c9dbc:	ee397a47 	fsubs	s14, s18, s14
  3c9dc0:	eddd6a13 	flds	s13, [sp, #76]
  3c9dc4:	ee277a07 	fmuls	s14, s14, s14
  3c9dc8:	ee796ae6 	fsubs	s13, s19, s13
  3c9dcc:	ee067aa6 	fmacs	s14, s13, s13
  3c9dd0:	eef47ac7 	fcmpes	s15, s14
  3c9dd4:	ed8d7a15 	fsts	s14, [sp, #84]
  3c9dd8:	eef1fa10 	fmstat
  3c9ddc:	c59dc030 	ldrgt	ip, [sp, #48]
  3c9de0:	cef07a47 	fcpysgt	s15, s14
  3c9de4:	c89c0003 	ldmgt	ip, {r0, r1}
  3c9de8:	c8870003 	stmgt	r7, {r0, r1}
  3c9dec:	e5dd3068 	ldrb	r3, [sp, #104]
  3c9df0:	e3530000 	cmp	r3, #0	; 0x0
  3c9df4:	1a00000c 	bne	3c9e2c <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x568>
  3c9df8:	ed9d7a18 	flds	s14, [sp, #96]
  3c9dfc:	ee397a47 	fsubs	s14, s18, s14
  3c9e00:	eddd6a17 	flds	s13, [sp, #92]
  3c9e04:	ee277a07 	fmuls	s14, s14, s14
  3c9e08:	ee796ae6 	fsubs	s13, s19, s13
  3c9e0c:	ee067aa6 	fmacs	s14, s13, s13
  3c9e10:	eef47ac7 	fcmpes	s15, s14
  3c9e14:	ed8d7a19 	fsts	s14, [sp, #100]
  3c9e18:	eef1fa10 	fmstat
  3c9e1c:	c59d201c 	ldrgt	r2, [sp, #28]
  3c9e20:	cef07a47 	fcpysgt	s15, s14
  3c9e24:	c8920003 	ldmgt	r2, {r0, r1}
  3c9e28:	c8870003 	stmgt	r7, {r0, r1}
  3c9e2c:	e5dd3078 	ldrb	r3, [sp, #120]
  3c9e30:	e3530000 	cmp	r3, #0	; 0x0
  3c9e34:	1a000008 	bne	3c9e5c <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x598>
  3c9e38:	ed9d7a1c 	flds	s14, [sp, #112]
  3c9e3c:	ee399a47 	fsubs	s18, s18, s14
  3c9e40:	eddd6a1b 	flds	s13, [sp, #108]
  3c9e44:	ee297a09 	fmuls	s14, s18, s18
  3c9e48:	ee799ae6 	fsubs	s19, s19, s13
  3c9e4c:	ee097aa9 	fmacs	s14, s19, s19
  3c9e50:	eeb47ae7 	fcmpes	s14, s15
  3c9e54:	eef1fa10 	fmstat
  3c9e58:	4a000001 	bmi	3c9e64 <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x5a0>
  3c9e5c:	e3a03000 	mov	r3, #0	; 0x0
  3c9e60:	eafffeb2 	b	3c9930 <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x6c>
  3c9e64:	e59dc020 	ldr	ip, [sp, #32]
  3c9e68:	e89c0003 	ldm	ip, {r0, r1}
  3c9e6c:	e8870003 	stm	r7, {r0, r1}
  3c9e70:	eafffeae 	b	3c9930 <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x6c>
  3c9e74:	e8960003 	ldm	r6, {r0, r1}
  3c9e78:	e8870003 	stm	r7, {r0, r1}
  3c9e7c:	eaffffca 	b	3c9dac <_ZN16CollisionHelpers12canGoToPointERKNS_9Capsule2DES2_RfR6b2Vec2+0x4e8>

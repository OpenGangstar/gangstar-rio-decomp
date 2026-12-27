/* _ZN17CharacterAnimator23updateCharacterPositionEi
 * CharacterAnimator::updateCharacterPosition(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32512
 * Address: 0x004cea00  Size: 0x254
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32512
 * Status: analysis listing
 */

004cea00 <_ZN17CharacterAnimator23updateCharacterPositionEi>:
  4cea00:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  4cea04:	ed2d8b02 	vstmdb	sp!, {d8}
  4cea08:	e5903414 	ldr	r3, [r0, #1044]
  4cea0c:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  4cea10:	e1a04000 	mov	r4, r0
  4cea14:	e3530008 	cmp	r3, #8	; 0x8
  4cea18:	e1a05001 	mov	r5, r1
  4cea1c:	0a00007d 	beq	4cec18 <_ZN17CharacterAnimator23updateCharacterPositionEi+0x218>
  4cea20:	e3530006 	cmp	r3, #6	; 0x6
  4cea24:	0a00004d 	beq	4ceb60 <_ZN17CharacterAnimator23updateCharacterPositionEi+0x160>
  4cea28:	e59033bc 	ldr	r3, [r0, #956]
  4cea2c:	e1a00003 	mov	r0, r3
  4cea30:	e5933000 	ldr	r3, [r3]
  4cea34:	e1a0e00f 	mov	lr, pc
  4cea38:	e593f070 	ldr	pc, [r3, #112]
  4cea3c:	e2842d13 	add	r2, r4, #1216	; 0x4c0
  4cea40:	e2822004 	add	r2, r2, #4	; 0x4
  4cea44:	e1a01000 	mov	r1, r0
  4cea48:	e1a0000d 	mov	r0, sp
  4cea4c:	ebfaea1d 	bl	3892c8 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  4cea50:	e2842e4b 	add	r2, r4, #1200	; 0x4b0
  4cea54:	ed9d7a00 	flds	s14, [sp]
  4cea58:	eddd6a01 	flds	s13, [sp, #4]
  4cea5c:	e282200c 	add	r2, r2, #12	; 0xc
  4cea60:	edd27a00 	flds	s15, [r2]
  4cea64:	ee276a87 	fmuls	s12, s15, s14
  4cea68:	ed9d7a02 	flds	s14, [sp, #8]
  4cea6c:	e59433bc 	ldr	r3, [r4, #956]
  4cea70:	ee277a87 	fmuls	s14, s15, s14
  4cea74:	ee162a10 	fmrs	r2, s12
  4cea78:	e58424c4 	str	r2, [r4, #1220]
  4cea7c:	ee677aa6 	fmuls	s15, s15, s13
  4cea80:	ee172a10 	fmrs	r2, s14
  4cea84:	e58424cc 	str	r2, [r4, #1228]
  4cea88:	ee172a90 	fmrs	r2, s15
  4cea8c:	e58424c8 	str	r2, [r4, #1224]
  4cea90:	e5932884 	ldr	r2, [r3, #2180]
  4cea94:	e3520000 	cmp	r2, #0	; 0x0
  4cea98:	0a000007 	beq	4ceabc <_ZN17CharacterAnimator23updateCharacterPositionEi+0xbc>
  4cea9c:	e30028b8 	movw	r2, #2232	; 0x8b8
  4ceaa0:	e3a06c01 	mov	r6, #256	; 0x100
  4ceaa4:	e3a07000 	mov	r7, #0	; 0x0
  4ceaa8:	e18380d2 	ldrd	r8, [r3, r2]
  4ceaac:	e0080006 	and	r0, r8, r6
  4ceab0:	e0091007 	and	r1, r9, r7
  4ceab4:	e3500c01 	cmp	r0, #256	; 0x100
  4ceab8:	0a000033 	beq	4ceb8c <_ZN17CharacterAnimator23updateCharacterPositionEi+0x18c>
  4ceabc:	e5930024 	ldr	r0, [r3, #36]
  4ceac0:	e3a01000 	mov	r1, #0	; 0x0
  4ceac4:	eb07288d 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  4ceac8:	e59433bc 	ldr	r3, [r4, #956]
  4ceacc:	e1a00003 	mov	r0, r3
  4cead0:	e5933000 	ldr	r3, [r3]
  4cead4:	e1a0e00f 	mov	lr, pc
  4cead8:	e593f08c 	ldr	pc, [r3, #140]
  4ceadc:	e3500000 	cmp	r0, #0	; 0x0
  4ceae0:	0a000010 	beq	4ceb28 <_ZN17CharacterAnimator23updateCharacterPositionEi+0x128>
  4ceae4:	e59433bc 	ldr	r3, [r4, #956]
  4ceae8:	e5d3266a 	ldrb	r2, [r3, #1642]
  4ceaec:	e3520000 	cmp	r2, #0	; 0x0
  4ceaf0:	1a00000f 	bne	4ceb34 <_ZN17CharacterAnimator23updateCharacterPositionEi+0x134>
  4ceaf4:	e593202c 	ldr	r2, [r3, #44]
  4ceaf8:	e3520000 	cmp	r2, #0	; 0x0
  4ceafc:	0a000004 	beq	4ceb14 <_ZN17CharacterAnimator23updateCharacterPositionEi+0x114>
  4ceb00:	e5d424e4 	ldrb	r2, [r4, #1252]
  4ceb04:	e3520000 	cmp	r2, #0	; 0x0
  4ceb08:	0a000022 	beq	4ceb98 <_ZN17CharacterAnimator23updateCharacterPositionEi+0x198>
  4ceb0c:	e3a02000 	mov	r2, #0	; 0x0
  4ceb10:	e5c424e4 	strb	r2, [r4, #1252]
  4ceb14:	e1a00003 	mov	r0, r3
  4ceb18:	e5933000 	ldr	r3, [r3]
  4ceb1c:	e1a0e00f 	mov	lr, pc
  4ceb20:	e593f08c 	ldr	pc, [r3, #140]
  4ceb24:	eb0138c7 	bl	51ce48 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x1f8c>
  4ceb28:	e28dd02c 	add	sp, sp, #44	; 0x2c
  4ceb2c:	ecbd8b02 	vldmia	sp!, {d8}
  4ceb30:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  4ceb34:	e2832d1b 	add	r2, r3, #1728	; 0x6c0
  4ceb38:	e2822004 	add	r2, r2, #4	; 0x4
  4ceb3c:	edd27a00 	flds	s15, [r2]
  4ceb40:	ee677aa7 	fmuls	s15, s15, s15
  4ceb44:	e2832d1b 	add	r2, r3, #1728	; 0x6c0
  4ceb48:	ed927a00 	flds	s14, [r2]
  4ceb4c:	ee477a07 	fmacs	s15, s14, s14
  4ceb50:	eef57a40 	fcmpzs	s15
  4ceb54:	eef1fa10 	fmstat
  4ceb58:	0afffff2 	beq	4ceb28 <_ZN17CharacterAnimator23updateCharacterPositionEi+0x128>
  4ceb5c:	eaffffe4 	b	4ceaf4 <_ZN17CharacterAnimator23updateCharacterPositionEi+0xf4>
  4ceb60:	e59033bc 	ldr	r3, [r0, #956]
  4ceb64:	e1a00003 	mov	r0, r3
  4ceb68:	e5933000 	ldr	r3, [r3]
  4ceb6c:	e1a0e00f 	mov	lr, pc
  4ceb70:	e593f08c 	ldr	pc, [r3, #140]
  4ceb74:	e28d1020 	add	r1, sp, #32	; 0x20
  4ceb78:	eddf7a32 	flds	s15, [pc, #200]
  4ceb7c:	edcd7a09 	fsts	s15, [sp, #36]
  4ceb80:	edcd7a08 	fsts	s15, [sp, #32]
  4ceb84:	ebfd40fc 	bl	41ef7c <_ZN6b2Body17SetLinearVelocityERK6b2Vec2>
  4ceb88:	eaffffe6 	b	4ceb28 <_ZN17CharacterAnimator23updateCharacterPositionEi+0x128>
  4ceb8c:	e3510000 	cmp	r1, #0	; 0x0
  4ceb90:	1affffc9 	bne	4ceabc <_ZN17CharacterAnimator23updateCharacterPositionEi+0xbc>
  4ceb94:	eaffffcc 	b	4ceacc <_ZN17CharacterAnimator23updateCharacterPositionEi+0xcc>
  4ceb98:	ee075a90 	fmsr	s15, r5
  4ceb9c:	eef84ae7 	fsitos	s9, s15
  4ceba0:	ed9f7a29 	flds	s14, [pc, #164]
  4ceba4:	e2842d13 	add	r2, r4, #1216	; 0x4c0
  4ceba8:	e2822004 	add	r2, r2, #4	; 0x4
  4cebac:	ed925a00 	flds	s10, [r2]
  4cebb0:	e2842d13 	add	r2, r4, #1216	; 0x4c0
  4cebb4:	eddf7a25 	flds	s15, [pc, #148]
  4cebb8:	e2822008 	add	r2, r2, #8	; 0x8
  4cebbc:	edd25a00 	flds	s11, [r2]
  4cebc0:	e2832d1b 	add	r2, r3, #1728	; 0x6c0
  4cebc4:	edd26a00 	flds	s13, [r2]
  4cebc8:	e2832d1b 	add	r2, r3, #1728	; 0x6c0
  4cebcc:	e1a00003 	mov	r0, r3
  4cebd0:	ee847a87 	fdivs	s14, s9, s14
  4cebd4:	e2822004 	add	r2, r2, #4	; 0x4
  4cebd8:	ed926a00 	flds	s12, [r2]
  4cebdc:	e5933000 	ldr	r3, [r3]
  4cebe0:	eec55a87 	fdivs	s11, s11, s14
  4cebe4:	ee857a07 	fdivs	s14, s10, s14
  4cebe8:	eec58aa7 	fdivs	s17, s11, s15
  4cebec:	ee878a27 	fdivs	s16, s14, s15
  4cebf0:	ee788a86 	fadds	s17, s17, s12
  4cebf4:	ee388a26 	fadds	s16, s16, s13
  4cebf8:	e1a0e00f 	mov	lr, pc
  4cebfc:	e593f08c 	ldr	pc, [r3, #140]
  4cec00:	e28d1018 	add	r1, sp, #24	; 0x18
  4cec04:	edcd8a07 	fsts	s17, [sp, #28]
  4cec08:	ed8d8a06 	fsts	s16, [sp, #24]
  4cec0c:	ebfd40da 	bl	41ef7c <_ZN6b2Body17SetLinearVelocityERK6b2Vec2>
  4cec10:	e59433bc 	ldr	r3, [r4, #956]
  4cec14:	eaffffbc 	b	4ceb0c <_ZN17CharacterAnimator23updateCharacterPositionEi+0x10c>
  4cec18:	e59033bc 	ldr	r3, [r0, #956]
  4cec1c:	e28d500c 	add	r5, sp, #12	; 0xc
  4cec20:	e1a00005 	mov	r0, r5
  4cec24:	e5931430 	ldr	r1, [r3, #1072]
  4cec28:	eb07272c 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4cec2c:	e59433bc 	ldr	r3, [r4, #956]
  4cec30:	e1a01005 	mov	r1, r5
  4cec34:	e1a00003 	mov	r0, r3
  4cec38:	e5933000 	ldr	r3, [r3]
  4cec3c:	e1a0e00f 	mov	lr, pc
  4cec40:	e593f07c 	ldr	pc, [r3, #124]
  4cec44:	eaffffb7 	b	4ceb28 <_ZN17CharacterAnimator23updateCharacterPositionEi+0x128>
  4cec48:	00000000 	.word	0x00000000
  4cec4c:	447a0000 	.word	0x447a0000
  4cec50:	42c80000 	.word	0x42c80000

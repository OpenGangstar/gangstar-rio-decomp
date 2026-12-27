/* _ZN9Character20onAnimationPlayerEndEPS_N16AnimationManager4ClipE
 * Character::onAnimationPlayerEnd(Character*, AnimationManager::Clip)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2554
 * Address: 0x00592bb4  Size: 0x1d8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 2554
 * Status: analysis listing
 */

00592bb4 <_ZN9Character20onAnimationPlayerEndEPS_N16AnimationManager4ClipE>:
  592bb4:	e24dd010 	sub	sp, sp, #16	; 0x10
  592bb8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  592bbc:	ed2d8b02 	vstmdb	sp!, {d8}
  592bc0:	e59fe1ac 	ldr	lr, [pc, #428]	; 592d74 <_ZN9Character20onAnimationPlayerEndEPS_N16AnimationManager4ClipE+0x1c0>
  592bc4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  592bc8:	e3075abc 	movw	r5, #31420	; 0x7abc
  592bcc:	e79f600e 	ldr	r6, [pc, lr]
  592bd0:	e28dc02c 	add	ip, sp, #44	; 0x2c
  592bd4:	e3405001 	movt	r5, #1	; 0x1
  592bd8:	e1a04000 	mov	r4, r0
  592bdc:	e88c000e 	stm	ip, {r1, r2, r3}
  592be0:	e5963000 	ldr	r3, [r6]
  592be4:	e7933005 	ldr	r3, [r3, r5]
  592be8:	e593301c 	ldr	r3, [r3, #28]
  592bec:	e1a00003 	mov	r0, r3
  592bf0:	e5933000 	ldr	r3, [r3]
  592bf4:	e1a0e00f 	mov	lr, pc
  592bf8:	e593f010 	ldr	pc, [r3, #16]
  592bfc:	e5947ae4 	ldr	r7, [r4, #2788]
  592c00:	e0677000 	rsb	r7, r7, r0
  592c04:	e59f016c 	ldr	r0, [pc, #364]	; 592d78 <_ZN9Character20onAnimationPlayerEndEPS_N16AnimationManager4ClipE+0x1c4>
  592c08:	e08f0000 	add	r0, pc, r0
  592c0c:	eb0dc8bd 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  592c10:	e3a01000 	mov	r1, #0	; 0x0
  592c14:	e594044c 	ldr	r0, [r4, #1100]
  592c18:	ebfce0c9 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  592c1c:	e5903000 	ldr	r3, [r0]
  592c20:	e1a0e00f 	mov	lr, pc
  592c24:	e593f044 	ldr	pc, [r3, #68]
  592c28:	e5903000 	ldr	r3, [r0]
  592c2c:	e1a00003 	mov	r0, r3
  592c30:	e5933000 	ldr	r3, [r3]
  592c34:	e1a0e00f 	mov	lr, pc
  592c38:	e593f038 	ldr	pc, [r3, #56]
  592c3c:	ee067a90 	fmsr	s13, r7
  592c40:	eef87ae6 	fsitos	s15, s13
  592c44:	e1a01007 	mov	r1, r7
  592c48:	ee070a10 	fmsr	s14, r0
  592c4c:	eebd8ac7 	ftosizs	s16, s14
  592c50:	e59f0124 	ldr	r0, [pc, #292]	; 592d7c <_ZN9Character20onAnimationPlayerEndEPS_N16AnimationManager4ClipE+0x1c8>
  592c54:	e08f0000 	add	r0, pc, r0
  592c58:	eeb87ac8 	fsitos	s14, s16
  592c5c:	ee182a10 	fmrs	r2, s16
  592c60:	ee877a27 	fdivs	s14, s14, s15
  592c64:	eeb77ac7 	fcvtds	d7, s14
  592c68:	ed8d7b00 	vstr	d7, [sp]
  592c6c:	eb0dc8a5 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  592c70:	e5942ae8 	ldr	r2, [r4, #2792]
  592c74:	e5943aec 	ldr	r3, [r4, #2796]
  592c78:	e0827007 	add	r7, r2, r7
  592c7c:	ee182a10 	fmrs	r2, s16
  592c80:	e5847ae8 	str	r7, [r4, #2792]
  592c84:	e0833002 	add	r3, r3, r2
  592c88:	e5843aec 	str	r3, [r4, #2796]
  592c8c:	e5963000 	ldr	r3, [r6]
  592c90:	e7933005 	ldr	r3, [r3, r5]
  592c94:	e593301c 	ldr	r3, [r3, #28]
  592c98:	e1a00003 	mov	r0, r3
  592c9c:	e5933000 	ldr	r3, [r3]
  592ca0:	e1a0e00f 	mov	lr, pc
  592ca4:	e593f010 	ldr	pc, [r3, #16]
  592ca8:	e5941ad8 	ldr	r1, [r4, #2776]
  592cac:	e5942ad4 	ldr	r2, [r4, #2772]
  592cb0:	e5943ae0 	ldr	r3, [r4, #2784]
  592cb4:	e0621001 	rsb	r1, r2, r1
  592cb8:	e2833001 	add	r3, r3, #1	; 0x1
  592cbc:	e1530141 	cmp	r3, r1, asr #2
  592cc0:	e5840ae4 	str	r0, [r4, #2788]
  592cc4:	3a00001b 	bcc	592d38 <_ZN9Character20onAnimationPlayerEndEPS_N16AnimationManager4ClipE+0x184>
  592cc8:	e5941aec 	ldr	r1, [r4, #2796]
  592ccc:	ee061a90 	fmsr	s13, r1
  592cd0:	e5943ae8 	ldr	r3, [r4, #2792]
  592cd4:	eeb87a66 	fuitos	s14, s13
  592cd8:	ee063a90 	fmsr	s13, r3
  592cdc:	e59f009c 	ldr	r0, [pc, #156]	; 592d80 <_ZN9Character20onAnimationPlayerEndEPS_N16AnimationManager4ClipE+0x1cc>
  592ce0:	e1a02001 	mov	r2, r1
  592ce4:	e1a01003 	mov	r1, r3
  592ce8:	e08f0000 	add	r0, pc, r0
  592cec:	eef87a66 	fuitos	s15, s13
  592cf0:	ee877a27 	fdivs	s14, s14, s15
  592cf4:	eeb77ac7 	fcvtds	d7, s14
  592cf8:	ed8d7b00 	vstr	d7, [sp]
  592cfc:	eb0dc881 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  592d00:	e59fc07c 	ldr	ip, [pc, #124]	; 592d84 <_ZN9Character20onAnimationPlayerEndEPS_N16AnimationManager4ClipE+0x1d0>
  592d04:	e1a00004 	mov	r0, r4
  592d08:	e3a0104f 	mov	r1, #79	; 0x4f
  592d0c:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  592d10:	e79fc00c 	ldr	ip, [pc, ip]
  592d14:	e3a0307d 	mov	r3, #125	; 0x7d
  592d18:	e58dc038 	str	ip, [sp, #56]
  592d1c:	e3a0c000 	mov	ip, #0	; 0x0
  592d20:	e58dc03c 	str	ip, [sp, #60]
  592d24:	e28dd00c 	add	sp, sp, #12	; 0xc
  592d28:	ecbd8b02 	vldmia	sp!, {d8}
  592d2c:	e8bd40f0 	pop	{r4, r5, r6, r7, lr}
  592d30:	e28dd010 	add	sp, sp, #16	; 0x10
  592d34:	eaff9151 	b	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  592d38:	e5843ae0 	str	r3, [r4, #2784]
  592d3c:	e3a0c000 	mov	ip, #0	; 0x0
  592d40:	e7921103 	ldr	r1, [r2, r3, lsl #2]
  592d44:	e1a00004 	mov	r0, r4
  592d48:	e594352c 	ldr	r3, [r4, #1324]
  592d4c:	e5942524 	ldr	r2, [r4, #1316]
  592d50:	e58dc03c 	str	ip, [sp, #60]
  592d54:	e59fc02c 	ldr	ip, [pc, #44]	; 592d88 <_ZN9Character20onAnimationPlayerEndEPS_N16AnimationManager4ClipE+0x1d4>
  592d58:	e79fc00c 	ldr	ip, [pc, ip]
  592d5c:	e58dc038 	str	ip, [sp, #56]
  592d60:	e28dd00c 	add	sp, sp, #12	; 0xc
  592d64:	ecbd8b02 	vldmia	sp!, {d8}
  592d68:	e8bd40f0 	pop	{r4, r5, r6, r7, lr}
  592d6c:	e28dd010 	add	sp, sp, #16	; 0x10
  592d70:	eaff9142 	b	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  592d74:	008f70b8 	.word	0x008f70b8
  592d78:	0079aca0 	.word	0x0079aca0
  592d7c:	007bca38 	.word	0x007bca38
  592d80:	007bc9bc 	.word	0x007bc9bc
  592d84:	008f4ad4 	.word	0x008f4ad4
  592d88:	008f3224 	.word	0x008f3224

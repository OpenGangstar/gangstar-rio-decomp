/* _ZN12SoundManager6updateEd
 * SoundManager::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14675
 * Address: 0x00541ca0  Size: 0x1b8
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 14675
 * Status: analysis listing
 */

00541ca0 <_ZN12SoundManager6updateEd>:
  541ca0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  541ca4:	ed2d8b02 	vstmdb	sp!, {d8}
  541ca8:	e59f4190 	ldr	r4, [pc, #400]	; 541e40 <_ZN12SoundManager6updateEd+0x1a0>
  541cac:	ec432b18 	vmov	d8, r2, r3
  541cb0:	e59f318c 	ldr	r3, [pc, #396]	; 541e44 <_ZN12SoundManager6updateEd+0x1a4>
  541cb4:	e24dd034 	sub	sp, sp, #52	; 0x34
  541cb8:	e08f4004 	add	r4, pc, r4
  541cbc:	e1a05000 	mov	r5, r0
  541cc0:	e7943003 	ldr	r3, [r4, r3]
  541cc4:	e5933000 	ldr	r3, [r3]
  541cc8:	e3530000 	cmp	r3, #0	; 0x0
  541ccc:	1a000037 	bne	541db0 <_ZN12SoundManager6updateEd+0x110>
  541cd0:	e59f3170 	ldr	r3, [pc, #368]	; 541e48 <_ZN12SoundManager6updateEd+0x1a8>
  541cd4:	e7943003 	ldr	r3, [r4, r3]
  541cd8:	e5d33000 	ldrb	r3, [r3]
  541cdc:	e3530000 	cmp	r3, #0	; 0x0
  541ce0:	1a000035 	bne	541dbc <_ZN12SoundManager6updateEd+0x11c>
  541ce4:	e59530c4 	ldr	r3, [r5, #196]
  541ce8:	e3130002 	tst	r3, #2	; 0x2
  541cec:	0a00002f 	beq	541db0 <_ZN12SoundManager6updateEd+0x110>
  541cf0:	e59f3154 	ldr	r3, [pc, #340]	; 541e4c <_ZN12SoundManager6updateEd+0x1ac>
  541cf4:	e7946003 	ldr	r6, [r4, r3]
  541cf8:	e5d63000 	ldrb	r3, [r6]
  541cfc:	e3530000 	cmp	r3, #0	; 0x0
  541d00:	1a000035 	bne	541ddc <_ZN12SoundManager6updateEd+0x13c>
  541d04:	e3a03001 	mov	r3, #1	; 0x1
  541d08:	e5c5313d 	strb	r3, [r5, #317]
  541d0c:	e59f313c 	ldr	r3, [pc, #316]	; 541e50 <_ZN12SoundManager6updateEd+0x1b0>
  541d10:	e59f213c 	ldr	r2, [pc, #316]	; 541e54 <_ZN12SoundManager6updateEd+0x1b4>
  541d14:	e7943003 	ldr	r3, [r4, r3]
  541d18:	ed937a00 	flds	s14, [r3]
  541d1c:	eeb87bc7 	fsitod	d7, s14
  541d20:	e7940002 	ldr	r0, [r4, r2]
  541d24:	e5d01000 	ldrb	r1, [r0]
  541d28:	e3510000 	cmp	r1, #0	; 0x0
  541d2c:	13a0ce7d 	movne	ip, #2000	; 0x7d0
  541d30:	03a0cffa 	moveq	ip, #1000	; 0x3e8
  541d34:	ee378b08 	faddd	d8, d7, d8
  541d38:	eefd7bc8 	ftosizd	s15, d8
  541d3c:	ee172a90 	fmrs	r2, s15
  541d40:	e15c0002 	cmp	ip, r2
  541d44:	edc37a00 	fsts	s15, [r3]
  541d48:	aa000003 	bge	541d5c <_ZN12SoundManager6updateEd+0xbc>
  541d4c:	e3a02000 	mov	r2, #0	; 0x0
  541d50:	e3510000 	cmp	r1, #0	; 0x0
  541d54:	e5832000 	str	r2, [r3]
  541d58:	15c02000 	strbne	r2, [r0]
  541d5c:	e59530c4 	ldr	r3, [r5, #196]
  541d60:	e3130001 	tst	r3, #1	; 0x1
  541d64:	0a00000f 	beq	541da8 <_ZN12SoundManager6updateEd+0x108>
  541d68:	e31300a0 	tst	r3, #160	; 0xa0
  541d6c:	1a00000d 	bne	541da8 <_ZN12SoundManager6updateEd+0x108>
  541d70:	e2854098 	add	r4, r5, #152	; 0x98
  541d74:	e59500cc 	ldr	r0, [r5, #204]
  541d78:	e1a01004 	mov	r1, r4
  541d7c:	eb0f3d95 	bl	9113d8 <_ZN3vox9VoxEngine9IsPlayingERNS_13EmitterHandleE>
  541d80:	e2507000 	subs	r7, r0, #0	; 0x0
  541d84:	0a000019 	beq	541df0 <_ZN12SoundManager6updateEd+0x150>
  541d88:	e59500cc 	ldr	r0, [r5, #204]
  541d8c:	e1a01004 	mov	r1, r4
  541d90:	eb0f3da0 	bl	911418 <_ZN3vox9VoxEngine9GetStatusERNS_13EmitterHandleE>
  541d94:	e3500002 	cmp	r0, #2	; 0x2
  541d98:	1a000002 	bne	541da8 <_ZN12SoundManager6updateEd+0x108>
  541d9c:	e1a01004 	mov	r1, r4
  541da0:	e1a00005 	mov	r0, r5
  541da4:	ebfffd78 	bl	54138c <_ZN12SoundManager6resumeERN3vox13EmitterHandleE>
  541da8:	e3a03000 	mov	r3, #0	; 0x0
  541dac:	e5c5313d 	strb	r3, [r5, #317]
  541db0:	e28dd034 	add	sp, sp, #52	; 0x34
  541db4:	ecbd8b02 	vldmia	sp!, {d8}
  541db8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  541dbc:	e3a01000 	mov	r1, #0	; 0x0
  541dc0:	e59000cc 	ldr	r0, [r0, #204]
  541dc4:	e1a02001 	mov	r2, r1
  541dc8:	eb0f3d99 	bl	911434 <_ZN3vox9VoxEngine13SetMasterGainEff>
  541dcc:	e59530c4 	ldr	r3, [r5, #196]
  541dd0:	e3130002 	tst	r3, #2	; 0x2
  541dd4:	1affffc5 	bne	541cf0 <_ZN12SoundManager6updateEd+0x50>
  541dd8:	eafffff4 	b	541db0 <_ZN12SoundManager6updateEd+0x110>
  541ddc:	e1a00005 	mov	r0, r5
  541de0:	eb0006c2 	bl	5438f0 <_ZN12SoundManager16handleIpodChangeEv>
  541de4:	e3a03000 	mov	r3, #0	; 0x0
  541de8:	e5c63000 	strb	r3, [r6]
  541dec:	eaffffc4 	b	541d04 <_ZN12SoundManager6updateEd+0x64>
  541df0:	e5c5713d 	strb	r7, [r5, #317]
  541df4:	e28500ec 	add	r0, r5, #236	; 0xec
  541df8:	ebfff526 	bl	53f298 <_ZN22RadioStationController14getNextTrackIdEv>
  541dfc:	e28d6008 	add	r6, sp, #8	; 0x8
  541e00:	e1a03007 	mov	r3, r7
  541e04:	e1a01005 	mov	r1, r5
  541e08:	eddf7a0b 	flds	s15, [pc, #44]
  541e0c:	edcd7a00 	fsts	s15, [sp]
  541e10:	e1a02000 	mov	r2, r0
  541e14:	e1a00006 	mov	r0, r6
  541e18:	eb0031e3 	bl	54e5ac <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x210>
  541e1c:	e1a01006 	mov	r1, r6
  541e20:	e1a00004 	mov	r0, r4
  541e24:	eb0f5ad6 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  541e28:	e1a00006 	mov	r0, r6
  541e2c:	eb0f5a71 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  541e30:	e3a03001 	mov	r3, #1	; 0x1
  541e34:	e5c5313d 	strb	r3, [r5, #317]
  541e38:	eaffffda 	b	541da8 <_ZN12SoundManager6updateEd+0x108>
  541e3c:	00000000 	.word	0x00000000
  541e40:	009437ec 	.word	0x009437ec
  541e44:	000013a0 	.word	0x000013a0
  541e48:	0000205c 	.word	0x0000205c
  541e4c:	000016b0 	.word	0x000016b0
  541e50:	00003468 	.word	0x00003468
  541e54:	000042e8 	.word	0x000042e8

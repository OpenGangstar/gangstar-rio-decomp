/* _ZN9Character10debugGuardEv
 * Character::debugGuard()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19120
 * Address: 0x00590ac8  Size: 0x288
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 19120
 * Status: analysis listing
 */

00590ac8 <_ZN9Character10debugGuardEv>:
  590ac8:	e59f327c 	ldr	r3, [pc, #636]	; 590d4c <_ZN9Character10debugGuardEv+0x284>
  590acc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  590ad0:	ed2d8b0e 	vstmdb	sp!, {d8-d14}
  590ad4:	e79f6003 	ldr	r6, [pc, r3]
  590ad8:	e24dd038 	sub	sp, sp, #56	; 0x38
  590adc:	e3e05000 	mvn	r5, #0	; 0x0
  590ae0:	e5961000 	ldr	r1, [r6]
  590ae4:	e1a04000 	mov	r4, r0
  590ae8:	e5cd5034 	strb	r5, [sp, #52]
  590aec:	e5cd5035 	strb	r5, [sp, #53]
  590af0:	e5cd5036 	strb	r5, [sp, #54]
  590af4:	e5cd5037 	strb	r5, [sp, #55]
  590af8:	ebffb929 	bl	57efa4 <_ZN9Character15canDetectTargetEPS_>
  590afc:	e3500000 	cmp	r0, #0	; 0x0
  590b00:	1a00007f 	bne	590d04 <_ZN9Character10debugGuardEv+0x23c>
  590b04:	e28d5028 	add	r5, sp, #40	; 0x28
  590b08:	e1a01004 	mov	r1, r4
  590b0c:	e1a00005 	mov	r0, r5
  590b10:	e5943000 	ldr	r3, [r4]
  590b14:	e1a0e00f 	mov	lr, pc
  590b18:	e593f06c 	ldr	pc, [r3, #108]
  590b1c:	ed9d7a0c 	flds	s14, [sp, #48]
  590b20:	eddf7a88 	flds	s15, [pc, #544]
  590b24:	ee777a27 	fadds	s15, s14, s15
  590b28:	e5943000 	ldr	r3, [r4]
  590b2c:	e28d001c 	add	r0, sp, #28	; 0x1c
  590b30:	e1a01004 	mov	r1, r4
  590b34:	edcd7a0c 	fsts	s15, [sp, #48]
  590b38:	e1a0e00f 	mov	lr, pc
  590b3c:	e593f078 	ldr	pc, [r3, #120]
  590b40:	eddd8a0a 	flds	s17, [sp, #40]
  590b44:	eeb07a68 	fcpys	s14, s17
  590b48:	e2842e93 	add	r2, r4, #2352	; 0x930
  590b4c:	e2822008 	add	r2, r2, #8	; 0x8
  590b50:	ed9daa07 	flds	s20, [sp, #28]
  590b54:	edd27a00 	flds	s15, [r2]
  590b58:	ed9d8a0b 	flds	s16, [sp, #44]
  590b5c:	eddd9a08 	flds	s19, [sp, #32]
  590b60:	e5d436de 	ldrb	r3, [r4, #1758]
  590b64:	ee077a8a 	fmacs	s14, s15, s20
  590b68:	e2842d25 	add	r2, r4, #2368	; 0x940
  590b6c:	e3530000 	cmp	r3, #0	; 0x0
  590b70:	ed9d9a0c 	flds	s18, [sp, #48]
  590b74:	edd2aa00 	flds	s21, [r2]
  590b78:	eeb0aa47 	fcpys	s20, s14
  590b7c:	eeb07a48 	fcpys	s14, s16
  590b80:	ee077aa9 	fmacs	s14, s15, s19
  590b84:	eef09a47 	fcpys	s19, s14
  590b88:	0a00004a 	beq	590cb8 <_ZN9Character10debugGuardEv+0x1f0>
  590b8c:	eebfcb00 	fconstd	d12, #240
  590b90:	ed9fbb66 	vldr	d11, [pc, #408]	; 590d30 <_ZN9Character10debugGuardEv+0x268>
  590b94:	ed9fdb67 	vldr	d13, [pc, #412]	; 590d38 <_ZN9Character10debugGuardEv+0x270>
  590b98:	eeb0eb4c 	fcpyd	d14, d12
  590b9c:	ee797ac8 	fsubs	s15, s19, s16
  590ba0:	e28d8004 	add	r8, sp, #4	; 0x4
  590ba4:	e1a00005 	mov	r0, r5
  590ba8:	e1a01008 	mov	r1, r8
  590bac:	e59d2034 	ldr	r2, [sp, #52]
  590bb0:	ed8d9a03 	fsts	s18, [sp, #12]
  590bb4:	e28d6038 	add	r6, sp, #56	; 0x38
  590bb8:	e28d7010 	add	r7, sp, #16	; 0x10
  590bbc:	eeb7ebce 	fcvtsd	s28, d14
  590bc0:	eeb7dbcd 	fcvtsd	s26, d13
  590bc4:	ee2e7a27 	fmuls	s14, s28, s15
  590bc8:	ee6d7a27 	fmuls	s15, s26, s15
  590bcc:	ee7a6a68 	fsubs	s13, s20, s17
  590bd0:	ee0d7a26 	fmacs	s14, s26, s13
  590bd4:	ee5e7a26 	fmscs	s15, s28, s13
  590bd8:	ee388a07 	fadds	s16, s16, s14
  590bdc:	ee788aa7 	fadds	s17, s17, s15
  590be0:	ed8d8a02 	fsts	s16, [sp, #8]
  590be4:	edcd8a01 	fsts	s17, [sp, #4]
  590be8:	ebf88a05 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  590bec:	ed9d6a0b 	flds	s12, [sp, #44]
  590bf0:	ee799ac6 	fsubs	s19, s19, s12
  590bf4:	eddd6a0a 	flds	s13, [sp, #40]
  590bf8:	e5362004 	ldr	r2, [r6, #-4]!
  590bfc:	e1a01007 	mov	r1, r7
  590c00:	e1a00005 	mov	r0, r5
  590c04:	ed8d9a06 	fsts	s18, [sp, #24]
  590c08:	eeb7cbcc 	fcvtsd	s24, d12
  590c0c:	eeb7bbcb 	fcvtsd	s22, d11
  590c10:	ee2c7a29 	fmuls	s14, s24, s19
  590c14:	ee6b7a29 	fmuls	s15, s22, s19
  590c18:	ee3aaa66 	fsubs	s20, s20, s13
  590c1c:	ee0b7a0a 	fmacs	s14, s22, s20
  590c20:	ee5c7a0a 	fmscs	s15, s24, s20
  590c24:	ee367a07 	fadds	s14, s12, s14
  590c28:	ee767aa7 	fadds	s15, s13, s15
  590c2c:	ed8d7a05 	fsts	s14, [sp, #20]
  590c30:	edcd7a04 	fsts	s15, [sp, #16]
  590c34:	ebf889f2 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  590c38:	e1a00005 	mov	r0, r5
  590c3c:	e5941934 	ldr	r1, [r4, #2356]
  590c40:	e3a02f5a 	mov	r2, #360	; 0x168
  590c44:	e1a03006 	mov	r3, r6
  590c48:	ebf888bb 	bl	3b2f3c <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  590c4c:	e1a00005 	mov	r0, r5
  590c50:	e5941938 	ldr	r1, [r4, #2360]
  590c54:	e3a02f5a 	mov	r2, #360	; 0x168
  590c58:	e1a03006 	mov	r3, r6
  590c5c:	ebf888b6 	bl	3b2f3c <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  590c60:	e1a03006 	mov	r3, r6
  590c64:	e1a00005 	mov	r0, r5
  590c68:	e594193c 	ldr	r1, [r4, #2364]
  590c6c:	e3a02f5a 	mov	r2, #360	; 0x168
  590c70:	ebf888b1 	bl	3b2f3c <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  590c74:	e5943960 	ldr	r3, [r4, #2400]
  590c78:	e3530000 	cmp	r3, #0	; 0x0
  590c7c:	0a00000a 	beq	590cac <_ZN9Character10debugGuardEv+0x1e4>
  590c80:	e1a00007 	mov	r0, r7
  590c84:	e594143c 	ldr	r1, [r4, #1084]
  590c88:	eb041f14 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  590c8c:	e5943960 	ldr	r3, [r4, #2400]
  590c90:	e1a00008 	mov	r0, r8
  590c94:	e593143c 	ldr	r1, [r3, #1084]
  590c98:	eb041f10 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  590c9c:	e1a00007 	mov	r0, r7
  590ca0:	e1a01008 	mov	r1, r8
  590ca4:	e59d2034 	ldr	r2, [sp, #52]
  590ca8:	ebf889d5 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  590cac:	e28dd038 	add	sp, sp, #56	; 0x38
  590cb0:	ecbd8b0e 	vldmia	sp!, {d8-d14}
  590cb4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  590cb8:	eeb77aea 	fcvtds	d7, s21
  590cbc:	ed9fcb1f 	vldr	d12, [pc, #124]	; 590d40 <_ZN9Character10debugGuardEv+0x278>
  590cc0:	ee27bb0c 	fmuld	d11, d7, d12
  590cc4:	ec510b1b 	vmov	r0, r1, d11
  590cc8:	eef1aa6a 	fnegs	s21, s21
  590ccc:	ebf77ede 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  590cd0:	ec410b1e 	vmov	d14, r0, r1
  590cd4:	ec510b1b 	vmov	r0, r1, d11
  590cd8:	ebf77e87 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  590cdc:	eeb77aea 	fcvtds	d7, s21
  590ce0:	ee27bb0c 	fmuld	d11, d7, d12
  590ce4:	ec410b1d 	vmov	d13, r0, r1
  590ce8:	ec510b1b 	vmov	r0, r1, d11
  590cec:	ebf77ed6 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  590cf0:	ec410b1c 	vmov	d12, r0, r1
  590cf4:	ec510b1b 	vmov	r0, r1, d11
  590cf8:	ebf77e7f 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  590cfc:	ec410b1b 	vmov	d11, r0, r1
  590d00:	eaffffa5 	b	590b9c <_ZN9Character10debugGuardEv+0xd4>
  590d04:	e5961000 	ldr	r1, [r6]
  590d08:	e1a00004 	mov	r0, r4
  590d0c:	ebffb704 	bl	57e924 <_ZN9Character12canSeeTargetEP11LevelObject>
  590d10:	e3500000 	cmp	r0, #0	; 0x0
  590d14:	15cd5034 	strbne	r5, [sp, #52]
  590d18:	13a03000 	movne	r3, #0	; 0x0
  590d1c:	15cd5037 	strbne	r5, [sp, #55]
  590d20:	15cd3036 	strbne	r3, [sp, #54]
  590d24:	15cd3035 	strbne	r3, [sp, #53]
  590d28:	eaffff75 	b	590b04 <_ZN9Character10debugGuardEv+0x3c>
  590d2c:	e320f000 	nop	{0}
  590d30:	33145c07 	.word	0x33145c07
  590d34:	bca1a626 	.word	0xbca1a626
  590d38:	33145c07 	.word	0x33145c07
  590d3c:	3ca1a626 	.word	0x3ca1a626
  590d40:	a2529d39 	.word	0xa2529d39
  590d44:	3f91df46 	.word	0x3f91df46
  590d48:	42c80000 	.word	0x42c80000
  590d4c:	008f8118 	.word	0x008f8118

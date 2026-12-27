/* _ZNK12TargetMarker4drawEv
 * TargetMarker::draw() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16746
 * Address: 0x0043ba50  Size: 0x1b4
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:TargetMarker
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16746
 * Status: analysis listing
 */

0043ba50 <_ZNK12TargetMarker4drawEv>:
  43ba50:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  43ba54:	ed2d8b02 	vstmdb	sp!, {d8}
  43ba58:	e5d03010 	ldrb	r3, [r0, #16]
  43ba5c:	e24dd0a0 	sub	sp, sp, #160	; 0xa0
  43ba60:	e1a07000 	mov	r7, r0
  43ba64:	e3530000 	cmp	r3, #0	; 0x0
  43ba68:	0a000060 	beq	43bbf0 <_ZNK12TargetMarker4drawEv+0x1a0>
  43ba6c:	ebfd56d5 	bl	3915c8 <_Z14GetVideoDriverv>
  43ba70:	e8970003 	ldm	r7, {r0, r1}
  43ba74:	e28d6050 	add	r6, sp, #80	; 0x50
  43ba78:	eb06bddf 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  43ba7c:	e3a04000 	mov	r4, #0	; 0x0
  43ba80:	ed9f8a5d 	flds	s16, [pc, #372]
  43ba84:	e28d500c 	add	r5, sp, #12	; 0xc
  43ba88:	e1a03000 	mov	r3, r0
  43ba8c:	e5970000 	ldr	r0, [r7]
  43ba90:	e5d31015 	ldrb	r1, [r3, #21]
  43ba94:	e5d33014 	ldrb	r3, [r3, #20]
  43ba98:	e1831401 	orr	r1, r3, r1, lsl #8
  43ba9c:	e6bf1071 	sxth	r1, r1
  43baa0:	eb06bddc 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  43baa4:	e1a03000 	mov	r3, r0
  43baa8:	e5970000 	ldr	r0, [r7]
  43baac:	e5d31001 	ldrb	r1, [r3, #1]
  43bab0:	e5d33000 	ldrb	r3, [r3]
  43bab4:	e1831401 	orr	r1, r3, r1, lsl #8
  43bab8:	eb06bddb 	bl	5eb22c <_ZNK7ASprite9GetModuleEi>
  43babc:	e5979018 	ldr	r9, [r7, #24]
  43bac0:	e5cd4090 	strb	r4, [sp, #144]
  43bac4:	e597a014 	ldr	sl, [r7, #20]
  43bac8:	e1a08000 	mov	r8, r0
  43bacc:	e1a00006 	mov	r0, r6
  43bad0:	ebfee4ae 	bl	3f4d90 <_ZN6glitch4core8CMatrix4IfE12makeIdentityEv>
  43bad4:	e28d1094 	add	r1, sp, #148	; 0x94
  43bad8:	e1a00006 	mov	r0, r6
  43badc:	ed8d8a25 	fsts	s16, [sp, #148]
  43bae0:	edd77a02 	flds	s15, [r7, #8]
  43bae4:	ed8d8a26 	fsts	s16, [sp, #152]
  43bae8:	edcd7a27 	fsts	s15, [sp, #156]
  43baec:	eb005d07 	bl	452f10 <_ZN6glitch4core8CMatrix4IfE18setRotationRadiansERKNS0_8vector3dIfEE>
  43baf0:	e2693000 	rsb	r3, r9, #0	; 0x0
  43baf4:	ee073a10 	fmsr	s14, r3
  43baf8:	eeb87ac7 	fsitos	s14, s14
  43bafc:	eddd5a19 	flds	s11, [sp, #100]
  43bb00:	eddd7a1a 	flds	s15, [sp, #104]
  43bb04:	eddd6a18 	flds	s13, [sp, #96]
  43bb08:	e26a3000 	rsb	r3, sl, #0	; 0x0
  43bb0c:	ee063a10 	fmsr	s12, r3
  43bb10:	ee05aa10 	fmsr	s10, sl
  43bb14:	e59f30e4 	ldr	r3, [pc, #228]	; 43bc00 <_ZNK12TargetMarker4drawEv+0x1b0>
  43bb18:	e1a01006 	mov	r1, r6
  43bb1c:	e3a02041 	mov	r2, #65	; 0x41
  43bb20:	e79f6003 	ldr	r6, [pc, r3]
  43bb24:	e5cd4090 	strb	r4, [sp, #144]
  43bb28:	e1a00006 	mov	r0, r6
  43bb2c:	ee677a27 	fmuls	s15, s14, s15
  43bb30:	ee676a26 	fmuls	s13, s14, s13
  43bb34:	ee277a25 	fmuls	s14, s14, s11
  43bb38:	eddd5a16 	flds	s11, [sp, #88]
  43bb3c:	eeb86ac6 	fsitos	s12, s12
  43bb40:	ee467a25 	fmacs	s15, s12, s11
  43bb44:	eddd5a14 	flds	s11, [sp, #80]
  43bb48:	ee466a25 	fmacs	s13, s12, s11
  43bb4c:	eddd5a15 	flds	s11, [sp, #84]
  43bb50:	ee067a25 	fmacs	s14, s12, s11
  43bb54:	ed9d6a1c 	flds	s12, [sp, #112]
  43bb58:	ee466a08 	fmacs	s13, s12, s16
  43bb5c:	ed9d6a1d 	flds	s12, [sp, #116]
  43bb60:	ee067a08 	fmacs	s14, s12, s16
  43bb64:	ed9d6a1e 	flds	s12, [sp, #120]
  43bb68:	ee467a08 	fmacs	s15, s12, s16
  43bb6c:	eef85ac5 	fsitos	s11, s10
  43bb70:	ee059a10 	fmsr	s10, r9
  43bb74:	eeb86ac5 	fsitos	s12, s10
  43bb78:	ee756aa6 	fadds	s13, s11, s13
  43bb7c:	ee367a07 	fadds	s14, s12, s14
  43bb80:	edcd6a20 	fsts	s13, [sp, #128]
  43bb84:	ee378a88 	fadds	s16, s15, s16
  43bb88:	ed8d7a21 	fsts	s14, [sp, #132]
  43bb8c:	ed8d8a22 	fsts	s16, [sp, #136]
  43bb90:	ebfcd507 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  43bb94:	e5d81009 	ldrb	r1, [r8, #9]
  43bb98:	e5d80007 	ldrb	r0, [r8, #7]
  43bb9c:	e5d82006 	ldrb	r2, [r8, #6]
  43bba0:	e5d83008 	ldrb	r3, [r8, #8]
  43bba4:	e597e018 	ldr	lr, [r7, #24]
  43bba8:	e1822400 	orr	r2, r2, r0, lsl #8
  43bbac:	e597c014 	ldr	ip, [r7, #20]
  43bbb0:	e1833401 	orr	r3, r3, r1, lsl #8
  43bbb4:	e7ae20d2 	sbfx	r2, r2, #1, #15
  43bbb8:	e7ae30d3 	sbfx	r3, r3, #1, #15
  43bbbc:	e5971004 	ldr	r1, [r7, #4]
  43bbc0:	e062200c 	rsb	r2, r2, ip
  43bbc4:	e5970000 	ldr	r0, [r7]
  43bbc8:	e063300e 	rsb	r3, r3, lr
  43bbcc:	e58d4000 	str	r4, [sp]
  43bbd0:	eb06bf8b 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  43bbd4:	e1a00005 	mov	r0, r5
  43bbd8:	e5cd404c 	strb	r4, [sp, #76]
  43bbdc:	ebfee46b 	bl	3f4d90 <_ZN6glitch4core8CMatrix4IfE12makeIdentityEv>
  43bbe0:	e1a00006 	mov	r0, r6
  43bbe4:	e1a01005 	mov	r1, r5
  43bbe8:	e3a02041 	mov	r2, #65	; 0x41
  43bbec:	ebfcd4f0 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  43bbf0:	e28dd0a0 	add	sp, sp, #160	; 0xa0
  43bbf4:	ecbd8b02 	vldmia	sp!, {d8}
  43bbf8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  43bbfc:	00000000 	.word	0x00000000
  43bc00:	00a4af08 	.word	0x00a4af08

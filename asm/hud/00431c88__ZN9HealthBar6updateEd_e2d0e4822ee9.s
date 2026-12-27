/* _ZN9HealthBar6updateEd
 * HealthBar::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25391
 * Address: 0x00431c88  Size: 0x148
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HealthBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25391
 * Status: analysis listing
 */

00431c88 <_ZN9HealthBar6updateEd>:
  431c88:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  431c8c:	ed2d8b02 	vstmdb	sp!, {d8}
  431c90:	e1a09003 	mov	r9, r3
  431c94:	e59f3130 	ldr	r3, [pc, #304]	; 431dcc <_ZN9HealthBar6updateEd+0x144>
  431c98:	e1a04000 	mov	r4, r0
  431c9c:	e1a08002 	mov	r8, r2
  431ca0:	e79f3003 	ldr	r3, [pc, r3]
  431ca4:	e5936000 	ldr	r6, [r3]
  431ca8:	e3560000 	cmp	r6, #0	; 0x0
  431cac:	0a000043 	beq	431dc0 <_ZN9HealthBar6updateEd+0x138>
  431cb0:	e5963000 	ldr	r3, [r6]
  431cb4:	e1a00006 	mov	r0, r6
  431cb8:	e1a0e00f 	mov	lr, pc
  431cbc:	e593f094 	ldr	pc, [r3, #148]
  431cc0:	e5963000 	ldr	r3, [r6]
  431cc4:	eddf8a3f 	flds	s17, [pc, #252]
  431cc8:	ee080a10 	fmsr	s16, r0
  431ccc:	e1a00006 	mov	r0, r6
  431cd0:	e1a0e00f 	mov	lr, pc
  431cd4:	e593f090 	ldr	pc, [r3, #144]
  431cd8:	eeb88ac8 	fsitos	s16, s16
  431cdc:	e0800100 	add	r0, r0, r0, lsl #2
  431ce0:	e1a00080 	lsl	r0, r0, #1
  431ce4:	ee070a90 	fmsr	s15, r0
  431ce8:	eef87ae7 	fsitos	s15, s15
  431cec:	ee677aa8 	fmuls	s15, s15, s17
  431cf0:	eeb48ae7 	fcmpes	s16, s15
  431cf4:	eef1fa10 	fmstat
  431cf8:	9a00002b 	bls	431dac <_ZN9HealthBar6updateEd+0x124>
  431cfc:	e5963000 	ldr	r3, [r6]
  431d00:	e1a00006 	mov	r0, r6
  431d04:	e1a0e00f 	mov	lr, pc
  431d08:	e593f094 	ldr	pc, [r3, #148]
  431d0c:	e5963000 	ldr	r3, [r6]
  431d10:	ee080a10 	fmsr	s16, r0
  431d14:	e1a00006 	mov	r0, r6
  431d18:	e1a0e00f 	mov	lr, pc
  431d1c:	e593f090 	ldr	pc, [r3, #144]
  431d20:	e3a03032 	mov	r3, #50	; 0x32
  431d24:	eeb88ac8 	fsitos	s16, s16
  431d28:	e0030093 	mul	r3, r3, r0
  431d2c:	ee073a90 	fmsr	s15, r3
  431d30:	eef87ae7 	fsitos	s15, s15
  431d34:	ee677aa8 	fmuls	s15, s15, s17
  431d38:	eeb48ae7 	fcmpes	s16, s15
  431d3c:	eef1fa10 	fmstat
  431d40:	93a03080 	movls	r3, #128	; 0x80
  431d44:	83a03000 	movhi	r3, #0	; 0x0
  431d48:	e5843034 	str	r3, [r4, #52]
  431d4c:	e5963000 	ldr	r3, [r6]
  431d50:	e1a00006 	mov	r0, r6
  431d54:	e5945068 	ldr	r5, [r4, #104]
  431d58:	e1a0e00f 	mov	lr, pc
  431d5c:	e593f094 	ldr	pc, [r3, #148]
  431d60:	e5963000 	ldr	r3, [r6]
  431d64:	e1a07000 	mov	r7, r0
  431d68:	e1a00006 	mov	r0, r6
  431d6c:	e1a0e00f 	mov	lr, pc
  431d70:	e593f090 	ldr	pc, [r3, #144]
  431d74:	e1a01000 	mov	r1, r0
  431d78:	e0000795 	mul	r0, r5, r7
  431d7c:	ebfd3deb 	bl	381530 <__aeabi_idiv>
  431d80:	e5941068 	ldr	r1, [r4, #104]
  431d84:	e1a02008 	mov	r2, r8
  431d88:	e1a03009 	mov	r3, r9
  431d8c:	e0605005 	rsb	r5, r0, r5
  431d90:	e1a00004 	mov	r0, r4
  431d94:	e0651001 	rsb	r1, r5, r1
  431d98:	e5845080 	str	r5, [r4, #128]
  431d9c:	e5841088 	str	r1, [r4, #136]
  431da0:	ecbd8b02 	vldmia	sp!, {d8}
  431da4:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  431da8:	eaffe169 	b	42a354 <_ZN5Gauge6updateEd>
  431dac:	e1a00004 	mov	r0, r4
  431db0:	e3a010fa 	mov	r1, #250	; 0xfa
  431db4:	e3e02000 	mvn	r2, #0	; 0x0
  431db8:	ebffe296 	bl	42a818 <_ZN5Gauge12triggerFlashEii>
  431dbc:	eaffffe2 	b	431d4c <_ZN9HealthBar6updateEd+0xc4>
  431dc0:	ecbd8b02 	vldmia	sp!, {d8}
  431dc4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  431dc8:	3c23d70a 	.word	0x3c23d70a
  431dcc:	00a56f4c 	.word	0x00a56f4c

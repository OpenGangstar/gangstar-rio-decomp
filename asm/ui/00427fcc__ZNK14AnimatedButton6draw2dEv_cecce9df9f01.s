/* _ZNK14AnimatedButton6draw2dEv
 * AnimatedButton::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26177
 * Address: 0x00427fcc  Size: 0xdc
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatedButton; source candidate from embedded path
 * Source file candidate: AnimatedButton.cpp
 * Section: .text
 * Alias symbol indices: 26177
 * Status: analysis listing
 */

00427fcc <_ZNK14AnimatedButton6draw2dEv>:
  427fcc:	e92d4030 	push	{r4, r5, lr}
  427fd0:	ed2d8b02 	vstmdb	sp!, {d8}
  427fd4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  427fd8:	e5903000 	ldr	r3, [r0]
  427fdc:	e1a04000 	mov	r4, r0
  427fe0:	e1a0e00f 	mov	lr, pc
  427fe4:	e593f018 	ldr	pc, [r3, #24]
  427fe8:	e3500000 	cmp	r0, #0	; 0x0
  427fec:	1a000002 	bne	427ffc <_ZNK14AnimatedButton6draw2dEv+0x30>
  427ff0:	e28dd00c 	add	sp, sp, #12	; 0xc
  427ff4:	ecbd8b02 	vldmia	sp!, {d8}
  427ff8:	e8bd8030 	pop	{r4, r5, pc}
  427ffc:	e1a00004 	mov	r0, r4
  428000:	eb0029b2 	bl	4326d0 <_ZNK10HudElement8setAlphaEv>
  428004:	e59f2098 	ldr	r2, [pc, #152]	; 4280a4 <_ZNK14AnimatedButton6draw2dEv+0xd8>
  428008:	e3a03000 	mov	r3, #0	; 0x0
  42800c:	e58d3000 	str	r3, [sp]
  428010:	e79f5002 	ldr	r5, [pc, r2]
  428014:	e58d3004 	str	r3, [sp, #4]
  428018:	e5950000 	ldr	r0, [r5]
  42801c:	ebfdde5b 	bl	39f990 <_ZNK11Application16IsSecondScreenOnEv>
  428020:	e3500000 	cmp	r0, #0	; 0x0
  428024:	0eb78a00 	fconstseq	s16, #112
  428028:	0ef08a48 	fcpyseq	s17, s16
  42802c:	1a00000f 	bne	428070 <_ZNK14AnimatedButton6draw2dEv+0xa4>
  428030:	ed9d7a01 	flds	s14, [sp, #4]
  428034:	eddd7a00 	flds	s15, [sp]
  428038:	eeb87ac7 	fsitos	s14, s14
  42803c:	e594007c 	ldr	r0, [r4, #124]
  428040:	e3a03000 	mov	r3, #0	; 0x0
  428044:	eef87ae7 	fsitos	s15, s15
  428048:	ee676a08 	fmuls	s13, s14, s16
  42804c:	ee277aa8 	fmuls	s14, s15, s17
  428050:	ee161a90 	fmrs	r1, s13
  428054:	ee172a10 	fmrs	r2, s14
  428058:	eb06fcdb 	bl	5e73cc <_ZN10AnimObject11SetPositionEfff>
  42805c:	e594007c 	ldr	r0, [r4, #124]
  428060:	eb06fd2c 	bl	5e7518 <_ZN10AnimObject4DrawEv>
  428064:	e1a00004 	mov	r0, r4
  428068:	eb002a3d 	bl	432964 <_ZNK10HudElement10resetAlphaEv>
  42806c:	eaffffdf 	b	427ff0 <_ZNK14AnimatedButton6draw2dEv+0x24>
  428070:	ebfd8aa0 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  428074:	e1a03000 	mov	r3, r0
  428078:	e5950000 	ldr	r0, [r5]
  42807c:	edd38a0b 	flds	s17, [r3, #44]
  428080:	ed938a0a 	flds	s16, [r3, #40]
  428084:	ebfdde47 	bl	39f9a8 <_ZNK11Application25IsRenderingOnSecondScreenEv>
  428088:	e3500000 	cmp	r0, #0	; 0x0
  42808c:	0affffe7 	beq	428030 <_ZNK14AnimatedButton6draw2dEv+0x64>
  428090:	e5950000 	ldr	r0, [r5]
  428094:	e28d1004 	add	r1, sp, #4	; 0x4
  428098:	e1a0200d 	mov	r2, sp
  42809c:	ebfdde32 	bl	39f96c <_ZNK11Application23GetSecondScreenSafeAreaERiS0_>
  4280a0:	eaffffe2 	b	428030 <_ZNK14AnimatedButton6draw2dEv+0x64>
  4280a4:	00a61c74 	.word	0x00a61c74

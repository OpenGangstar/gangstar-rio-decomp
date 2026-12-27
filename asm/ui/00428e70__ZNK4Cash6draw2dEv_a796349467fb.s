/* _ZNK4Cash6draw2dEv
 * Cash::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8804
 * Address: 0x00428e70  Size: 0x1e8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Cash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8804
 * Status: analysis listing
 */

00428e70 <_ZNK4Cash6draw2dEv>:
  428e70:	e59f31d8 	ldr	r3, [pc, #472]	; 429050 <_ZNK4Cash6draw2dEv+0x1e0>
  428e74:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  428e78:	ed2d8b02 	vstmdb	sp!, {d8}
  428e7c:	e79f3003 	ldr	r3, [pc, r3]
  428e80:	e24dd018 	sub	sp, sp, #24	; 0x18
  428e84:	e1a04000 	mov	r4, r0
  428e88:	e5933000 	ldr	r3, [r3]
  428e8c:	e3530000 	cmp	r3, #0	; 0x0
  428e90:	0a00003f 	beq	428f94 <_ZNK4Cash6draw2dEv+0x124>
  428e94:	e5903024 	ldr	r3, [r0, #36]
  428e98:	e3130001 	tst	r3, #1	; 0x1
  428e9c:	0a00003c 	beq	428f94 <_ZNK4Cash6draw2dEv+0x124>
  428ea0:	eb00260a 	bl	4326d0 <_ZNK10HudElement8setAlphaEv>
  428ea4:	e59f21a8 	ldr	r2, [pc, #424]	; 429054 <_ZNK4Cash6draw2dEv+0x1e4>
  428ea8:	e3a03000 	mov	r3, #0	; 0x0
  428eac:	e58d3010 	str	r3, [sp, #16]
  428eb0:	e79f5002 	ldr	r5, [pc, r2]
  428eb4:	e58d3014 	str	r3, [sp, #20]
  428eb8:	e5950000 	ldr	r0, [r5]
  428ebc:	ebfddab3 	bl	39f990 <_ZNK11Application16IsSecondScreenOnEv>
  428ec0:	e3500000 	cmp	r0, #0	; 0x0
  428ec4:	0eb78a00 	fconstseq	s16, #112
  428ec8:	0ef08a48 	fcpyseq	s17, s16
  428ecc:	1a000052 	bne	42901c <_ZNK4Cash6draw2dEv+0x1ac>
  428ed0:	e59d3010 	ldr	r3, [sp, #16]
  428ed4:	e5941080 	ldr	r1, [r4, #128]
  428ed8:	e5942084 	ldr	r2, [r4, #132]
  428edc:	e0831001 	add	r1, r3, r1
  428ee0:	ee071a10 	fmsr	s14, r1
  428ee4:	e0832002 	add	r2, r3, r2
  428ee8:	eeb87ac7 	fsitos	s14, s14
  428eec:	ee072a90 	fmsr	s15, r2
  428ef0:	e5d46088 	ldrb	r6, [r4, #136]
  428ef4:	e3560000 	cmp	r6, #0	; 0x0
  428ef8:	eef87ae7 	fsitos	s15, s15
  428efc:	ee277a08 	fmuls	s14, s14, s16
  428f00:	ee687aa7 	fmuls	s15, s17, s15
  428f04:	eebd7ac7 	ftosizs	s14, s14
  428f08:	eefd7ae7 	ftosizs	s15, s15
  428f0c:	ee172a10 	fmrs	r2, s14
  428f10:	ed8d7a03 	fsts	s14, [sp, #12]
  428f14:	ee175a90 	fmrs	r5, s15
  428f18:	0a000020 	beq	428fa0 <_ZNK4Cash6draw2dEv+0x130>
  428f1c:	e5941078 	ldr	r1, [r4, #120]
  428f20:	e3710001 	cmn	r1, #1	; 0x1
  428f24:	0a000013 	beq	428f78 <_ZNK4Cash6draw2dEv+0x108>
  428f28:	ee173a90 	fmrs	r3, s15
  428f2c:	e594002c 	ldr	r0, [r4, #44]
  428f30:	e3a0c000 	mov	ip, #0	; 0x0
  428f34:	e58dc000 	str	ip, [sp]
  428f38:	eb070ab1 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  428f3c:	e5947078 	ldr	r7, [r4, #120]
  428f40:	e594602c 	ldr	r6, [r4, #44]
  428f44:	e1a01007 	mov	r1, r7
  428f48:	e1a00006 	mov	r0, r6
  428f4c:	eb07095c 	bl	5eb4c4 <_ZNK7ASprite20GetFrameBoundingRectEi>
  428f50:	e1a01007 	mov	r1, r7
  428f54:	e5907004 	ldr	r7, [r0, #4]
  428f58:	e1a00006 	mov	r0, r6
  428f5c:	eb070958 	bl	5eb4c4 <_ZNK7ASprite20GetFrameBoundingRectEi>
  428f60:	e59d300c 	ldr	r3, [sp, #12]
  428f64:	e0877003 	add	r7, r7, r3
  428f68:	e2877001 	add	r7, r7, #1	; 0x1
  428f6c:	e5903000 	ldr	r3, [r0]
  428f70:	e0637007 	rsb	r7, r3, r7
  428f74:	e58d700c 	str	r7, [sp, #12]
  428f78:	e1a00004 	mov	r0, r4
  428f7c:	e1a03005 	mov	r3, r5
  428f80:	e5941068 	ldr	r1, [r4, #104]
  428f84:	e28d200c 	add	r2, sp, #12	; 0xc
  428f88:	eb000032 	bl	429058 <_ZNK4Cash8drawCashEiRii>
  428f8c:	e1a00004 	mov	r0, r4
  428f90:	eb002673 	bl	432964 <_ZNK10HudElement10resetAlphaEv>
  428f94:	e28dd018 	add	sp, sp, #24	; 0x18
  428f98:	ecbd8b02 	vldmia	sp!, {d8}
  428f9c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  428fa0:	e1a00004 	mov	r0, r4
  428fa4:	e5941068 	ldr	r1, [r4, #104]
  428fa8:	e28d200c 	add	r2, sp, #12	; 0xc
  428fac:	ee173a90 	fmrs	r3, s15
  428fb0:	eb000028 	bl	429058 <_ZNK4Cash8drawCashEiRii>
  428fb4:	e5947078 	ldr	r7, [r4, #120]
  428fb8:	e3770001 	cmn	r7, #1	; 0x1
  428fbc:	0a000013 	beq	429010 <_ZNK4Cash6draw2dEv+0x1a0>
  428fc0:	e594802c 	ldr	r8, [r4, #44]
  428fc4:	e1a01007 	mov	r1, r7
  428fc8:	e1a00008 	mov	r0, r8
  428fcc:	eb07093c 	bl	5eb4c4 <_ZNK7ASprite20GetFrameBoundingRectEi>
  428fd0:	e1a01007 	mov	r1, r7
  428fd4:	e5907004 	ldr	r7, [r0, #4]
  428fd8:	e1a00008 	mov	r0, r8
  428fdc:	eb070938 	bl	5eb4c4 <_ZNK7ASprite20GetFrameBoundingRectEi>
  428fe0:	e59d200c 	ldr	r2, [sp, #12]
  428fe4:	e594e02c 	ldr	lr, [r4, #44]
  428fe8:	e1a03005 	mov	r3, r5
  428fec:	e2822001 	add	r2, r2, #1	; 0x1
  428ff0:	e5941078 	ldr	r1, [r4, #120]
  428ff4:	e590c000 	ldr	ip, [r0]
  428ff8:	e1a0000e 	mov	r0, lr
  428ffc:	e58d6000 	str	r6, [sp]
  429000:	e06c7007 	rsb	r7, ip, r7
  429004:	e0672002 	rsb	r2, r7, r2
  429008:	e58d200c 	str	r2, [sp, #12]
  42900c:	eb070a7c 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  429010:	e1a00004 	mov	r0, r4
  429014:	eb002652 	bl	432964 <_ZNK10HudElement10resetAlphaEv>
  429018:	eaffffdd 	b	428f94 <_ZNK4Cash6draw2dEv+0x124>
  42901c:	ebfd86b5 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  429020:	e1a03000 	mov	r3, r0
  429024:	e5950000 	ldr	r0, [r5]
  429028:	edd38a0b 	flds	s17, [r3, #44]
  42902c:	ed938a0a 	flds	s16, [r3, #40]
  429030:	ebfdda5c 	bl	39f9a8 <_ZNK11Application25IsRenderingOnSecondScreenEv>
  429034:	e3500000 	cmp	r0, #0	; 0x0
  429038:	0affffa4 	beq	428ed0 <_ZNK4Cash6draw2dEv+0x60>
  42903c:	e5950000 	ldr	r0, [r5]
  429040:	e28d1014 	add	r1, sp, #20	; 0x14
  429044:	e28d2010 	add	r2, sp, #16	; 0x10
  429048:	ebfdda47 	bl	39f96c <_ZNK11Application23GetSecondScreenSafeAreaERiS0_>
  42904c:	eaffff9f 	b	428ed0 <_ZNK4Cash6draw2dEv+0x60>
  429050:	00a5fd70 	.word	0x00a5fd70
  429054:	00a60dd4 	.word	0x00a60dd4

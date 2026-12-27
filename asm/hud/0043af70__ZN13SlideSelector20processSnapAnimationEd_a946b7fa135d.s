/* _ZN13SlideSelector20processSnapAnimationEd
 * SlideSelector::processSnapAnimation(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5315
 * Address: 0x0043af70  Size: 0xdc
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:SlideSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5315
 * Status: analysis listing
 */

0043af70 <_ZN13SlideSelector20processSnapAnimationEd>:
  43af70:	ed907b1e 	vldr	d7, [r0, #120]
  43af74:	ec432b14 	vmov	d4, r2, r3
  43af78:	ed9f6b30 	vldr	d6, [pc, #192]	; 43b040 <_ZN13SlideSelector20processSnapAnimationEd+0xd0>
  43af7c:	eeb57b40 	fcmpzd	d7
  43af80:	eef1fa10 	fmstat
  43af84:	0a000020 	beq	43b00c <_ZN13SlideSelector20processSnapAnimationEd+0x9c>
  43af88:	ed905b2a 	vldr	d5, [r0, #168]
  43af8c:	ee246b05 	fmuld	d6, d4, d5
  43af90:	eeb55bc0 	fcmpezd	d5
  43af94:	eeb76bc6 	fcvtsd	s12, d6
  43af98:	eef1fa10 	fmstat
  43af9c:	da000021 	ble	43b028 <_ZN13SlideSelector20processSnapAnimationEd+0xb8>
  43afa0:	eeb76ac6 	fcvtds	d6, s12
  43afa4:	ee375b06 	faddd	d5, d7, d6
  43afa8:	eeb55bc0 	fcmpezd	d5
  43afac:	eef1fa10 	fmstat
  43afb0:	da000002 	ble	43afc0 <_ZN13SlideSelector20processSnapAnimationEd+0x50>
  43afb4:	eeb76bc7 	fcvtsd	s12, d7
  43afb8:	eeb16a46 	fnegs	s12, s12
  43afbc:	eeb76ac6 	fcvtds	d6, s12
  43afc0:	ee367b07 	faddd	d7, d6, d7
  43afc4:	edd04a24 	flds	s9, [r0, #144]
  43afc8:	ed905b20 	vldr	d5, [r0, #128]
  43afcc:	eebd4bc7 	ftosizd	s8, d7
  43afd0:	ed807b1e 	vstr	d7, [r0, #120]
  43afd4:	ee143a10 	fmrs	r3, s8
  43afd8:	eef87ae4 	fsitos	s15, s9
  43afdc:	e3530000 	cmp	r3, #0	; 0x0
  43afe0:	b2633000 	rsblt	r3, r3, #0	; 0x0
  43afe4:	ee073a10 	fmsr	s14, r3
  43afe8:	eeb87ac7 	fsitos	s14, s14
  43afec:	ee877a27 	fdivs	s14, s14, s15
  43aff0:	eddf7a14 	flds	s15, [pc, #80]
  43aff4:	ee677a27 	fmuls	s15, s14, s15
  43aff8:	ee356b06 	faddd	d6, d5, d6
  43affc:	eefd7ae7 	ftosizs	s15, s15
  43b000:	ed806b20 	vstr	d6, [r0, #128]
  43b004:	edc07a25 	fsts	s15, [r0, #148]
  43b008:	e12fff1e 	bx	lr
  43b00c:	e5903068 	ldr	r3, [r0, #104]
  43b010:	e3a02000 	mov	r2, #0	; 0x0
  43b014:	ed806b22 	vstr	d6, [r0, #136]
  43b018:	ed806b1e 	vstr	d6, [r0, #120]
  43b01c:	e5c02098 	strb	r2, [r0, #152]
  43b020:	e580306c 	str	r3, [r0, #108]
  43b024:	e12fff1e 	bx	lr
  43b028:	eeb76ac6 	fcvtds	d6, s12
  43b02c:	ee375b06 	faddd	d5, d7, d6
  43b030:	eeb55bc0 	fcmpezd	d5
  43b034:	eef1fa10 	fmstat
  43b038:	4affffdd 	bmi	43afb4 <_ZN13SlideSelector20processSnapAnimationEd+0x44>
  43b03c:	eaffffdf 	b	43afc0 <_ZN13SlideSelector20processSnapAnimationEd+0x50>
  43b040:	00000000 	.word	0x00000000
  43b044:	00000000 	.word	0x00000000
  43b048:	437f0000 	.word	0x437f0000

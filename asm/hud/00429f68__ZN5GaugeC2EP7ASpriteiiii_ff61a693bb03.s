/* _ZN5GaugeC2EP7ASpriteiiii
 * Gauge::Gauge(ASprite*, int, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12121
 * Address: 0x00429f68  Size: 0x19c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Gauge
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12121
 * Status: analysis listing
 */

00429f68 <_ZN5GaugeC2EP7ASpriteiiii>:
  429f68:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  429f6c:	e1a04000 	mov	r4, r0
  429f70:	e1a07003 	mov	r7, r3
  429f74:	e59f5180 	ldr	r5, [pc, #384]	; 42a0fc <_ZN5GaugeC2EP7ASpriteiiii+0x194>
  429f78:	e3a03001 	mov	r3, #1	; 0x1
  429f7c:	e59d601c 	ldr	r6, [sp, #28]
  429f80:	eb0020a1 	bl	43220c <_ZN10HudElementC2EP7ASpriteib>
  429f84:	e59f0174 	ldr	r0, [pc, #372]	; 42a100 <_ZN5GaugeC2EP7ASpriteiiii+0x198>
  429f88:	e08f5005 	add	r5, pc, r5
  429f8c:	e58470b0 	str	r7, [r4, #176]
  429f90:	e59d2018 	ldr	r2, [sp, #24]
  429f94:	eddf7a57 	flds	s15, [pc, #348]
  429f98:	edc47a32 	fsts	s15, [r4, #200]
  429f9c:	edc47a2f 	fsts	s15, [r4, #188]
  429fa0:	edc47a30 	fsts	s15, [r4, #192]
  429fa4:	edc47a31 	fsts	s15, [r4, #196]
  429fa8:	ed9f7b50 	vldr	d7, [pc, #320]	; 42a0f0 <_ZN5GaugeC2EP7ASpriteiiii+0x188>
  429fac:	e3a03000 	mov	r3, #0	; 0x0
  429fb0:	e7950000 	ldr	r0, [r5, r0]
  429fb4:	e1a01007 	mov	r1, r7
  429fb8:	e58420b4 	str	r2, [r4, #180]
  429fbc:	e3e02000 	mvn	r2, #0	; 0x0
  429fc0:	e280c080 	add	ip, r0, #128	; 0x80
  429fc4:	e58420a8 	str	r2, [r4, #168]
  429fc8:	e5842078 	str	r2, [r4, #120]
  429fcc:	e584207c 	str	r2, [r4, #124]
  429fd0:	e5842088 	str	r2, [r4, #136]
  429fd4:	e584208c 	str	r2, [r4, #140]
  429fd8:	ed847b26 	vstr	d7, [r4, #152]
  429fdc:	e5843034 	str	r3, [r4, #52]
  429fe0:	e584c00c 	str	ip, [r4, #12]
  429fe4:	e280c008 	add	ip, r0, #8	; 0x8
  429fe8:	e5843070 	str	r3, [r4, #112]
  429fec:	e2800060 	add	r0, r0, #96	; 0x60
  429ff0:	e584c000 	str	ip, [r4]
  429ff4:	e5843074 	str	r3, [r4, #116]
  429ff8:	e5840004 	str	r0, [r4, #4]
  429ffc:	e3a000fa 	mov	r0, #250	; 0xfa
  42a000:	e5843080 	str	r3, [r4, #128]
  42a004:	e58400a4 	str	r0, [r4, #164]
  42a008:	e3010770 	movw	r0, #6000	; 0x1770
  42a00c:	e5843084 	str	r3, [r4, #132]
  42a010:	e5840038 	str	r0, [r4, #56]
  42a014:	e3a00ffa 	mov	r0, #1000	; 0x3e8
  42a018:	e5843090 	str	r3, [r4, #144]
  42a01c:	e584003c 	str	r0, [r4, #60]
  42a020:	e5c430a0 	strb	r3, [r4, #160]
  42a024:	e5c430a1 	strb	r3, [r4, #161]
  42a028:	e58460b8 	str	r6, [r4, #184]
  42a02c:	e594002c 	ldr	r0, [r4, #44]
  42a030:	eb070471 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  42a034:	e1a03000 	mov	r3, r0
  42a038:	e594002c 	ldr	r0, [r4, #44]
  42a03c:	e5d31015 	ldrb	r1, [r3, #21]
  42a040:	e5d33014 	ldrb	r3, [r3, #20]
  42a044:	e1831401 	orr	r1, r3, r1, lsl #8
  42a048:	e6bf1071 	sxth	r1, r1
  42a04c:	eb070471 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  42a050:	e1a05000 	mov	r5, r0
  42a054:	e594002c 	ldr	r0, [r4, #44]
  42a058:	e5d51001 	ldrb	r1, [r5, #1]
  42a05c:	e5d53000 	ldrb	r3, [r5]
  42a060:	e1831401 	orr	r1, r3, r1, lsl #8
  42a064:	eb070470 	bl	5eb22c <_ZNK7ASprite9GetModuleEi>
  42a068:	e3760001 	cmn	r6, #1	; 0x1
  42a06c:	e5d02007 	ldrb	r2, [r0, #7]
  42a070:	e5d03006 	ldrb	r3, [r0, #6]
  42a074:	e1833402 	orr	r3, r3, r2, lsl #8
  42a078:	e6bf3073 	sxth	r3, r3
  42a07c:	e5843068 	str	r3, [r4, #104]
  42a080:	e5d02009 	ldrb	r2, [r0, #9]
  42a084:	e5d03008 	ldrb	r3, [r0, #8]
  42a088:	e1833402 	orr	r3, r3, r2, lsl #8
  42a08c:	e6bf3073 	sxth	r3, r3
  42a090:	e584306c 	str	r3, [r4, #108]
  42a094:	0a000012 	beq	42a0e4 <_ZN5GaugeC2EP7ASpriteiiii+0x17c>
  42a098:	e1a02006 	mov	r2, r6
  42a09c:	e28410bc 	add	r1, r4, #188	; 0xbc
  42a0a0:	e1a00004 	mov	r0, r4
  42a0a4:	eb00210b 	bl	4324d8 <_ZNK10HudElement20calculateFrameRegionERN6glitch4core4rectIfEEi>
  42a0a8:	e5d51003 	ldrb	r1, [r5, #3]
  42a0ac:	e5d52002 	ldrb	r2, [r5, #2]
  42a0b0:	ed947a2f 	flds	s14, [r4, #188]
  42a0b4:	e5943068 	ldr	r3, [r4, #104]
  42a0b8:	e1822401 	orr	r2, r2, r1, lsl #8
  42a0bc:	e6bf2072 	sxth	r2, r2
  42a0c0:	ee072a90 	fmsr	s15, r2
  42a0c4:	eef87ae7 	fsitos	s15, s15
  42a0c8:	ee777a67 	fsubs	s15, s14, s15
  42a0cc:	eefd7ae7 	ftosizs	s15, s15
  42a0d0:	ee172a90 	fmrs	r2, s15
  42a0d4:	edc47a24 	fsts	s15, [r4, #144]
  42a0d8:	e0623003 	rsb	r3, r2, r3
  42a0dc:	e5843088 	str	r3, [r4, #136]
  42a0e0:	e5843068 	str	r3, [r4, #104]
  42a0e4:	e1a00004 	mov	r0, r4
  42a0e8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  42a0ec:	e320f000 	nop	{0}
  42a0f0:	00000000 	.word	0x00000000
  42a0f4:	00000000 	.word	0x00000000
  42a0f8:	00000000 	.word	0x00000000
  42a0fc:	00a5b51c 	.word	0x00a5b51c
  42a100:	00000b80 	.word	0x00000b80

/* _ZN5GaugeC1EP7ASpriteiiii
 * Gauge::Gauge(ASprite*, int, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30707
 * Address: 0x0042a108  Size: 0x19c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Gauge
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30707
 * Status: analysis listing
 */

0042a108 <_ZN5GaugeC1EP7ASpriteiiii>:
  42a108:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  42a10c:	e1a04000 	mov	r4, r0
  42a110:	e1a07003 	mov	r7, r3
  42a114:	e59f5180 	ldr	r5, [pc, #384]	; 42a29c <_ZN5GaugeC1EP7ASpriteiiii+0x194>
  42a118:	e3a03001 	mov	r3, #1	; 0x1
  42a11c:	e59d601c 	ldr	r6, [sp, #28]
  42a120:	eb002039 	bl	43220c <_ZN10HudElementC2EP7ASpriteib>
  42a124:	e59f0174 	ldr	r0, [pc, #372]	; 42a2a0 <_ZN5GaugeC1EP7ASpriteiiii+0x198>
  42a128:	e08f5005 	add	r5, pc, r5
  42a12c:	e58470b0 	str	r7, [r4, #176]
  42a130:	e59d2018 	ldr	r2, [sp, #24]
  42a134:	eddf7a57 	flds	s15, [pc, #348]
  42a138:	edc47a32 	fsts	s15, [r4, #200]
  42a13c:	edc47a2f 	fsts	s15, [r4, #188]
  42a140:	edc47a30 	fsts	s15, [r4, #192]
  42a144:	edc47a31 	fsts	s15, [r4, #196]
  42a148:	ed9f7b50 	vldr	d7, [pc, #320]	; 42a290 <_ZN5GaugeC1EP7ASpriteiiii+0x188>
  42a14c:	e3a03000 	mov	r3, #0	; 0x0
  42a150:	e7950000 	ldr	r0, [r5, r0]
  42a154:	e1a01007 	mov	r1, r7
  42a158:	e58420b4 	str	r2, [r4, #180]
  42a15c:	e3e02000 	mvn	r2, #0	; 0x0
  42a160:	e280c080 	add	ip, r0, #128	; 0x80
  42a164:	e58420a8 	str	r2, [r4, #168]
  42a168:	e5842078 	str	r2, [r4, #120]
  42a16c:	e584207c 	str	r2, [r4, #124]
  42a170:	e5842088 	str	r2, [r4, #136]
  42a174:	e584208c 	str	r2, [r4, #140]
  42a178:	ed847b26 	vstr	d7, [r4, #152]
  42a17c:	e5843034 	str	r3, [r4, #52]
  42a180:	e584c00c 	str	ip, [r4, #12]
  42a184:	e280c008 	add	ip, r0, #8	; 0x8
  42a188:	e5843070 	str	r3, [r4, #112]
  42a18c:	e2800060 	add	r0, r0, #96	; 0x60
  42a190:	e584c000 	str	ip, [r4]
  42a194:	e5843074 	str	r3, [r4, #116]
  42a198:	e5840004 	str	r0, [r4, #4]
  42a19c:	e3a000fa 	mov	r0, #250	; 0xfa
  42a1a0:	e5843080 	str	r3, [r4, #128]
  42a1a4:	e58400a4 	str	r0, [r4, #164]
  42a1a8:	e3010770 	movw	r0, #6000	; 0x1770
  42a1ac:	e5843084 	str	r3, [r4, #132]
  42a1b0:	e5840038 	str	r0, [r4, #56]
  42a1b4:	e3a00ffa 	mov	r0, #1000	; 0x3e8
  42a1b8:	e5843090 	str	r3, [r4, #144]
  42a1bc:	e584003c 	str	r0, [r4, #60]
  42a1c0:	e5c430a0 	strb	r3, [r4, #160]
  42a1c4:	e5c430a1 	strb	r3, [r4, #161]
  42a1c8:	e58460b8 	str	r6, [r4, #184]
  42a1cc:	e594002c 	ldr	r0, [r4, #44]
  42a1d0:	eb070409 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  42a1d4:	e1a03000 	mov	r3, r0
  42a1d8:	e594002c 	ldr	r0, [r4, #44]
  42a1dc:	e5d31015 	ldrb	r1, [r3, #21]
  42a1e0:	e5d33014 	ldrb	r3, [r3, #20]
  42a1e4:	e1831401 	orr	r1, r3, r1, lsl #8
  42a1e8:	e6bf1071 	sxth	r1, r1
  42a1ec:	eb070409 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  42a1f0:	e1a05000 	mov	r5, r0
  42a1f4:	e594002c 	ldr	r0, [r4, #44]
  42a1f8:	e5d51001 	ldrb	r1, [r5, #1]
  42a1fc:	e5d53000 	ldrb	r3, [r5]
  42a200:	e1831401 	orr	r1, r3, r1, lsl #8
  42a204:	eb070408 	bl	5eb22c <_ZNK7ASprite9GetModuleEi>
  42a208:	e3760001 	cmn	r6, #1	; 0x1
  42a20c:	e5d02007 	ldrb	r2, [r0, #7]
  42a210:	e5d03006 	ldrb	r3, [r0, #6]
  42a214:	e1833402 	orr	r3, r3, r2, lsl #8
  42a218:	e6bf3073 	sxth	r3, r3
  42a21c:	e5843068 	str	r3, [r4, #104]
  42a220:	e5d02009 	ldrb	r2, [r0, #9]
  42a224:	e5d03008 	ldrb	r3, [r0, #8]
  42a228:	e1833402 	orr	r3, r3, r2, lsl #8
  42a22c:	e6bf3073 	sxth	r3, r3
  42a230:	e584306c 	str	r3, [r4, #108]
  42a234:	0a000012 	beq	42a284 <_ZN5GaugeC1EP7ASpriteiiii+0x17c>
  42a238:	e1a02006 	mov	r2, r6
  42a23c:	e28410bc 	add	r1, r4, #188	; 0xbc
  42a240:	e1a00004 	mov	r0, r4
  42a244:	eb0020a3 	bl	4324d8 <_ZNK10HudElement20calculateFrameRegionERN6glitch4core4rectIfEEi>
  42a248:	e5d51003 	ldrb	r1, [r5, #3]
  42a24c:	e5d52002 	ldrb	r2, [r5, #2]
  42a250:	ed947a2f 	flds	s14, [r4, #188]
  42a254:	e5943068 	ldr	r3, [r4, #104]
  42a258:	e1822401 	orr	r2, r2, r1, lsl #8
  42a25c:	e6bf2072 	sxth	r2, r2
  42a260:	ee072a90 	fmsr	s15, r2
  42a264:	eef87ae7 	fsitos	s15, s15
  42a268:	ee777a67 	fsubs	s15, s14, s15
  42a26c:	eefd7ae7 	ftosizs	s15, s15
  42a270:	ee172a90 	fmrs	r2, s15
  42a274:	edc47a24 	fsts	s15, [r4, #144]
  42a278:	e0623003 	rsb	r3, r2, r3
  42a27c:	e5843088 	str	r3, [r4, #136]
  42a280:	e5843068 	str	r3, [r4, #104]
  42a284:	e1a00004 	mov	r0, r4
  42a288:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  42a28c:	e320f000 	nop	{0}
  42a290:	00000000 	.word	0x00000000
  42a294:	00000000 	.word	0x00000000
  42a298:	00000000 	.word	0x00000000
  42a29c:	00a5b37c 	.word	0x00a5b37c
  42a2a0:	00000b80 	.word	0x00000b80

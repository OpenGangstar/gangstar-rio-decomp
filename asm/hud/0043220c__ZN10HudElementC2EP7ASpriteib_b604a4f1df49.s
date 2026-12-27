/* _ZN10HudElementC2EP7ASpriteib
 * HudElement::HudElement(ASprite*, int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14771
 * Address: 0x0043220c  Size: 0x110
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14771
 * Status: analysis listing
 */

0043220c <_ZN10HudElementC2EP7ASpriteib>:
  43220c:	e59fc100 	ldr	ip, [pc, #256]	; 432314 <_ZN10HudElementC2EP7ASpriteib+0x108>
  432210:	e3530000 	cmp	r3, #0	; 0x0
  432214:	e59f30fc 	ldr	r3, [pc, #252]	; 432318 <_ZN10HudElementC2EP7ASpriteib+0x10c>
  432218:	eddf7a3c 	flds	s15, [pc, #240]
  43221c:	e08fc00c 	add	ip, pc, ip
  432220:	e92d4010 	push	{r4, lr}
  432224:	edc07a19 	fsts	s15, [r0, #100]
  432228:	e1a04000 	mov	r4, r0
  43222c:	e79c3003 	ldr	r3, [ip, r3]
  432230:	e580102c 	str	r1, [r0, #44]
  432234:	e3a01000 	mov	r1, #0	; 0x0
  432238:	e5801054 	str	r1, [r0, #84]
  43223c:	e2830080 	add	r0, r3, #128	; 0x80
  432240:	e5841008 	str	r1, [r4, #8]
  432244:	edc47a16 	fsts	s15, [r4, #88]
  432248:	e584000c 	str	r0, [r4, #12]
  43224c:	edc47a17 	fsts	s15, [r4, #92]
  432250:	e5c41010 	strb	r1, [r4, #16]
  432254:	edc47a18 	fsts	s15, [r4, #96]
  432258:	e5841014 	str	r1, [r4, #20]
  43225c:	e2830008 	add	r0, r3, #8	; 0x8
  432260:	e5841018 	str	r1, [r4, #24]
  432264:	e2833060 	add	r3, r3, #96	; 0x60
  432268:	e5840000 	str	r0, [r4]
  43226c:	e1a00004 	mov	r0, r4
  432270:	e5843004 	str	r3, [r4, #4]
  432274:	e3a03008 	mov	r3, #8	; 0x8
  432278:	e5c41028 	strb	r1, [r4, #40]
  43227c:	e5843024 	str	r3, [r4, #36]
  432280:	e3a03064 	mov	r3, #100	; 0x64
  432284:	e5842030 	str	r2, [r4, #48]
  432288:	e5843034 	str	r3, [r4, #52]
  43228c:	13a0300c 	movne	r3, #12	; 0xc
  432290:	e5841038 	str	r1, [r4, #56]
  432294:	e584103c 	str	r1, [r4, #60]
  432298:	e5841040 	str	r1, [r4, #64]
  43229c:	e1a01002 	mov	r1, r2
  4322a0:	15843024 	strne	r3, [r4, #36]
  4322a4:	eb000280 	bl	432cac <_ZN10HudElement8SetFrameEi>
  4322a8:	ed947a16 	flds	s14, [r4, #88]
  4322ac:	edd47a17 	flds	s15, [r4, #92]
  4322b0:	eebd7ac7 	ftosizs	s14, s14
  4322b4:	e5942054 	ldr	r2, [r4, #84]
  4322b8:	e3e03000 	mvn	r3, #0	; 0x0
  4322bc:	e1a00004 	mov	r0, r4
  4322c0:	e5c43052 	strb	r3, [r4, #82]
  4322c4:	e5c43044 	strb	r3, [r4, #68]
  4322c8:	e5c42053 	strb	r2, [r4, #83]
  4322cc:	e5c42047 	strb	r2, [r4, #71]
  4322d0:	e5c43045 	strb	r3, [r4, #69]
  4322d4:	eefd7ae7 	ftosizs	s15, s15
  4322d8:	ed847a07 	fsts	s14, [r4, #28]
  4322dc:	e5c43046 	strb	r3, [r4, #70]
  4322e0:	e5c4204b 	strb	r2, [r4, #75]
  4322e4:	e5c43048 	strb	r3, [r4, #72]
  4322e8:	e5c43049 	strb	r3, [r4, #73]
  4322ec:	e5c4304a 	strb	r3, [r4, #74]
  4322f0:	e5c4204f 	strb	r2, [r4, #79]
  4322f4:	edc47a08 	fsts	s15, [r4, #32]
  4322f8:	e5c4304c 	strb	r3, [r4, #76]
  4322fc:	e5c4304d 	strb	r3, [r4, #77]
  432300:	e5c4304e 	strb	r3, [r4, #78]
  432304:	e5c43050 	strb	r3, [r4, #80]
  432308:	e5c43051 	strb	r3, [r4, #81]
  43230c:	e8bd8010 	pop	{r4, pc}
  432310:	00000000 	.word	0x00000000
  432314:	00a53288 	.word	0x00a53288
  432318:	0000481c 	.word	0x0000481c

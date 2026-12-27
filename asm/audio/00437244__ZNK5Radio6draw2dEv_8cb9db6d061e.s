/* _ZNK5Radio6draw2dEv
 * Radio::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12853
 * Address: 0x00437244  Size: 0x25c
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:Radio
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12853
 * Status: analysis listing
 */

00437244 <_ZNK5Radio6draw2dEv>:
  437244:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  437248:	e5903024 	ldr	r3, [r0, #36]
  43724c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  437250:	e1a04000 	mov	r4, r0
  437254:	e3130001 	tst	r3, #1	; 0x1
  437258:	0a000055 	beq	4373b4 <_ZNK5Radio6draw2dEv+0x170>
  43725c:	edd07a43 	flds	s15, [r0, #268]
  437260:	eefd7ae7 	ftosizs	s15, s15
  437264:	e5903128 	ldr	r3, [r0, #296]
  437268:	ed907a42 	flds	s14, [r0, #264]
  43726c:	e3a02000 	mov	r2, #0	; 0x0
  437270:	e2633000 	rsb	r3, r3, #0	; 0x0
  437274:	ee176a90 	fmrs	r6, s15
  437278:	ee073a90 	fmsr	s15, r3
  43727c:	eef87ae7 	fsitos	s15, s15
  437280:	e590302c 	ldr	r3, [r0, #44]
  437284:	e583202c 	str	r2, [r3, #44]
  437288:	e5836034 	str	r6, [r3, #52]
  43728c:	ee377a67 	fsubs	s14, s14, s15
  437290:	eefd7ae7 	ftosizs	s15, s15
  437294:	eebd7ac7 	ftosizs	s14, s14
  437298:	edc37a0a 	fsts	s15, [r3, #40]
  43729c:	ed837a0c 	fsts	s14, [r3, #48]
  4372a0:	e59030c0 	ldr	r3, [r0, #192]
  4372a4:	e2132001 	ands	r2, r3, #1	; 0x1
  4372a8:	159070d0 	ldrne	r7, [r0, #208]
  4372ac:	059070cc 	ldreq	r7, [r0, #204]
  4372b0:	e3130010 	tst	r3, #16	; 0x10
  4372b4:	e5903128 	ldr	r3, [r0, #296]
  4372b8:	159080d4 	ldrne	r8, [r0, #212]
  4372bc:	059080d8 	ldreq	r8, [r0, #216]
  4372c0:	e3530000 	cmp	r3, #0	; 0x0
  4372c4:	1a000001 	bne	4372d0 <_ZNK5Radio6draw2dEv+0x8c>
  4372c8:	e3520000 	cmp	r2, #0	; 0x0
  4372cc:	0a000071 	beq	437498 <_ZNK5Radio6draw2dEv+0x254>
  4372d0:	e1a00004 	mov	r0, r4
  4372d4:	ebffecfd 	bl	4326d0 <_ZNK10HudElement8setAlphaEv>
  4372d8:	e3a0c000 	mov	ip, #0	; 0x0
  4372dc:	e594002c 	ldr	r0, [r4, #44]
  4372e0:	e1a0300c 	mov	r3, ip
  4372e4:	e5941030 	ldr	r1, [r4, #48]
  4372e8:	e5942128 	ldr	r2, [r4, #296]
  4372ec:	e58dc000 	str	ip, [sp]
  4372f0:	eb06d1c3 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  4372f4:	e59450c0 	ldr	r5, [r4, #192]
  4372f8:	e2155001 	ands	r5, r5, #1	; 0x1
  4372fc:	0a00002e 	beq	4373bc <_ZNK5Radio6draw2dEv+0x178>
  437300:	e1a00004 	mov	r0, r4
  437304:	ebffed96 	bl	432964 <_ZNK10HudElement10resetAlphaEv>
  437308:	e1a00004 	mov	r0, r4
  43730c:	e3a05000 	mov	r5, #0	; 0x0
  437310:	ebffecee 	bl	4326d0 <_ZNK10HudElement8setAlphaEv>
  437314:	e5941128 	ldr	r1, [r4, #296]
  437318:	e594312c 	ldr	r3, [r4, #300]
  43731c:	ed947a42 	flds	s14, [r4, #264]
  437320:	e2611000 	rsb	r1, r1, #0	; 0x0
  437324:	ee063a10 	fmsr	s12, r3
  437328:	e0631001 	rsb	r1, r3, r1
  43732c:	ee071a90 	fmsr	s15, r1
  437330:	eef87ae7 	fsitos	s15, s15
  437334:	e594202c 	ldr	r2, [r4, #44]
  437338:	e1a01007 	mov	r1, r7
  43733c:	e1a03005 	mov	r3, r5
  437340:	e5826034 	str	r6, [r2, #52]
  437344:	e582502c 	str	r5, [r2, #44]
  437348:	ee377a67 	fsubs	s14, s14, s15
  43734c:	eef86ac6 	fsitos	s13, s12
  437350:	ee377a26 	fadds	s14, s14, s13
  437354:	eefd7ae7 	ftosizs	s15, s15
  437358:	eebd7ac7 	ftosizs	s14, s14
  43735c:	edc27a0a 	fsts	s15, [r2, #40]
  437360:	ed827a0c 	fsts	s14, [r2, #48]
  437364:	e594002c 	ldr	r0, [r4, #44]
  437368:	e5942128 	ldr	r2, [r4, #296]
  43736c:	e58d5000 	str	r5, [sp]
  437370:	eb06d1a3 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  437374:	e594202c 	ldr	r2, [r4, #44]
  437378:	e3e00000 	mvn	r0, #0	; 0x0
  43737c:	e1a01008 	mov	r1, r8
  437380:	e1a03005 	mov	r3, r5
  437384:	e5825028 	str	r5, [r2, #40]
  437388:	e582502c 	str	r5, [r2, #44]
  43738c:	e5820034 	str	r0, [r2, #52]
  437390:	e5820030 	str	r0, [r2, #48]
  437394:	e594002c 	ldr	r0, [r4, #44]
  437398:	e5942128 	ldr	r2, [r4, #296]
  43739c:	e58d5000 	str	r5, [sp]
  4373a0:	eb06d197 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  4373a4:	e1a00004 	mov	r0, r4
  4373a8:	e28dd00c 	add	sp, sp, #12	; 0xc
  4373ac:	e8bd45f0 	pop	{r4, r5, r6, r7, r8, sl, lr}
  4373b0:	eaffed6b 	b	432964 <_ZNK10HudElement10resetAlphaEv>
  4373b4:	e28dd00c 	add	sp, sp, #12	; 0xc
  4373b8:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4373bc:	e59410c4 	ldr	r1, [r4, #196]
  4373c0:	e594002c 	ldr	r0, [r4, #44]
  4373c4:	eb06cf8c 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  4373c8:	e1a03000 	mov	r3, r0
  4373cc:	e594002c 	ldr	r0, [r4, #44]
  4373d0:	e5d31015 	ldrb	r1, [r3, #21]
  4373d4:	e5d33014 	ldrb	r3, [r3, #20]
  4373d8:	e1831401 	orr	r1, r3, r1, lsl #8
  4373dc:	e6bf1071 	sxth	r1, r1
  4373e0:	eb06cf8c 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  4373e4:	e594106c 	ldr	r1, [r4, #108]
  4373e8:	e1a0a000 	mov	sl, r0
  4373ec:	e594002c 	ldr	r0, [r4, #44]
  4373f0:	eb06cf81 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  4373f4:	e1a03000 	mov	r3, r0
  4373f8:	e594002c 	ldr	r0, [r4, #44]
  4373fc:	e5d31015 	ldrb	r1, [r3, #21]
  437400:	e5d33014 	ldrb	r3, [r3, #20]
  437404:	e1831401 	orr	r1, r3, r1, lsl #8
  437408:	e6bf1071 	sxth	r1, r1
  43740c:	eb06cf81 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  437410:	e5da1003 	ldrb	r1, [sl, #3]
  437414:	e5da3002 	ldrb	r3, [sl, #2]
  437418:	ed947a42 	flds	s14, [r4, #264]
  43741c:	e1a02005 	mov	r2, r5
  437420:	e1831401 	orr	r1, r3, r1, lsl #8
  437424:	e594302c 	ldr	r3, [r4, #44]
  437428:	e6bf1071 	sxth	r1, r1
  43742c:	e5d0c003 	ldrb	ip, [r0, #3]
  437430:	e5d00002 	ldrb	r0, [r0, #2]
  437434:	e180c40c 	orr	ip, r0, ip, lsl #8
  437438:	e5940128 	ldr	r0, [r4, #296]
  43743c:	e5836034 	str	r6, [r3, #52]
  437440:	e6bfc07c 	sxth	ip, ip
  437444:	e2600000 	rsb	r0, r0, #0	; 0x0
  437448:	e061100c 	rsb	r1, r1, ip
  43744c:	ee061a10 	fmsr	s12, r1
  437450:	e0610000 	rsb	r0, r1, r0
  437454:	ee070a90 	fmsr	s15, r0
  437458:	eef87ae7 	fsitos	s15, s15
  43745c:	e583502c 	str	r5, [r3, #44]
  437460:	ee377a67 	fsubs	s14, s14, s15
  437464:	eef86ac6 	fsitos	s13, s12
  437468:	ee377a26 	fadds	s14, s14, s13
  43746c:	eefd7ae7 	ftosizs	s15, s15
  437470:	eebd7ac7 	ftosizs	s14, s14
  437474:	edc37a0a 	fsts	s15, [r3, #40]
  437478:	ed837a0c 	fsts	s14, [r3, #48]
  43747c:	e594002c 	ldr	r0, [r4, #44]
  437480:	e594106c 	ldr	r1, [r4, #108]
  437484:	e5943128 	ldr	r3, [r4, #296]
  437488:	e58d5000 	str	r5, [sp]
  43748c:	e58d5004 	str	r5, [sp, #4]
  437490:	eb06d17a 	bl	5eba80 <_ZNK7ASprite12PaintFModuleEiiiii>
  437494:	eaffff99 	b	437300 <_ZNK5Radio6draw2dEv+0xbc>
  437498:	eb000c69 	bl	43a644 <_ZNK13SlideSelector6draw2dEv>
  43749c:	eaffff99 	b	437308 <_ZNK5Radio6draw2dEv+0xc4>

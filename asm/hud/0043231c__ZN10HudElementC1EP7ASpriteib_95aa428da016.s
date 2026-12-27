/* _ZN10HudElementC1EP7ASpriteib
 * HudElement::HudElement(ASprite*, int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29832
 * Address: 0x0043231c  Size: 0x110
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29832
 * Status: analysis listing
 */

0043231c <_ZN10HudElementC1EP7ASpriteib>:
  43231c:	e59fc100 	ldr	ip, [pc, #256]	; 432424 <_ZN10HudElementC1EP7ASpriteib+0x108>
  432320:	e3530000 	cmp	r3, #0	; 0x0
  432324:	e59f30fc 	ldr	r3, [pc, #252]	; 432428 <_ZN10HudElementC1EP7ASpriteib+0x10c>
  432328:	eddf7a3c 	flds	s15, [pc, #240]
  43232c:	e08fc00c 	add	ip, pc, ip
  432330:	e92d4010 	push	{r4, lr}
  432334:	edc07a19 	fsts	s15, [r0, #100]
  432338:	e1a04000 	mov	r4, r0
  43233c:	e79c3003 	ldr	r3, [ip, r3]
  432340:	e580102c 	str	r1, [r0, #44]
  432344:	e3a01000 	mov	r1, #0	; 0x0
  432348:	e5801054 	str	r1, [r0, #84]
  43234c:	e2830080 	add	r0, r3, #128	; 0x80
  432350:	e5841008 	str	r1, [r4, #8]
  432354:	edc47a16 	fsts	s15, [r4, #88]
  432358:	e584000c 	str	r0, [r4, #12]
  43235c:	edc47a17 	fsts	s15, [r4, #92]
  432360:	e5c41010 	strb	r1, [r4, #16]
  432364:	edc47a18 	fsts	s15, [r4, #96]
  432368:	e5841014 	str	r1, [r4, #20]
  43236c:	e2830008 	add	r0, r3, #8	; 0x8
  432370:	e5841018 	str	r1, [r4, #24]
  432374:	e2833060 	add	r3, r3, #96	; 0x60
  432378:	e5840000 	str	r0, [r4]
  43237c:	e1a00004 	mov	r0, r4
  432380:	e5843004 	str	r3, [r4, #4]
  432384:	e3a03008 	mov	r3, #8	; 0x8
  432388:	e5c41028 	strb	r1, [r4, #40]
  43238c:	e5843024 	str	r3, [r4, #36]
  432390:	e3a03064 	mov	r3, #100	; 0x64
  432394:	e5842030 	str	r2, [r4, #48]
  432398:	e5843034 	str	r3, [r4, #52]
  43239c:	13a0300c 	movne	r3, #12	; 0xc
  4323a0:	e5841038 	str	r1, [r4, #56]
  4323a4:	e584103c 	str	r1, [r4, #60]
  4323a8:	e5841040 	str	r1, [r4, #64]
  4323ac:	e1a01002 	mov	r1, r2
  4323b0:	15843024 	strne	r3, [r4, #36]
  4323b4:	eb00023c 	bl	432cac <_ZN10HudElement8SetFrameEi>
  4323b8:	ed947a16 	flds	s14, [r4, #88]
  4323bc:	edd47a17 	flds	s15, [r4, #92]
  4323c0:	eebd7ac7 	ftosizs	s14, s14
  4323c4:	e5942054 	ldr	r2, [r4, #84]
  4323c8:	e3e03000 	mvn	r3, #0	; 0x0
  4323cc:	e1a00004 	mov	r0, r4
  4323d0:	e5c43052 	strb	r3, [r4, #82]
  4323d4:	e5c43044 	strb	r3, [r4, #68]
  4323d8:	e5c42053 	strb	r2, [r4, #83]
  4323dc:	e5c42047 	strb	r2, [r4, #71]
  4323e0:	e5c43045 	strb	r3, [r4, #69]
  4323e4:	eefd7ae7 	ftosizs	s15, s15
  4323e8:	ed847a07 	fsts	s14, [r4, #28]
  4323ec:	e5c43046 	strb	r3, [r4, #70]
  4323f0:	e5c4204b 	strb	r2, [r4, #75]
  4323f4:	e5c43048 	strb	r3, [r4, #72]
  4323f8:	e5c43049 	strb	r3, [r4, #73]
  4323fc:	e5c4304a 	strb	r3, [r4, #74]
  432400:	e5c4204f 	strb	r2, [r4, #79]
  432404:	edc47a08 	fsts	s15, [r4, #32]
  432408:	e5c4304c 	strb	r3, [r4, #76]
  43240c:	e5c4304d 	strb	r3, [r4, #77]
  432410:	e5c4304e 	strb	r3, [r4, #78]
  432414:	e5c43050 	strb	r3, [r4, #80]
  432418:	e5c43051 	strb	r3, [r4, #81]
  43241c:	e8bd8010 	pop	{r4, pc}
  432420:	00000000 	.word	0x00000000
  432424:	00a53178 	.word	0x00a53178
  432428:	0000481c 	.word	0x0000481c

/* _ZN13SlideSelectorC1EP7ASpriteiii
 * SlideSelector::SlideSelector(ASprite*, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9347
 * Address: 0x0043a4e8  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:SlideSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9347
 * Status: analysis listing
 */

0043a4e8 <_ZN13SlideSelectorC1EP7ASpriteiii>:
  43a4e8:	e92d4070 	push	{r4, r5, r6, lr}
  43a4ec:	e1a04000 	mov	r4, r0
  43a4f0:	e1a06003 	mov	r6, r3
  43a4f4:	e3a03001 	mov	r3, #1	; 0x1
  43a4f8:	ebffdf43 	bl	43220c <_ZN10HudElementC2EP7ASpriteib>
  43a4fc:	e5846070 	str	r6, [r4, #112]
  43a500:	e59d2010 	ldr	r2, [sp, #16]
  43a504:	eddf7a1d 	flds	s15, [pc, #116]
  43a508:	e59f5074 	ldr	r5, [pc, #116]	; 43a584 <_ZN13SlideSelectorC1EP7ASpriteiii+0x9c>
  43a50c:	edc47a2f 	fsts	s15, [r4, #188]
  43a510:	edc47a2c 	fsts	s15, [r4, #176]
  43a514:	edc47a2d 	fsts	s15, [r4, #180]
  43a518:	edc47a2e 	fsts	s15, [r4, #184]
  43a51c:	ed9f7b13 	vldr	d7, [pc, #76]	; 43a570 <_ZN13SlideSelectorC1EP7ASpriteiii+0x88>
  43a520:	e59f3060 	ldr	r3, [pc, #96]	; 43a588 <_ZN13SlideSelectorC1EP7ASpriteiii+0xa0>
  43a524:	e08f5005 	add	r5, pc, r5
  43a528:	e584209c 	str	r2, [r4, #156]
  43a52c:	e1a00004 	mov	r0, r4
  43a530:	ed847b22 	vstr	d7, [r4, #136]
  43a534:	ed847b1e 	vstr	d7, [r4, #120]
  43a538:	ed847b20 	vstr	d7, [r4, #128]
  43a53c:	ed9f7b0d 	vldr	d7, [pc, #52]	; 43a578 <_ZN13SlideSelectorC1EP7ASpriteiii+0x90>
  43a540:	e7953003 	ldr	r3, [r5, r3]
  43a544:	e5846068 	str	r6, [r4, #104]
  43a548:	e283208c 	add	r2, r3, #140	; 0x8c
  43a54c:	e584606c 	str	r6, [r4, #108]
  43a550:	e584200c 	str	r2, [r4, #12]
  43a554:	e2832008 	add	r2, r3, #8	; 0x8
  43a558:	ed847b28 	vstr	d7, [r4, #160]
  43a55c:	e283306c 	add	r3, r3, #108	; 0x6c
  43a560:	e884000c 	stm	r4, {r2, r3}
  43a564:	e3a03000 	mov	r3, #0	; 0x0
  43a568:	e5c43098 	strb	r3, [r4, #152]
  43a56c:	e8bd8070 	pop	{r4, r5, r6, pc}
  43a570:	00000000 	.word	0x00000000
  43a574:	00000000 	.word	0x00000000
  43a578:	00000000 	.word	0x00000000
  43a57c:	40590000 	.word	0x40590000
  43a580:	00000000 	.word	0x00000000
  43a584:	00a4af80 	.word	0x00a4af80
  43a588:	000021f4 	.word	0x000021f4

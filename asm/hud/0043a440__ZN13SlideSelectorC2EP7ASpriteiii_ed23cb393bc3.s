/* _ZN13SlideSelectorC2EP7ASpriteiii
 * SlideSelector::SlideSelector(ASprite*, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34310
 * Address: 0x0043a440  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:SlideSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34310
 * Status: analysis listing
 */

0043a440 <_ZN13SlideSelectorC2EP7ASpriteiii>:
  43a440:	e92d4070 	push	{r4, r5, r6, lr}
  43a444:	e1a04000 	mov	r4, r0
  43a448:	e1a06003 	mov	r6, r3
  43a44c:	e3a03001 	mov	r3, #1	; 0x1
  43a450:	ebffdf6d 	bl	43220c <_ZN10HudElementC2EP7ASpriteib>
  43a454:	e5846070 	str	r6, [r4, #112]
  43a458:	e59d2010 	ldr	r2, [sp, #16]
  43a45c:	eddf7a1d 	flds	s15, [pc, #116]
  43a460:	e59f5074 	ldr	r5, [pc, #116]	; 43a4dc <_ZN13SlideSelectorC2EP7ASpriteiii+0x9c>
  43a464:	edc47a2f 	fsts	s15, [r4, #188]
  43a468:	edc47a2c 	fsts	s15, [r4, #176]
  43a46c:	edc47a2d 	fsts	s15, [r4, #180]
  43a470:	edc47a2e 	fsts	s15, [r4, #184]
  43a474:	ed9f7b13 	vldr	d7, [pc, #76]	; 43a4c8 <_ZN13SlideSelectorC2EP7ASpriteiii+0x88>
  43a478:	e59f3060 	ldr	r3, [pc, #96]	; 43a4e0 <_ZN13SlideSelectorC2EP7ASpriteiii+0xa0>
  43a47c:	e08f5005 	add	r5, pc, r5
  43a480:	e584209c 	str	r2, [r4, #156]
  43a484:	e1a00004 	mov	r0, r4
  43a488:	ed847b22 	vstr	d7, [r4, #136]
  43a48c:	ed847b1e 	vstr	d7, [r4, #120]
  43a490:	ed847b20 	vstr	d7, [r4, #128]
  43a494:	ed9f7b0d 	vldr	d7, [pc, #52]	; 43a4d0 <_ZN13SlideSelectorC2EP7ASpriteiii+0x90>
  43a498:	e7953003 	ldr	r3, [r5, r3]
  43a49c:	e5846068 	str	r6, [r4, #104]
  43a4a0:	e283208c 	add	r2, r3, #140	; 0x8c
  43a4a4:	e584606c 	str	r6, [r4, #108]
  43a4a8:	e584200c 	str	r2, [r4, #12]
  43a4ac:	e2832008 	add	r2, r3, #8	; 0x8
  43a4b0:	ed847b28 	vstr	d7, [r4, #160]
  43a4b4:	e283306c 	add	r3, r3, #108	; 0x6c
  43a4b8:	e884000c 	stm	r4, {r2, r3}
  43a4bc:	e3a03000 	mov	r3, #0	; 0x0
  43a4c0:	e5c43098 	strb	r3, [r4, #152]
  43a4c4:	e8bd8070 	pop	{r4, r5, r6, pc}
  43a4c8:	00000000 	.word	0x00000000
  43a4cc:	00000000 	.word	0x00000000
  43a4d0:	00000000 	.word	0x00000000
  43a4d4:	40590000 	.word	0x40590000
  43a4d8:	00000000 	.word	0x00000000
  43a4dc:	00a4b028 	.word	0x00a4b028
  43a4e0:	000021f4 	.word	0x000021f4

/* _ZN11AnalogStickC2EP7ASpriteii
 * AnalogStick::AnalogStick(ASprite*, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 806
 * Address: 0x004273ec  Size: 0xe8
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AnalogStick
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 806
 * Status: analysis listing
 */

004273ec <_ZN11AnalogStickC2EP7ASpriteii>:
  4273ec:	e92d4070 	push	{r4, r5, r6, lr}
  4273f0:	e1a06003 	mov	r6, r3
  4273f4:	e24dd010 	sub	sp, sp, #16	; 0x10
  4273f8:	e3a03001 	mov	r3, #1	; 0x1
  4273fc:	e59f50c8 	ldr	r5, [pc, #200]	; 4274cc <_ZN11AnalogStickC2EP7ASpriteii+0xe0>
  427400:	e1a04000 	mov	r4, r0
  427404:	eb002b80 	bl	43220c <_ZN10HudElementC2EP7ASpriteib>
  427408:	e59f30c0 	ldr	r3, [pc, #192]	; 4274d0 <_ZN11AnalogStickC2EP7ASpriteii+0xe4>
  42740c:	e08f5005 	add	r5, pc, r5
  427410:	eddf7a2c 	flds	s15, [pc, #176]
  427414:	e5846098 	str	r6, [r4, #152]
  427418:	edc47a1c 	fsts	s15, [r4, #112]
  42741c:	e7953003 	ldr	r3, [r5, r3]
  427420:	edc47a1e 	fsts	s15, [r4, #120]
  427424:	edc47a1f 	fsts	s15, [r4, #124]
  427428:	edc47a20 	fsts	s15, [r4, #128]
  42742c:	edc47a21 	fsts	s15, [r4, #132]
  427430:	edc47a22 	fsts	s15, [r4, #136]
  427434:	edc47a23 	fsts	s15, [r4, #140]
  427438:	edc47a24 	fsts	s15, [r4, #144]
  42743c:	e2831080 	add	r1, r3, #128	; 0x80
  427440:	e1a00004 	mov	r0, r4
  427444:	e584100c 	str	r1, [r4, #12]
  427448:	e1a02006 	mov	r2, r6
  42744c:	e2831008 	add	r1, r3, #8	; 0x8
  427450:	e2833060 	add	r3, r3, #96	; 0x60
  427454:	e5841000 	str	r1, [r4]
  427458:	e1a0100d 	mov	r1, sp
  42745c:	e5843004 	str	r3, [r4, #4]
  427460:	e3a03000 	mov	r3, #0	; 0x0
  427464:	e5c43075 	strb	r3, [r4, #117]
  427468:	e5c43074 	strb	r3, [r4, #116]
  42746c:	e3a03002 	mov	r3, #2	; 0x2
  427470:	e5843094 	str	r3, [r4, #148]
  427474:	edcd7a03 	fsts	s15, [sp, #12]
  427478:	edcd7a00 	fsts	s15, [sp]
  42747c:	edcd7a01 	fsts	s15, [sp, #4]
  427480:	edcd7a02 	fsts	s15, [sp, #8]
  427484:	eb002c13 	bl	4324d8 <_ZNK10HudElement20calculateFrameRegionERN6glitch4core4rectIfEEi>
  427488:	eddd6a02 	flds	s13, [sp, #8]
  42748c:	eddd7a00 	flds	s15, [sp]
  427490:	eeb67a00 	fconsts	s14, #96
  427494:	ed9d6a03 	flds	s12, [sp, #12]
  427498:	e1a00004 	mov	r0, r4
  42749c:	ee767ae7 	fsubs	s15, s13, s15
  4274a0:	eddd6a01 	flds	s13, [sp, #4]
  4274a4:	ee766a66 	fsubs	s13, s12, s13
  4274a8:	ee677a87 	fmuls	s15, s15, s14
  4274ac:	ee267a87 	fmuls	s14, s13, s14
  4274b0:	edc47a21 	fsts	s15, [r4, #132]
  4274b4:	eefd7ae7 	ftosizs	s15, s15
  4274b8:	ed847a22 	fsts	s14, [r4, #136]
  4274bc:	edc47a1b 	fsts	s15, [r4, #108]
  4274c0:	e28dd010 	add	sp, sp, #16	; 0x10
  4274c4:	e8bd8070 	pop	{r4, r5, r6, pc}
  4274c8:	00000000 	.word	0x00000000
  4274cc:	00a5e098 	.word	0x00a5e098
  4274d0:	00000d08 	.word	0x00000d08

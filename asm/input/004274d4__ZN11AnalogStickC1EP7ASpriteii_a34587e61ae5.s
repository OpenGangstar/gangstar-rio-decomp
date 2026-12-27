/* _ZN11AnalogStickC1EP7ASpriteii
 * AnalogStick::AnalogStick(ASprite*, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31608
 * Address: 0x004274d4  Size: 0xe8
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AnalogStick
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31608
 * Status: analysis listing
 */

004274d4 <_ZN11AnalogStickC1EP7ASpriteii>:
  4274d4:	e92d4070 	push	{r4, r5, r6, lr}
  4274d8:	e1a06003 	mov	r6, r3
  4274dc:	e24dd010 	sub	sp, sp, #16	; 0x10
  4274e0:	e3a03001 	mov	r3, #1	; 0x1
  4274e4:	e59f50c8 	ldr	r5, [pc, #200]	; 4275b4 <_ZN11AnalogStickC1EP7ASpriteii+0xe0>
  4274e8:	e1a04000 	mov	r4, r0
  4274ec:	eb002b46 	bl	43220c <_ZN10HudElementC2EP7ASpriteib>
  4274f0:	e59f30c0 	ldr	r3, [pc, #192]	; 4275b8 <_ZN11AnalogStickC1EP7ASpriteii+0xe4>
  4274f4:	e08f5005 	add	r5, pc, r5
  4274f8:	eddf7a2c 	flds	s15, [pc, #176]
  4274fc:	e5846098 	str	r6, [r4, #152]
  427500:	edc47a1c 	fsts	s15, [r4, #112]
  427504:	e7953003 	ldr	r3, [r5, r3]
  427508:	edc47a1e 	fsts	s15, [r4, #120]
  42750c:	edc47a1f 	fsts	s15, [r4, #124]
  427510:	edc47a20 	fsts	s15, [r4, #128]
  427514:	edc47a21 	fsts	s15, [r4, #132]
  427518:	edc47a22 	fsts	s15, [r4, #136]
  42751c:	edc47a23 	fsts	s15, [r4, #140]
  427520:	edc47a24 	fsts	s15, [r4, #144]
  427524:	e2831080 	add	r1, r3, #128	; 0x80
  427528:	e1a00004 	mov	r0, r4
  42752c:	e584100c 	str	r1, [r4, #12]
  427530:	e1a02006 	mov	r2, r6
  427534:	e2831008 	add	r1, r3, #8	; 0x8
  427538:	e2833060 	add	r3, r3, #96	; 0x60
  42753c:	e5841000 	str	r1, [r4]
  427540:	e1a0100d 	mov	r1, sp
  427544:	e5843004 	str	r3, [r4, #4]
  427548:	e3a03000 	mov	r3, #0	; 0x0
  42754c:	e5c43075 	strb	r3, [r4, #117]
  427550:	e5c43074 	strb	r3, [r4, #116]
  427554:	e3a03002 	mov	r3, #2	; 0x2
  427558:	e5843094 	str	r3, [r4, #148]
  42755c:	edcd7a03 	fsts	s15, [sp, #12]
  427560:	edcd7a00 	fsts	s15, [sp]
  427564:	edcd7a01 	fsts	s15, [sp, #4]
  427568:	edcd7a02 	fsts	s15, [sp, #8]
  42756c:	eb002bd9 	bl	4324d8 <_ZNK10HudElement20calculateFrameRegionERN6glitch4core4rectIfEEi>
  427570:	eddd6a02 	flds	s13, [sp, #8]
  427574:	eddd7a00 	flds	s15, [sp]
  427578:	eeb67a00 	fconsts	s14, #96
  42757c:	ed9d6a03 	flds	s12, [sp, #12]
  427580:	e1a00004 	mov	r0, r4
  427584:	ee767ae7 	fsubs	s15, s13, s15
  427588:	eddd6a01 	flds	s13, [sp, #4]
  42758c:	ee766a66 	fsubs	s13, s12, s13
  427590:	ee677a87 	fmuls	s15, s15, s14
  427594:	ee267a87 	fmuls	s14, s13, s14
  427598:	edc47a21 	fsts	s15, [r4, #132]
  42759c:	eefd7ae7 	ftosizs	s15, s15
  4275a0:	ed847a22 	fsts	s14, [r4, #136]
  4275a4:	edc47a1b 	fsts	s15, [r4, #108]
  4275a8:	e28dd010 	add	sp, sp, #16	; 0x10
  4275ac:	e8bd8070 	pop	{r4, r5, r6, pc}
  4275b0:	00000000 	.word	0x00000000
  4275b4:	00a5dfb0 	.word	0x00a5dfb0
  4275b8:	00000d08 	.word	0x00000d08

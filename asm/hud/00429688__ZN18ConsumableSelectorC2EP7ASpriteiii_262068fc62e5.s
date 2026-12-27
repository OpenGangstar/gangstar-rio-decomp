/* _ZN18ConsumableSelectorC2EP7ASpriteiii
 * ConsumableSelector::ConsumableSelector(ASprite*, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4078
 * Address: 0x00429688  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ConsumableSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4078
 * Status: analysis listing
 */

00429688 <_ZN18ConsumableSelectorC2EP7ASpriteiii>:
  429688:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  42968c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  429690:	e1a06003 	mov	r6, r3
  429694:	e59f50bc 	ldr	r5, [pc, #188]	; 429758 <_ZN18ConsumableSelectorC2EP7ASpriteiii+0xd0>
  429698:	e3a030e2 	mov	r3, #226	; 0xe2
  42969c:	e1a04000 	mov	r4, r0
  4296a0:	e3a0c0e0 	mov	ip, #224	; 0xe0
  4296a4:	e58dc000 	str	ip, [sp]
  4296a8:	eb004364 	bl	43a440 <_ZN13SlideSelectorC2EP7ASpriteiii>
  4296ac:	e59f30a8 	ldr	r3, [pc, #168]	; 42975c <_ZN18ConsumableSelectorC2EP7ASpriteiii+0xd4>
  4296b0:	e08f5005 	add	r5, pc, r5
  4296b4:	e594702c 	ldr	r7, [r4, #44]
  4296b8:	e1a01006 	mov	r1, r6
  4296bc:	e3a02e7d 	mov	r2, #2000	; 0x7d0
  4296c0:	e7953003 	ldr	r3, [r5, r3]
  4296c4:	e1a00007 	mov	r0, r7
  4296c8:	e5842038 	str	r2, [r4, #56]
  4296cc:	e3a02ffa 	mov	r2, #1000	; 0x3e8
  4296d0:	e584203c 	str	r2, [r4, #60]
  4296d4:	e3a02064 	mov	r2, #100	; 0x64
  4296d8:	e5842034 	str	r2, [r4, #52]
  4296dc:	e283208c 	add	r2, r3, #140	; 0x8c
  4296e0:	e584200c 	str	r2, [r4, #12]
  4296e4:	e2832008 	add	r2, r3, #8	; 0x8
  4296e8:	e283306c 	add	r3, r3, #108	; 0x6c
  4296ec:	e884000c 	stm	r4, {r2, r3}
  4296f0:	eb0706c1 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  4296f4:	e1a03000 	mov	r3, r0
  4296f8:	e1a00007 	mov	r0, r7
  4296fc:	e5d31015 	ldrb	r1, [r3, #21]
  429700:	e5d33014 	ldrb	r3, [r3, #20]
  429704:	e1831401 	orr	r1, r3, r1, lsl #8
  429708:	e6bf1071 	sxth	r1, r1
  42970c:	eb0706c1 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  429710:	e59d2020 	ldr	r2, [sp, #32]
  429714:	e28410b0 	add	r1, r4, #176	; 0xb0
  429718:	e1a03000 	mov	r3, r0
  42971c:	e1a00004 	mov	r0, r4
  429720:	e5d3e003 	ldrb	lr, [r3, #3]
  429724:	e5d3c002 	ldrb	ip, [r3, #2]
  429728:	e18cc40e 	orr	ip, ip, lr, lsl #8
  42972c:	e6bfc07c 	sxth	ip, ip
  429730:	e584c0c0 	str	ip, [r4, #192]
  429734:	e5d3c005 	ldrb	ip, [r3, #5]
  429738:	e5d33004 	ldrb	r3, [r3, #4]
  42973c:	e183340c 	orr	r3, r3, ip, lsl #8
  429740:	e6bf3073 	sxth	r3, r3
  429744:	e58430c4 	str	r3, [r4, #196]
  429748:	eb002362 	bl	4324d8 <_ZNK10HudElement20calculateFrameRegionERN6glitch4core4rectIfEEi>
  42974c:	e1a00004 	mov	r0, r4
  429750:	e28dd00c 	add	sp, sp, #12	; 0xc
  429754:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  429758:	00a5bdf4 	.word	0x00a5bdf4
  42975c:	00000dac 	.word	0x00000dac

/* _ZN18ConsumableSelectorC1EP7ASpriteiii
 * ConsumableSelector::ConsumableSelector(ASprite*, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7021
 * Address: 0x00429760  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ConsumableSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7021
 * Status: analysis listing
 */

00429760 <_ZN18ConsumableSelectorC1EP7ASpriteiii>:
  429760:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  429764:	e24dd00c 	sub	sp, sp, #12	; 0xc
  429768:	e1a06003 	mov	r6, r3
  42976c:	e59f50bc 	ldr	r5, [pc, #188]	; 429830 <_ZN18ConsumableSelectorC1EP7ASpriteiii+0xd0>
  429770:	e3a030e2 	mov	r3, #226	; 0xe2
  429774:	e1a04000 	mov	r4, r0
  429778:	e3a0c0e0 	mov	ip, #224	; 0xe0
  42977c:	e58dc000 	str	ip, [sp]
  429780:	eb00432e 	bl	43a440 <_ZN13SlideSelectorC2EP7ASpriteiii>
  429784:	e59f30a8 	ldr	r3, [pc, #168]	; 429834 <_ZN18ConsumableSelectorC1EP7ASpriteiii+0xd4>
  429788:	e08f5005 	add	r5, pc, r5
  42978c:	e594702c 	ldr	r7, [r4, #44]
  429790:	e1a01006 	mov	r1, r6
  429794:	e3a02e7d 	mov	r2, #2000	; 0x7d0
  429798:	e7953003 	ldr	r3, [r5, r3]
  42979c:	e1a00007 	mov	r0, r7
  4297a0:	e5842038 	str	r2, [r4, #56]
  4297a4:	e3a02ffa 	mov	r2, #1000	; 0x3e8
  4297a8:	e584203c 	str	r2, [r4, #60]
  4297ac:	e3a02064 	mov	r2, #100	; 0x64
  4297b0:	e5842034 	str	r2, [r4, #52]
  4297b4:	e283208c 	add	r2, r3, #140	; 0x8c
  4297b8:	e584200c 	str	r2, [r4, #12]
  4297bc:	e2832008 	add	r2, r3, #8	; 0x8
  4297c0:	e283306c 	add	r3, r3, #108	; 0x6c
  4297c4:	e884000c 	stm	r4, {r2, r3}
  4297c8:	eb07068b 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  4297cc:	e1a03000 	mov	r3, r0
  4297d0:	e1a00007 	mov	r0, r7
  4297d4:	e5d31015 	ldrb	r1, [r3, #21]
  4297d8:	e5d33014 	ldrb	r3, [r3, #20]
  4297dc:	e1831401 	orr	r1, r3, r1, lsl #8
  4297e0:	e6bf1071 	sxth	r1, r1
  4297e4:	eb07068b 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  4297e8:	e59d2020 	ldr	r2, [sp, #32]
  4297ec:	e28410b0 	add	r1, r4, #176	; 0xb0
  4297f0:	e1a03000 	mov	r3, r0
  4297f4:	e1a00004 	mov	r0, r4
  4297f8:	e5d3e003 	ldrb	lr, [r3, #3]
  4297fc:	e5d3c002 	ldrb	ip, [r3, #2]
  429800:	e18cc40e 	orr	ip, ip, lr, lsl #8
  429804:	e6bfc07c 	sxth	ip, ip
  429808:	e584c0c0 	str	ip, [r4, #192]
  42980c:	e5d3c005 	ldrb	ip, [r3, #5]
  429810:	e5d33004 	ldrb	r3, [r3, #4]
  429814:	e183340c 	orr	r3, r3, ip, lsl #8
  429818:	e6bf3073 	sxth	r3, r3
  42981c:	e58430c4 	str	r3, [r4, #196]
  429820:	eb00232c 	bl	4324d8 <_ZNK10HudElement20calculateFrameRegionERN6glitch4core4rectIfEEi>
  429824:	e1a00004 	mov	r0, r4
  429828:	e28dd00c 	add	sp, sp, #12	; 0xc
  42982c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  429830:	00a5bd1c 	.word	0x00a5bd1c
  429834:	00000dac 	.word	0x00000dac

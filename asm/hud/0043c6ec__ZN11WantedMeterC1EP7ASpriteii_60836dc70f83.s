/* _ZN11WantedMeterC1EP7ASpriteii
 * WantedMeter::WantedMeter(ASprite*, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 719
 * Address: 0x0043c6ec  Size: 0xd4
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedMeter
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 719
 * Status: analysis listing
 */

0043c6ec <_ZN11WantedMeterC1EP7ASpriteii>:
  43c6ec:	e92d4070 	push	{r4, r5, r6, lr}
  43c6f0:	e1a06003 	mov	r6, r3
  43c6f4:	e59f50bc 	ldr	r5, [pc, #188]	; 43c7b8 <_ZN11WantedMeterC1EP7ASpriteii+0xcc>
  43c6f8:	e3a03001 	mov	r3, #1	; 0x1
  43c6fc:	e1a04000 	mov	r4, r0
  43c700:	ebffd6c1 	bl	43220c <_ZN10HudElementC2EP7ASpriteib>
  43c704:	e59f30b0 	ldr	r3, [pc, #176]	; 43c7bc <_ZN11WantedMeterC1EP7ASpriteii+0xd0>
  43c708:	e08f5005 	add	r5, pc, r5
  43c70c:	eddf7a28 	flds	s15, [pc, #160]
  43c710:	e1a01006 	mov	r1, r6
  43c714:	edc47a1d 	fsts	s15, [r4, #116]
  43c718:	e3a02000 	mov	r2, #0	; 0x0
  43c71c:	e7953003 	ldr	r3, [r5, r3]
  43c720:	e5842070 	str	r2, [r4, #112]
  43c724:	e2830080 	add	r0, r3, #128	; 0x80
  43c728:	e584206c 	str	r2, [r4, #108]
  43c72c:	e584000c 	str	r0, [r4, #12]
  43c730:	e2832008 	add	r2, r3, #8	; 0x8
  43c734:	e5846068 	str	r6, [r4, #104]
  43c738:	e2833060 	add	r3, r3, #96	; 0x60
  43c73c:	e884000c 	stm	r4, {r2, r3}
  43c740:	e594002c 	ldr	r0, [r4, #44]
  43c744:	eb06baac 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  43c748:	e1a03000 	mov	r3, r0
  43c74c:	e594002c 	ldr	r0, [r4, #44]
  43c750:	e5d31015 	ldrb	r1, [r3, #21]
  43c754:	e5d33014 	ldrb	r3, [r3, #20]
  43c758:	e1831401 	orr	r1, r3, r1, lsl #8
  43c75c:	e6bf1071 	sxth	r1, r1
  43c760:	eb06baac 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  43c764:	e1a03000 	mov	r3, r0
  43c768:	e594002c 	ldr	r0, [r4, #44]
  43c76c:	e5d31001 	ldrb	r1, [r3, #1]
  43c770:	e5d33000 	ldrb	r3, [r3]
  43c774:	e1831401 	orr	r1, r3, r1, lsl #8
  43c778:	eb06baab 	bl	5eb22c <_ZNK7ASprite9GetModuleEi>
  43c77c:	e3063667 	movw	r3, #26215	; 0x6667
  43c780:	e3463666 	movt	r3, #26214	; 0x6666
  43c784:	e1a01000 	mov	r1, r0
  43c788:	e1a00004 	mov	r0, r4
  43c78c:	e5d1c007 	ldrb	ip, [r1, #7]
  43c790:	e5d12006 	ldrb	r2, [r1, #6]
  43c794:	e182240c 	orr	r2, r2, ip, lsl #8
  43c798:	e6bf2072 	sxth	r2, r2
  43c79c:	e0c31293 	smull	r1, r3, r3, r2
  43c7a0:	e1a02fc2 	asr	r2, r2, #31
  43c7a4:	e06230c3 	rsb	r3, r2, r3, asr #1
  43c7a8:	e6bf3073 	sxth	r3, r3
  43c7ac:	e5843070 	str	r3, [r4, #112]
  43c7b0:	e8bd8070 	pop	{r4, r5, r6, pc}
  43c7b4:	42c80000 	.word	0x42c80000
  43c7b8:	00a48d9c 	.word	0x00a48d9c
  43c7bc:	00001530 	.word	0x00001530

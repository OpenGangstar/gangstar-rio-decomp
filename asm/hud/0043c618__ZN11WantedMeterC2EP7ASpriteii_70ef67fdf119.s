/* _ZN11WantedMeterC2EP7ASpriteii
 * WantedMeter::WantedMeter(ASprite*, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4637
 * Address: 0x0043c618  Size: 0xd4
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedMeter
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4637
 * Status: analysis listing
 */

0043c618 <_ZN11WantedMeterC2EP7ASpriteii>:
  43c618:	e92d4070 	push	{r4, r5, r6, lr}
  43c61c:	e1a06003 	mov	r6, r3
  43c620:	e59f50bc 	ldr	r5, [pc, #188]	; 43c6e4 <_ZN11WantedMeterC2EP7ASpriteii+0xcc>
  43c624:	e3a03001 	mov	r3, #1	; 0x1
  43c628:	e1a04000 	mov	r4, r0
  43c62c:	ebffd6f6 	bl	43220c <_ZN10HudElementC2EP7ASpriteib>
  43c630:	e59f30b0 	ldr	r3, [pc, #176]	; 43c6e8 <_ZN11WantedMeterC2EP7ASpriteii+0xd0>
  43c634:	e08f5005 	add	r5, pc, r5
  43c638:	eddf7a28 	flds	s15, [pc, #160]
  43c63c:	e1a01006 	mov	r1, r6
  43c640:	edc47a1d 	fsts	s15, [r4, #116]
  43c644:	e3a02000 	mov	r2, #0	; 0x0
  43c648:	e7953003 	ldr	r3, [r5, r3]
  43c64c:	e5842070 	str	r2, [r4, #112]
  43c650:	e2830080 	add	r0, r3, #128	; 0x80
  43c654:	e584206c 	str	r2, [r4, #108]
  43c658:	e584000c 	str	r0, [r4, #12]
  43c65c:	e2832008 	add	r2, r3, #8	; 0x8
  43c660:	e5846068 	str	r6, [r4, #104]
  43c664:	e2833060 	add	r3, r3, #96	; 0x60
  43c668:	e884000c 	stm	r4, {r2, r3}
  43c66c:	e594002c 	ldr	r0, [r4, #44]
  43c670:	eb06bae1 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  43c674:	e1a03000 	mov	r3, r0
  43c678:	e594002c 	ldr	r0, [r4, #44]
  43c67c:	e5d31015 	ldrb	r1, [r3, #21]
  43c680:	e5d33014 	ldrb	r3, [r3, #20]
  43c684:	e1831401 	orr	r1, r3, r1, lsl #8
  43c688:	e6bf1071 	sxth	r1, r1
  43c68c:	eb06bae1 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  43c690:	e1a03000 	mov	r3, r0
  43c694:	e594002c 	ldr	r0, [r4, #44]
  43c698:	e5d31001 	ldrb	r1, [r3, #1]
  43c69c:	e5d33000 	ldrb	r3, [r3]
  43c6a0:	e1831401 	orr	r1, r3, r1, lsl #8
  43c6a4:	eb06bae0 	bl	5eb22c <_ZNK7ASprite9GetModuleEi>
  43c6a8:	e3063667 	movw	r3, #26215	; 0x6667
  43c6ac:	e3463666 	movt	r3, #26214	; 0x6666
  43c6b0:	e1a01000 	mov	r1, r0
  43c6b4:	e1a00004 	mov	r0, r4
  43c6b8:	e5d1c007 	ldrb	ip, [r1, #7]
  43c6bc:	e5d12006 	ldrb	r2, [r1, #6]
  43c6c0:	e182240c 	orr	r2, r2, ip, lsl #8
  43c6c4:	e6bf2072 	sxth	r2, r2
  43c6c8:	e0c31293 	smull	r1, r3, r3, r2
  43c6cc:	e1a02fc2 	asr	r2, r2, #31
  43c6d0:	e06230c3 	rsb	r3, r2, r3, asr #1
  43c6d4:	e6bf3073 	sxth	r3, r3
  43c6d8:	e5843070 	str	r3, [r4, #112]
  43c6dc:	e8bd8070 	pop	{r4, r5, r6, pc}
  43c6e0:	42c80000 	.word	0x42c80000
  43c6e4:	00a48e70 	.word	0x00a48e70
  43c6e8:	00001530 	.word	0x00001530

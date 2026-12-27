/* _ZN5WheelC2EP7ASpritei
 * Wheel::Wheel(ASprite*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17886
 * Address: 0x0043d598  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Wheel
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17886
 * Status: analysis listing
 */

0043d598 <_ZN5WheelC2EP7ASpritei>:
  43d598:	e92d4070 	push	{r4, r5, r6, lr}
  43d59c:	e3a03001 	mov	r3, #1	; 0x1
  43d5a0:	e59f50e8 	ldr	r5, [pc, #232]	; 43d690 <_ZN5WheelC2EP7ASpritei+0xf8>
  43d5a4:	e1a04000 	mov	r4, r0
  43d5a8:	ebffd317 	bl	43220c <_ZN10HudElementC2EP7ASpriteib>
  43d5ac:	e59f30e0 	ldr	r3, [pc, #224]	; 43d694 <_ZN5WheelC2EP7ASpritei+0xfc>
  43d5b0:	e08f5005 	add	r5, pc, r5
  43d5b4:	eddf7a34 	flds	s15, [pc, #208]
  43d5b8:	e5941030 	ldr	r1, [r4, #48]
  43d5bc:	edc47a20 	fsts	s15, [r4, #128]
  43d5c0:	e7953003 	ldr	r3, [r5, r3]
  43d5c4:	edc47a1b 	fsts	s15, [r4, #108]
  43d5c8:	edc47a1c 	fsts	s15, [r4, #112]
  43d5cc:	edc47a1d 	fsts	s15, [r4, #116]
  43d5d0:	edc47a1f 	fsts	s15, [r4, #124]
  43d5d4:	e2832080 	add	r2, r3, #128	; 0x80
  43d5d8:	e594002c 	ldr	r0, [r4, #44]
  43d5dc:	e584200c 	str	r2, [r4, #12]
  43d5e0:	e2832008 	add	r2, r3, #8	; 0x8
  43d5e4:	e2833060 	add	r3, r3, #96	; 0x60
  43d5e8:	e884000c 	stm	r4, {r2, r3}
  43d5ec:	e3a03000 	mov	r3, #0	; 0x0
  43d5f0:	e5c43068 	strb	r3, [r4, #104]
  43d5f4:	eb06b700 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  43d5f8:	e1a03000 	mov	r3, r0
  43d5fc:	e594002c 	ldr	r0, [r4, #44]
  43d600:	e5d31015 	ldrb	r1, [r3, #21]
  43d604:	e5d33014 	ldrb	r3, [r3, #20]
  43d608:	e1831401 	orr	r1, r3, r1, lsl #8
  43d60c:	e6bf1071 	sxth	r1, r1
  43d610:	eb06b700 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  43d614:	e1a05000 	mov	r5, r0
  43d618:	e594002c 	ldr	r0, [r4, #44]
  43d61c:	e5d51001 	ldrb	r1, [r5, #1]
  43d620:	e5d53000 	ldrb	r3, [r5]
  43d624:	e1831401 	orr	r1, r3, r1, lsl #8
  43d628:	eb06b6ff 	bl	5eb22c <_ZNK7ASprite9GetModuleEi>
  43d62c:	e3a02046 	mov	r2, #70	; 0x46
  43d630:	e5842078 	str	r2, [r4, #120]
  43d634:	e5d51003 	ldrb	r1, [r5, #3]
  43d638:	e5d52002 	ldrb	r2, [r5, #2]
  43d63c:	e5d5c005 	ldrb	ip, [r5, #5]
  43d640:	e1821401 	orr	r1, r2, r1, lsl #8
  43d644:	e5d52004 	ldrb	r2, [r5, #4]
  43d648:	e6bf1071 	sxth	r1, r1
  43d64c:	e182240c 	orr	r2, r2, ip, lsl #8
  43d650:	e2811046 	add	r1, r1, #70	; 0x46
  43d654:	ee071a10 	fmsr	s14, r1
  43d658:	eeb87a47 	fuitos	s14, s14
  43d65c:	e1a03000 	mov	r3, r0
  43d660:	e1a00004 	mov	r0, r4
  43d664:	e5d36009 	ldrb	r6, [r3, #9]
  43d668:	e5d33008 	ldrb	r3, [r3, #8]
  43d66c:	ed847a1c 	fsts	s14, [r4, #112]
  43d670:	e1833406 	orr	r3, r3, r6, lsl #8
  43d674:	e7ae30d3 	sbfx	r3, r3, #1, #15
  43d678:	e6b32072 	sxtah	r2, r3, r2
  43d67c:	ee072a90 	fmsr	s15, r2
  43d680:	eef87ae7 	fsitos	s15, s15
  43d684:	edc47a1d 	fsts	s15, [r4, #116]
  43d688:	e8bd8070 	pop	{r4, r5, r6, pc}
  43d68c:	00000000 	.word	0x00000000
  43d690:	00a47ef4 	.word	0x00a47ef4
  43d694:	00001060 	.word	0x00001060

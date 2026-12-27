/* _ZN5WheelC1EP7ASpritei
 * Wheel::Wheel(ASprite*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18158
 * Address: 0x0043d698  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Wheel
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18158
 * Status: analysis listing
 */

0043d698 <_ZN5WheelC1EP7ASpritei>:
  43d698:	e92d4070 	push	{r4, r5, r6, lr}
  43d69c:	e3a03001 	mov	r3, #1	; 0x1
  43d6a0:	e59f50e8 	ldr	r5, [pc, #232]	; 43d790 <_ZN5WheelC1EP7ASpritei+0xf8>
  43d6a4:	e1a04000 	mov	r4, r0
  43d6a8:	ebffd2d7 	bl	43220c <_ZN10HudElementC2EP7ASpriteib>
  43d6ac:	e59f30e0 	ldr	r3, [pc, #224]	; 43d794 <_ZN5WheelC1EP7ASpritei+0xfc>
  43d6b0:	e08f5005 	add	r5, pc, r5
  43d6b4:	eddf7a34 	flds	s15, [pc, #208]
  43d6b8:	e5941030 	ldr	r1, [r4, #48]
  43d6bc:	edc47a20 	fsts	s15, [r4, #128]
  43d6c0:	e7953003 	ldr	r3, [r5, r3]
  43d6c4:	edc47a1b 	fsts	s15, [r4, #108]
  43d6c8:	edc47a1c 	fsts	s15, [r4, #112]
  43d6cc:	edc47a1d 	fsts	s15, [r4, #116]
  43d6d0:	edc47a1f 	fsts	s15, [r4, #124]
  43d6d4:	e2832080 	add	r2, r3, #128	; 0x80
  43d6d8:	e594002c 	ldr	r0, [r4, #44]
  43d6dc:	e584200c 	str	r2, [r4, #12]
  43d6e0:	e2832008 	add	r2, r3, #8	; 0x8
  43d6e4:	e2833060 	add	r3, r3, #96	; 0x60
  43d6e8:	e884000c 	stm	r4, {r2, r3}
  43d6ec:	e3a03000 	mov	r3, #0	; 0x0
  43d6f0:	e5c43068 	strb	r3, [r4, #104]
  43d6f4:	eb06b6c0 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  43d6f8:	e1a03000 	mov	r3, r0
  43d6fc:	e594002c 	ldr	r0, [r4, #44]
  43d700:	e5d31015 	ldrb	r1, [r3, #21]
  43d704:	e5d33014 	ldrb	r3, [r3, #20]
  43d708:	e1831401 	orr	r1, r3, r1, lsl #8
  43d70c:	e6bf1071 	sxth	r1, r1
  43d710:	eb06b6c0 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  43d714:	e1a05000 	mov	r5, r0
  43d718:	e594002c 	ldr	r0, [r4, #44]
  43d71c:	e5d51001 	ldrb	r1, [r5, #1]
  43d720:	e5d53000 	ldrb	r3, [r5]
  43d724:	e1831401 	orr	r1, r3, r1, lsl #8
  43d728:	eb06b6bf 	bl	5eb22c <_ZNK7ASprite9GetModuleEi>
  43d72c:	e3a02046 	mov	r2, #70	; 0x46
  43d730:	e5842078 	str	r2, [r4, #120]
  43d734:	e5d51003 	ldrb	r1, [r5, #3]
  43d738:	e5d52002 	ldrb	r2, [r5, #2]
  43d73c:	e5d5c005 	ldrb	ip, [r5, #5]
  43d740:	e1821401 	orr	r1, r2, r1, lsl #8
  43d744:	e5d52004 	ldrb	r2, [r5, #4]
  43d748:	e6bf1071 	sxth	r1, r1
  43d74c:	e182240c 	orr	r2, r2, ip, lsl #8
  43d750:	e2811046 	add	r1, r1, #70	; 0x46
  43d754:	ee071a10 	fmsr	s14, r1
  43d758:	eeb87a47 	fuitos	s14, s14
  43d75c:	e1a03000 	mov	r3, r0
  43d760:	e1a00004 	mov	r0, r4
  43d764:	e5d36009 	ldrb	r6, [r3, #9]
  43d768:	e5d33008 	ldrb	r3, [r3, #8]
  43d76c:	ed847a1c 	fsts	s14, [r4, #112]
  43d770:	e1833406 	orr	r3, r3, r6, lsl #8
  43d774:	e7ae30d3 	sbfx	r3, r3, #1, #15
  43d778:	e6b32072 	sxtah	r2, r3, r2
  43d77c:	ee072a90 	fmsr	s15, r2
  43d780:	eef87ae7 	fsitos	s15, s15
  43d784:	edc47a1d 	fsts	s15, [r4, #116]
  43d788:	e8bd8070 	pop	{r4, r5, r6, pc}
  43d78c:	00000000 	.word	0x00000000
  43d790:	00a47df4 	.word	0x00a47df4
  43d794:	00001060 	.word	0x00001060

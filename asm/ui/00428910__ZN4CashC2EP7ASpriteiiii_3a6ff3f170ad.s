/* _ZN4CashC2EP7ASpriteiiii
 * Cash::Cash(ASprite*, int, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32991
 * Address: 0x00428910  Size: 0xfc
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Cash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32991
 * Status: analysis listing
 */

00428910 <_ZN4CashC2EP7ASpriteiiii>:
  428910:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  428914:	e1a07002 	mov	r7, r2
  428918:	e1a06003 	mov	r6, r3
  42891c:	e3a02041 	mov	r2, #65	; 0x41
  428920:	e3a03001 	mov	r3, #1	; 0x1
  428924:	e59f50d8 	ldr	r5, [pc, #216]	; 428a04 <_ZN4CashC2EP7ASpriteiiii+0xf4>
  428928:	e1a04000 	mov	r4, r0
  42892c:	eb002636 	bl	43220c <_ZN10HudElementC2EP7ASpriteib>
  428930:	e59f20d0 	ldr	r2, [pc, #208]	; 428a08 <_ZN4CashC2EP7ASpriteiiii+0xf8>
  428934:	e08f5005 	add	r5, pc, r5
  428938:	e594802c 	ldr	r8, [r4, #44]
  42893c:	e3a03000 	mov	r3, #0	; 0x0
  428940:	e1a01007 	mov	r1, r7
  428944:	e5c430a0 	strb	r3, [r4, #160]
  428948:	e7952002 	ldr	r2, [r5, r2]
  42894c:	e3a00040 	mov	r0, #64	; 0x40
  428950:	e5843068 	str	r3, [r4, #104]
  428954:	e584006c 	str	r0, [r4, #108]
  428958:	e3a0004b 	mov	r0, #75	; 0x4b
  42895c:	e5c43089 	strb	r3, [r4, #137]
  428960:	e5840070 	str	r0, [r4, #112]
  428964:	e2820080 	add	r0, r2, #128	; 0x80
  428968:	e584000c 	str	r0, [r4, #12]
  42896c:	e2820008 	add	r0, r2, #8	; 0x8
  428970:	e2822060 	add	r2, r2, #96	; 0x60
  428974:	e8840005 	stm	r4, {r0, r2}
  428978:	e1a00008 	mov	r0, r8
  42897c:	e3a0204c 	mov	r2, #76	; 0x4c
  428980:	e5842074 	str	r2, [r4, #116]
  428984:	e3e02000 	mvn	r2, #0	; 0x0
  428988:	e5842078 	str	r2, [r4, #120]
  42898c:	e3a0203f 	mov	r2, #63	; 0x3f
  428990:	e584207c 	str	r2, [r4, #124]
  428994:	e3a02001 	mov	r2, #1	; 0x1
  428998:	e5c42088 	strb	r2, [r4, #136]
  42899c:	eb070a16 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  4289a0:	e1a03000 	mov	r3, r0
  4289a4:	e1a00008 	mov	r0, r8
  4289a8:	e5d31015 	ldrb	r1, [r3, #21]
  4289ac:	e5d33014 	ldrb	r3, [r3, #20]
  4289b0:	e1831401 	orr	r1, r3, r1, lsl #8
  4289b4:	e6bf1071 	sxth	r1, r1
  4289b8:	eb070a16 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  4289bc:	e1a03000 	mov	r3, r0
  4289c0:	e1a00004 	mov	r0, r4
  4289c4:	e5d31003 	ldrb	r1, [r3, #3]
  4289c8:	e5d32002 	ldrb	r2, [r3, #2]
  4289cc:	e1822401 	orr	r2, r2, r1, lsl #8
  4289d0:	e6bf2072 	sxth	r2, r2
  4289d4:	e5842080 	str	r2, [r4, #128]
  4289d8:	e5d32005 	ldrb	r2, [r3, #5]
  4289dc:	e5d33004 	ldrb	r3, [r3, #4]
  4289e0:	e5846038 	str	r6, [r4, #56]
  4289e4:	e1833402 	orr	r3, r3, r2, lsl #8
  4289e8:	e59d2018 	ldr	r2, [sp, #24]
  4289ec:	e6bf3073 	sxth	r3, r3
  4289f0:	e584203c 	str	r2, [r4, #60]
  4289f4:	e59d201c 	ldr	r2, [sp, #28]
  4289f8:	e5843084 	str	r3, [r4, #132]
  4289fc:	e5842034 	str	r2, [r4, #52]
  428a00:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  428a04:	00a5cb70 	.word	0x00a5cb70
  428a08:	00002b74 	.word	0x00002b74

/* _ZN4CashC1EP7ASpriteiiii
 * Cash::Cash(ASprite*, int, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11485
 * Address: 0x00428a0c  Size: 0xfc
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Cash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11485
 * Status: analysis listing
 */

00428a0c <_ZN4CashC1EP7ASpriteiiii>:
  428a0c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  428a10:	e1a07002 	mov	r7, r2
  428a14:	e1a06003 	mov	r6, r3
  428a18:	e3a02041 	mov	r2, #65	; 0x41
  428a1c:	e3a03001 	mov	r3, #1	; 0x1
  428a20:	e59f50d8 	ldr	r5, [pc, #216]	; 428b00 <_ZN4CashC1EP7ASpriteiiii+0xf4>
  428a24:	e1a04000 	mov	r4, r0
  428a28:	eb0025f7 	bl	43220c <_ZN10HudElementC2EP7ASpriteib>
  428a2c:	e59f20d0 	ldr	r2, [pc, #208]	; 428b04 <_ZN4CashC1EP7ASpriteiiii+0xf8>
  428a30:	e08f5005 	add	r5, pc, r5
  428a34:	e594802c 	ldr	r8, [r4, #44]
  428a38:	e3a03000 	mov	r3, #0	; 0x0
  428a3c:	e1a01007 	mov	r1, r7
  428a40:	e5c430a0 	strb	r3, [r4, #160]
  428a44:	e7952002 	ldr	r2, [r5, r2]
  428a48:	e3a00040 	mov	r0, #64	; 0x40
  428a4c:	e5843068 	str	r3, [r4, #104]
  428a50:	e584006c 	str	r0, [r4, #108]
  428a54:	e3a0004b 	mov	r0, #75	; 0x4b
  428a58:	e5c43089 	strb	r3, [r4, #137]
  428a5c:	e5840070 	str	r0, [r4, #112]
  428a60:	e2820080 	add	r0, r2, #128	; 0x80
  428a64:	e584000c 	str	r0, [r4, #12]
  428a68:	e2820008 	add	r0, r2, #8	; 0x8
  428a6c:	e2822060 	add	r2, r2, #96	; 0x60
  428a70:	e8840005 	stm	r4, {r0, r2}
  428a74:	e1a00008 	mov	r0, r8
  428a78:	e3a0204c 	mov	r2, #76	; 0x4c
  428a7c:	e5842074 	str	r2, [r4, #116]
  428a80:	e3e02000 	mvn	r2, #0	; 0x0
  428a84:	e5842078 	str	r2, [r4, #120]
  428a88:	e3a0203f 	mov	r2, #63	; 0x3f
  428a8c:	e584207c 	str	r2, [r4, #124]
  428a90:	e3a02001 	mov	r2, #1	; 0x1
  428a94:	e5c42088 	strb	r2, [r4, #136]
  428a98:	eb0709d7 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  428a9c:	e1a03000 	mov	r3, r0
  428aa0:	e1a00008 	mov	r0, r8
  428aa4:	e5d31015 	ldrb	r1, [r3, #21]
  428aa8:	e5d33014 	ldrb	r3, [r3, #20]
  428aac:	e1831401 	orr	r1, r3, r1, lsl #8
  428ab0:	e6bf1071 	sxth	r1, r1
  428ab4:	eb0709d7 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  428ab8:	e1a03000 	mov	r3, r0
  428abc:	e1a00004 	mov	r0, r4
  428ac0:	e5d31003 	ldrb	r1, [r3, #3]
  428ac4:	e5d32002 	ldrb	r2, [r3, #2]
  428ac8:	e1822401 	orr	r2, r2, r1, lsl #8
  428acc:	e6bf2072 	sxth	r2, r2
  428ad0:	e5842080 	str	r2, [r4, #128]
  428ad4:	e5d32005 	ldrb	r2, [r3, #5]
  428ad8:	e5d33004 	ldrb	r3, [r3, #4]
  428adc:	e5846038 	str	r6, [r4, #56]
  428ae0:	e1833402 	orr	r3, r3, r2, lsl #8
  428ae4:	e59d2018 	ldr	r2, [sp, #24]
  428ae8:	e6bf3073 	sxth	r3, r3
  428aec:	e584203c 	str	r2, [r4, #60]
  428af0:	e59d201c 	ldr	r2, [sp, #28]
  428af4:	e5843084 	str	r3, [r4, #132]
  428af8:	e5842034 	str	r2, [r4, #52]
  428afc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  428b00:	00a5ca74 	.word	0x00a5ca74
  428b04:	00002b74 	.word	0x00002b74

/* _ZN14WeaponSelectorC1EP7ASpriteiii
 * WeaponSelector::WeaponSelector(ASprite*, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31941
 * Address: 0x0043cba8  Size: 0xe0
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31941
 * Status: analysis listing
 */

0043cba8 <_ZN14WeaponSelectorC1EP7ASpriteiii>:
  43cba8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  43cbac:	e24dd00c 	sub	sp, sp, #12	; 0xc
  43cbb0:	e1a06003 	mov	r6, r3
  43cbb4:	e59f50c4 	ldr	r5, [pc, #196]	; 43cc80 <_ZN14WeaponSelectorC1EP7ASpriteiii+0xd8>
  43cbb8:	e3a0307d 	mov	r3, #125	; 0x7d
  43cbbc:	e1a04000 	mov	r4, r0
  43cbc0:	e3a0c007 	mov	ip, #7	; 0x7
  43cbc4:	e58dc000 	str	ip, [sp]
  43cbc8:	ebfff61c 	bl	43a440 <_ZN13SlideSelectorC2EP7ASpriteiii>
  43cbcc:	e59f30b0 	ldr	r3, [pc, #176]	; 43cc84 <_ZN14WeaponSelectorC1EP7ASpriteiii+0xdc>
  43cbd0:	e08f5005 	add	r5, pc, r5
  43cbd4:	e594702c 	ldr	r7, [r4, #44]
  43cbd8:	e1a01006 	mov	r1, r6
  43cbdc:	e3a02000 	mov	r2, #0	; 0x0
  43cbe0:	e7953003 	ldr	r3, [r5, r3]
  43cbe4:	e1a00007 	mov	r0, r7
  43cbe8:	e58420c0 	str	r2, [r4, #192]
  43cbec:	e3a02e7d 	mov	r2, #2000	; 0x7d0
  43cbf0:	e5842038 	str	r2, [r4, #56]
  43cbf4:	e3a02ffa 	mov	r2, #1000	; 0x3e8
  43cbf8:	e584203c 	str	r2, [r4, #60]
  43cbfc:	e283208c 	add	r2, r3, #140	; 0x8c
  43cc00:	e584200c 	str	r2, [r4, #12]
  43cc04:	e2832008 	add	r2, r3, #8	; 0x8
  43cc08:	e283306c 	add	r3, r3, #108	; 0x6c
  43cc0c:	e884000c 	stm	r4, {r2, r3}
  43cc10:	e3a03064 	mov	r3, #100	; 0x64
  43cc14:	e5843034 	str	r3, [r4, #52]
  43cc18:	eb06b977 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  43cc1c:	e1a03000 	mov	r3, r0
  43cc20:	e1a00007 	mov	r0, r7
  43cc24:	e5d31015 	ldrb	r1, [r3, #21]
  43cc28:	e5d33014 	ldrb	r3, [r3, #20]
  43cc2c:	e1831401 	orr	r1, r3, r1, lsl #8
  43cc30:	e6bf1071 	sxth	r1, r1
  43cc34:	eb06b977 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  43cc38:	e59d2020 	ldr	r2, [sp, #32]
  43cc3c:	e28410b0 	add	r1, r4, #176	; 0xb0
  43cc40:	e1a03000 	mov	r3, r0
  43cc44:	e1a00004 	mov	r0, r4
  43cc48:	e5d3e003 	ldrb	lr, [r3, #3]
  43cc4c:	e5d3c002 	ldrb	ip, [r3, #2]
  43cc50:	e18cc40e 	orr	ip, ip, lr, lsl #8
  43cc54:	e6bfc07c 	sxth	ip, ip
  43cc58:	e584c0c4 	str	ip, [r4, #196]
  43cc5c:	e5d3c005 	ldrb	ip, [r3, #5]
  43cc60:	e5d33004 	ldrb	r3, [r3, #4]
  43cc64:	e183340c 	orr	r3, r3, ip, lsl #8
  43cc68:	e6bf3073 	sxth	r3, r3
  43cc6c:	e58430c8 	str	r3, [r4, #200]
  43cc70:	ebffd618 	bl	4324d8 <_ZNK10HudElement20calculateFrameRegionERN6glitch4core4rectIfEEi>
  43cc74:	e1a00004 	mov	r0, r4
  43cc78:	e28dd00c 	add	sp, sp, #12	; 0xc
  43cc7c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  43cc80:	00a488d4 	.word	0x00a488d4
  43cc84:	000035c0 	.word	0x000035c0

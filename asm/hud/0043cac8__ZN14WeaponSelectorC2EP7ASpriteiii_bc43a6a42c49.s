/* _ZN14WeaponSelectorC2EP7ASpriteiii
 * WeaponSelector::WeaponSelector(ASprite*, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1002
 * Address: 0x0043cac8  Size: 0xe0
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1002
 * Status: analysis listing
 */

0043cac8 <_ZN14WeaponSelectorC2EP7ASpriteiii>:
  43cac8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  43cacc:	e24dd00c 	sub	sp, sp, #12	; 0xc
  43cad0:	e1a06003 	mov	r6, r3
  43cad4:	e59f50c4 	ldr	r5, [pc, #196]	; 43cba0 <_ZN14WeaponSelectorC2EP7ASpriteiii+0xd8>
  43cad8:	e3a0307d 	mov	r3, #125	; 0x7d
  43cadc:	e1a04000 	mov	r4, r0
  43cae0:	e3a0c007 	mov	ip, #7	; 0x7
  43cae4:	e58dc000 	str	ip, [sp]
  43cae8:	ebfff654 	bl	43a440 <_ZN13SlideSelectorC2EP7ASpriteiii>
  43caec:	e59f30b0 	ldr	r3, [pc, #176]	; 43cba4 <_ZN14WeaponSelectorC2EP7ASpriteiii+0xdc>
  43caf0:	e08f5005 	add	r5, pc, r5
  43caf4:	e594702c 	ldr	r7, [r4, #44]
  43caf8:	e1a01006 	mov	r1, r6
  43cafc:	e3a02000 	mov	r2, #0	; 0x0
  43cb00:	e7953003 	ldr	r3, [r5, r3]
  43cb04:	e1a00007 	mov	r0, r7
  43cb08:	e58420c0 	str	r2, [r4, #192]
  43cb0c:	e3a02e7d 	mov	r2, #2000	; 0x7d0
  43cb10:	e5842038 	str	r2, [r4, #56]
  43cb14:	e3a02ffa 	mov	r2, #1000	; 0x3e8
  43cb18:	e584203c 	str	r2, [r4, #60]
  43cb1c:	e283208c 	add	r2, r3, #140	; 0x8c
  43cb20:	e584200c 	str	r2, [r4, #12]
  43cb24:	e2832008 	add	r2, r3, #8	; 0x8
  43cb28:	e283306c 	add	r3, r3, #108	; 0x6c
  43cb2c:	e884000c 	stm	r4, {r2, r3}
  43cb30:	e3a03064 	mov	r3, #100	; 0x64
  43cb34:	e5843034 	str	r3, [r4, #52]
  43cb38:	eb06b9af 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  43cb3c:	e1a03000 	mov	r3, r0
  43cb40:	e1a00007 	mov	r0, r7
  43cb44:	e5d31015 	ldrb	r1, [r3, #21]
  43cb48:	e5d33014 	ldrb	r3, [r3, #20]
  43cb4c:	e1831401 	orr	r1, r3, r1, lsl #8
  43cb50:	e6bf1071 	sxth	r1, r1
  43cb54:	eb06b9af 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  43cb58:	e59d2020 	ldr	r2, [sp, #32]
  43cb5c:	e28410b0 	add	r1, r4, #176	; 0xb0
  43cb60:	e1a03000 	mov	r3, r0
  43cb64:	e1a00004 	mov	r0, r4
  43cb68:	e5d3e003 	ldrb	lr, [r3, #3]
  43cb6c:	e5d3c002 	ldrb	ip, [r3, #2]
  43cb70:	e18cc40e 	orr	ip, ip, lr, lsl #8
  43cb74:	e6bfc07c 	sxth	ip, ip
  43cb78:	e584c0c4 	str	ip, [r4, #196]
  43cb7c:	e5d3c005 	ldrb	ip, [r3, #5]
  43cb80:	e5d33004 	ldrb	r3, [r3, #4]
  43cb84:	e183340c 	orr	r3, r3, ip, lsl #8
  43cb88:	e6bf3073 	sxth	r3, r3
  43cb8c:	e58430c8 	str	r3, [r4, #200]
  43cb90:	ebffd650 	bl	4324d8 <_ZNK10HudElement20calculateFrameRegionERN6glitch4core4rectIfEEi>
  43cb94:	e1a00004 	mov	r0, r4
  43cb98:	e28dd00c 	add	sp, sp, #12	; 0xc
  43cb9c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  43cba0:	00a489b4 	.word	0x00a489b4
  43cba4:	000035c0 	.word	0x000035c0

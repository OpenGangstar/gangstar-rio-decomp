/* _Z18getFrameModuleRectP7ASpriteiii
 * getFrameModuleRect(ASprite*, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4899
 * Address: 0x005cab2c  Size: 0x124
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:getFrameModuleRect
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4899
 * Status: analysis listing
 */

005cab2c <_Z18getFrameModuleRectP7ASpriteiii>:
  5cab2c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5cab30:	e1a05000 	mov	r5, r0
  5cab34:	e1a04001 	mov	r4, r1
  5cab38:	e1a01002 	mov	r1, r2
  5cab3c:	e3a02000 	mov	r2, #0	; 0x0
  5cab40:	e580200c 	str	r2, [r0, #12]
  5cab44:	e5852000 	str	r2, [r5]
  5cab48:	e1a00004 	mov	r0, r4
  5cab4c:	e5852004 	str	r2, [r5, #4]
  5cab50:	e1a0a003 	mov	sl, r3
  5cab54:	e5852008 	str	r2, [r5, #8]
  5cab58:	e59d9020 	ldr	r9, [sp, #32]
  5cab5c:	eb0081a6 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  5cab60:	e5d07015 	ldrb	r7, [r0, #21]
  5cab64:	e1a06000 	mov	r6, r0
  5cab68:	e5d03014 	ldrb	r3, [r0, #20]
  5cab6c:	e5d02001 	ldrb	r2, [r0, #1]
  5cab70:	e1837407 	orr	r7, r3, r7, lsl #8
  5cab74:	e5d03000 	ldrb	r3, [r0]
  5cab78:	e6bf7077 	sxth	r7, r7
  5cab7c:	e1833402 	orr	r3, r3, r2, lsl #8
  5cab80:	e6b73073 	sxtah	r3, r7, r3
  5cab84:	e1570003 	cmp	r7, r3
  5cab88:	ba00000b 	blt	5cabbc <_Z18getFrameModuleRectP7ASpriteiii+0x90>
  5cab8c:	ea00002d 	b	5cac48 <_Z18getFrameModuleRectP7ASpriteiii+0x11c>
  5cab90:	e5d62015 	ldrb	r2, [r6, #21]
  5cab94:	e2877001 	add	r7, r7, #1	; 0x1
  5cab98:	e5d63014 	ldrb	r3, [r6, #20]
  5cab9c:	e5d61001 	ldrb	r1, [r6, #1]
  5caba0:	e1832402 	orr	r2, r3, r2, lsl #8
  5caba4:	e5d63000 	ldrb	r3, [r6]
  5caba8:	e6bf2072 	sxth	r2, r2
  5cabac:	e1833401 	orr	r3, r3, r1, lsl #8
  5cabb0:	e6b23073 	sxtah	r3, r2, r3
  5cabb4:	e1530007 	cmp	r3, r7
  5cabb8:	da000022 	ble	5cac48 <_Z18getFrameModuleRectP7ASpriteiii+0x11c>
  5cabbc:	e1a01007 	mov	r1, r7
  5cabc0:	e1a00004 	mov	r0, r4
  5cabc4:	eb008193 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  5cabc8:	e5d02001 	ldrb	r2, [r0, #1]
  5cabcc:	e1a08000 	mov	r8, r0
  5cabd0:	e5d03000 	ldrb	r3, [r0]
  5cabd4:	e1833402 	orr	r3, r3, r2, lsl #8
  5cabd8:	e153000a 	cmp	r3, sl
  5cabdc:	1affffeb 	bne	5cab90 <_Z18getFrameModuleRectP7ASpriteiii+0x64>
  5cabe0:	e3590000 	cmp	r9, #0	; 0x0
  5cabe4:	e2499001 	sub	r9, r9, #1	; 0x1
  5cabe8:	caffffe8 	bgt	5cab90 <_Z18getFrameModuleRectP7ASpriteiii+0x64>
  5cabec:	e1a00004 	mov	r0, r4
  5cabf0:	e1a0100a 	mov	r1, sl
  5cabf4:	eb00818c 	bl	5eb22c <_ZNK7ASprite9GetModuleEi>
  5cabf8:	e5d81005 	ldrb	r1, [r8, #5]
  5cabfc:	e5d84003 	ldrb	r4, [r8, #3]
  5cac00:	e5d82002 	ldrb	r2, [r8, #2]
  5cac04:	e5d83004 	ldrb	r3, [r8, #4]
  5cac08:	e1822404 	orr	r2, r2, r4, lsl #8
  5cac0c:	e1833401 	orr	r3, r3, r1, lsl #8
  5cac10:	e6bf2072 	sxth	r2, r2
  5cac14:	e6bf3073 	sxth	r3, r3
  5cac18:	e5d0c009 	ldrb	ip, [r0, #9]
  5cac1c:	e5d06007 	ldrb	r6, [r0, #7]
  5cac20:	e5d01008 	ldrb	r1, [r0, #8]
  5cac24:	e5d04006 	ldrb	r4, [r0, #6]
  5cac28:	e181140c 	orr	r1, r1, ip, lsl #8
  5cac2c:	e5852000 	str	r2, [r5]
  5cac30:	e1840406 	orr	r0, r4, r6, lsl #8
  5cac34:	e5853004 	str	r3, [r5, #4]
  5cac38:	e6b22070 	sxtah	r2, r2, r0
  5cac3c:	e6b33071 	sxtah	r3, r3, r1
  5cac40:	e5852008 	str	r2, [r5, #8]
  5cac44:	e585300c 	str	r3, [r5, #12]
  5cac48:	e1a00005 	mov	r0, r5
  5cac4c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

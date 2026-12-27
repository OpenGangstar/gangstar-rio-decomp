/* _ZNK10HudElement6draw2dEv
 * HudElement::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15914
 * Address: 0x00432b84  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15914
 * Status: analysis listing
 */

00432b84 <_ZNK10HudElement6draw2dEv>:
  432b84:	e92d4010 	push	{r4, lr}
  432b88:	e5903024 	ldr	r3, [r0, #36]
  432b8c:	e24dd008 	sub	sp, sp, #8	; 0x8
  432b90:	e1a04000 	mov	r4, r0
  432b94:	e3130001 	tst	r3, #1	; 0x1
  432b98:	1a000001 	bne	432ba4 <_ZNK10HudElement6draw2dEv+0x20>
  432b9c:	e28dd008 	add	sp, sp, #8	; 0x8
  432ba0:	e8bd8010 	pop	{r4, pc}
  432ba4:	ebfffec9 	bl	4326d0 <_ZNK10HudElement8setAlphaEv>
  432ba8:	e5941030 	ldr	r1, [r4, #48]
  432bac:	e35100db 	cmp	r1, #219	; 0xdb
  432bb0:	135100d5 	cmpne	r1, #213	; 0xd5
  432bb4:	0a000012 	beq	432c04 <_ZNK10HudElement6draw2dEv+0x80>
  432bb8:	e35100d3 	cmp	r1, #211	; 0xd3
  432bbc:	0a000010 	beq	432c04 <_ZNK10HudElement6draw2dEv+0x80>
  432bc0:	e35100d4 	cmp	r1, #212	; 0xd4
  432bc4:	0a00000e 	beq	432c04 <_ZNK10HudElement6draw2dEv+0x80>
  432bc8:	e59f2050 	ldr	r2, [pc, #80]	; 432c20 <_ZNK10HudElement6draw2dEv+0x9c>
  432bcc:	e5d43010 	ldrb	r3, [r4, #16]
  432bd0:	e79f2002 	ldr	r2, [pc, r2]
  432bd4:	e2233001 	eor	r3, r3, #1	; 0x1
  432bd8:	e5922000 	ldr	r2, [r2]
  432bdc:	e0030392 	mul	r3, r2, r3
  432be0:	e3a0c000 	mov	ip, #0	; 0x0
  432be4:	e594002c 	ldr	r0, [r4, #44]
  432be8:	e1a0200c 	mov	r2, ip
  432bec:	e58dc000 	str	ip, [sp]
  432bf0:	eb06e383 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  432bf4:	e1a00004 	mov	r0, r4
  432bf8:	e28dd008 	add	sp, sp, #8	; 0x8
  432bfc:	e8bd4010 	pop	{r4, lr}
  432c00:	eaffff57 	b	432964 <_ZNK10HudElement10resetAlphaEv>
  432c04:	e59f1018 	ldr	r1, [pc, #24]	; 432c24 <_ZNK10HudElement6draw2dEv+0xa0>
  432c08:	e3a02000 	mov	r2, #0	; 0x0
  432c0c:	e1a03002 	mov	r3, r2
  432c10:	e79f1001 	ldr	r1, [pc, r1]
  432c14:	e5812000 	str	r2, [r1]
  432c18:	e5941030 	ldr	r1, [r4, #48]
  432c1c:	eaffffef 	b	432be0 <_ZNK10HudElement6draw2dEv+0x5c>
  432c20:	00a54694 	.word	0x00a54694
  432c24:	00a54654 	.word	0x00a54654

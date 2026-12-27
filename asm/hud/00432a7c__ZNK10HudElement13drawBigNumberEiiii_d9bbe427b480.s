/* _ZNK10HudElement13drawBigNumberEiiii
 * HudElement::drawBigNumber(int, int, int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35399
 * Address: 0x00432a7c  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35399
 * Status: analysis listing
 */

00432a7c <_ZNK10HudElement13drawBigNumberEiiii>:
  432a7c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  432a80:	e30acdae 	movw	ip, #44462	; 0xadae
  432a84:	e2814c27 	add	r4, r1, #9984	; 0x2700
  432a88:	e340c001 	movt	ip, #1	; 0x1
  432a8c:	e284400f 	add	r4, r4, #15	; 0xf
  432a90:	e24dd014 	sub	sp, sp, #20	; 0x14
  432a94:	e154000c 	cmp	r4, ip
  432a98:	e1a06000 	mov	r6, r0
  432a9c:	e1a04002 	mov	r4, r2
  432aa0:	e1a08003 	mov	r8, r3
  432aa4:	9a000001 	bls	432ab0 <_ZNK10HudElement13drawBigNumberEiiii+0x34>
  432aa8:	e28dd014 	add	sp, sp, #20	; 0x14
  432aac:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  432ab0:	e1a02001 	mov	r2, r1
  432ab4:	e59f10bc 	ldr	r1, [pc, #188]	; 432b78 <_ZNK10HudElement13drawBigNumberEiiii+0xfc>
  432ab8:	e28d7008 	add	r7, sp, #8	; 0x8
  432abc:	e1a00007 	mov	r0, r7
  432ac0:	e08f1001 	add	r1, pc, r1
  432ac4:	ebfcf9d0 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  432ac8:	e5dd9008 	ldrb	r9, [sp, #8]
  432acc:	e3590000 	cmp	r9, #0	; 0x0
  432ad0:	0afffff4 	beq	432aa8 <_ZNK10HudElement13drawBigNumberEiiii+0x2c>
  432ad4:	e3a05000 	mov	r5, #0	; 0x0
  432ad8:	e2853001 	add	r3, r5, #1	; 0x1
  432adc:	e3530004 	cmp	r3, #4	; 0x4
  432ae0:	c3a01000 	movgt	r1, #0	; 0x0
  432ae4:	d3a01001 	movle	r1, #1	; 0x1
  432ae8:	e7d72003 	ldrb	r2, [r7, r3]
  432aec:	e3520000 	cmp	r2, #0	; 0x0
  432af0:	03a01000 	moveq	r1, #0	; 0x0
  432af4:	e3510000 	cmp	r1, #0	; 0x0
  432af8:	16ef9072 	uxtbne	r9, r2
  432afc:	11a05003 	movne	r5, r3
  432b00:	1afffff4 	bne	432ad8 <_ZNK10HudElement13drawBigNumberEiiii+0x5c>
  432b04:	e0875005 	add	r5, r7, r5
  432b08:	ea000000 	b	432b10 <_ZNK10HudElement13drawBigNumberEiiii+0x94>
  432b0c:	e5759001 	ldrb	r9, [r5, #-1]!
  432b10:	e596b02c 	ldr	fp, [r6, #44]
  432b14:	e6af9079 	sxtb	r9, r9
  432b18:	e2899011 	add	r9, r9, #17	; 0x11
  432b1c:	e1a01009 	mov	r1, r9
  432b20:	e1a0000b 	mov	r0, fp
  432b24:	eb06e266 	bl	5eb4c4 <_ZNK7ASprite20GetFrameBoundingRectEi>
  432b28:	e1a01009 	mov	r1, r9
  432b2c:	e590a004 	ldr	sl, [r0, #4]
  432b30:	e1a0000b 	mov	r0, fp
  432b34:	eb06e262 	bl	5eb4c4 <_ZNK7ASprite20GetFrameBoundingRectEi>
  432b38:	e596202c 	ldr	r2, [r6, #44]
  432b3c:	e1a01009 	mov	r1, r9
  432b40:	e1a03008 	mov	r3, r8
  432b44:	e590c000 	ldr	ip, [r0]
  432b48:	e1a00002 	mov	r0, r2
  432b4c:	e3a02000 	mov	r2, #0	; 0x0
  432b50:	e58d2000 	str	r2, [sp]
  432b54:	e59d2038 	ldr	r2, [sp, #56]
  432b58:	e06ac00c 	rsb	ip, sl, ip
  432b5c:	e062c00c 	rsb	ip, r2, ip
  432b60:	e084400c 	add	r4, r4, ip
  432b64:	e1a02004 	mov	r2, r4
  432b68:	eb06e3a5 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  432b6c:	e1550007 	cmp	r5, r7
  432b70:	1affffe5 	bne	432b0c <_ZNK10HudElement13drawBigNumberEiiii+0x90>
  432b74:	eaffffcb 	b	432aa8 <_ZNK10HudElement13drawBigNumberEiiii+0x2c>
  432b78:	0091d350 	.word	0x0091d350

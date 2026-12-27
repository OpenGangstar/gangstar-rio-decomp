/* _ZNK10HudElement10drawNumberEiiii
 * HudElement::drawNumber(int, int, int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17054
 * Address: 0x0043297c  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17054
 * Status: analysis listing
 */

0043297c <_ZNK10HudElement10drawNumberEiiii>:
  43297c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  432980:	e30acdae 	movw	ip, #44462	; 0xadae
  432984:	e2814c27 	add	r4, r1, #9984	; 0x2700
  432988:	e340c001 	movt	ip, #1	; 0x1
  43298c:	e284400f 	add	r4, r4, #15	; 0xf
  432990:	e24dd014 	sub	sp, sp, #20	; 0x14
  432994:	e154000c 	cmp	r4, ip
  432998:	e1a06000 	mov	r6, r0
  43299c:	e1a04002 	mov	r4, r2
  4329a0:	e1a08003 	mov	r8, r3
  4329a4:	9a000001 	bls	4329b0 <_ZNK10HudElement10drawNumberEiiii+0x34>
  4329a8:	e28dd014 	add	sp, sp, #20	; 0x14
  4329ac:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4329b0:	e1a02001 	mov	r2, r1
  4329b4:	e59f10bc 	ldr	r1, [pc, #188]	; 432a78 <_ZNK10HudElement10drawNumberEiiii+0xfc>
  4329b8:	e28d7008 	add	r7, sp, #8	; 0x8
  4329bc:	e1a00007 	mov	r0, r7
  4329c0:	e08f1001 	add	r1, pc, r1
  4329c4:	ebfcfa10 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  4329c8:	e5dd9008 	ldrb	r9, [sp, #8]
  4329cc:	e3590000 	cmp	r9, #0	; 0x0
  4329d0:	0afffff4 	beq	4329a8 <_ZNK10HudElement10drawNumberEiiii+0x2c>
  4329d4:	e3a05000 	mov	r5, #0	; 0x0
  4329d8:	e2853001 	add	r3, r5, #1	; 0x1
  4329dc:	e3530004 	cmp	r3, #4	; 0x4
  4329e0:	c3a01000 	movgt	r1, #0	; 0x0
  4329e4:	d3a01001 	movle	r1, #1	; 0x1
  4329e8:	e7d72003 	ldrb	r2, [r7, r3]
  4329ec:	e3520000 	cmp	r2, #0	; 0x0
  4329f0:	03a01000 	moveq	r1, #0	; 0x0
  4329f4:	e3510000 	cmp	r1, #0	; 0x0
  4329f8:	16ef9072 	uxtbne	r9, r2
  4329fc:	11a05003 	movne	r5, r3
  432a00:	1afffff4 	bne	4329d8 <_ZNK10HudElement10drawNumberEiiii+0x5c>
  432a04:	e0875005 	add	r5, r7, r5
  432a08:	ea000000 	b	432a10 <_ZNK10HudElement10drawNumberEiiii+0x94>
  432a0c:	e5759001 	ldrb	r9, [r5, #-1]!
  432a10:	e596b02c 	ldr	fp, [r6, #44]
  432a14:	e6af9079 	sxtb	r9, r9
  432a18:	e2899004 	add	r9, r9, #4	; 0x4
  432a1c:	e1a01009 	mov	r1, r9
  432a20:	e1a0000b 	mov	r0, fp
  432a24:	eb06e2a6 	bl	5eb4c4 <_ZNK7ASprite20GetFrameBoundingRectEi>
  432a28:	e1a01009 	mov	r1, r9
  432a2c:	e590a004 	ldr	sl, [r0, #4]
  432a30:	e1a0000b 	mov	r0, fp
  432a34:	eb06e2a2 	bl	5eb4c4 <_ZNK7ASprite20GetFrameBoundingRectEi>
  432a38:	e596202c 	ldr	r2, [r6, #44]
  432a3c:	e1a01009 	mov	r1, r9
  432a40:	e1a03008 	mov	r3, r8
  432a44:	e590c000 	ldr	ip, [r0]
  432a48:	e1a00002 	mov	r0, r2
  432a4c:	e3a02000 	mov	r2, #0	; 0x0
  432a50:	e58d2000 	str	r2, [sp]
  432a54:	e59d2038 	ldr	r2, [sp, #56]
  432a58:	e06ac00c 	rsb	ip, sl, ip
  432a5c:	e062c00c 	rsb	ip, r2, ip
  432a60:	e084400c 	add	r4, r4, ip
  432a64:	e1a02004 	mov	r2, r4
  432a68:	eb06e3e5 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  432a6c:	e1550007 	cmp	r5, r7
  432a70:	1affffe5 	bne	432a0c <_ZNK10HudElement10drawNumberEiiii+0x90>
  432a74:	eaffffcb 	b	4329a8 <_ZNK10HudElement10drawNumberEiiii+0x2c>
  432a78:	0091d450 	.word	0x0091d450

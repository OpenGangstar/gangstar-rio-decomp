/* _ZNK7ASprite10PaintFrameEiiii
 * ASprite::PaintFrame(int, int, int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22462
 * Address: 0x005eba04  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite; source candidate from embedded path
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Alias symbol indices: 22462
 * Status: analysis listing
 */

005eba04 <_ZNK7ASprite10PaintFrameEiiii>:
  5eba04:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5eba08:	e1a05001 	mov	r5, r1
  5eba0c:	e5901004 	ldr	r1, [r0, #4]
  5eba10:	e1a0a002 	mov	sl, r2
  5eba14:	e1a02285 	lsl	r2, r5, #5
  5eba18:	e1a08003 	mov	r8, r3
  5eba1c:	e24dd008 	sub	sp, sp, #8	; 0x8
  5eba20:	e1a07000 	mov	r7, r0
  5eba24:	e5913028 	ldr	r3, [r1, #40]
  5eba28:	e0422105 	sub	r2, r2, r5, lsl #2
  5eba2c:	e0812002 	add	r2, r1, r2
  5eba30:	e59d9028 	ldr	r9, [sp, #40]
  5eba34:	e0821003 	add	r1, r2, r3
  5eba38:	e7d23003 	ldrb	r3, [r2, r3]
  5eba3c:	e5d16001 	ldrb	r6, [r1, #1]
  5eba40:	e1836406 	orr	r6, r3, r6, lsl #8
  5eba44:	e6bf6076 	sxth	r6, r6
  5eba48:	e3560000 	cmp	r6, #0	; 0x0
  5eba4c:	da000009 	ble	5eba78 <_ZNK7ASprite10PaintFrameEiiii+0x74>
  5eba50:	e3a04000 	mov	r4, #0	; 0x0
  5eba54:	e1a02004 	mov	r2, r4
  5eba58:	e1a00007 	mov	r0, r7
  5eba5c:	e2844001 	add	r4, r4, #1	; 0x1
  5eba60:	e1a01005 	mov	r1, r5
  5eba64:	e1a0300a 	mov	r3, sl
  5eba68:	e88d0300 	stm	sp, {r8, r9}
  5eba6c:	eb000003 	bl	5eba80 <_ZNK7ASprite12PaintFModuleEiiiii>
  5eba70:	e1560004 	cmp	r6, r4
  5eba74:	cafffff6 	bgt	5eba54 <_ZNK7ASprite10PaintFrameEiiii+0x50>
  5eba78:	e28dd008 	add	sp, sp, #8	; 0x8
  5eba7c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

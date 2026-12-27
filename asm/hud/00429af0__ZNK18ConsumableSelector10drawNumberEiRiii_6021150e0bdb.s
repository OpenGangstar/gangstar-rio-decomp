/* _ZNK18ConsumableSelector10drawNumberEiRiii
 * ConsumableSelector::drawNumber(int, int&, int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35355
 * Address: 0x00429af0  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ConsumableSelector
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35355
 * Status: analysis listing
 */

00429af0 <_ZNK18ConsumableSelector10drawNumberEiRiii>:
  429af0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  429af4:	e30acdae 	movw	ip, #44462	; 0xadae
  429af8:	e2814c27 	add	r4, r1, #9984	; 0x2700
  429afc:	e340c001 	movt	ip, #1	; 0x1
  429b00:	e284400f 	add	r4, r4, #15	; 0xf
  429b04:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  429b08:	e154000c 	cmp	r4, ip
  429b0c:	e1a05000 	mov	r5, r0
  429b10:	e1a06002 	mov	r6, r2
  429b14:	e58d300c 	str	r3, [sp, #12]
  429b18:	9a000001 	bls	429b24 <_ZNK18ConsumableSelector10drawNumberEiRiii+0x34>
  429b1c:	e28dd01c 	add	sp, sp, #28	; 0x1c
  429b20:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  429b24:	e1a02001 	mov	r2, r1
  429b28:	e59f10bc 	ldr	r1, [pc, #188]	; 429bec <_ZNK18ConsumableSelector10drawNumberEiRiii+0xfc>
  429b2c:	e28d7010 	add	r7, sp, #16	; 0x10
  429b30:	e1a00007 	mov	r0, r7
  429b34:	e08f1001 	add	r1, pc, r1
  429b38:	ebfd1db3 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  429b3c:	e5dd9010 	ldrb	r9, [sp, #16]
  429b40:	e3590000 	cmp	r9, #0	; 0x0
  429b44:	0afffff4 	beq	429b1c <_ZNK18ConsumableSelector10drawNumberEiRiii+0x2c>
  429b48:	e3a04000 	mov	r4, #0	; 0x0
  429b4c:	e2843001 	add	r3, r4, #1	; 0x1
  429b50:	e3530004 	cmp	r3, #4	; 0x4
  429b54:	c3a01000 	movgt	r1, #0	; 0x0
  429b58:	d3a01001 	movle	r1, #1	; 0x1
  429b5c:	e7d72003 	ldrb	r2, [r7, r3]
  429b60:	e3520000 	cmp	r2, #0	; 0x0
  429b64:	03a01000 	moveq	r1, #0	; 0x0
  429b68:	e3510000 	cmp	r1, #0	; 0x0
  429b6c:	16ef9072 	uxtbne	r9, r2
  429b70:	11a04003 	movne	r4, r3
  429b74:	1afffff4 	bne	429b4c <_ZNK18ConsumableSelector10drawNumberEiRiii+0x5c>
  429b78:	e0874004 	add	r4, r7, r4
  429b7c:	ea000000 	b	429b84 <_ZNK18ConsumableSelector10drawNumberEiRiii+0x94>
  429b80:	e5749001 	ldrb	r9, [r4, #-1]!
  429b84:	e595b02c 	ldr	fp, [r5, #44]
  429b88:	e6af9079 	sxtb	r9, r9
  429b8c:	e2899004 	add	r9, r9, #4	; 0x4
  429b90:	e5968000 	ldr	r8, [r6]
  429b94:	e1a01009 	mov	r1, r9
  429b98:	e1a0000b 	mov	r0, fp
  429b9c:	eb070648 	bl	5eb4c4 <_ZNK7ASprite20GetFrameBoundingRectEi>
  429ba0:	e1a01009 	mov	r1, r9
  429ba4:	e590a004 	ldr	sl, [r0, #4]
  429ba8:	e1a0000b 	mov	r0, fp
  429bac:	eb070644 	bl	5eb4c4 <_ZNK7ASprite20GetFrameBoundingRectEi>
  429bb0:	e59d300c 	ldr	r3, [sp, #12]
  429bb4:	e1a01009 	mov	r1, r9
  429bb8:	e5902000 	ldr	r2, [r0]
  429bbc:	e3a00000 	mov	r0, #0	; 0x0
  429bc0:	e58d0000 	str	r0, [sp]
  429bc4:	e06aa002 	rsb	sl, sl, r2
  429bc8:	e59d0040 	ldr	r0, [sp, #64]
  429bcc:	e08a8008 	add	r8, sl, r8
  429bd0:	e0602008 	rsb	r2, r0, r8
  429bd4:	e5862000 	str	r2, [r6]
  429bd8:	e595002c 	ldr	r0, [r5, #44]
  429bdc:	eb070788 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  429be0:	e1540007 	cmp	r4, r7
  429be4:	1affffe5 	bne	429b80 <_ZNK18ConsumableSelector10drawNumberEiRiii+0x90>
  429be8:	eaffffcb 	b	429b1c <_ZNK18ConsumableSelector10drawNumberEiRiii+0x2c>
  429bec:	009262dc 	.word	0x009262dc

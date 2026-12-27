/* _ZNK8SpyGauge6draw2dEv
 * SpyGauge::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8731
 * Address: 0x0043b688  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:SpyGauge
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8731
 * Status: analysis listing
 */

0043b688 <_ZNK8SpyGauge6draw2dEv>:
  43b688:	e59f3090 	ldr	r3, [pc, #144]	; 43b720 <_ZNK8SpyGauge6draw2dEv+0x98>
  43b68c:	e92d4030 	push	{r4, r5, lr}
  43b690:	e79f3003 	ldr	r3, [pc, r3]
  43b694:	e24dd00c 	sub	sp, sp, #12	; 0xc
  43b698:	e1a04000 	mov	r4, r0
  43b69c:	e5933000 	ldr	r3, [r3]
  43b6a0:	e3530000 	cmp	r3, #0	; 0x0
  43b6a4:	0a000002 	beq	43b6b4 <_ZNK8SpyGauge6draw2dEv+0x2c>
  43b6a8:	e5903024 	ldr	r3, [r0, #36]
  43b6ac:	e3130001 	tst	r3, #1	; 0x1
  43b6b0:	1a000001 	bne	43b6bc <_ZNK8SpyGauge6draw2dEv+0x34>
  43b6b4:	e28dd00c 	add	sp, sp, #12	; 0xc
  43b6b8:	e8bd8030 	pop	{r4, r5, pc}
  43b6bc:	ebfd5557 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  43b6c0:	eb046c91 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  43b6c4:	e2505000 	subs	r5, r0, #0	; 0x0
  43b6c8:	1afffff9 	bne	43b6b4 <_ZNK8SpyGauge6draw2dEv+0x2c>
  43b6cc:	e1a00004 	mov	r0, r4
  43b6d0:	ebffdd2b 	bl	432b84 <_ZNK10HudElement6draw2dEv>
  43b6d4:	e594002c 	ldr	r0, [r4, #44]
  43b6d8:	e59410b0 	ldr	r1, [r4, #176]
  43b6dc:	e1a02005 	mov	r2, r5
  43b6e0:	e1a03005 	mov	r3, r5
  43b6e4:	e58d5000 	str	r5, [sp]
  43b6e8:	eb06c0c5 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  43b6ec:	e594002c 	ldr	r0, [r4, #44]
  43b6f0:	e59410b4 	ldr	r1, [r4, #180]
  43b6f4:	e1a02005 	mov	r2, r5
  43b6f8:	e1a03005 	mov	r3, r5
  43b6fc:	e58d5000 	str	r5, [sp]
  43b700:	eb06c0bf 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  43b704:	e5942088 	ldr	r2, [r4, #136]
  43b708:	e594002c 	ldr	r0, [r4, #44]
  43b70c:	e1a03005 	mov	r3, r5
  43b710:	e3a0109d 	mov	r1, #157	; 0x9d
  43b714:	e58d5000 	str	r5, [sp]
  43b718:	eb06c0b9 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  43b71c:	eaffffe4 	b	43b6b4 <_ZNK8SpyGauge6draw2dEv+0x2c>
  43b720:	00a4d55c 	.word	0x00a4d55c

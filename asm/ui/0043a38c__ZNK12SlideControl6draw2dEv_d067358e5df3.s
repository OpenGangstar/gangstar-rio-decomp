/* _ZNK12SlideControl6draw2dEv
 * SlideControl::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7584
 * Address: 0x0043a38c  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SlideControl
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7584
 * Status: analysis listing
 */

0043a38c <_ZNK12SlideControl6draw2dEv>:
  43a38c:	e92d4070 	push	{r4, r5, r6, lr}
  43a390:	e5903024 	ldr	r3, [r0, #36]
  43a394:	e24dd008 	sub	sp, sp, #8	; 0x8
  43a398:	e1a04000 	mov	r4, r0
  43a39c:	e3130001 	tst	r3, #1	; 0x1
  43a3a0:	1a000001 	bne	43a3ac <_ZNK12SlideControl6draw2dEv+0x20>
  43a3a4:	e28dd008 	add	sp, sp, #8	; 0x8
  43a3a8:	e8bd8070 	pop	{r4, r5, r6, pc}
  43a3ac:	ebffe0c7 	bl	4326d0 <_ZNK10HudElement8setAlphaEv>
  43a3b0:	e59f3060 	ldr	r3, [pc, #96]	; 43a418 <_ZNK12SlideControl6draw2dEv+0x8c>
  43a3b4:	e3a05000 	mov	r5, #0	; 0x0
  43a3b8:	e594002c 	ldr	r0, [r4, #44]
  43a3bc:	e79f6003 	ldr	r6, [pc, r3]
  43a3c0:	e5941030 	ldr	r1, [r4, #48]
  43a3c4:	e1a02005 	mov	r2, r5
  43a3c8:	e5963000 	ldr	r3, [r6]
  43a3cc:	e58d5000 	str	r5, [sp]
  43a3d0:	eb06c58b 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  43a3d4:	edd67a00 	flds	s15, [r6]
  43a3d8:	eef87ae7 	fsitos	s15, s15
  43a3dc:	edd46a21 	flds	s13, [r4, #132]
  43a3e0:	ed947a20 	flds	s14, [r4, #128]
  43a3e4:	e594002c 	ldr	r0, [r4, #44]
  43a3e8:	e5941094 	ldr	r1, [r4, #148]
  43a3ec:	e58d5000 	str	r5, [sp]
  43a3f0:	ee777aa6 	fadds	s15, s15, s13
  43a3f4:	eebd7ac7 	ftosizs	s14, s14
  43a3f8:	eefd7ae7 	ftosizs	s15, s15
  43a3fc:	ee172a10 	fmrs	r2, s14
  43a400:	ee173a90 	fmrs	r3, s15
  43a404:	eb06c57e 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  43a408:	e1a00004 	mov	r0, r4
  43a40c:	e28dd008 	add	sp, sp, #8	; 0x8
  43a410:	e8bd4070 	pop	{r4, r5, r6, lr}
  43a414:	eaffe152 	b	432964 <_ZNK10HudElement10resetAlphaEv>
  43a418:	00a4cea8 	.word	0x00a4cea8

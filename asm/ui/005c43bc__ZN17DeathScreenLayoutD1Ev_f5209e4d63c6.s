/* _ZN17DeathScreenLayoutD1Ev
 * DeathScreenLayout::~DeathScreenLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29172
 * Address: 0x005c43bc  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:DeathScreenLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29172
 * Status: analysis listing
 */

005c43bc <_ZN17DeathScreenLayoutD1Ev>:
  5c43bc:	e92d4070 	push	{r4, r5, r6, lr}
  5c43c0:	e59f4050 	ldr	r4, [pc, #80]	; 5c4418 <_ZN17DeathScreenLayoutD1Ev+0x5c>
  5c43c4:	e59f3050 	ldr	r3, [pc, #80]	; 5c441c <_ZN17DeathScreenLayoutD1Ev+0x60>
  5c43c8:	e1a05000 	mov	r5, r0
  5c43cc:	e08f4004 	add	r4, pc, r4
  5c43d0:	e3a00000 	mov	r0, #0	; 0x0
  5c43d4:	e7943003 	ldr	r3, [r4, r3]
  5c43d8:	e2833008 	add	r3, r3, #8	; 0x8
  5c43dc:	e5853000 	str	r3, [r5]
  5c43e0:	eb0eda64 	bl	97ad78 <_ZN7gameswf10clearFontsEPNS_13PlayerContextE>
  5c43e4:	e3a00000 	mov	r0, #0	; 0x0
  5c43e8:	eb0edb40 	bl	97b0f0 <_ZN7gameswf23clearGlyphTextureCachesEPNS_13PlayerContextE>
  5c43ec:	e59f302c 	ldr	r3, [pc, #44]	; 5c4420 <_ZN17DeathScreenLayoutD1Ev+0x64>
  5c43f0:	e5d52008 	ldrb	r2, [r5, #8]
  5c43f4:	e7943003 	ldr	r3, [r4, r3]
  5c43f8:	e3520000 	cmp	r2, #0	; 0x0
  5c43fc:	e2833008 	add	r3, r3, #8	; 0x8
  5c4400:	e5853000 	str	r3, [r5]
  5c4404:	0a000001 	beq	5c4410 <_ZN17DeathScreenLayoutD1Ev+0x54>
  5c4408:	e1a00005 	mov	r0, r5
  5c440c:	ebffce64 	bl	5b7da4 <_ZN18SpecialFlashLayout7ReleaseEv>
  5c4410:	e1a00005 	mov	r0, r5
  5c4414:	e8bd8070 	pop	{r4, r5, r6, pc}
  5c4418:	008c10d8 	.word	0x008c10d8
  5c441c:	00002f70 	.word	0x00002f70
  5c4420:	000038d4 	.word	0x000038d4

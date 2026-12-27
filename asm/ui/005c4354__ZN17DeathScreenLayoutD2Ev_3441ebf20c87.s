/* _ZN17DeathScreenLayoutD2Ev
 * DeathScreenLayout::~DeathScreenLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7443
 * Address: 0x005c4354  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:DeathScreenLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7443
 * Status: analysis listing
 */

005c4354 <_ZN17DeathScreenLayoutD2Ev>:
  5c4354:	e92d4070 	push	{r4, r5, r6, lr}
  5c4358:	e59f4050 	ldr	r4, [pc, #80]	; 5c43b0 <_ZN17DeathScreenLayoutD2Ev+0x5c>
  5c435c:	e59f3050 	ldr	r3, [pc, #80]	; 5c43b4 <_ZN17DeathScreenLayoutD2Ev+0x60>
  5c4360:	e1a05000 	mov	r5, r0
  5c4364:	e08f4004 	add	r4, pc, r4
  5c4368:	e3a00000 	mov	r0, #0	; 0x0
  5c436c:	e7943003 	ldr	r3, [r4, r3]
  5c4370:	e2833008 	add	r3, r3, #8	; 0x8
  5c4374:	e5853000 	str	r3, [r5]
  5c4378:	eb0eda7e 	bl	97ad78 <_ZN7gameswf10clearFontsEPNS_13PlayerContextE>
  5c437c:	e3a00000 	mov	r0, #0	; 0x0
  5c4380:	eb0edb5a 	bl	97b0f0 <_ZN7gameswf23clearGlyphTextureCachesEPNS_13PlayerContextE>
  5c4384:	e59f302c 	ldr	r3, [pc, #44]	; 5c43b8 <_ZN17DeathScreenLayoutD2Ev+0x64>
  5c4388:	e5d52008 	ldrb	r2, [r5, #8]
  5c438c:	e7943003 	ldr	r3, [r4, r3]
  5c4390:	e3520000 	cmp	r2, #0	; 0x0
  5c4394:	e2833008 	add	r3, r3, #8	; 0x8
  5c4398:	e5853000 	str	r3, [r5]
  5c439c:	0a000001 	beq	5c43a8 <_ZN17DeathScreenLayoutD2Ev+0x54>
  5c43a0:	e1a00005 	mov	r0, r5
  5c43a4:	ebffce7e 	bl	5b7da4 <_ZN18SpecialFlashLayout7ReleaseEv>
  5c43a8:	e1a00005 	mov	r0, r5
  5c43ac:	e8bd8070 	pop	{r4, r5, r6, pc}
  5c43b0:	008c1140 	.word	0x008c1140
  5c43b4:	00002f70 	.word	0x00002f70
  5c43b8:	000038d4 	.word	0x000038d4

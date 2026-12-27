/* _ZN16InGameTextLayoutD2Ev
 * InGameTextLayout::~InGameTextLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26599
 * Address: 0x005bc188  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26599
 * Status: analysis listing
 */

005bc188 <_ZN16InGameTextLayoutD2Ev>:
  5bc188:	e92d4070 	push	{r4, r5, r6, lr}
  5bc18c:	e59f4050 	ldr	r4, [pc, #80]	; 5bc1e4 <_ZN16InGameTextLayoutD2Ev+0x5c>
  5bc190:	e59f3050 	ldr	r3, [pc, #80]	; 5bc1e8 <_ZN16InGameTextLayoutD2Ev+0x60>
  5bc194:	e1a05000 	mov	r5, r0
  5bc198:	e08f4004 	add	r4, pc, r4
  5bc19c:	e3a00000 	mov	r0, #0	; 0x0
  5bc1a0:	e7943003 	ldr	r3, [r4, r3]
  5bc1a4:	e2833008 	add	r3, r3, #8	; 0x8
  5bc1a8:	e5853000 	str	r3, [r5]
  5bc1ac:	eb0efaf1 	bl	97ad78 <_ZN7gameswf10clearFontsEPNS_13PlayerContextE>
  5bc1b0:	e3a00000 	mov	r0, #0	; 0x0
  5bc1b4:	eb0efbcd 	bl	97b0f0 <_ZN7gameswf23clearGlyphTextureCachesEPNS_13PlayerContextE>
  5bc1b8:	e59f302c 	ldr	r3, [pc, #44]	; 5bc1ec <_ZN16InGameTextLayoutD2Ev+0x64>
  5bc1bc:	e5d52008 	ldrb	r2, [r5, #8]
  5bc1c0:	e7943003 	ldr	r3, [r4, r3]
  5bc1c4:	e3520000 	cmp	r2, #0	; 0x0
  5bc1c8:	e2833008 	add	r3, r3, #8	; 0x8
  5bc1cc:	e5853000 	str	r3, [r5]
  5bc1d0:	0a000001 	beq	5bc1dc <_ZN16InGameTextLayoutD2Ev+0x54>
  5bc1d4:	e1a00005 	mov	r0, r5
  5bc1d8:	ebffeef1 	bl	5b7da4 <_ZN18SpecialFlashLayout7ReleaseEv>
  5bc1dc:	e1a00005 	mov	r0, r5
  5bc1e0:	e8bd8070 	pop	{r4, r5, r6, pc}
  5bc1e4:	008c930c 	.word	0x008c930c
  5bc1e8:	000022dc 	.word	0x000022dc
  5bc1ec:	000038d4 	.word	0x000038d4

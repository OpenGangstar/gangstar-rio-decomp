/* _ZN14MainMenuLayoutD2Ev
 * MainMenuLayout::~MainMenuLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11814
 * Address: 0x005c0084  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MainMenuLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11814
 * Status: analysis listing
 */

005c0084 <_ZN14MainMenuLayoutD2Ev>:
  5c0084:	e92d4070 	push	{r4, r5, r6, lr}
  5c0088:	e59f4050 	ldr	r4, [pc, #80]	; 5c00e0 <_ZN14MainMenuLayoutD2Ev+0x5c>
  5c008c:	e59f3050 	ldr	r3, [pc, #80]	; 5c00e4 <_ZN14MainMenuLayoutD2Ev+0x60>
  5c0090:	e1a05000 	mov	r5, r0
  5c0094:	e08f4004 	add	r4, pc, r4
  5c0098:	e3a00000 	mov	r0, #0	; 0x0
  5c009c:	e7943003 	ldr	r3, [r4, r3]
  5c00a0:	e2833008 	add	r3, r3, #8	; 0x8
  5c00a4:	e5853000 	str	r3, [r5]
  5c00a8:	eb0eeb32 	bl	97ad78 <_ZN7gameswf10clearFontsEPNS_13PlayerContextE>
  5c00ac:	e3a00000 	mov	r0, #0	; 0x0
  5c00b0:	eb0eec0e 	bl	97b0f0 <_ZN7gameswf23clearGlyphTextureCachesEPNS_13PlayerContextE>
  5c00b4:	e59f302c 	ldr	r3, [pc, #44]	; 5c00e8 <_ZN14MainMenuLayoutD2Ev+0x64>
  5c00b8:	e5d52008 	ldrb	r2, [r5, #8]
  5c00bc:	e7943003 	ldr	r3, [r4, r3]
  5c00c0:	e3520000 	cmp	r2, #0	; 0x0
  5c00c4:	e2833008 	add	r3, r3, #8	; 0x8
  5c00c8:	e5853000 	str	r3, [r5]
  5c00cc:	0a000001 	beq	5c00d8 <_ZN14MainMenuLayoutD2Ev+0x54>
  5c00d0:	e1a00005 	mov	r0, r5
  5c00d4:	ebffdf32 	bl	5b7da4 <_ZN18SpecialFlashLayout7ReleaseEv>
  5c00d8:	e1a00005 	mov	r0, r5
  5c00dc:	e8bd8070 	pop	{r4, r5, r6, pc}
  5c00e0:	008c5410 	.word	0x008c5410
  5c00e4:	000007fc 	.word	0x000007fc
  5c00e8:	000038d4 	.word	0x000038d4

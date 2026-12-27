/* _ZN14MainMenuLayoutD1Ev
 * MainMenuLayout::~MainMenuLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 803
 * Address: 0x005c00ec  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MainMenuLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 803
 * Status: analysis listing
 */

005c00ec <_ZN14MainMenuLayoutD1Ev>:
  5c00ec:	e92d4070 	push	{r4, r5, r6, lr}
  5c00f0:	e59f4050 	ldr	r4, [pc, #80]	; 5c0148 <_ZN14MainMenuLayoutD1Ev+0x5c>
  5c00f4:	e59f3050 	ldr	r3, [pc, #80]	; 5c014c <_ZN14MainMenuLayoutD1Ev+0x60>
  5c00f8:	e1a05000 	mov	r5, r0
  5c00fc:	e08f4004 	add	r4, pc, r4
  5c0100:	e3a00000 	mov	r0, #0	; 0x0
  5c0104:	e7943003 	ldr	r3, [r4, r3]
  5c0108:	e2833008 	add	r3, r3, #8	; 0x8
  5c010c:	e5853000 	str	r3, [r5]
  5c0110:	eb0eeb18 	bl	97ad78 <_ZN7gameswf10clearFontsEPNS_13PlayerContextE>
  5c0114:	e3a00000 	mov	r0, #0	; 0x0
  5c0118:	eb0eebf4 	bl	97b0f0 <_ZN7gameswf23clearGlyphTextureCachesEPNS_13PlayerContextE>
  5c011c:	e59f302c 	ldr	r3, [pc, #44]	; 5c0150 <_ZN14MainMenuLayoutD1Ev+0x64>
  5c0120:	e5d52008 	ldrb	r2, [r5, #8]
  5c0124:	e7943003 	ldr	r3, [r4, r3]
  5c0128:	e3520000 	cmp	r2, #0	; 0x0
  5c012c:	e2833008 	add	r3, r3, #8	; 0x8
  5c0130:	e5853000 	str	r3, [r5]
  5c0134:	0a000001 	beq	5c0140 <_ZN14MainMenuLayoutD1Ev+0x54>
  5c0138:	e1a00005 	mov	r0, r5
  5c013c:	ebffdf18 	bl	5b7da4 <_ZN18SpecialFlashLayout7ReleaseEv>
  5c0140:	e1a00005 	mov	r0, r5
  5c0144:	e8bd8070 	pop	{r4, r5, r6, pc}
  5c0148:	008c53a8 	.word	0x008c53a8
  5c014c:	000007fc 	.word	0x000007fc
  5c0150:	000038d4 	.word	0x000038d4

/* _ZN16InGameTextLayoutD1Ev
 * InGameTextLayout::~InGameTextLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22531
 * Address: 0x005bc1f0  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22531
 * Status: analysis listing
 */

005bc1f0 <_ZN16InGameTextLayoutD1Ev>:
  5bc1f0:	e92d4070 	push	{r4, r5, r6, lr}
  5bc1f4:	e59f4050 	ldr	r4, [pc, #80]	; 5bc24c <_ZN16InGameTextLayoutD1Ev+0x5c>
  5bc1f8:	e59f3050 	ldr	r3, [pc, #80]	; 5bc250 <_ZN16InGameTextLayoutD1Ev+0x60>
  5bc1fc:	e1a05000 	mov	r5, r0
  5bc200:	e08f4004 	add	r4, pc, r4
  5bc204:	e3a00000 	mov	r0, #0	; 0x0
  5bc208:	e7943003 	ldr	r3, [r4, r3]
  5bc20c:	e2833008 	add	r3, r3, #8	; 0x8
  5bc210:	e5853000 	str	r3, [r5]
  5bc214:	eb0efad7 	bl	97ad78 <_ZN7gameswf10clearFontsEPNS_13PlayerContextE>
  5bc218:	e3a00000 	mov	r0, #0	; 0x0
  5bc21c:	eb0efbb3 	bl	97b0f0 <_ZN7gameswf23clearGlyphTextureCachesEPNS_13PlayerContextE>
  5bc220:	e59f302c 	ldr	r3, [pc, #44]	; 5bc254 <_ZN16InGameTextLayoutD1Ev+0x64>
  5bc224:	e5d52008 	ldrb	r2, [r5, #8]
  5bc228:	e7943003 	ldr	r3, [r4, r3]
  5bc22c:	e3520000 	cmp	r2, #0	; 0x0
  5bc230:	e2833008 	add	r3, r3, #8	; 0x8
  5bc234:	e5853000 	str	r3, [r5]
  5bc238:	0a000001 	beq	5bc244 <_ZN16InGameTextLayoutD1Ev+0x54>
  5bc23c:	e1a00005 	mov	r0, r5
  5bc240:	ebffeed7 	bl	5b7da4 <_ZN18SpecialFlashLayout7ReleaseEv>
  5bc244:	e1a00005 	mov	r0, r5
  5bc248:	e8bd8070 	pop	{r4, r5, r6, pc}
  5bc24c:	008c92a4 	.word	0x008c92a4
  5bc250:	000022dc 	.word	0x000022dc
  5bc254:	000038d4 	.word	0x000038d4

/* _ZN19CarRentalShopLayoutD2Ev
 * CarRentalShopLayout::~CarRentalShopLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8950
 * Address: 0x005c1898  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CarRentalShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8950
 * Status: analysis listing
 */

005c1898 <_ZN19CarRentalShopLayoutD2Ev>:
  5c1898:	e92d4070 	push	{r4, r5, r6, lr}
  5c189c:	e59f4060 	ldr	r4, [pc, #96]	; 5c1904 <_ZN19CarRentalShopLayoutD2Ev+0x6c>
  5c18a0:	e59f2060 	ldr	r2, [pc, #96]	; 5c1908 <_ZN19CarRentalShopLayoutD2Ev+0x70>
  5c18a4:	e1a05000 	mov	r5, r0
  5c18a8:	e08f4004 	add	r4, pc, r4
  5c18ac:	e59f3058 	ldr	r3, [pc, #88]	; 5c190c <_ZN19CarRentalShopLayoutD2Ev+0x74>
  5c18b0:	e7942002 	ldr	r2, [r4, r2]
  5c18b4:	e7943003 	ldr	r3, [r4, r3]
  5c18b8:	e2833008 	add	r3, r3, #8	; 0x8
  5c18bc:	e5803000 	str	r3, [r0]
  5c18c0:	e5d20000 	ldrb	r0, [r2]
  5c18c4:	e3500000 	cmp	r0, #0	; 0x0
  5c18c8:	1a000000 	bne	5c18d0 <_ZN19CarRentalShopLayoutD2Ev+0x38>
  5c18cc:	eb0ee529 	bl	97ad78 <_ZN7gameswf10clearFontsEPNS_13PlayerContextE>
  5c18d0:	e3a00000 	mov	r0, #0	; 0x0
  5c18d4:	eb0ee605 	bl	97b0f0 <_ZN7gameswf23clearGlyphTextureCachesEPNS_13PlayerContextE>
  5c18d8:	e59f3030 	ldr	r3, [pc, #48]	; 5c1910 <_ZN19CarRentalShopLayoutD2Ev+0x78>
  5c18dc:	e5d52008 	ldrb	r2, [r5, #8]
  5c18e0:	e7943003 	ldr	r3, [r4, r3]
  5c18e4:	e3520000 	cmp	r2, #0	; 0x0
  5c18e8:	e2833008 	add	r3, r3, #8	; 0x8
  5c18ec:	e5853000 	str	r3, [r5]
  5c18f0:	0a000001 	beq	5c18fc <_ZN19CarRentalShopLayoutD2Ev+0x64>
  5c18f4:	e1a00005 	mov	r0, r5
  5c18f8:	ebffd929 	bl	5b7da4 <_ZN18SpecialFlashLayout7ReleaseEv>
  5c18fc:	e1a00005 	mov	r0, r5
  5c1900:	e8bd8070 	pop	{r4, r5, r6, pc}
  5c1904:	008c3bfc 	.word	0x008c3bfc
  5c1908:	00003d30 	.word	0x00003d30
  5c190c:	0000495c 	.word	0x0000495c
  5c1910:	000038d4 	.word	0x000038d4

/* _ZN19CarRentalShopLayoutD1Ev
 * CarRentalShopLayout::~CarRentalShopLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16091
 * Address: 0x005c1914  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CarRentalShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16091
 * Status: analysis listing
 */

005c1914 <_ZN19CarRentalShopLayoutD1Ev>:
  5c1914:	e92d4070 	push	{r4, r5, r6, lr}
  5c1918:	e59f4060 	ldr	r4, [pc, #96]	; 5c1980 <_ZN19CarRentalShopLayoutD1Ev+0x6c>
  5c191c:	e59f2060 	ldr	r2, [pc, #96]	; 5c1984 <_ZN19CarRentalShopLayoutD1Ev+0x70>
  5c1920:	e1a05000 	mov	r5, r0
  5c1924:	e08f4004 	add	r4, pc, r4
  5c1928:	e59f3058 	ldr	r3, [pc, #88]	; 5c1988 <_ZN19CarRentalShopLayoutD1Ev+0x74>
  5c192c:	e7942002 	ldr	r2, [r4, r2]
  5c1930:	e7943003 	ldr	r3, [r4, r3]
  5c1934:	e2833008 	add	r3, r3, #8	; 0x8
  5c1938:	e5803000 	str	r3, [r0]
  5c193c:	e5d20000 	ldrb	r0, [r2]
  5c1940:	e3500000 	cmp	r0, #0	; 0x0
  5c1944:	1a000000 	bne	5c194c <_ZN19CarRentalShopLayoutD1Ev+0x38>
  5c1948:	eb0ee50a 	bl	97ad78 <_ZN7gameswf10clearFontsEPNS_13PlayerContextE>
  5c194c:	e3a00000 	mov	r0, #0	; 0x0
  5c1950:	eb0ee5e6 	bl	97b0f0 <_ZN7gameswf23clearGlyphTextureCachesEPNS_13PlayerContextE>
  5c1954:	e59f3030 	ldr	r3, [pc, #48]	; 5c198c <_ZN19CarRentalShopLayoutD1Ev+0x78>
  5c1958:	e5d52008 	ldrb	r2, [r5, #8]
  5c195c:	e7943003 	ldr	r3, [r4, r3]
  5c1960:	e3520000 	cmp	r2, #0	; 0x0
  5c1964:	e2833008 	add	r3, r3, #8	; 0x8
  5c1968:	e5853000 	str	r3, [r5]
  5c196c:	0a000001 	beq	5c1978 <_ZN19CarRentalShopLayoutD1Ev+0x64>
  5c1970:	e1a00005 	mov	r0, r5
  5c1974:	ebffd90a 	bl	5b7da4 <_ZN18SpecialFlashLayout7ReleaseEv>
  5c1978:	e1a00005 	mov	r0, r5
  5c197c:	e8bd8070 	pop	{r4, r5, r6, pc}
  5c1980:	008c3b80 	.word	0x008c3b80
  5c1984:	00003d30 	.word	0x00003d30
  5c1988:	0000495c 	.word	0x0000495c
  5c198c:	000038d4 	.word	0x000038d4

/* _ZN16CustomShopLayoutD1Ev
 * CustomShopLayout::~CustomShopLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5061
 * Address: 0x005c124c  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5061
 * Status: analysis listing
 */

005c124c <_ZN16CustomShopLayoutD1Ev>:
  5c124c:	e92d4070 	push	{r4, r5, r6, lr}
  5c1250:	e59f407c 	ldr	r4, [pc, #124]	; 5c12d4 <_ZN16CustomShopLayoutD1Ev+0x88>
  5c1254:	e59f207c 	ldr	r2, [pc, #124]	; 5c12d8 <_ZN16CustomShopLayoutD1Ev+0x8c>
  5c1258:	e1a05000 	mov	r5, r0
  5c125c:	e08f4004 	add	r4, pc, r4
  5c1260:	e59f3074 	ldr	r3, [pc, #116]	; 5c12dc <_ZN16CustomShopLayoutD1Ev+0x90>
  5c1264:	e7942002 	ldr	r2, [r4, r2]
  5c1268:	e7943003 	ldr	r3, [r4, r3]
  5c126c:	e2833008 	add	r3, r3, #8	; 0x8
  5c1270:	e5803000 	str	r3, [r0]
  5c1274:	e5d26000 	ldrb	r6, [r2]
  5c1278:	e3560000 	cmp	r6, #0	; 0x0
  5c127c:	1a000007 	bne	5c12a0 <_ZN16CustomShopLayoutD1Ev+0x54>
  5c1280:	e590300c 	ldr	r3, [r0, #12]
  5c1284:	e5933024 	ldr	r3, [r3, #36]
  5c1288:	e1a00003 	mov	r0, r3
  5c128c:	e5933000 	ldr	r3, [r3]
  5c1290:	e1a0e00f 	mov	lr, pc
  5c1294:	e593f07c 	ldr	pc, [r3, #124]
  5c1298:	e1a00006 	mov	r0, r6
  5c129c:	eb0ee6b5 	bl	97ad78 <_ZN7gameswf10clearFontsEPNS_13PlayerContextE>
  5c12a0:	e3a00000 	mov	r0, #0	; 0x0
  5c12a4:	eb0ee791 	bl	97b0f0 <_ZN7gameswf23clearGlyphTextureCachesEPNS_13PlayerContextE>
  5c12a8:	e59f3030 	ldr	r3, [pc, #48]	; 5c12e0 <_ZN16CustomShopLayoutD1Ev+0x94>
  5c12ac:	e5d52008 	ldrb	r2, [r5, #8]
  5c12b0:	e7943003 	ldr	r3, [r4, r3]
  5c12b4:	e3520000 	cmp	r2, #0	; 0x0
  5c12b8:	e2833008 	add	r3, r3, #8	; 0x8
  5c12bc:	e5853000 	str	r3, [r5]
  5c12c0:	0a000001 	beq	5c12cc <_ZN16CustomShopLayoutD1Ev+0x80>
  5c12c4:	e1a00005 	mov	r0, r5
  5c12c8:	ebffdab5 	bl	5b7da4 <_ZN18SpecialFlashLayout7ReleaseEv>
  5c12cc:	e1a00005 	mov	r0, r5
  5c12d0:	e8bd8070 	pop	{r4, r5, r6, pc}
  5c12d4:	008c4248 	.word	0x008c4248
  5c12d8:	00003d30 	.word	0x00003d30
  5c12dc:	000016ec 	.word	0x000016ec
  5c12e0:	000038d4 	.word	0x000038d4

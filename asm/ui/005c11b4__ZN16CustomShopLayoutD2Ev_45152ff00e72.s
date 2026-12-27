/* _ZN16CustomShopLayoutD2Ev
 * CustomShopLayout::~CustomShopLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11449
 * Address: 0x005c11b4  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11449
 * Status: analysis listing
 */

005c11b4 <_ZN16CustomShopLayoutD2Ev>:
  5c11b4:	e92d4070 	push	{r4, r5, r6, lr}
  5c11b8:	e59f407c 	ldr	r4, [pc, #124]	; 5c123c <_ZN16CustomShopLayoutD2Ev+0x88>
  5c11bc:	e59f207c 	ldr	r2, [pc, #124]	; 5c1240 <_ZN16CustomShopLayoutD2Ev+0x8c>
  5c11c0:	e1a05000 	mov	r5, r0
  5c11c4:	e08f4004 	add	r4, pc, r4
  5c11c8:	e59f3074 	ldr	r3, [pc, #116]	; 5c1244 <_ZN16CustomShopLayoutD2Ev+0x90>
  5c11cc:	e7942002 	ldr	r2, [r4, r2]
  5c11d0:	e7943003 	ldr	r3, [r4, r3]
  5c11d4:	e2833008 	add	r3, r3, #8	; 0x8
  5c11d8:	e5803000 	str	r3, [r0]
  5c11dc:	e5d26000 	ldrb	r6, [r2]
  5c11e0:	e3560000 	cmp	r6, #0	; 0x0
  5c11e4:	1a000007 	bne	5c1208 <_ZN16CustomShopLayoutD2Ev+0x54>
  5c11e8:	e590300c 	ldr	r3, [r0, #12]
  5c11ec:	e5933024 	ldr	r3, [r3, #36]
  5c11f0:	e1a00003 	mov	r0, r3
  5c11f4:	e5933000 	ldr	r3, [r3]
  5c11f8:	e1a0e00f 	mov	lr, pc
  5c11fc:	e593f07c 	ldr	pc, [r3, #124]
  5c1200:	e1a00006 	mov	r0, r6
  5c1204:	eb0ee6db 	bl	97ad78 <_ZN7gameswf10clearFontsEPNS_13PlayerContextE>
  5c1208:	e3a00000 	mov	r0, #0	; 0x0
  5c120c:	eb0ee7b7 	bl	97b0f0 <_ZN7gameswf23clearGlyphTextureCachesEPNS_13PlayerContextE>
  5c1210:	e59f3030 	ldr	r3, [pc, #48]	; 5c1248 <_ZN16CustomShopLayoutD2Ev+0x94>
  5c1214:	e5d52008 	ldrb	r2, [r5, #8]
  5c1218:	e7943003 	ldr	r3, [r4, r3]
  5c121c:	e3520000 	cmp	r2, #0	; 0x0
  5c1220:	e2833008 	add	r3, r3, #8	; 0x8
  5c1224:	e5853000 	str	r3, [r5]
  5c1228:	0a000001 	beq	5c1234 <_ZN16CustomShopLayoutD2Ev+0x80>
  5c122c:	e1a00005 	mov	r0, r5
  5c1230:	ebffdadb 	bl	5b7da4 <_ZN18SpecialFlashLayout7ReleaseEv>
  5c1234:	e1a00005 	mov	r0, r5
  5c1238:	e8bd8070 	pop	{r4, r5, r6, pc}
  5c123c:	008c42e0 	.word	0x008c42e0
  5c1240:	00003d30 	.word	0x00003d30
  5c1244:	000016ec 	.word	0x000016ec
  5c1248:	000038d4 	.word	0x000038d4

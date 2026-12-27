/* _ZN7MenuMgr13EnterShopMenuEb
 * MenuMgr::EnterShopMenu(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25123
 * Address: 0x005c5964  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25123
 * Status: analysis listing
 */

005c5964 <_ZN7MenuMgr13EnterShopMenuEb>:
  5c5964:	e92d4070 	push	{r4, r5, r6, lr}
  5c5968:	e2515000 	subs	r5, r1, #0	; 0x0
  5c596c:	e1a04000 	mov	r4, r0
  5c5970:	0a000002 	beq	5c5980 <_ZN7MenuMgr13EnterShopMenuEb+0x1c>
  5c5974:	e59030b0 	ldr	r3, [r0, #176]
  5c5978:	e3530000 	cmp	r3, #0	; 0x0
  5c597c:	0a000001 	beq	5c5988 <_ZN7MenuMgr13EnterShopMenuEb+0x24>
  5c5980:	e5c450b6 	strb	r5, [r4, #182]
  5c5984:	e8bd8070 	pop	{r4, r5, r6, pc}
  5c5988:	eb00000b 	bl	5c59bc <_ZN7MenuMgr14LoadShopsFlashEv>
  5c598c:	eafffffb 	b	5c5980 <_ZN7MenuMgr13EnterShopMenuEb+0x1c>

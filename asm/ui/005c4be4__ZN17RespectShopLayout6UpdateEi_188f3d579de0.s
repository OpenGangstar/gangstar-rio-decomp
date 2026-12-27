/* _ZN17RespectShopLayout6UpdateEi
 * RespectShopLayout::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28354
 * Address: 0x005c4be4  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:RespectShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28354
 * Status: analysis listing
 */

005c4be4 <_ZN17RespectShopLayout6UpdateEi>:
  5c4be4:	e92d4070 	push	{r4, r5, r6, lr}
  5c4be8:	e1a04000 	mov	r4, r0
  5c4bec:	e1a05001 	mov	r5, r1
  5c4bf0:	ebf72f85 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5c4bf4:	eb000365 	bl	5c5990 <_ZN7MenuMgr13GetShopsFlashEv>
  5c4bf8:	e1a01005 	mov	r1, r5
  5c4bfc:	e5840004 	str	r0, [r4, #4]
  5c4c00:	e1a00004 	mov	r0, r4
  5c4c04:	e8bd4070 	pop	{r4, r5, r6, lr}
  5c4c08:	eaffdb2b 	b	5bb8bc <_ZN18SpecialFlashLayout6UpdateEi>

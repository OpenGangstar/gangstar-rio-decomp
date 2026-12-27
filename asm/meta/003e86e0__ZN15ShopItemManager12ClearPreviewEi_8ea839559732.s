/* _ZN15ShopItemManager12ClearPreviewEi
 * ShopItemManager::ClearPreview(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34848
 * Address: 0x003e86e0  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34848
 * Status: analysis listing
 */

003e86e0 <_ZN15ShopItemManager12ClearPreviewEi>:
  3e86e0:	e92d4010 	push	{r4, lr}
  3e86e4:	ebfffe72 	bl	3e80b4 <_ZN15ShopItemManager11getShopItemEi>
  3e86e8:	e3a01000 	mov	r1, #0	; 0x0
  3e86ec:	e5903000 	ldr	r3, [r0]
  3e86f0:	e1a0e00f 	mov	lr, pc
  3e86f4:	e593f034 	ldr	pc, [r3, #52]
  3e86f8:	e8bd8010 	pop	{r4, pc}

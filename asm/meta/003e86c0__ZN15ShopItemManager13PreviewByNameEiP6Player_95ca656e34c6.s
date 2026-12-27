/* _ZN15ShopItemManager13PreviewByNameEiP6Player
 * ShopItemManager::PreviewByName(int, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34183
 * Address: 0x003e86c0  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34183
 * Status: analysis listing
 */

003e86c0 <_ZN15ShopItemManager13PreviewByNameEiP6Player>:
  3e86c0:	e92d4010 	push	{r4, lr}
  3e86c4:	e1a04002 	mov	r4, r2
  3e86c8:	ebfffe97 	bl	3e812c <_ZN15ShopItemManager17getShopItemByNameEi>
  3e86cc:	e1a01004 	mov	r1, r4
  3e86d0:	e5903000 	ldr	r3, [r0]
  3e86d4:	e1a0e00f 	mov	lr, pc
  3e86d8:	e593f030 	ldr	pc, [r3, #48]
  3e86dc:	e8bd8010 	pop	{r4, pc}

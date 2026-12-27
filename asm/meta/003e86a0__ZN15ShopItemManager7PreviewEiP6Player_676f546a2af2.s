/* _ZN15ShopItemManager7PreviewEiP6Player
 * ShopItemManager::Preview(int, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1099
 * Address: 0x003e86a0  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1099
 * Status: analysis listing
 */

003e86a0 <_ZN15ShopItemManager7PreviewEiP6Player>:
  3e86a0:	e92d4010 	push	{r4, lr}
  3e86a4:	e1a04002 	mov	r4, r2
  3e86a8:	ebfffe81 	bl	3e80b4 <_ZN15ShopItemManager11getShopItemEi>
  3e86ac:	e1a01004 	mov	r1, r4
  3e86b0:	e5903000 	ldr	r3, [r0]
  3e86b4:	e1a0e00f 	mov	lr, pc
  3e86b8:	e593f030 	ldr	pc, [r3, #48]
  3e86bc:	e8bd8010 	pop	{r4, pc}

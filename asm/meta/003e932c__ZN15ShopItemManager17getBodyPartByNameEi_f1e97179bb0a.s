/* _ZN15ShopItemManager17getBodyPartByNameEi
 * ShopItemManager::getBodyPartByName(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9861
 * Address: 0x003e932c  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9861
 * Status: analysis listing
 */

003e932c <_ZN15ShopItemManager17getBodyPartByNameEi>:
  3e932c:	e92d4010 	push	{r4, lr}
  3e9330:	ebfffc7a 	bl	3e8520 <_ZN15ShopItemManager19getCustomItemByNameEi>
  3e9334:	e8bd4010 	pop	{r4, lr}
  3e9338:	ea0347a0 	b	4bb1c0 <_ZN10CustomItem11GetBodyPartEv>

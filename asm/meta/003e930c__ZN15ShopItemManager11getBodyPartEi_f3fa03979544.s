/* _ZN15ShopItemManager11getBodyPartEi
 * ShopItemManager::getBodyPart(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11979
 * Address: 0x003e930c  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11979
 * Status: analysis listing
 */

003e930c <_ZN15ShopItemManager11getBodyPartEi>:
  3e930c:	e92d4010 	push	{r4, lr}
  3e9310:	ebfffc02 	bl	3e8320 <_ZN15ShopItemManager13getCustomItemEi>
  3e9314:	e8bd4010 	pop	{r4, lr}
  3e9318:	ea0347a8 	b	4bb1c0 <_ZN10CustomItem11GetBodyPartEv>

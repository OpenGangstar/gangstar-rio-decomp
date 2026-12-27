/* _ZN15ShopItemManager7getNameEi
 * ShopItemManager::getName(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27093
 * Address: 0x003e957c  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27093
 * Status: analysis listing
 */

003e957c <_ZN15ShopItemManager7getNameEi>:
  3e957c:	e92d4010 	push	{r4, lr}
  3e9580:	ebfffacb 	bl	3e80b4 <_ZN15ShopItemManager11getShopItemEi>
  3e9584:	e5900004 	ldr	r0, [r0, #4]
  3e9588:	e8bd8010 	pop	{r4, pc}

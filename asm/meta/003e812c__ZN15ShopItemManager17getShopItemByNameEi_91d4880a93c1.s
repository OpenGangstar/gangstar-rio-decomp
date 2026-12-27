/* _ZN15ShopItemManager17getShopItemByNameEi
 * ShopItemManager::getShopItemByName(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13870
 * Address: 0x003e812c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13870
 * Status: analysis listing
 */

003e812c <_ZN15ShopItemManager17getShopItemByNameEi>:
  3e812c:	e92d4070 	push	{r4, r5, r6, lr}
  3e8130:	e1a05000 	mov	r5, r0
  3e8134:	e1a04001 	mov	r4, r1
  3e8138:	eb000063 	bl	3e82cc <_ZN15ShopItemManager19getWeaponItemByNameEi>
  3e813c:	e3500000 	cmp	r0, #0	; 0x0
  3e8140:	18bd8070 	popne	{r4, r5, r6, pc}
  3e8144:	e1a00005 	mov	r0, r5
  3e8148:	e1a01004 	mov	r1, r4
  3e814c:	eb0000f3 	bl	3e8520 <_ZN15ShopItemManager19getCustomItemByNameEi>
  3e8150:	e3500000 	cmp	r0, #0	; 0x0
  3e8154:	18bd8070 	popne	{r4, r5, r6, pc}
  3e8158:	e1a00005 	mov	r0, r5
  3e815c:	e1a01004 	mov	r1, r4
  3e8160:	e8bd4070 	pop	{r4, r5, r6, lr}
  3e8164:	ea000140 	b	3e866c <_ZN15ShopItemManager22getCarRentalItemByNameEi>

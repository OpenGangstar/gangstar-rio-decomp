/* _ZN15ShopItemManager11getShopItemEi
 * ShopItemManager::getShopItem(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25218
 * Address: 0x003e80b4  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25218
 * Status: analysis listing
 */

003e80b4 <_ZN15ShopItemManager11getShopItemEi>:
  3e80b4:	e92d4070 	push	{r4, r5, r6, lr}
  3e80b8:	e1a05000 	mov	r5, r0
  3e80bc:	e1a04001 	mov	r4, r1
  3e80c0:	eb000028 	bl	3e8168 <_ZN15ShopItemManager13getWeaponItemEi>
  3e80c4:	e3500000 	cmp	r0, #0	; 0x0
  3e80c8:	18bd8070 	popne	{r4, r5, r6, pc}
  3e80cc:	e1a00005 	mov	r0, r5
  3e80d0:	e1a01004 	mov	r1, r4
  3e80d4:	eb000091 	bl	3e8320 <_ZN15ShopItemManager13getCustomItemEi>
  3e80d8:	e3500000 	cmp	r0, #0	; 0x0
  3e80dc:	18bd8070 	popne	{r4, r5, r6, pc}
  3e80e0:	e1a00005 	mov	r0, r5
  3e80e4:	e1a01004 	mov	r1, r4
  3e80e8:	e8bd4070 	pop	{r4, r5, r6, lr}
  3e80ec:	ea00012a 	b	3e859c <_ZN15ShopItemManager16getCarRentalItemEi>

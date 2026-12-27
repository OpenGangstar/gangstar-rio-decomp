/* _ZN15ShopItemManager11getShopItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * ShopItemManager::getShopItem(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29107
 * Address: 0x003e80f0  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29107
 * Status: analysis listing
 */

003e80f0 <_ZN15ShopItemManager11getShopItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  3e80f0:	e92d4070 	push	{r4, r5, r6, lr}
  3e80f4:	e1a05000 	mov	r5, r0
  3e80f8:	e1a04001 	mov	r4, r1
  3e80fc:	eb00002e 	bl	3e81bc <_ZN15ShopItemManager13getWeaponItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3e8100:	e3500000 	cmp	r0, #0	; 0x0
  3e8104:	18bd8070 	popne	{r4, r5, r6, pc}
  3e8108:	e1a00005 	mov	r0, r5
  3e810c:	e1a01004 	mov	r1, r4
  3e8110:	eb0000a1 	bl	3e839c <_ZN15ShopItemManager13getCustomItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3e8114:	e3500000 	cmp	r0, #0	; 0x0
  3e8118:	18bd8070 	popne	{r4, r5, r6, pc}
  3e811c:	e1a00005 	mov	r0, r5
  3e8120:	e1a01004 	mov	r1, r4
  3e8124:	e8bd4070 	pop	{r4, r5, r6, lr}
  3e8128:	ea000128 	b	3e85d0 <_ZN15ShopItemManager16getCarRentalItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>

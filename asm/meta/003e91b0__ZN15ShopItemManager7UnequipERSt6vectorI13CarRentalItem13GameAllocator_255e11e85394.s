/* _ZN15ShopItemManager7UnequipERSt6vectorI13CarRentalItem13GameAllocatorIS1_EEP6Player
 * ShopItemManager::Unequip(std::vector<CarRentalItem, GameAllocator<CarRentalItem> >&, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36019
 * Address: 0x003e91b0  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36019
 * Status: analysis listing
 */

003e91b0 <_ZN15ShopItemManager7UnequipERSt6vectorI13CarRentalItem13GameAllocatorIS1_EEP6Player>:
  3e91b0:	e92d4070 	push	{r4, r5, r6, lr}
  3e91b4:	e1a04001 	mov	r4, r1
  3e91b8:	e1a06002 	mov	r6, r2
  3e91bc:	e5915000 	ldr	r5, [r1]
  3e91c0:	ea000002 	b	3e91d0 <_ZN15ShopItemManager7UnequipERSt6vectorI13CarRentalItem13GameAllocatorIS1_EEP6Player+0x20>
  3e91c4:	e515303c 	ldr	r3, [r5, #-60]
  3e91c8:	e1a0e00f 	mov	lr, pc
  3e91cc:	e593f020 	ldr	pc, [r3, #32]
  3e91d0:	e594c004 	ldr	ip, [r4, #4]
  3e91d4:	e1a03005 	mov	r3, r5
  3e91d8:	e1a01006 	mov	r1, r6
  3e91dc:	e285503c 	add	r5, r5, #60	; 0x3c
  3e91e0:	e15c0003 	cmp	ip, r3
  3e91e4:	e1a00003 	mov	r0, r3
  3e91e8:	1afffff5 	bne	3e91c4 <_ZN15ShopItemManager7UnequipERSt6vectorI13CarRentalItem13GameAllocatorIS1_EEP6Player+0x14>
  3e91ec:	e8bd8070 	pop	{r4, r5, r6, pc}

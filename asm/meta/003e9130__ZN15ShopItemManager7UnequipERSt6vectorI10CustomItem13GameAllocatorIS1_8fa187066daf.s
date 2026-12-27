/* _ZN15ShopItemManager7UnequipERSt6vectorI10CustomItem13GameAllocatorIS1_EEP6Player
 * ShopItemManager::Unequip(std::vector<CustomItem, GameAllocator<CustomItem> >&, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35847
 * Address: 0x003e9130  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35847
 * Status: analysis listing
 */

003e9130 <_ZN15ShopItemManager7UnequipERSt6vectorI10CustomItem13GameAllocatorIS1_EEP6Player>:
  3e9130:	e92d4070 	push	{r4, r5, r6, lr}
  3e9134:	e1a04001 	mov	r4, r1
  3e9138:	e1a06002 	mov	r6, r2
  3e913c:	e5915000 	ldr	r5, [r1]
  3e9140:	ea000002 	b	3e9150 <_ZN15ShopItemManager7UnequipERSt6vectorI10CustomItem13GameAllocatorIS1_EEP6Player+0x20>
  3e9144:	e5153050 	ldr	r3, [r5, #-80]
  3e9148:	e1a0e00f 	mov	lr, pc
  3e914c:	e593f020 	ldr	pc, [r3, #32]
  3e9150:	e594c004 	ldr	ip, [r4, #4]
  3e9154:	e1a03005 	mov	r3, r5
  3e9158:	e1a01006 	mov	r1, r6
  3e915c:	e2855050 	add	r5, r5, #80	; 0x50
  3e9160:	e15c0003 	cmp	ip, r3
  3e9164:	e1a00003 	mov	r0, r3
  3e9168:	1afffff5 	bne	3e9144 <_ZN15ShopItemManager7UnequipERSt6vectorI10CustomItem13GameAllocatorIS1_EEP6Player+0x14>
  3e916c:	e8bd8070 	pop	{r4, r5, r6, pc}

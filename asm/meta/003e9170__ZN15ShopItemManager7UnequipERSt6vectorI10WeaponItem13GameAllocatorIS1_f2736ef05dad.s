/* _ZN15ShopItemManager7UnequipERSt6vectorI10WeaponItem13GameAllocatorIS1_EEP6Player
 * ShopItemManager::Unequip(std::vector<WeaponItem, GameAllocator<WeaponItem> >&, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19254
 * Address: 0x003e9170  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19254
 * Status: analysis listing
 */

003e9170 <_ZN15ShopItemManager7UnequipERSt6vectorI10WeaponItem13GameAllocatorIS1_EEP6Player>:
  3e9170:	e92d4070 	push	{r4, r5, r6, lr}
  3e9174:	e1a04001 	mov	r4, r1
  3e9178:	e1a06002 	mov	r6, r2
  3e917c:	e5915000 	ldr	r5, [r1]
  3e9180:	ea000002 	b	3e9190 <_ZN15ShopItemManager7UnequipERSt6vectorI10WeaponItem13GameAllocatorIS1_EEP6Player+0x20>
  3e9184:	e5153050 	ldr	r3, [r5, #-80]
  3e9188:	e1a0e00f 	mov	lr, pc
  3e918c:	e593f020 	ldr	pc, [r3, #32]
  3e9190:	e594c004 	ldr	ip, [r4, #4]
  3e9194:	e1a03005 	mov	r3, r5
  3e9198:	e1a01006 	mov	r1, r6
  3e919c:	e2855050 	add	r5, r5, #80	; 0x50
  3e91a0:	e15c0003 	cmp	ip, r3
  3e91a4:	e1a00003 	mov	r0, r3
  3e91a8:	1afffff5 	bne	3e9184 <_ZN15ShopItemManager7UnequipERSt6vectorI10WeaponItem13GameAllocatorIS1_EEP6Player+0x14>
  3e91ac:	e8bd8070 	pop	{r4, r5, r6, pc}

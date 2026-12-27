/* _ZN15ShopItemManager4LockERSt6vectorI10WeaponItem13GameAllocatorIS1_EEP6Player
 * ShopItemManager::Lock(std::vector<WeaponItem, GameAllocator<WeaponItem> >&, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 911
 * Address: 0x003e8e40  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 911
 * Status: analysis listing
 */

003e8e40 <_ZN15ShopItemManager4LockERSt6vectorI10WeaponItem13GameAllocatorIS1_EEP6Player>:
  3e8e40:	e92d4070 	push	{r4, r5, r6, lr}
  3e8e44:	e1a04001 	mov	r4, r1
  3e8e48:	e1a06002 	mov	r6, r2
  3e8e4c:	e5915000 	ldr	r5, [r1]
  3e8e50:	ea000002 	b	3e8e60 <_ZN15ShopItemManager4LockERSt6vectorI10WeaponItem13GameAllocatorIS1_EEP6Player+0x20>
  3e8e54:	e5153050 	ldr	r3, [r5, #-80]
  3e8e58:	e1a0e00f 	mov	lr, pc
  3e8e5c:	e593f010 	ldr	pc, [r3, #16]
  3e8e60:	e594c004 	ldr	ip, [r4, #4]
  3e8e64:	e1a03005 	mov	r3, r5
  3e8e68:	e1a01006 	mov	r1, r6
  3e8e6c:	e2855050 	add	r5, r5, #80	; 0x50
  3e8e70:	e15c0003 	cmp	ip, r3
  3e8e74:	e1a00003 	mov	r0, r3
  3e8e78:	1afffff5 	bne	3e8e54 <_ZN15ShopItemManager4LockERSt6vectorI10WeaponItem13GameAllocatorIS1_EEP6Player+0x14>
  3e8e7c:	e8bd8070 	pop	{r4, r5, r6, pc}

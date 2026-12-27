/* _ZN15ShopItemManager4LockERSt6vectorI10CustomItem13GameAllocatorIS1_EEP6Player
 * ShopItemManager::Lock(std::vector<CustomItem, GameAllocator<CustomItem> >&, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29230
 * Address: 0x003e8e00  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29230
 * Status: analysis listing
 */

003e8e00 <_ZN15ShopItemManager4LockERSt6vectorI10CustomItem13GameAllocatorIS1_EEP6Player>:
  3e8e00:	e92d4070 	push	{r4, r5, r6, lr}
  3e8e04:	e1a04001 	mov	r4, r1
  3e8e08:	e1a06002 	mov	r6, r2
  3e8e0c:	e5915000 	ldr	r5, [r1]
  3e8e10:	ea000002 	b	3e8e20 <_ZN15ShopItemManager4LockERSt6vectorI10CustomItem13GameAllocatorIS1_EEP6Player+0x20>
  3e8e14:	e5153050 	ldr	r3, [r5, #-80]
  3e8e18:	e1a0e00f 	mov	lr, pc
  3e8e1c:	e593f010 	ldr	pc, [r3, #16]
  3e8e20:	e594c004 	ldr	ip, [r4, #4]
  3e8e24:	e1a03005 	mov	r3, r5
  3e8e28:	e1a01006 	mov	r1, r6
  3e8e2c:	e2855050 	add	r5, r5, #80	; 0x50
  3e8e30:	e15c0003 	cmp	ip, r3
  3e8e34:	e1a00003 	mov	r0, r3
  3e8e38:	1afffff5 	bne	3e8e14 <_ZN15ShopItemManager4LockERSt6vectorI10CustomItem13GameAllocatorIS1_EEP6Player+0x14>
  3e8e3c:	e8bd8070 	pop	{r4, r5, r6, pc}

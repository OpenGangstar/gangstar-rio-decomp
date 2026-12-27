/* _ZN15ShopItemManager4LockERSt6vectorI13CarRentalItem13GameAllocatorIS1_EEP6Player
 * ShopItemManager::Lock(std::vector<CarRentalItem, GameAllocator<CarRentalItem> >&, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14899
 * Address: 0x003e8e80  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14899
 * Status: analysis listing
 */

003e8e80 <_ZN15ShopItemManager4LockERSt6vectorI13CarRentalItem13GameAllocatorIS1_EEP6Player>:
  3e8e80:	e92d4070 	push	{r4, r5, r6, lr}
  3e8e84:	e1a04001 	mov	r4, r1
  3e8e88:	e1a06002 	mov	r6, r2
  3e8e8c:	e5915000 	ldr	r5, [r1]
  3e8e90:	ea000002 	b	3e8ea0 <_ZN15ShopItemManager4LockERSt6vectorI13CarRentalItem13GameAllocatorIS1_EEP6Player+0x20>
  3e8e94:	e515303c 	ldr	r3, [r5, #-60]
  3e8e98:	e1a0e00f 	mov	lr, pc
  3e8e9c:	e593f010 	ldr	pc, [r3, #16]
  3e8ea0:	e594c004 	ldr	ip, [r4, #4]
  3e8ea4:	e1a03005 	mov	r3, r5
  3e8ea8:	e1a01006 	mov	r1, r6
  3e8eac:	e285503c 	add	r5, r5, #60	; 0x3c
  3e8eb0:	e15c0003 	cmp	ip, r3
  3e8eb4:	e1a00003 	mov	r0, r3
  3e8eb8:	1afffff5 	bne	3e8e94 <_ZN15ShopItemManager4LockERSt6vectorI13CarRentalItem13GameAllocatorIS1_EEP6Player+0x14>
  3e8ebc:	e8bd8070 	pop	{r4, r5, r6, pc}

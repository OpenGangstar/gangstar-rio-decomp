/* _ZN15ShopItemManager4LockERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player
 * ShopItemManager::Lock(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8469
 * Address: 0x003e8cf0  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8469
 * Status: analysis listing
 */

003e8cf0 <_ZN15ShopItemManager4LockERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player>:
  3e8cf0:	e92d4010 	push	{r4, lr}
  3e8cf4:	e2524000 	subs	r4, r2, #0	; 0x0
  3e8cf8:	0a000007 	beq	3e8d1c <_ZN15ShopItemManager4LockERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0x2c>
  3e8cfc:	ebfffcfb 	bl	3e80f0 <_ZN15ShopItemManager11getShopItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3e8d00:	e2503000 	subs	r3, r0, #0	; 0x0
  3e8d04:	08bd8010 	popeq	{r4, pc}
  3e8d08:	e5933000 	ldr	r3, [r3]
  3e8d0c:	e1a01004 	mov	r1, r4
  3e8d10:	e1a0e00f 	mov	lr, pc
  3e8d14:	e593f010 	ldr	pc, [r3, #16]
  3e8d18:	e8bd8010 	pop	{r4, pc}
  3e8d1c:	e59f3014 	ldr	r3, [pc, #20]	; 3e8d38 <_ZN15ShopItemManager4LockERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0x48>
  3e8d20:	e79f3003 	ldr	r3, [pc, r3]
  3e8d24:	e5934000 	ldr	r4, [r3]
  3e8d28:	ebfffcf0 	bl	3e80f0 <_ZN15ShopItemManager11getShopItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3e8d2c:	e2503000 	subs	r3, r0, #0	; 0x0
  3e8d30:	1afffff4 	bne	3e8d08 <_ZN15ShopItemManager4LockERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0x18>
  3e8d34:	e8bd8010 	pop	{r4, pc}
  3e8d38:	00a9fecc 	.word	0x00a9fecc

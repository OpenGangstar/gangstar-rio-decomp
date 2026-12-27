/* _ZN15ShopItemManager6UnlockERKSbIcSt11char_traitsIcE13GameAllocatorIcEEbP6Player
 * ShopItemManager::Unlock(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&, bool, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20723
 * Address: 0x003e8f2c  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20723
 * Status: analysis listing
 */

003e8f2c <_ZN15ShopItemManager6UnlockERKSbIcSt11char_traitsIcE13GameAllocatorIcEEbP6Player>:
  3e8f2c:	e92d4070 	push	{r4, r5, r6, lr}
  3e8f30:	e2534000 	subs	r4, r3, #0	; 0x0
  3e8f34:	e1a06002 	mov	r6, r2
  3e8f38:	0a00000e 	beq	3e8f78 <_ZN15ShopItemManager6UnlockERKSbIcSt11char_traitsIcE13GameAllocatorIcEEbP6Player+0x4c>
  3e8f3c:	ebfffc6b 	bl	3e80f0 <_ZN15ShopItemManager11getShopItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3e8f40:	e2505000 	subs	r5, r0, #0	; 0x0
  3e8f44:	08bd8070 	popeq	{r4, r5, r6, pc}
  3e8f48:	e1a01004 	mov	r1, r4
  3e8f4c:	e5953000 	ldr	r3, [r5]
  3e8f50:	e1a0e00f 	mov	lr, pc
  3e8f54:	e593f014 	ldr	pc, [r3, #20]
  3e8f58:	e3560000 	cmp	r6, #0	; 0x0
  3e8f5c:	18bd8070 	popne	{r4, r5, r6, pc}
  3e8f60:	e1a00005 	mov	r0, r5
  3e8f64:	e1a01006 	mov	r1, r6
  3e8f68:	e5953000 	ldr	r3, [r5]
  3e8f6c:	e1a0e00f 	mov	lr, pc
  3e8f70:	e593f02c 	ldr	pc, [r3, #44]
  3e8f74:	e8bd8070 	pop	{r4, r5, r6, pc}
  3e8f78:	e59f3014 	ldr	r3, [pc, #20]	; 3e8f94 <_ZN15ShopItemManager6UnlockERKSbIcSt11char_traitsIcE13GameAllocatorIcEEbP6Player+0x68>
  3e8f7c:	e79f3003 	ldr	r3, [pc, r3]
  3e8f80:	e5934000 	ldr	r4, [r3]
  3e8f84:	ebfffc59 	bl	3e80f0 <_ZN15ShopItemManager11getShopItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3e8f88:	e2505000 	subs	r5, r0, #0	; 0x0
  3e8f8c:	1affffed 	bne	3e8f48 <_ZN15ShopItemManager6UnlockERKSbIcSt11char_traitsIcE13GameAllocatorIcEEbP6Player+0x1c>
  3e8f90:	e8bd8070 	pop	{r4, r5, r6, pc}
  3e8f94:	00a9fc70 	.word	0x00a9fc70

/* _ZN15ShopItemManager8IsBoughtERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player
 * ShopItemManager::IsBought(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25555
 * Address: 0x003e88fc  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25555
 * Status: analysis listing
 */

003e88fc <_ZN15ShopItemManager8IsBoughtERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player>:
  3e88fc:	e92d4070 	push	{r4, r5, r6, lr}
  3e8900:	e2526000 	subs	r6, r2, #0	; 0x0
  3e8904:	e1a04001 	mov	r4, r1
  3e8908:	0a00000e 	beq	3e8948 <_ZN15ShopItemManager8IsBoughtERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0x4c>
  3e890c:	e1a01004 	mov	r1, r4
  3e8910:	ebfffdf6 	bl	3e80f0 <_ZN15ShopItemManager11getShopItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3e8914:	e2505000 	subs	r5, r0, #0	; 0x0
  3e8918:	0a000004 	beq	3e8930 <_ZN15ShopItemManager8IsBoughtERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0x34>
  3e891c:	e5953000 	ldr	r3, [r5]
  3e8920:	e1a01006 	mov	r1, r6
  3e8924:	e1a0e00f 	mov	lr, pc
  3e8928:	e593f000 	ldr	pc, [r3]
  3e892c:	e8bd8070 	pop	{r4, r5, r6, pc}
  3e8930:	e59f0020 	ldr	r0, [pc, #32]	; 3e8958 <_ZN15ShopItemManager8IsBoughtERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0x5c>
  3e8934:	e5941000 	ldr	r1, [r4]
  3e8938:	e08f0000 	add	r0, pc, r0
  3e893c:	eb147171 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3e8940:	e1a00005 	mov	r0, r5
  3e8944:	e8bd8070 	pop	{r4, r5, r6, pc}
  3e8948:	e59f300c 	ldr	r3, [pc, #12]	; 3e895c <_ZN15ShopItemManager8IsBoughtERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0x60>
  3e894c:	e79f3003 	ldr	r3, [pc, r3]
  3e8950:	e5936000 	ldr	r6, [r3]
  3e8954:	eaffffec 	b	3e890c <_ZN15ShopItemManager8IsBoughtERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0x10>
  3e8958:	009458b0 	.word	0x009458b0
  3e895c:	00aa02a0 	.word	0x00aa02a0

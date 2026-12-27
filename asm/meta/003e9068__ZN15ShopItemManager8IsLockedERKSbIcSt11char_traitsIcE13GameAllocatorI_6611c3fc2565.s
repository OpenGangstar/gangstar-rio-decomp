/* _ZN15ShopItemManager8IsLockedERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player
 * ShopItemManager::IsLocked(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2559
 * Address: 0x003e9068  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2559
 * Status: analysis listing
 */

003e9068 <_ZN15ShopItemManager8IsLockedERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player>:
  3e9068:	e92d4070 	push	{r4, r5, r6, lr}
  3e906c:	e2526000 	subs	r6, r2, #0	; 0x0
  3e9070:	e1a04001 	mov	r4, r1
  3e9074:	0a00000e 	beq	3e90b4 <_ZN15ShopItemManager8IsLockedERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0x4c>
  3e9078:	e1a01004 	mov	r1, r4
  3e907c:	ebfffc1b 	bl	3e80f0 <_ZN15ShopItemManager11getShopItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3e9080:	e2505000 	subs	r5, r0, #0	; 0x0
  3e9084:	0a000004 	beq	3e909c <_ZN15ShopItemManager8IsLockedERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0x34>
  3e9088:	e5953000 	ldr	r3, [r5]
  3e908c:	e1a01006 	mov	r1, r6
  3e9090:	e1a0e00f 	mov	lr, pc
  3e9094:	e593f00c 	ldr	pc, [r3, #12]
  3e9098:	e8bd8070 	pop	{r4, r5, r6, pc}
  3e909c:	e59f0020 	ldr	r0, [pc, #32]	; 3e90c4 <_ZN15ShopItemManager8IsLockedERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0x5c>
  3e90a0:	e5941000 	ldr	r1, [r4]
  3e90a4:	e08f0000 	add	r0, pc, r0
  3e90a8:	eb146f96 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3e90ac:	e1a00005 	mov	r0, r5
  3e90b0:	e8bd8070 	pop	{r4, r5, r6, pc}
  3e90b4:	e59f300c 	ldr	r3, [pc, #12]	; 3e90c8 <_ZN15ShopItemManager8IsLockedERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0x60>
  3e90b8:	e79f3003 	ldr	r3, [pc, r3]
  3e90bc:	e5936000 	ldr	r6, [r3]
  3e90c0:	eaffffec 	b	3e9078 <_ZN15ShopItemManager8IsLockedERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0x10>
  3e90c4:	009451fc 	.word	0x009451fc
  3e90c8:	00a9fb34 	.word	0x00a9fb34

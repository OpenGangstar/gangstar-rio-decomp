/* _ZN15ShopItemManager8ThrowOutERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player
 * ShopItemManager::ThrowOut(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16144
 * Address: 0x003e8a10  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16144
 * Status: analysis listing
 */

003e8a10 <_ZN15ShopItemManager8ThrowOutERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player>:
  3e8a10:	e92d4010 	push	{r4, lr}
  3e8a14:	e2524000 	subs	r4, r2, #0	; 0x0
  3e8a18:	0a000007 	beq	3e8a3c <_ZN15ShopItemManager8ThrowOutERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0x2c>
  3e8a1c:	ebfffdb3 	bl	3e80f0 <_ZN15ShopItemManager11getShopItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3e8a20:	e2503000 	subs	r3, r0, #0	; 0x0
  3e8a24:	08bd8010 	popeq	{r4, pc}
  3e8a28:	e5933000 	ldr	r3, [r3]
  3e8a2c:	e1a01004 	mov	r1, r4
  3e8a30:	e1a0e00f 	mov	lr, pc
  3e8a34:	e593f008 	ldr	pc, [r3, #8]
  3e8a38:	e8bd8010 	pop	{r4, pc}
  3e8a3c:	e59f3014 	ldr	r3, [pc, #20]	; 3e8a58 <_ZN15ShopItemManager8ThrowOutERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0x48>
  3e8a40:	e79f3003 	ldr	r3, [pc, r3]
  3e8a44:	e5934000 	ldr	r4, [r3]
  3e8a48:	ebfffda8 	bl	3e80f0 <_ZN15ShopItemManager11getShopItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3e8a4c:	e2503000 	subs	r3, r0, #0	; 0x0
  3e8a50:	1afffff4 	bne	3e8a28 <_ZN15ShopItemManager8ThrowOutERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0x18>
  3e8a54:	e8bd8010 	pop	{r4, pc}
  3e8a58:	00aa01ac 	.word	0x00aa01ac

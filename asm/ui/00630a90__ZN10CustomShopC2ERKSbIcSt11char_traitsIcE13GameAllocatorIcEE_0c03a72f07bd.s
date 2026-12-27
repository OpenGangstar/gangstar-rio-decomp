/* _ZN10CustomShopC2ERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * CustomShop::CustomShop(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24880
 * Address: 0x00630a90  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomShop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24880
 * Status: analysis listing
 */

00630a90 <_ZN10CustomShopC2ERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  630a90:	e92d4070 	push	{r4, r5, r6, lr}
  630a94:	e3a01001 	mov	r1, #1	; 0x1
  630a98:	e3a02003 	mov	r2, #3	; 0x3
  630a9c:	e59f504c 	ldr	r5, [pc, #76]	; 630af0 <_ZN10CustomShopC2ERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x60>
  630aa0:	e1a04000 	mov	r4, r0
  630aa4:	ebfffdf6 	bl	630284 <_ZN10CommonShopC2EN12ShopItemType4EnumEN11ShopManager10ShopIDTypeE>
  630aa8:	e59f2044 	ldr	r2, [pc, #68]	; 630af4 <_ZN10CustomShopC2ERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x64>
  630aac:	e08f5005 	add	r5, pc, r5
  630ab0:	e3a03000 	mov	r3, #0	; 0x0
  630ab4:	e1a00004 	mov	r0, r4
  630ab8:	e5843030 	str	r3, [r4, #48]
  630abc:	e7952002 	ldr	r2, [r5, r2]
  630ac0:	e584300c 	str	r3, [r4, #12]
  630ac4:	e2822008 	add	r2, r2, #8	; 0x8
  630ac8:	e5843010 	str	r3, [r4, #16]
  630acc:	e5842000 	str	r2, [r4]
  630ad0:	e5843014 	str	r3, [r4, #20]
  630ad4:	e5843018 	str	r3, [r4, #24]
  630ad8:	e584301c 	str	r3, [r4, #28]
  630adc:	e5843020 	str	r3, [r4, #32]
  630ae0:	e5843024 	str	r3, [r4, #36]
  630ae4:	e5843028 	str	r3, [r4, #40]
  630ae8:	e584302c 	str	r3, [r4, #44]
  630aec:	e8bd8070 	pop	{r4, r5, r6, pc}
  630af0:	008549f8 	.word	0x008549f8
  630af4:	0000349c 	.word	0x0000349c

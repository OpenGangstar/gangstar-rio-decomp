/* _ZN10CustomShopC1ERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * CustomShop::CustomShop(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36042
 * Address: 0x00630af8  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomShop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 36042
 * Status: analysis listing
 */

00630af8 <_ZN10CustomShopC1ERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  630af8:	e92d4070 	push	{r4, r5, r6, lr}
  630afc:	e3a01001 	mov	r1, #1	; 0x1
  630b00:	e3a02003 	mov	r2, #3	; 0x3
  630b04:	e59f504c 	ldr	r5, [pc, #76]	; 630b58 <_ZN10CustomShopC1ERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x60>
  630b08:	e1a04000 	mov	r4, r0
  630b0c:	ebfffddc 	bl	630284 <_ZN10CommonShopC2EN12ShopItemType4EnumEN11ShopManager10ShopIDTypeE>
  630b10:	e59f2044 	ldr	r2, [pc, #68]	; 630b5c <_ZN10CustomShopC1ERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x64>
  630b14:	e08f5005 	add	r5, pc, r5
  630b18:	e3a03000 	mov	r3, #0	; 0x0
  630b1c:	e1a00004 	mov	r0, r4
  630b20:	e5843030 	str	r3, [r4, #48]
  630b24:	e7952002 	ldr	r2, [r5, r2]
  630b28:	e584300c 	str	r3, [r4, #12]
  630b2c:	e2822008 	add	r2, r2, #8	; 0x8
  630b30:	e5843010 	str	r3, [r4, #16]
  630b34:	e5842000 	str	r2, [r4]
  630b38:	e5843014 	str	r3, [r4, #20]
  630b3c:	e5843018 	str	r3, [r4, #24]
  630b40:	e584301c 	str	r3, [r4, #28]
  630b44:	e5843020 	str	r3, [r4, #32]
  630b48:	e5843024 	str	r3, [r4, #36]
  630b4c:	e5843028 	str	r3, [r4, #40]
  630b50:	e584302c 	str	r3, [r4, #44]
  630b54:	e8bd8070 	pop	{r4, r5, r6, pc}
  630b58:	00854990 	.word	0x00854990
  630b5c:	0000349c 	.word	0x0000349c

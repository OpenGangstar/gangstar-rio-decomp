/* _ZN13CarRentalShopC1ERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * CarRentalShop::CarRentalShop(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15579
 * Address: 0x0063035c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CarRentalShop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15579
 * Status: analysis listing
 */

0063035c <_ZN13CarRentalShopC1ERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  63035c:	e92d4070 	push	{r4, r5, r6, lr}
  630360:	e3a01000 	mov	r1, #0	; 0x0
  630364:	e3a02005 	mov	r2, #5	; 0x5
  630368:	e59f5038 	ldr	r5, [pc, #56]	; 6303a8 <_ZN13CarRentalShopC1ERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4c>
  63036c:	e1a04000 	mov	r4, r0
  630370:	ebffffc3 	bl	630284 <_ZN10CommonShopC2EN12ShopItemType4EnumEN11ShopManager10ShopIDTypeE>
  630374:	e59f2030 	ldr	r2, [pc, #48]	; 6303ac <_ZN13CarRentalShopC1ERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x50>
  630378:	e08f5005 	add	r5, pc, r5
  63037c:	e3a03000 	mov	r3, #0	; 0x0
  630380:	e1a00004 	mov	r0, r4
  630384:	e584301c 	str	r3, [r4, #28]
  630388:	e7952002 	ldr	r2, [r5, r2]
  63038c:	e584300c 	str	r3, [r4, #12]
  630390:	e2822008 	add	r2, r2, #8	; 0x8
  630394:	e5843010 	str	r3, [r4, #16]
  630398:	e5842000 	str	r2, [r4]
  63039c:	e5843014 	str	r3, [r4, #20]
  6303a0:	e5843018 	str	r3, [r4, #24]
  6303a4:	e8bd8070 	pop	{r4, r5, r6, pc}
  6303a8:	0085512c 	.word	0x0085512c
  6303ac:	00002168 	.word	0x00002168

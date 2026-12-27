/* _ZN13CarRentalShopC2ERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * CarRentalShop::CarRentalShop(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20408
 * Address: 0x00630308  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CarRentalShop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20408
 * Status: analysis listing
 */

00630308 <_ZN13CarRentalShopC2ERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  630308:	e92d4070 	push	{r4, r5, r6, lr}
  63030c:	e3a01000 	mov	r1, #0	; 0x0
  630310:	e3a02005 	mov	r2, #5	; 0x5
  630314:	e59f5038 	ldr	r5, [pc, #56]	; 630354 <_ZN13CarRentalShopC2ERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4c>
  630318:	e1a04000 	mov	r4, r0
  63031c:	ebffffd8 	bl	630284 <_ZN10CommonShopC2EN12ShopItemType4EnumEN11ShopManager10ShopIDTypeE>
  630320:	e59f2030 	ldr	r2, [pc, #48]	; 630358 <_ZN13CarRentalShopC2ERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x50>
  630324:	e08f5005 	add	r5, pc, r5
  630328:	e3a03000 	mov	r3, #0	; 0x0
  63032c:	e1a00004 	mov	r0, r4
  630330:	e584301c 	str	r3, [r4, #28]
  630334:	e7952002 	ldr	r2, [r5, r2]
  630338:	e584300c 	str	r3, [r4, #12]
  63033c:	e2822008 	add	r2, r2, #8	; 0x8
  630340:	e5843010 	str	r3, [r4, #16]
  630344:	e5842000 	str	r2, [r4]
  630348:	e5843014 	str	r3, [r4, #20]
  63034c:	e5843018 	str	r3, [r4, #24]
  630350:	e8bd8070 	pop	{r4, r5, r6, pc}
  630354:	00855180 	.word	0x00855180
  630358:	00002168 	.word	0x00002168

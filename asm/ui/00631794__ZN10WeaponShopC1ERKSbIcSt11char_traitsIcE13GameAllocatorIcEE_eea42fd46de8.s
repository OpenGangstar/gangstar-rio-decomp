/* _ZN10WeaponShopC1ERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * WeaponShop::WeaponShop(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2814
 * Address: 0x00631794  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponShop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2814
 * Status: analysis listing
 */

00631794 <_ZN10WeaponShopC1ERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  631794:	e92d4070 	push	{r4, r5, r6, lr}
  631798:	e3a01002 	mov	r1, #2	; 0x2
  63179c:	e3a02001 	mov	r2, #1	; 0x1
  6317a0:	e59f5050 	ldr	r5, [pc, #80]	; 6317f8 <_ZN10WeaponShopC1ERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x64>
  6317a4:	e1a04000 	mov	r4, r0
  6317a8:	ebfffab5 	bl	630284 <_ZN10CommonShopC2EN12ShopItemType4EnumEN11ShopManager10ShopIDTypeE>
  6317ac:	e59f2048 	ldr	r2, [pc, #72]	; 6317fc <_ZN10WeaponShopC1ERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x68>
  6317b0:	e08f5005 	add	r5, pc, r5
  6317b4:	e3a03000 	mov	r3, #0	; 0x0
  6317b8:	e1a00004 	mov	r0, r4
  6317bc:	e5c43031 	strb	r3, [r4, #49]
  6317c0:	e7952002 	ldr	r2, [r5, r2]
  6317c4:	e584300c 	str	r3, [r4, #12]
  6317c8:	e2822008 	add	r2, r2, #8	; 0x8
  6317cc:	e5843010 	str	r3, [r4, #16]
  6317d0:	e5842000 	str	r2, [r4]
  6317d4:	e5843014 	str	r3, [r4, #20]
  6317d8:	e5843018 	str	r3, [r4, #24]
  6317dc:	e584301c 	str	r3, [r4, #28]
  6317e0:	e5843020 	str	r3, [r4, #32]
  6317e4:	e5843024 	str	r3, [r4, #36]
  6317e8:	e5843028 	str	r3, [r4, #40]
  6317ec:	e584302c 	str	r3, [r4, #44]
  6317f0:	e5c43030 	strb	r3, [r4, #48]
  6317f4:	e8bd8070 	pop	{r4, r5, r6, pc}
  6317f8:	00853cf4 	.word	0x00853cf4
  6317fc:	00001520 	.word	0x00001520

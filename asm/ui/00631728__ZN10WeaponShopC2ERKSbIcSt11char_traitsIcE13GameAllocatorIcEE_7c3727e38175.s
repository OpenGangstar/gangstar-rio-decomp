/* _ZN10WeaponShopC2ERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * WeaponShop::WeaponShop(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 899
 * Address: 0x00631728  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponShop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 899
 * Status: analysis listing
 */

00631728 <_ZN10WeaponShopC2ERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  631728:	e92d4070 	push	{r4, r5, r6, lr}
  63172c:	e3a01002 	mov	r1, #2	; 0x2
  631730:	e3a02001 	mov	r2, #1	; 0x1
  631734:	e59f5050 	ldr	r5, [pc, #80]	; 63178c <_ZN10WeaponShopC2ERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x64>
  631738:	e1a04000 	mov	r4, r0
  63173c:	ebfffad0 	bl	630284 <_ZN10CommonShopC2EN12ShopItemType4EnumEN11ShopManager10ShopIDTypeE>
  631740:	e59f2048 	ldr	r2, [pc, #72]	; 631790 <_ZN10WeaponShopC2ERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x68>
  631744:	e08f5005 	add	r5, pc, r5
  631748:	e3a03000 	mov	r3, #0	; 0x0
  63174c:	e1a00004 	mov	r0, r4
  631750:	e5c43031 	strb	r3, [r4, #49]
  631754:	e7952002 	ldr	r2, [r5, r2]
  631758:	e584300c 	str	r3, [r4, #12]
  63175c:	e2822008 	add	r2, r2, #8	; 0x8
  631760:	e5843010 	str	r3, [r4, #16]
  631764:	e5842000 	str	r2, [r4]
  631768:	e5843014 	str	r3, [r4, #20]
  63176c:	e5843018 	str	r3, [r4, #24]
  631770:	e584301c 	str	r3, [r4, #28]
  631774:	e5843020 	str	r3, [r4, #32]
  631778:	e5843024 	str	r3, [r4, #36]
  63177c:	e5843028 	str	r3, [r4, #40]
  631780:	e584302c 	str	r3, [r4, #44]
  631784:	e5c43030 	strb	r3, [r4, #48]
  631788:	e8bd8070 	pop	{r4, r5, r6, pc}
  63178c:	00853d60 	.word	0x00853d60
  631790:	00001520 	.word	0x00001520

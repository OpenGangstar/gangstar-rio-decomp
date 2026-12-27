/* _ZN16GSCustomShopMenu9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * GSCustomShopMenu::LoadStock(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29585
 * Address: 0x003bef60  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCustomShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29585
 * Status: analysis listing
 */

003bef60 <_ZN16GSCustomShopMenu9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  3bef60:	e92d4010 	push	{r4, lr}
  3bef64:	e590304c 	ldr	r3, [r0, #76]
  3bef68:	e1a04000 	mov	r4, r0
  3bef6c:	e3a02000 	mov	r2, #0	; 0x0
  3bef70:	e5c02051 	strb	r2, [r0, #81]
  3bef74:	e1a00003 	mov	r0, r3
  3bef78:	e5933000 	ldr	r3, [r3]
  3bef7c:	e1a0e00f 	mov	lr, pc
  3bef80:	e593f010 	ldr	pc, [r3, #16]
  3bef84:	e59f3024 	ldr	r3, [pc, #36]	; 3befb0 <_ZN16GSCustomShopMenu9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x50>
  3bef88:	e79f3003 	ldr	r3, [pc, r3]
  3bef8c:	e5930000 	ldr	r0, [r3]
  3bef90:	eb03e0a9 	bl	4b723c <_ZNK6Player10getCustomsEv>
  3bef94:	e5903010 	ldr	r3, [r0, #16]
  3bef98:	e5843038 	str	r3, [r4, #56]
  3bef9c:	e5903014 	ldr	r3, [r0, #20]
  3befa0:	e584303c 	str	r3, [r4, #60]
  3befa4:	e5903018 	ldr	r3, [r0, #24]
  3befa8:	e5843040 	str	r3, [r4, #64]
  3befac:	e8bd8010 	pop	{r4, pc}
  3befb0:	00ac9c64 	.word	0x00ac9c64

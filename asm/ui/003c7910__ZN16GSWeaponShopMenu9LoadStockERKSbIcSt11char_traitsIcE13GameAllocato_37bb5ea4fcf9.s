/* _ZN16GSWeaponShopMenu9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * GSWeaponShopMenu::LoadStock(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34178
 * Address: 0x003c7910  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSWeaponShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34178
 * Status: analysis listing
 */

003c7910 <_ZN16GSWeaponShopMenu9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  3c7910:	e92d4010 	push	{r4, lr}
  3c7914:	e5903018 	ldr	r3, [r0, #24]
  3c7918:	e3a02000 	mov	r2, #0	; 0x0
  3c791c:	e5c02034 	strb	r2, [r0, #52]
  3c7920:	e1a00003 	mov	r0, r3
  3c7924:	e5933000 	ldr	r3, [r3]
  3c7928:	e1a0e00f 	mov	lr, pc
  3c792c:	e593f010 	ldr	pc, [r3, #16]
  3c7930:	e8bd8010 	pop	{r4, pc}

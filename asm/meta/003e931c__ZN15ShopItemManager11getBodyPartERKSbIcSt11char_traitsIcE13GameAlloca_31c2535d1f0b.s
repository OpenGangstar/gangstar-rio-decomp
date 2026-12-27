/* _ZN15ShopItemManager11getBodyPartERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * ShopItemManager::getBodyPart(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32491
 * Address: 0x003e931c  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32491
 * Status: analysis listing
 */

003e931c <_ZN15ShopItemManager11getBodyPartERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  3e931c:	e92d4010 	push	{r4, lr}
  3e9320:	ebfffc1d 	bl	3e839c <_ZN15ShopItemManager13getCustomItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3e9324:	e8bd4010 	pop	{r4, lr}
  3e9328:	ea0347a4 	b	4bb1c0 <_ZN10CustomItem11GetBodyPartEv>

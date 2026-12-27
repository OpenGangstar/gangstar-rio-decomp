/* _ZN13PlayerCustoms5EquipERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * PlayerCustoms::Equip(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28511
 * Address: 0x00455858  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PlayerCustoms
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28511
 * Status: analysis listing
 */

00455858 <_ZN13PlayerCustoms5EquipERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  455858:	e92d4010 	push	{r4, lr}
  45585c:	e1a04000 	mov	r4, r0
  455860:	eb00ca7b 	bl	488254 <_ZNK13PlayerCustoms13GetCustomItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  455864:	e2501000 	subs	r1, r0, #0	; 0x0
  455868:	08bd8010 	popeq	{r4, pc}
  45586c:	e1a00004 	mov	r0, r4
  455870:	e8bd4010 	pop	{r4, lr}
  455874:	ea00c83c 	b	48796c <_ZN13PlayerCustoms5EquipEP10CustomItem>

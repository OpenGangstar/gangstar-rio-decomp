/* _ZN15GSCarRentalMenu9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * GSCarRentalMenu::LoadStock(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10239
 * Address: 0x003ba0a0  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCarRentalMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10239
 * Status: analysis listing
 */

003ba0a0 <_ZN15GSCarRentalMenu9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  3ba0a0:	e92d4010 	push	{r4, lr}
  3ba0a4:	e5903004 	ldr	r3, [r0, #4]
  3ba0a8:	e3a02000 	mov	r2, #0	; 0x0
  3ba0ac:	e5c02020 	strb	r2, [r0, #32]
  3ba0b0:	e1a00003 	mov	r0, r3
  3ba0b4:	e5933000 	ldr	r3, [r3]
  3ba0b8:	e1a0e00f 	mov	lr, pc
  3ba0bc:	e593f010 	ldr	pc, [r3, #16]
  3ba0c0:	e8bd8010 	pop	{r4, pc}

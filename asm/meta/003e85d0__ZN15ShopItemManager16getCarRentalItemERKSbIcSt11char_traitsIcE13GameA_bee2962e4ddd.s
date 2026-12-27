/* _ZN15ShopItemManager16getCarRentalItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * ShopItemManager::getCarRentalItem(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6827
 * Address: 0x003e85d0  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6827
 * Status: analysis listing
 */

003e85d0 <_ZN15ShopItemManager16getCarRentalItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  3e85d0:	e59f2090 	ldr	r2, [pc, #144]	; 3e8668 <_ZN15ShopItemManager16getCarRentalItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x98>
  3e85d4:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3e85d8:	e79f2002 	ldr	r2, [pc, r2]
  3e85dc:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  3e85e0:	e590403c 	ldr	r4, [r0, #60]
  3e85e4:	e5922000 	ldr	r2, [r2]
  3e85e8:	e3403001 	movt	r3, #1	; 0x1
  3e85ec:	e1a08000 	mov	r8, r0
  3e85f0:	e1a0a001 	mov	sl, r1
  3e85f4:	e7929003 	ldr	r9, [r2, r3]
  3e85f8:	e5983040 	ldr	r3, [r8, #64]
  3e85fc:	e1a00009 	mov	r0, r9
  3e8600:	e1a07004 	mov	r7, r4
  3e8604:	e1530004 	cmp	r3, r4
  3e8608:	0a000013 	beq	3e865c <_ZN15ShopItemManager16getCarRentalItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x8c>
  3e860c:	e5941004 	ldr	r1, [r4, #4]
  3e8610:	e284403c 	add	r4, r4, #60	; 0x3c
  3e8614:	eb04efcb 	bl	524548 <_ZNK13StringManager9getStringEi>
  3e8618:	e59a6000 	ldr	r6, [sl]
  3e861c:	e1a0b000 	mov	fp, r0
  3e8620:	ebfe1fcf 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  3e8624:	e1a0100b 	mov	r1, fp
  3e8628:	e1a05000 	mov	r5, r0
  3e862c:	e1a00006 	mov	r0, r6
  3e8630:	e516600c 	ldr	r6, [r6, #-12]
  3e8634:	e1550006 	cmp	r5, r6
  3e8638:	31a02005 	movcc	r2, r5
  3e863c:	21a02006 	movcs	r2, r6
  3e8640:	ebfe21b3 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3e8644:	e3500000 	cmp	r0, #0	; 0x0
  3e8648:	1affffea 	bne	3e85f8 <_ZN15ShopItemManager16getCarRentalItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x28>
  3e864c:	e1560005 	cmp	r6, r5
  3e8650:	1affffe8 	bne	3e85f8 <_ZN15ShopItemManager16getCarRentalItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x28>
  3e8654:	e1a00007 	mov	r0, r7
  3e8658:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3e865c:	e3a07000 	mov	r7, #0	; 0x0
  3e8660:	e1a00007 	mov	r0, r7
  3e8664:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3e8668:	00aa16ac 	.word	0x00aa16ac

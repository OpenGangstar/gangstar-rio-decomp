/* _ZN10WeaponShop3BuyERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player
 * WeaponShop::Buy(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19176
 * Address: 0x006326c0  Size: 0x120
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponShop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19176
 * Status: analysis listing
 */

006326c0 <_ZN10WeaponShop3BuyERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player>:
  6326c0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  6326c4:	e1a0b002 	mov	fp, r2
  6326c8:	e59f210c 	ldr	r2, [pc, #268]	; 6327dc <_ZN10WeaponShop3BuyERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0x11c>
  6326cc:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  6326d0:	e3403001 	movt	r3, #1	; 0x1
  6326d4:	e590400c 	ldr	r4, [r0, #12]
  6326d8:	e79f2002 	ldr	r2, [pc, r2]
  6326dc:	e24dd00c 	sub	sp, sp, #12	; 0xc
  6326e0:	e1a07000 	mov	r7, r0
  6326e4:	e1a0a001 	mov	sl, r1
  6326e8:	e5922000 	ldr	r2, [r2]
  6326ec:	e7928003 	ldr	r8, [r2, r3]
  6326f0:	e5973010 	ldr	r3, [r7, #16]
  6326f4:	e1a00008 	mov	r0, r8
  6326f8:	e1a09004 	mov	r9, r4
  6326fc:	e1530004 	cmp	r3, r4
  632700:	0a000019 	beq	63276c <_ZN10WeaponShop3BuyERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0xac>
  632704:	e4943004 	ldr	r3, [r4], #4
  632708:	e5931004 	ldr	r1, [r3, #4]
  63270c:	ebfbc78d 	bl	524548 <_ZNK13StringManager9getStringEi>
  632710:	e59a6000 	ldr	r6, [sl]
  632714:	e58d0004 	str	r0, [sp, #4]
  632718:	ebf4f791 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  63271c:	e59d1004 	ldr	r1, [sp, #4]
  632720:	e1a05000 	mov	r5, r0
  632724:	e1a00006 	mov	r0, r6
  632728:	e516600c 	ldr	r6, [r6, #-12]
  63272c:	e1550006 	cmp	r5, r6
  632730:	31a02005 	movcc	r2, r5
  632734:	21a02006 	movcs	r2, r6
  632738:	ebf4f975 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  63273c:	e3500000 	cmp	r0, #0	; 0x0
  632740:	1affffea 	bne	6326f0 <_ZN10WeaponShop3BuyERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0x30>
  632744:	e1560005 	cmp	r6, r5
  632748:	1affffe8 	bne	6326f0 <_ZN10WeaponShop3BuyERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0x30>
  63274c:	e5991000 	ldr	r1, [r9]
  632750:	e3510000 	cmp	r1, #0	; 0x0
  632754:	0a000004 	beq	63276c <_ZN10WeaponShop3BuyERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0xac>
  632758:	e1a00007 	mov	r0, r7
  63275c:	e1a0200b 	mov	r2, fp
  632760:	e28dd00c 	add	sp, sp, #12	; 0xc
  632764:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  632768:	ea00001c 	b	6327e0 <_ZN10WeaponShop4_BuyEP10WeaponItemP6Player>
  63276c:	e5974018 	ldr	r4, [r7, #24]
  632770:	e597301c 	ldr	r3, [r7, #28]
  632774:	e1a00008 	mov	r0, r8
  632778:	e1a09004 	mov	r9, r4
  63277c:	e1530004 	cmp	r3, r4
  632780:	0a000013 	beq	6327d4 <_ZN10WeaponShop3BuyERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0x114>
  632784:	e4943004 	ldr	r3, [r4], #4
  632788:	e5931004 	ldr	r1, [r3, #4]
  63278c:	ebfbc76d 	bl	524548 <_ZNK13StringManager9getStringEi>
  632790:	e59a6000 	ldr	r6, [sl]
  632794:	e58d0004 	str	r0, [sp, #4]
  632798:	ebf4f771 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  63279c:	e59d1004 	ldr	r1, [sp, #4]
  6327a0:	e1a05000 	mov	r5, r0
  6327a4:	e1a00006 	mov	r0, r6
  6327a8:	e516600c 	ldr	r6, [r6, #-12]
  6327ac:	e1550006 	cmp	r5, r6
  6327b0:	31a02005 	movcc	r2, r5
  6327b4:	21a02006 	movcs	r2, r6
  6327b8:	ebf4f955 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  6327bc:	e3500000 	cmp	r0, #0	; 0x0
  6327c0:	1affffea 	bne	632770 <_ZN10WeaponShop3BuyERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0xb0>
  6327c4:	e1560005 	cmp	r6, r5
  6327c8:	1affffe8 	bne	632770 <_ZN10WeaponShop3BuyERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0xb0>
  6327cc:	e5991000 	ldr	r1, [r9]
  6327d0:	eaffffe0 	b	632758 <_ZN10WeaponShop3BuyERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0x98>
  6327d4:	e3a01000 	mov	r1, #0	; 0x0
  6327d8:	eaffffde 	b	632758 <_ZN10WeaponShop3BuyERKSbIcSt11char_traitsIcE13GameAllocatorIcEEP6Player+0x98>
  6327dc:	008575ac 	.word	0x008575ac

/* _ZN15ShopItemManager13getCustomItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * ShopItemManager::getCustomItem(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4414
 * Address: 0x003e839c  Size: 0x184
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4414
 * Status: analysis listing
 */

003e839c <_ZN15ShopItemManager13getCustomItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  3e839c:	e59f2178 	ldr	r2, [pc, #376]	; 3e851c <_ZN15ShopItemManager13getCustomItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x180>
  3e83a0:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3e83a4:	e79f2002 	ldr	r2, [pc, r2]
  3e83a8:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  3e83ac:	e5904018 	ldr	r4, [r0, #24]
  3e83b0:	e5922000 	ldr	r2, [r2]
  3e83b4:	e3403001 	movt	r3, #1	; 0x1
  3e83b8:	e1a08000 	mov	r8, r0
  3e83bc:	e1a0a001 	mov	sl, r1
  3e83c0:	e7929003 	ldr	r9, [r2, r3]
  3e83c4:	e598301c 	ldr	r3, [r8, #28]
  3e83c8:	e1a00009 	mov	r0, r9
  3e83cc:	e1a07004 	mov	r7, r4
  3e83d0:	e1530004 	cmp	r3, r4
  3e83d4:	0a000013 	beq	3e8428 <_ZN15ShopItemManager13getCustomItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x8c>
  3e83d8:	e5941004 	ldr	r1, [r4, #4]
  3e83dc:	e2844050 	add	r4, r4, #80	; 0x50
  3e83e0:	eb04f058 	bl	524548 <_ZNK13StringManager9getStringEi>
  3e83e4:	e59a6000 	ldr	r6, [sl]
  3e83e8:	e1a0b000 	mov	fp, r0
  3e83ec:	ebfe205c 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  3e83f0:	e1a0100b 	mov	r1, fp
  3e83f4:	e1a05000 	mov	r5, r0
  3e83f8:	e1a00006 	mov	r0, r6
  3e83fc:	e516600c 	ldr	r6, [r6, #-12]
  3e8400:	e1550006 	cmp	r5, r6
  3e8404:	31a02005 	movcc	r2, r5
  3e8408:	21a02006 	movcs	r2, r6
  3e840c:	ebfe2240 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3e8410:	e3500000 	cmp	r0, #0	; 0x0
  3e8414:	1affffea 	bne	3e83c4 <_ZN15ShopItemManager13getCustomItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x28>
  3e8418:	e1560005 	cmp	r6, r5
  3e841c:	1affffe8 	bne	3e83c4 <_ZN15ShopItemManager13getCustomItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x28>
  3e8420:	e1a00007 	mov	r0, r7
  3e8424:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3e8428:	e5984024 	ldr	r4, [r8, #36]
  3e842c:	e5983028 	ldr	r3, [r8, #40]
  3e8430:	e1a00009 	mov	r0, r9
  3e8434:	e1a07004 	mov	r7, r4
  3e8438:	e1530004 	cmp	r3, r4
  3e843c:	0a000016 	beq	3e849c <_ZN15ShopItemManager13getCustomItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x100>
  3e8440:	e5941004 	ldr	r1, [r4, #4]
  3e8444:	e2844050 	add	r4, r4, #80	; 0x50
  3e8448:	eb04f03e 	bl	524548 <_ZNK13StringManager9getStringEi>
  3e844c:	e59a5000 	ldr	r5, [sl]
  3e8450:	e1a0b000 	mov	fp, r0
  3e8454:	ebfe2042 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  3e8458:	e1a0100b 	mov	r1, fp
  3e845c:	e1a06000 	mov	r6, r0
  3e8460:	e1a00005 	mov	r0, r5
  3e8464:	e515500c 	ldr	r5, [r5, #-12]
  3e8468:	e1560005 	cmp	r6, r5
  3e846c:	31a02006 	movcc	r2, r6
  3e8470:	21a02005 	movcs	r2, r5
  3e8474:	ebfe2226 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3e8478:	e3500000 	cmp	r0, #0	; 0x0
  3e847c:	1affffea 	bne	3e842c <_ZN15ShopItemManager13getCustomItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x90>
  3e8480:	e1550006 	cmp	r5, r6
  3e8484:	0affffe5 	beq	3e8420 <_ZN15ShopItemManager13getCustomItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x84>
  3e8488:	e5983028 	ldr	r3, [r8, #40]
  3e848c:	e1a00009 	mov	r0, r9
  3e8490:	e1a07004 	mov	r7, r4
  3e8494:	e1530004 	cmp	r3, r4
  3e8498:	1affffe8 	bne	3e8440 <_ZN15ShopItemManager13getCustomItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xa4>
  3e849c:	e5984030 	ldr	r4, [r8, #48]
  3e84a0:	e5983034 	ldr	r3, [r8, #52]
  3e84a4:	e1a00009 	mov	r0, r9
  3e84a8:	e1a07004 	mov	r7, r4
  3e84ac:	e1530004 	cmp	r3, r4
  3e84b0:	0a000016 	beq	3e8510 <_ZN15ShopItemManager13getCustomItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x174>
  3e84b4:	e5941004 	ldr	r1, [r4, #4]
  3e84b8:	e2844050 	add	r4, r4, #80	; 0x50
  3e84bc:	eb04f021 	bl	524548 <_ZNK13StringManager9getStringEi>
  3e84c0:	e59a5000 	ldr	r5, [sl]
  3e84c4:	e1a0b000 	mov	fp, r0
  3e84c8:	ebfe2025 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  3e84cc:	e1a0100b 	mov	r1, fp
  3e84d0:	e1a06000 	mov	r6, r0
  3e84d4:	e1a00005 	mov	r0, r5
  3e84d8:	e515500c 	ldr	r5, [r5, #-12]
  3e84dc:	e1560005 	cmp	r6, r5
  3e84e0:	31a02006 	movcc	r2, r6
  3e84e4:	21a02005 	movcs	r2, r5
  3e84e8:	ebfe2209 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3e84ec:	e3500000 	cmp	r0, #0	; 0x0
  3e84f0:	1affffea 	bne	3e84a0 <_ZN15ShopItemManager13getCustomItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x104>
  3e84f4:	e1550006 	cmp	r5, r6
  3e84f8:	0affffc8 	beq	3e8420 <_ZN15ShopItemManager13getCustomItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x84>
  3e84fc:	e5983034 	ldr	r3, [r8, #52]
  3e8500:	e1a00009 	mov	r0, r9
  3e8504:	e1a07004 	mov	r7, r4
  3e8508:	e1530004 	cmp	r3, r4
  3e850c:	1affffe8 	bne	3e84b4 <_ZN15ShopItemManager13getCustomItemERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x118>
  3e8510:	e3a07000 	mov	r7, #0	; 0x0
  3e8514:	e1a00007 	mov	r0, r7
  3e8518:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3e851c:	00aa18e0 	.word	0x00aa18e0

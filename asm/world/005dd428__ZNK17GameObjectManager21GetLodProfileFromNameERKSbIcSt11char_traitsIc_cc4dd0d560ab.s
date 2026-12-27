/* _ZNK17GameObjectManager21GetLodProfileFromNameERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * GameObjectManager::GetLodProfileFromName(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14270
 * Address: 0x005dd428  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 14270
 * Status: analysis listing
 */

005dd428 <_ZNK17GameObjectManager21GetLodProfileFromNameERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  5dd428:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5dd42c:	e59030b8 	ldr	r3, [r0, #184]
  5dd430:	e59080b4 	ldr	r8, [r0, #180]
  5dd434:	e0683003 	rsb	r3, r8, r3
  5dd438:	e1a032c3 	asr	r3, r3, #5
  5dd43c:	e0839103 	add	r9, r3, r3, lsl #2
  5dd440:	e0899209 	add	r9, r9, r9, lsl #4
  5dd444:	e0899409 	add	r9, r9, r9, lsl #8
  5dd448:	e0899809 	add	r9, r9, r9, lsl #16
  5dd44c:	e0939089 	adds	r9, r3, r9, lsl #1
  5dd450:	0a000017 	beq	5dd4b4 <_ZNK17GameObjectManager21GetLodProfileFromNameERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x8c>
  5dd454:	e591a000 	ldr	sl, [r1]
  5dd458:	e3a04000 	mov	r4, #0	; 0x0
  5dd45c:	e1a05004 	mov	r5, r4
  5dd460:	e51a700c 	ldr	r7, [sl, #-12]
  5dd464:	ea000002 	b	5dd474 <_ZNK17GameObjectManager21GetLodProfileFromNameERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4c>
  5dd468:	e2855001 	add	r5, r5, #1	; 0x1
  5dd46c:	e1550009 	cmp	r5, r9
  5dd470:	2a00000f 	bcs	5dd4b4 <_ZNK17GameObjectManager21GetLodProfileFromNameERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x8c>
  5dd474:	e0883004 	add	r3, r8, r4
  5dd478:	e1a0000a 	mov	r0, sl
  5dd47c:	e2844060 	add	r4, r4, #96	; 0x60
  5dd480:	e5933010 	ldr	r3, [r3, #16]
  5dd484:	e1a01003 	mov	r1, r3
  5dd488:	e513600c 	ldr	r6, [r3, #-12]
  5dd48c:	e1560007 	cmp	r6, r7
  5dd490:	31a02006 	movcc	r2, r6
  5dd494:	21a02007 	movcs	r2, r7
  5dd498:	ebf64e1d 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  5dd49c:	e3500000 	cmp	r0, #0	; 0x0
  5dd4a0:	1afffff0 	bne	5dd468 <_ZNK17GameObjectManager21GetLodProfileFromNameERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x40>
  5dd4a4:	e1570006 	cmp	r7, r6
  5dd4a8:	1affffee 	bne	5dd468 <_ZNK17GameObjectManager21GetLodProfileFromNameERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x40>
  5dd4ac:	e6ef0075 	uxtb	r0, r5
  5dd4b0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5dd4b4:	e3a000ff 	mov	r0, #255	; 0xff
  5dd4b8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}

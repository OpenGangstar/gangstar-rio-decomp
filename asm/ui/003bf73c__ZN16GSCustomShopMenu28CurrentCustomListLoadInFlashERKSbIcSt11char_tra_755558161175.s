/* _ZN16GSCustomShopMenu28CurrentCustomListLoadInFlashERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * GSCustomShopMenu::CurrentCustomListLoadInFlash(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32646
 * Address: 0x003bf73c  Size: 0xe8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCustomShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32646
 * Status: analysis listing
 */

003bf73c <_ZN16GSCustomShopMenu28CurrentCustomListLoadInFlashERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  3bf73c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3bf740:	e3a02000 	mov	r2, #0	; 0x0
  3bf744:	e5802048 	str	r2, [r0, #72]
  3bf748:	e3073aec 	movw	r3, #31468	; 0x7aec
  3bf74c:	e59f20cc 	ldr	r2, [pc, #204]	; 3bf820 <_ZN16GSCustomShopMenu28CurrentCustomListLoadInFlashERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xe4>
  3bf750:	e3403001 	movt	r3, #1	; 0x1
  3bf754:	e5914000 	ldr	r4, [r1]
  3bf758:	e1a06000 	mov	r6, r0
  3bf75c:	e79f2002 	ldr	r2, [pc, r2]
  3bf760:	e1a07001 	mov	r7, r1
  3bf764:	e1a01004 	mov	r1, r4
  3bf768:	e5922000 	ldr	r2, [r2]
  3bf76c:	e514800c 	ldr	r8, [r4, #-12]
  3bf770:	e7925003 	ldr	r5, [r2, r3]
  3bf774:	e5953054 	ldr	r3, [r5, #84]
  3bf778:	e1a00003 	mov	r0, r3
  3bf77c:	e513a00c 	ldr	sl, [r3, #-12]
  3bf780:	e158000a 	cmp	r8, sl
  3bf784:	31a02008 	movcc	r2, r8
  3bf788:	21a0200a 	movcs	r2, sl
  3bf78c:	ebfec560 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3bf790:	e3500000 	cmp	r0, #0	; 0x0
  3bf794:	1a000003 	bne	3bf7a8 <_ZN16GSCustomShopMenu28CurrentCustomListLoadInFlashERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x6c>
  3bf798:	e15a0008 	cmp	sl, r8
  3bf79c:	02853018 	addeq	r3, r5, #24	; 0x18
  3bf7a0:	05863048 	streq	r3, [r6, #72]
  3bf7a4:	05974000 	ldreq	r4, [r7]
  3bf7a8:	e595305c 	ldr	r3, [r5, #92]
  3bf7ac:	e1a01004 	mov	r1, r4
  3bf7b0:	e514800c 	ldr	r8, [r4, #-12]
  3bf7b4:	e1a00003 	mov	r0, r3
  3bf7b8:	e513a00c 	ldr	sl, [r3, #-12]
  3bf7bc:	e158000a 	cmp	r8, sl
  3bf7c0:	31a02008 	movcc	r2, r8
  3bf7c4:	21a0200a 	movcs	r2, sl
  3bf7c8:	ebfec551 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3bf7cc:	e3500000 	cmp	r0, #0	; 0x0
  3bf7d0:	1a000003 	bne	3bf7e4 <_ZN16GSCustomShopMenu28CurrentCustomListLoadInFlashERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xa8>
  3bf7d4:	e15a0008 	cmp	sl, r8
  3bf7d8:	02853024 	addeq	r3, r5, #36	; 0x24
  3bf7dc:	05863048 	streq	r3, [r6, #72]
  3bf7e0:	05974000 	ldreq	r4, [r7]
  3bf7e4:	e5953058 	ldr	r3, [r5, #88]
  3bf7e8:	e1a01004 	mov	r1, r4
  3bf7ec:	e514400c 	ldr	r4, [r4, #-12]
  3bf7f0:	e1a00003 	mov	r0, r3
  3bf7f4:	e513700c 	ldr	r7, [r3, #-12]
  3bf7f8:	e1540007 	cmp	r4, r7
  3bf7fc:	31a02004 	movcc	r2, r4
  3bf800:	21a02007 	movcs	r2, r7
  3bf804:	ebfec542 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3bf808:	e3500000 	cmp	r0, #0	; 0x0
  3bf80c:	18bd87f0 	popne	{r4, r5, r6, r7, r8, r9, sl, pc}
  3bf810:	e1570004 	cmp	r7, r4
  3bf814:	02855030 	addeq	r5, r5, #48	; 0x30
  3bf818:	05865048 	streq	r5, [r6, #72]
  3bf81c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3bf820:	00aca528 	.word	0x00aca528

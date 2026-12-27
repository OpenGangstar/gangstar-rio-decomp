/* _ZN4Data10ActorGetIn4readEP11IStreamBase
 * Data::ActorGetIn::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22930
 * Address: 0x005ee5ec  Size: 0x18c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorGetIn
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22930
 * Status: analysis listing
 */

005ee5ec <_ZN4Data10ActorGetIn4readEP11IStreamBase>:
  5ee5ec:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5ee5f0:	e1a04001 	mov	r4, r1
  5ee5f4:	e24dd010 	sub	sp, sp, #16	; 0x10
  5ee5f8:	e2801004 	add	r1, r0, #4	; 0x4
  5ee5fc:	e3a03000 	mov	r3, #0	; 0x0
  5ee600:	e1a05000 	mov	r5, r0
  5ee604:	e594c000 	ldr	ip, [r4]
  5ee608:	e1a00004 	mov	r0, r4
  5ee60c:	e3a02004 	mov	r2, #4	; 0x4
  5ee610:	e1a0e00f 	mov	lr, pc
  5ee614:	e59cf014 	ldr	pc, [ip, #20]
  5ee618:	e3a03001 	mov	r3, #1	; 0x1
  5ee61c:	e3530000 	cmp	r3, #0	; 0x0
  5ee620:	e58d3004 	str	r3, [sp, #4]
  5ee624:	1a00000f 	bne	5ee668 <_ZN4Data10ActorGetIn4readEP11IStreamBase+0x7c>
  5ee628:	e2853005 	add	r3, r5, #5	; 0x5
  5ee62c:	e2852006 	add	r2, r5, #6	; 0x6
  5ee630:	e5d20001 	ldrb	r0, [r2, #1]
  5ee634:	e1520003 	cmp	r2, r3
  5ee638:	e5531001 	ldrb	r1, [r3, #-1]
  5ee63c:	e0201001 	eor	r1, r0, r1
  5ee640:	e5431001 	strb	r1, [r3, #-1]
  5ee644:	e5d20001 	ldrb	r0, [r2, #1]
  5ee648:	e0211000 	eor	r1, r1, r0
  5ee64c:	e5c21001 	strb	r1, [r2, #1]
  5ee650:	e5530001 	ldrb	r0, [r3, #-1]
  5ee654:	e2422001 	sub	r2, r2, #1	; 0x1
  5ee658:	e0211000 	eor	r1, r1, r0
  5ee65c:	e5431001 	strb	r1, [r3, #-1]
  5ee660:	e2833001 	add	r3, r3, #1	; 0x1
  5ee664:	8afffff1 	bhi	5ee630 <_ZN4Data10ActorGetIn4readEP11IStreamBase+0x44>
  5ee668:	e2857008 	add	r7, r5, #8	; 0x8
  5ee66c:	e594c000 	ldr	ip, [r4]
  5ee670:	e3a02004 	mov	r2, #4	; 0x4
  5ee674:	e3a03000 	mov	r3, #0	; 0x0
  5ee678:	e1a00004 	mov	r0, r4
  5ee67c:	e1a01007 	mov	r1, r7
  5ee680:	e1a0e00f 	mov	lr, pc
  5ee684:	e59cf014 	ldr	pc, [ip, #20]
  5ee688:	e1a00007 	mov	r0, r7
  5ee68c:	ebfd664d 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5ee690:	e28d600c 	add	r6, sp, #12	; 0xc
  5ee694:	e594c000 	ldr	ip, [r4]
  5ee698:	e3a02001 	mov	r2, #1	; 0x1
  5ee69c:	e3a03000 	mov	r3, #0	; 0x0
  5ee6a0:	e1a00004 	mov	r0, r4
  5ee6a4:	e285100c 	add	r1, r5, #12	; 0xc
  5ee6a8:	e2857010 	add	r7, r5, #16	; 0x10
  5ee6ac:	e1a0e00f 	mov	lr, pc
  5ee6b0:	e59cf014 	ldr	pc, [ip, #20]
  5ee6b4:	e594c000 	ldr	ip, [r4]
  5ee6b8:	e3a02004 	mov	r2, #4	; 0x4
  5ee6bc:	e3a03000 	mov	r3, #0	; 0x0
  5ee6c0:	e1a00004 	mov	r0, r4
  5ee6c4:	e1a01006 	mov	r1, r6
  5ee6c8:	e1a0e00f 	mov	lr, pc
  5ee6cc:	e59cf014 	ldr	pc, [ip, #20]
  5ee6d0:	e1a00006 	mov	r0, r6
  5ee6d4:	eb009eb1 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ee6d8:	e59d100c 	ldr	r1, [sp, #12]
  5ee6dc:	e1a00007 	mov	r0, r7
  5ee6e0:	e28d8008 	add	r8, sp, #8	; 0x8
  5ee6e4:	ebfd688f 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ee6e8:	e1a00007 	mov	r0, r7
  5ee6ec:	eb00a5fc 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ee6f0:	e59d200c 	ldr	r2, [sp, #12]
  5ee6f4:	e3a03000 	mov	r3, #0	; 0x0
  5ee6f8:	e2856018 	add	r6, r5, #24	; 0x18
  5ee6fc:	e1a01000 	mov	r1, r0
  5ee700:	e1a00004 	mov	r0, r4
  5ee704:	ebf68345 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ee708:	e594c000 	ldr	ip, [r4]
  5ee70c:	e3a02001 	mov	r2, #1	; 0x1
  5ee710:	e3a03000 	mov	r3, #0	; 0x0
  5ee714:	e1a00004 	mov	r0, r4
  5ee718:	e2851014 	add	r1, r5, #20	; 0x14
  5ee71c:	e1a0e00f 	mov	lr, pc
  5ee720:	e59cf014 	ldr	pc, [ip, #20]
  5ee724:	e3a02004 	mov	r2, #4	; 0x4
  5ee728:	e3a03000 	mov	r3, #0	; 0x0
  5ee72c:	e594c000 	ldr	ip, [r4]
  5ee730:	e1a00004 	mov	r0, r4
  5ee734:	e1a01008 	mov	r1, r8
  5ee738:	e1a0e00f 	mov	lr, pc
  5ee73c:	e59cf014 	ldr	pc, [ip, #20]
  5ee740:	e1a00008 	mov	r0, r8
  5ee744:	eb009e95 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ee748:	e59d1008 	ldr	r1, [sp, #8]
  5ee74c:	e1a00006 	mov	r0, r6
  5ee750:	ebfd6874 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ee754:	e1a00006 	mov	r0, r6
  5ee758:	eb00a5e1 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ee75c:	e59d2008 	ldr	r2, [sp, #8]
  5ee760:	e3a03000 	mov	r3, #0	; 0x0
  5ee764:	e1a01000 	mov	r1, r0
  5ee768:	e1a00004 	mov	r0, r4
  5ee76c:	ebf6832b 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ee770:	e28dd010 	add	sp, sp, #16	; 0x10
  5ee774:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}

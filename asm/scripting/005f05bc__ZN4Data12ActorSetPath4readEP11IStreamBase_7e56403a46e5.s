/* _ZN4Data12ActorSetPath4readEP11IStreamBase
 * Data::ActorSetPath::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 328
 * Address: 0x005f05bc  Size: 0x1a8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorSetPath
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 328
 * Status: analysis listing
 */

005f05bc <_ZN4Data12ActorSetPath4readEP11IStreamBase>:
  5f05bc:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f05c0:	e1a04001 	mov	r4, r1
  5f05c4:	e24dd014 	sub	sp, sp, #20	; 0x14
  5f05c8:	e2801004 	add	r1, r0, #4	; 0x4
  5f05cc:	e3a03000 	mov	r3, #0	; 0x0
  5f05d0:	e1a05000 	mov	r5, r0
  5f05d4:	e594c000 	ldr	ip, [r4]
  5f05d8:	e1a00004 	mov	r0, r4
  5f05dc:	e3a02004 	mov	r2, #4	; 0x4
  5f05e0:	e1a0e00f 	mov	lr, pc
  5f05e4:	e59cf014 	ldr	pc, [ip, #20]
  5f05e8:	e3a03001 	mov	r3, #1	; 0x1
  5f05ec:	e3530000 	cmp	r3, #0	; 0x0
  5f05f0:	e58d3004 	str	r3, [sp, #4]
  5f05f4:	1a00000f 	bne	5f0638 <_ZN4Data12ActorSetPath4readEP11IStreamBase+0x7c>
  5f05f8:	e2853005 	add	r3, r5, #5	; 0x5
  5f05fc:	e2852006 	add	r2, r5, #6	; 0x6
  5f0600:	e5d20001 	ldrb	r0, [r2, #1]
  5f0604:	e1520003 	cmp	r2, r3
  5f0608:	e5531001 	ldrb	r1, [r3, #-1]
  5f060c:	e0201001 	eor	r1, r0, r1
  5f0610:	e5431001 	strb	r1, [r3, #-1]
  5f0614:	e5d20001 	ldrb	r0, [r2, #1]
  5f0618:	e0211000 	eor	r1, r1, r0
  5f061c:	e5c21001 	strb	r1, [r2, #1]
  5f0620:	e5530001 	ldrb	r0, [r3, #-1]
  5f0624:	e2422001 	sub	r2, r2, #1	; 0x1
  5f0628:	e0211000 	eor	r1, r1, r0
  5f062c:	e5431001 	strb	r1, [r3, #-1]
  5f0630:	e2833001 	add	r3, r3, #1	; 0x1
  5f0634:	8afffff1 	bhi	5f0600 <_ZN4Data12ActorSetPath4readEP11IStreamBase+0x44>
  5f0638:	e594c000 	ldr	ip, [r4]
  5f063c:	e3a02001 	mov	r2, #1	; 0x1
  5f0640:	e3a03000 	mov	r3, #0	; 0x0
  5f0644:	e1a00004 	mov	r0, r4
  5f0648:	e2851008 	add	r1, r5, #8	; 0x8
  5f064c:	e28d700c 	add	r7, sp, #12	; 0xc
  5f0650:	e1a0e00f 	mov	lr, pc
  5f0654:	e59cf014 	ldr	pc, [ip, #20]
  5f0658:	e594c000 	ldr	ip, [r4]
  5f065c:	e3a02001 	mov	r2, #1	; 0x1
  5f0660:	e3a03000 	mov	r3, #0	; 0x0
  5f0664:	e1a00004 	mov	r0, r4
  5f0668:	e2851009 	add	r1, r5, #9	; 0x9
  5f066c:	e1a0e00f 	mov	lr, pc
  5f0670:	e59cf014 	ldr	pc, [ip, #20]
  5f0674:	e594c000 	ldr	ip, [r4]
  5f0678:	e3a02004 	mov	r2, #4	; 0x4
  5f067c:	e3a03000 	mov	r3, #0	; 0x0
  5f0680:	e1a00004 	mov	r0, r4
  5f0684:	e1a01007 	mov	r1, r7
  5f0688:	e1a0e00f 	mov	lr, pc
  5f068c:	e59cf014 	ldr	pc, [ip, #20]
  5f0690:	e285600c 	add	r6, r5, #12	; 0xc
  5f0694:	e1a00007 	mov	r0, r7
  5f0698:	e28d7008 	add	r7, sp, #8	; 0x8
  5f069c:	eb0096bf 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f06a0:	e59d100c 	ldr	r1, [sp, #12]
  5f06a4:	e1a00006 	mov	r0, r6
  5f06a8:	ebfd609e 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f06ac:	e1a00006 	mov	r0, r6
  5f06b0:	eb009e0b 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f06b4:	e59d200c 	ldr	r2, [sp, #12]
  5f06b8:	e3a03000 	mov	r3, #0	; 0x0
  5f06bc:	e2856014 	add	r6, r5, #20	; 0x14
  5f06c0:	e1a01000 	mov	r1, r0
  5f06c4:	e1a00004 	mov	r0, r4
  5f06c8:	ebf67b54 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f06cc:	e594c000 	ldr	ip, [r4]
  5f06d0:	e3a02001 	mov	r2, #1	; 0x1
  5f06d4:	e3a03000 	mov	r3, #0	; 0x0
  5f06d8:	e1a00004 	mov	r0, r4
  5f06dc:	e2851010 	add	r1, r5, #16	; 0x10
  5f06e0:	e1a0e00f 	mov	lr, pc
  5f06e4:	e59cf014 	ldr	pc, [ip, #20]
  5f06e8:	e594c000 	ldr	ip, [r4]
  5f06ec:	e3a02004 	mov	r2, #4	; 0x4
  5f06f0:	e3a03000 	mov	r3, #0	; 0x0
  5f06f4:	e1a00004 	mov	r0, r4
  5f06f8:	e1a01007 	mov	r1, r7
  5f06fc:	e1a0e00f 	mov	lr, pc
  5f0700:	e59cf014 	ldr	pc, [ip, #20]
  5f0704:	e1a00007 	mov	r0, r7
  5f0708:	eb0096a4 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f070c:	e59d1008 	ldr	r1, [sp, #8]
  5f0710:	e1a00006 	mov	r0, r6
  5f0714:	e2855018 	add	r5, r5, #24	; 0x18
  5f0718:	ebfd6082 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f071c:	e1a00006 	mov	r0, r6
  5f0720:	eb009def 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f0724:	e59d2008 	ldr	r2, [sp, #8]
  5f0728:	e3a03000 	mov	r3, #0	; 0x0
  5f072c:	e1a01000 	mov	r1, r0
  5f0730:	e1a00004 	mov	r0, r4
  5f0734:	ebf67b39 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f0738:	e1a00004 	mov	r0, r4
  5f073c:	e594c000 	ldr	ip, [r4]
  5f0740:	e1a01005 	mov	r1, r5
  5f0744:	e3a02004 	mov	r2, #4	; 0x4
  5f0748:	e3a03000 	mov	r3, #0	; 0x0
  5f074c:	e1a0e00f 	mov	lr, pc
  5f0750:	e59cf014 	ldr	pc, [ip, #20]
  5f0754:	e1a00005 	mov	r0, r5
  5f0758:	ebfd5e1a 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f075c:	e28dd014 	add	sp, sp, #20	; 0x14
  5f0760:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}

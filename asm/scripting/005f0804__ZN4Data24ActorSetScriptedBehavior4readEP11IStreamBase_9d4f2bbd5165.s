/* _ZN4Data24ActorSetScriptedBehavior4readEP11IStreamBase
 * Data::ActorSetScriptedBehavior::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23231
 * Address: 0x005f0804  Size: 0x138
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorSetScriptedBehavior
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23231
 * Status: analysis listing
 */

005f0804 <_ZN4Data24ActorSetScriptedBehavior4readEP11IStreamBase>:
  5f0804:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5f0808:	e1a04001 	mov	r4, r1
  5f080c:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f0810:	e2801004 	add	r1, r0, #4	; 0x4
  5f0814:	e3a03000 	mov	r3, #0	; 0x0
  5f0818:	e1a05000 	mov	r5, r0
  5f081c:	e594c000 	ldr	ip, [r4]
  5f0820:	e1a00004 	mov	r0, r4
  5f0824:	e3a02004 	mov	r2, #4	; 0x4
  5f0828:	e1a0e00f 	mov	lr, pc
  5f082c:	e59cf014 	ldr	pc, [ip, #20]
  5f0830:	e3a03001 	mov	r3, #1	; 0x1
  5f0834:	e3530000 	cmp	r3, #0	; 0x0
  5f0838:	e58d3000 	str	r3, [sp]
  5f083c:	1a00000f 	bne	5f0880 <_ZN4Data24ActorSetScriptedBehavior4readEP11IStreamBase+0x7c>
  5f0840:	e2853005 	add	r3, r5, #5	; 0x5
  5f0844:	e2852006 	add	r2, r5, #6	; 0x6
  5f0848:	e5d20001 	ldrb	r0, [r2, #1]
  5f084c:	e1530002 	cmp	r3, r2
  5f0850:	e5531001 	ldrb	r1, [r3, #-1]
  5f0854:	e0201001 	eor	r1, r0, r1
  5f0858:	e5431001 	strb	r1, [r3, #-1]
  5f085c:	e5d20001 	ldrb	r0, [r2, #1]
  5f0860:	e0211000 	eor	r1, r1, r0
  5f0864:	e5c21001 	strb	r1, [r2, #1]
  5f0868:	e5530001 	ldrb	r0, [r3, #-1]
  5f086c:	e2422001 	sub	r2, r2, #1	; 0x1
  5f0870:	e0211000 	eor	r1, r1, r0
  5f0874:	e5431001 	strb	r1, [r3, #-1]
  5f0878:	e2833001 	add	r3, r3, #1	; 0x1
  5f087c:	3afffff1 	bcc	5f0848 <_ZN4Data24ActorSetScriptedBehavior4readEP11IStreamBase+0x44>
  5f0880:	e285700c 	add	r7, r5, #12	; 0xc
  5f0884:	e594c000 	ldr	ip, [r4]
  5f0888:	e3a02001 	mov	r2, #1	; 0x1
  5f088c:	e3a03000 	mov	r3, #0	; 0x0
  5f0890:	e1a00004 	mov	r0, r4
  5f0894:	e2851008 	add	r1, r5, #8	; 0x8
  5f0898:	e1a0e00f 	mov	lr, pc
  5f089c:	e59cf014 	ldr	pc, [ip, #20]
  5f08a0:	e594c000 	ldr	ip, [r4]
  5f08a4:	e3a02004 	mov	r2, #4	; 0x4
  5f08a8:	e3a03000 	mov	r3, #0	; 0x0
  5f08ac:	e1a00004 	mov	r0, r4
  5f08b0:	e1a01007 	mov	r1, r7
  5f08b4:	e1a0e00f 	mov	lr, pc
  5f08b8:	e59cf014 	ldr	pc, [ip, #20]
  5f08bc:	e28d6004 	add	r6, sp, #4	; 0x4
  5f08c0:	e1a00007 	mov	r0, r7
  5f08c4:	e2858010 	add	r8, r5, #16	; 0x10
  5f08c8:	ebfd5dbe 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f08cc:	e594c000 	ldr	ip, [r4]
  5f08d0:	e3a02004 	mov	r2, #4	; 0x4
  5f08d4:	e3a03000 	mov	r3, #0	; 0x0
  5f08d8:	e1a00004 	mov	r0, r4
  5f08dc:	e1a01006 	mov	r1, r6
  5f08e0:	e1a0e00f 	mov	lr, pc
  5f08e4:	e59cf014 	ldr	pc, [ip, #20]
  5f08e8:	e1a00006 	mov	r0, r6
  5f08ec:	eb00962b 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f08f0:	e59d1004 	ldr	r1, [sp, #4]
  5f08f4:	e1a00008 	mov	r0, r8
  5f08f8:	ebfd600a 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f08fc:	e1a00008 	mov	r0, r8
  5f0900:	eb009d77 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f0904:	e59d2004 	ldr	r2, [sp, #4]
  5f0908:	e3a03000 	mov	r3, #0	; 0x0
  5f090c:	e1a01000 	mov	r1, r0
  5f0910:	e1a00004 	mov	r0, r4
  5f0914:	ebf67ac1 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f0918:	e1a00004 	mov	r0, r4
  5f091c:	e2851014 	add	r1, r5, #20	; 0x14
  5f0920:	e594c000 	ldr	ip, [r4]
  5f0924:	e3a02001 	mov	r2, #1	; 0x1
  5f0928:	e3a03000 	mov	r3, #0	; 0x0
  5f092c:	e1a0e00f 	mov	lr, pc
  5f0930:	e59cf014 	ldr	pc, [ip, #20]
  5f0934:	e28dd008 	add	sp, sp, #8	; 0x8
  5f0938:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}

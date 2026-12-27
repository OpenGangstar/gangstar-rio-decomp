/* _ZN4Data10ActorRunTo4readEP11IStreamBase
 * Data::ActorRunTo::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13919
 * Address: 0x005ef800  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorRunTo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13919
 * Status: analysis listing
 */

005ef800 <_ZN4Data10ActorRunTo4readEP11IStreamBase>:
  5ef800:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5ef804:	e2806004 	add	r6, r0, #4	; 0x4
  5ef808:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5ef80c:	e1a04001 	mov	r4, r1
  5ef810:	e591c000 	ldr	ip, [r1]
  5ef814:	e1a05000 	mov	r5, r0
  5ef818:	e3a02004 	mov	r2, #4	; 0x4
  5ef81c:	e3a03000 	mov	r3, #0	; 0x0
  5ef820:	e1a00001 	mov	r0, r1
  5ef824:	e1a01006 	mov	r1, r6
  5ef828:	e1a0e00f 	mov	lr, pc
  5ef82c:	e59cf014 	ldr	pc, [ip, #20]
  5ef830:	e28d7004 	add	r7, sp, #4	; 0x4
  5ef834:	e1a00006 	mov	r0, r6
  5ef838:	e2856008 	add	r6, r5, #8	; 0x8
  5ef83c:	ebfd61e1 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5ef840:	e594c000 	ldr	ip, [r4]
  5ef844:	e3a02004 	mov	r2, #4	; 0x4
  5ef848:	e3a03000 	mov	r3, #0	; 0x0
  5ef84c:	e1a00004 	mov	r0, r4
  5ef850:	e1a01007 	mov	r1, r7
  5ef854:	e1a0e00f 	mov	lr, pc
  5ef858:	e59cf014 	ldr	pc, [ip, #20]
  5ef85c:	e1a00007 	mov	r0, r7
  5ef860:	eb009a4e 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ef864:	e59d1004 	ldr	r1, [sp, #4]
  5ef868:	e1a00006 	mov	r0, r6
  5ef86c:	e3a07000 	mov	r7, #0	; 0x0
  5ef870:	ebfd642c 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ef874:	e1a00006 	mov	r0, r6
  5ef878:	eb00a199 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ef87c:	e59d2004 	ldr	r2, [sp, #4]
  5ef880:	e1a03007 	mov	r3, r7
  5ef884:	e285500c 	add	r5, r5, #12	; 0xc
  5ef888:	e1a0600d 	mov	r6, sp
  5ef88c:	e1a01000 	mov	r1, r0
  5ef890:	e1a00004 	mov	r0, r4
  5ef894:	ebf67ee1 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ef898:	e3a02004 	mov	r2, #4	; 0x4
  5ef89c:	e3a03000 	mov	r3, #0	; 0x0
  5ef8a0:	e594c000 	ldr	ip, [r4]
  5ef8a4:	e1a00004 	mov	r0, r4
  5ef8a8:	e1a0100d 	mov	r1, sp
  5ef8ac:	e1a0e00f 	mov	lr, pc
  5ef8b0:	e59cf014 	ldr	pc, [ip, #20]
  5ef8b4:	e1a0000d 	mov	r0, sp
  5ef8b8:	eb009a38 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ef8bc:	e59d1000 	ldr	r1, [sp]
  5ef8c0:	e1a00005 	mov	r0, r5
  5ef8c4:	ebfd6417 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ef8c8:	e1a00005 	mov	r0, r5
  5ef8cc:	eb00a184 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ef8d0:	e1a03007 	mov	r3, r7
  5ef8d4:	e59d2000 	ldr	r2, [sp]
  5ef8d8:	e1a01000 	mov	r1, r0
  5ef8dc:	e1a00004 	mov	r0, r4
  5ef8e0:	ebf67ece 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ef8e4:	e28dd00c 	add	sp, sp, #12	; 0xc
  5ef8e8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}

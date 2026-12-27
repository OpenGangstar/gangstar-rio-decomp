/* _ZN4Data16TrainSetPosition4readEP11IStreamBase
 * Data::TrainSetPosition::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31267
 * Address: 0x005f9808  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::TrainSetPosition
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31267
 * Status: analysis listing
 */

005f9808 <_ZN4Data16TrainSetPosition4readEP11IStreamBase>:
  5f9808:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f980c:	e2807004 	add	r7, r0, #4	; 0x4
  5f9810:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f9814:	e1a04001 	mov	r4, r1
  5f9818:	e591c000 	ldr	ip, [r1]
  5f981c:	e1a05000 	mov	r5, r0
  5f9820:	e3a02004 	mov	r2, #4	; 0x4
  5f9824:	e3a03000 	mov	r3, #0	; 0x0
  5f9828:	e1a00001 	mov	r0, r1
  5f982c:	e1a01007 	mov	r1, r7
  5f9830:	e1a0e00f 	mov	lr, pc
  5f9834:	e59cf014 	ldr	pc, [ip, #20]
  5f9838:	e2856008 	add	r6, r5, #8	; 0x8
  5f983c:	e1a00007 	mov	r0, r7
  5f9840:	e28d7004 	add	r7, sp, #4	; 0x4
  5f9844:	ebfd39df 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f9848:	e594c000 	ldr	ip, [r4]
  5f984c:	e3a02004 	mov	r2, #4	; 0x4
  5f9850:	e3a03000 	mov	r3, #0	; 0x0
  5f9854:	e1a00004 	mov	r0, r4
  5f9858:	e1a01006 	mov	r1, r6
  5f985c:	e1a0e00f 	mov	lr, pc
  5f9860:	e59cf014 	ldr	pc, [ip, #20]
  5f9864:	e1a00006 	mov	r0, r6
  5f9868:	ebfd39d6 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f986c:	e3a02004 	mov	r2, #4	; 0x4
  5f9870:	e3a03000 	mov	r3, #0	; 0x0
  5f9874:	e594c000 	ldr	ip, [r4]
  5f9878:	e1a00004 	mov	r0, r4
  5f987c:	e1a01007 	mov	r1, r7
  5f9880:	e1a0e00f 	mov	lr, pc
  5f9884:	e59cf014 	ldr	pc, [ip, #20]
  5f9888:	e285500c 	add	r5, r5, #12	; 0xc
  5f988c:	e1a00007 	mov	r0, r7
  5f9890:	eb007242 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f9894:	e59d1004 	ldr	r1, [sp, #4]
  5f9898:	e1a00005 	mov	r0, r5
  5f989c:	ebfd3c21 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f98a0:	e1a00005 	mov	r0, r5
  5f98a4:	eb00798e 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f98a8:	e59d2004 	ldr	r2, [sp, #4]
  5f98ac:	e3a03000 	mov	r3, #0	; 0x0
  5f98b0:	e1a01000 	mov	r1, r0
  5f98b4:	e1a00004 	mov	r0, r4
  5f98b8:	ebf656d8 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f98bc:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f98c0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}

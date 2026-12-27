/* _ZN4Data11ActorGetOut4readEP11IStreamBase
 * Data::ActorGetOut::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18564
 * Address: 0x005ee86c  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorGetOut
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18564
 * Status: analysis listing
 */

005ee86c <_ZN4Data11ActorGetOut4readEP11IStreamBase>:
  5ee86c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5ee870:	e2807004 	add	r7, r0, #4	; 0x4
  5ee874:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5ee878:	e1a04001 	mov	r4, r1
  5ee87c:	e1a05000 	mov	r5, r0
  5ee880:	e591c000 	ldr	ip, [r1]
  5ee884:	e3a02004 	mov	r2, #4	; 0x4
  5ee888:	e3a03000 	mov	r3, #0	; 0x0
  5ee88c:	e1a00001 	mov	r0, r1
  5ee890:	e1a01007 	mov	r1, r7
  5ee894:	e1a0e00f 	mov	lr, pc
  5ee898:	e59cf014 	ldr	pc, [ip, #20]
  5ee89c:	e2856008 	add	r6, r5, #8	; 0x8
  5ee8a0:	e1a00007 	mov	r0, r7
  5ee8a4:	e28d7004 	add	r7, sp, #4	; 0x4
  5ee8a8:	ebfd65c6 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5ee8ac:	e594c000 	ldr	ip, [r4]
  5ee8b0:	e3a02004 	mov	r2, #4	; 0x4
  5ee8b4:	e3a03000 	mov	r3, #0	; 0x0
  5ee8b8:	e1a00004 	mov	r0, r4
  5ee8bc:	e1a01006 	mov	r1, r6
  5ee8c0:	e1a0e00f 	mov	lr, pc
  5ee8c4:	e59cf014 	ldr	pc, [ip, #20]
  5ee8c8:	e1a00006 	mov	r0, r6
  5ee8cc:	ebfd65bd 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5ee8d0:	e594c000 	ldr	ip, [r4]
  5ee8d4:	e3a02004 	mov	r2, #4	; 0x4
  5ee8d8:	e3a03000 	mov	r3, #0	; 0x0
  5ee8dc:	e1a00004 	mov	r0, r4
  5ee8e0:	e1a01007 	mov	r1, r7
  5ee8e4:	e1a0e00f 	mov	lr, pc
  5ee8e8:	e59cf014 	ldr	pc, [ip, #20]
  5ee8ec:	e285600c 	add	r6, r5, #12	; 0xc
  5ee8f0:	e1a00007 	mov	r0, r7
  5ee8f4:	eb009e29 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ee8f8:	e59d1004 	ldr	r1, [sp, #4]
  5ee8fc:	e1a00006 	mov	r0, r6
  5ee900:	ebfd6808 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ee904:	e1a00006 	mov	r0, r6
  5ee908:	eb00a575 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ee90c:	e59d2004 	ldr	r2, [sp, #4]
  5ee910:	e3a03000 	mov	r3, #0	; 0x0
  5ee914:	e1a01000 	mov	r1, r0
  5ee918:	e1a00004 	mov	r0, r4
  5ee91c:	ebf682bf 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ee920:	e1a00004 	mov	r0, r4
  5ee924:	e2851010 	add	r1, r5, #16	; 0x10
  5ee928:	e594c000 	ldr	ip, [r4]
  5ee92c:	e3a02001 	mov	r2, #1	; 0x1
  5ee930:	e3a03000 	mov	r3, #0	; 0x0
  5ee934:	e1a0e00f 	mov	lr, pc
  5ee938:	e59cf014 	ldr	pc, [ip, #20]
  5ee93c:	e28dd00c 	add	sp, sp, #12	; 0xc
  5ee940:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}

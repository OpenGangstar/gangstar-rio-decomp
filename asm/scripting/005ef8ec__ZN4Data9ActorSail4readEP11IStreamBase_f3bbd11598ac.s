/* _ZN4Data9ActorSail4readEP11IStreamBase
 * Data::ActorSail::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8634
 * Address: 0x005ef8ec  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorSail
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8634
 * Status: analysis listing
 */

005ef8ec <_ZN4Data9ActorSail4readEP11IStreamBase>:
  5ef8ec:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5ef8f0:	e2807004 	add	r7, r0, #4	; 0x4
  5ef8f4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5ef8f8:	e1a04001 	mov	r4, r1
  5ef8fc:	e591c000 	ldr	ip, [r1]
  5ef900:	e3a02004 	mov	r2, #4	; 0x4
  5ef904:	e3a03000 	mov	r3, #0	; 0x0
  5ef908:	e1a06000 	mov	r6, r0
  5ef90c:	e1a00001 	mov	r0, r1
  5ef910:	e1a01007 	mov	r1, r7
  5ef914:	e1a0e00f 	mov	lr, pc
  5ef918:	e59cf014 	ldr	pc, [ip, #20]
  5ef91c:	e28d5004 	add	r5, sp, #4	; 0x4
  5ef920:	e1a00007 	mov	r0, r7
  5ef924:	e2866008 	add	r6, r6, #8	; 0x8
  5ef928:	ebfd61a6 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5ef92c:	e3a02004 	mov	r2, #4	; 0x4
  5ef930:	e3a03000 	mov	r3, #0	; 0x0
  5ef934:	e594c000 	ldr	ip, [r4]
  5ef938:	e1a00004 	mov	r0, r4
  5ef93c:	e1a01005 	mov	r1, r5
  5ef940:	e1a0e00f 	mov	lr, pc
  5ef944:	e59cf014 	ldr	pc, [ip, #20]
  5ef948:	e1a00005 	mov	r0, r5
  5ef94c:	eb009a13 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ef950:	e59d1004 	ldr	r1, [sp, #4]
  5ef954:	e1a00006 	mov	r0, r6
  5ef958:	ebfd63f2 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ef95c:	e1a00006 	mov	r0, r6
  5ef960:	eb00a15f 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ef964:	e59d2004 	ldr	r2, [sp, #4]
  5ef968:	e3a03000 	mov	r3, #0	; 0x0
  5ef96c:	e1a01000 	mov	r1, r0
  5ef970:	e1a00004 	mov	r0, r4
  5ef974:	ebf67ea9 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ef978:	e28dd00c 	add	sp, sp, #12	; 0xc
  5ef97c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}

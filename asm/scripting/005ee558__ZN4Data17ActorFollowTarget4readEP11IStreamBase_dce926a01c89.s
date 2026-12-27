/* _ZN4Data17ActorFollowTarget4readEP11IStreamBase
 * Data::ActorFollowTarget::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8963
 * Address: 0x005ee558  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorFollowTarget
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8963
 * Status: analysis listing
 */

005ee558 <_ZN4Data17ActorFollowTarget4readEP11IStreamBase>:
  5ee558:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5ee55c:	e2807004 	add	r7, r0, #4	; 0x4
  5ee560:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5ee564:	e1a04001 	mov	r4, r1
  5ee568:	e591c000 	ldr	ip, [r1]
  5ee56c:	e3a02004 	mov	r2, #4	; 0x4
  5ee570:	e3a03000 	mov	r3, #0	; 0x0
  5ee574:	e1a06000 	mov	r6, r0
  5ee578:	e1a00001 	mov	r0, r1
  5ee57c:	e1a01007 	mov	r1, r7
  5ee580:	e1a0e00f 	mov	lr, pc
  5ee584:	e59cf014 	ldr	pc, [ip, #20]
  5ee588:	e28d5004 	add	r5, sp, #4	; 0x4
  5ee58c:	e1a00007 	mov	r0, r7
  5ee590:	e2866008 	add	r6, r6, #8	; 0x8
  5ee594:	ebfd668b 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5ee598:	e3a02004 	mov	r2, #4	; 0x4
  5ee59c:	e3a03000 	mov	r3, #0	; 0x0
  5ee5a0:	e594c000 	ldr	ip, [r4]
  5ee5a4:	e1a00004 	mov	r0, r4
  5ee5a8:	e1a01005 	mov	r1, r5
  5ee5ac:	e1a0e00f 	mov	lr, pc
  5ee5b0:	e59cf014 	ldr	pc, [ip, #20]
  5ee5b4:	e1a00005 	mov	r0, r5
  5ee5b8:	eb009ef8 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ee5bc:	e59d1004 	ldr	r1, [sp, #4]
  5ee5c0:	e1a00006 	mov	r0, r6
  5ee5c4:	ebfd68d7 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ee5c8:	e1a00006 	mov	r0, r6
  5ee5cc:	eb00a644 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ee5d0:	e59d2004 	ldr	r2, [sp, #4]
  5ee5d4:	e3a03000 	mov	r3, #0	; 0x0
  5ee5d8:	e1a01000 	mov	r1, r0
  5ee5dc:	e1a00004 	mov	r0, r4
  5ee5e0:	ebf6838e 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ee5e4:	e28dd00c 	add	sp, sp, #12	; 0xc
  5ee5e8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}

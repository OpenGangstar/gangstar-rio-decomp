/* _ZN4Data12ActorSetMood4readEP11IStreamBase
 * Data::ActorSetMood::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7718
 * Address: 0x005f03e4  Size: 0xbc
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorSetMood
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7718
 * Status: analysis listing
 */

005f03e4 <_ZN4Data12ActorSetMood4readEP11IStreamBase>:
  5f03e4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f03e8:	e2807004 	add	r7, r0, #4	; 0x4
  5f03ec:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f03f0:	e1a04001 	mov	r4, r1
  5f03f4:	e591c000 	ldr	ip, [r1]
  5f03f8:	e1a05000 	mov	r5, r0
  5f03fc:	e3a02004 	mov	r2, #4	; 0x4
  5f0400:	e3a03000 	mov	r3, #0	; 0x0
  5f0404:	e1a00001 	mov	r0, r1
  5f0408:	e1a01007 	mov	r1, r7
  5f040c:	e1a0e00f 	mov	lr, pc
  5f0410:	e59cf014 	ldr	pc, [ip, #20]
  5f0414:	e2856008 	add	r6, r5, #8	; 0x8
  5f0418:	e1a00007 	mov	r0, r7
  5f041c:	e28d7004 	add	r7, sp, #4	; 0x4
  5f0420:	ebfd5ee8 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f0424:	e594c000 	ldr	ip, [r4]
  5f0428:	e3a02004 	mov	r2, #4	; 0x4
  5f042c:	e3a03000 	mov	r3, #0	; 0x0
  5f0430:	e1a00004 	mov	r0, r4
  5f0434:	e1a01006 	mov	r1, r6
  5f0438:	e1a0e00f 	mov	lr, pc
  5f043c:	e59cf014 	ldr	pc, [ip, #20]
  5f0440:	e1a00006 	mov	r0, r6
  5f0444:	ebfd5edf 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f0448:	e3a02004 	mov	r2, #4	; 0x4
  5f044c:	e3a03000 	mov	r3, #0	; 0x0
  5f0450:	e594c000 	ldr	ip, [r4]
  5f0454:	e1a00004 	mov	r0, r4
  5f0458:	e1a01007 	mov	r1, r7
  5f045c:	e1a0e00f 	mov	lr, pc
  5f0460:	e59cf014 	ldr	pc, [ip, #20]
  5f0464:	e285500c 	add	r5, r5, #12	; 0xc
  5f0468:	e1a00007 	mov	r0, r7
  5f046c:	eb00974b 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f0470:	e59d1004 	ldr	r1, [sp, #4]
  5f0474:	e1a00005 	mov	r0, r5
  5f0478:	ebfd612a 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f047c:	e1a00005 	mov	r0, r5
  5f0480:	eb009e97 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f0484:	e59d2004 	ldr	r2, [sp, #4]
  5f0488:	e3a03000 	mov	r3, #0	; 0x0
  5f048c:	e1a01000 	mov	r1, r0
  5f0490:	e1a00004 	mov	r0, r4
  5f0494:	ebf67be1 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f0498:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f049c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}

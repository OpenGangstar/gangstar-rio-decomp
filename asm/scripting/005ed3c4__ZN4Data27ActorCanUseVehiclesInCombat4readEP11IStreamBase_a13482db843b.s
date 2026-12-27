/* _ZN4Data27ActorCanUseVehiclesInCombat4readEP11IStreamBase
 * Data::ActorCanUseVehiclesInCombat::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3745
 * Address: 0x005ed3c4  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorCanUseVehiclesInCombat
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3745
 * Status: analysis listing
 */

005ed3c4 <_ZN4Data27ActorCanUseVehiclesInCombat4readEP11IStreamBase>:
  5ed3c4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5ed3c8:	e2807004 	add	r7, r0, #4	; 0x4
  5ed3cc:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5ed3d0:	e1a04001 	mov	r4, r1
  5ed3d4:	e591c000 	ldr	ip, [r1]
  5ed3d8:	e1a05000 	mov	r5, r0
  5ed3dc:	e3a02004 	mov	r2, #4	; 0x4
  5ed3e0:	e3a03000 	mov	r3, #0	; 0x0
  5ed3e4:	e1a00001 	mov	r0, r1
  5ed3e8:	e1a01007 	mov	r1, r7
  5ed3ec:	e1a0e00f 	mov	lr, pc
  5ed3f0:	e59cf014 	ldr	pc, [ip, #20]
  5ed3f4:	e1a00007 	mov	r0, r7
  5ed3f8:	ebfd6af2 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5ed3fc:	e28d6004 	add	r6, sp, #4	; 0x4
  5ed400:	e594c000 	ldr	ip, [r4]
  5ed404:	e3a02001 	mov	r2, #1	; 0x1
  5ed408:	e3a03000 	mov	r3, #0	; 0x0
  5ed40c:	e1a00004 	mov	r0, r4
  5ed410:	e2851008 	add	r1, r5, #8	; 0x8
  5ed414:	e285500c 	add	r5, r5, #12	; 0xc
  5ed418:	e1a0e00f 	mov	lr, pc
  5ed41c:	e59cf014 	ldr	pc, [ip, #20]
  5ed420:	e3a02004 	mov	r2, #4	; 0x4
  5ed424:	e3a03000 	mov	r3, #0	; 0x0
  5ed428:	e594c000 	ldr	ip, [r4]
  5ed42c:	e1a00004 	mov	r0, r4
  5ed430:	e1a01006 	mov	r1, r6
  5ed434:	e1a0e00f 	mov	lr, pc
  5ed438:	e59cf014 	ldr	pc, [ip, #20]
  5ed43c:	e1a00006 	mov	r0, r6
  5ed440:	eb00a356 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ed444:	e59d1004 	ldr	r1, [sp, #4]
  5ed448:	e1a00005 	mov	r0, r5
  5ed44c:	ebfd6d35 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ed450:	e1a00005 	mov	r0, r5
  5ed454:	eb00aaa2 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ed458:	e59d2004 	ldr	r2, [sp, #4]
  5ed45c:	e3a03000 	mov	r3, #0	; 0x0
  5ed460:	e1a01000 	mov	r1, r0
  5ed464:	e1a00004 	mov	r0, r4
  5ed468:	ebf687ec 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ed46c:	e28dd00c 	add	sp, sp, #12	; 0xc
  5ed470:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}

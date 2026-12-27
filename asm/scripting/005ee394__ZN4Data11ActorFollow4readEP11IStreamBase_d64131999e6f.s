/* _ZN4Data11ActorFollow4readEP11IStreamBase
 * Data::ActorFollow::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16928
 * Address: 0x005ee394  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorFollow
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16928
 * Status: analysis listing
 */

005ee394 <_ZN4Data11ActorFollow4readEP11IStreamBase>:
  5ee394:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5ee398:	e2806004 	add	r6, r0, #4	; 0x4
  5ee39c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5ee3a0:	e1a04001 	mov	r4, r1
  5ee3a4:	e591c000 	ldr	ip, [r1]
  5ee3a8:	e1a05000 	mov	r5, r0
  5ee3ac:	e3a02004 	mov	r2, #4	; 0x4
  5ee3b0:	e3a03000 	mov	r3, #0	; 0x0
  5ee3b4:	e1a00001 	mov	r0, r1
  5ee3b8:	e1a01006 	mov	r1, r6
  5ee3bc:	e1a0e00f 	mov	lr, pc
  5ee3c0:	e59cf014 	ldr	pc, [ip, #20]
  5ee3c4:	e28d7004 	add	r7, sp, #4	; 0x4
  5ee3c8:	e1a00006 	mov	r0, r6
  5ee3cc:	e2856008 	add	r6, r5, #8	; 0x8
  5ee3d0:	ebfd66fc 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5ee3d4:	e594c000 	ldr	ip, [r4]
  5ee3d8:	e3a02004 	mov	r2, #4	; 0x4
  5ee3dc:	e3a03000 	mov	r3, #0	; 0x0
  5ee3e0:	e1a00004 	mov	r0, r4
  5ee3e4:	e1a01007 	mov	r1, r7
  5ee3e8:	e1a0e00f 	mov	lr, pc
  5ee3ec:	e59cf014 	ldr	pc, [ip, #20]
  5ee3f0:	e1a00007 	mov	r0, r7
  5ee3f4:	eb009f69 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ee3f8:	e59d1004 	ldr	r1, [sp, #4]
  5ee3fc:	e1a00006 	mov	r0, r6
  5ee400:	e3a07000 	mov	r7, #0	; 0x0
  5ee404:	ebfd6947 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ee408:	e1a00006 	mov	r0, r6
  5ee40c:	eb00a6b4 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ee410:	e59d2004 	ldr	r2, [sp, #4]
  5ee414:	e1a03007 	mov	r3, r7
  5ee418:	e285500c 	add	r5, r5, #12	; 0xc
  5ee41c:	e1a0600d 	mov	r6, sp
  5ee420:	e1a01000 	mov	r1, r0
  5ee424:	e1a00004 	mov	r0, r4
  5ee428:	ebf683fc 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ee42c:	e3a02004 	mov	r2, #4	; 0x4
  5ee430:	e3a03000 	mov	r3, #0	; 0x0
  5ee434:	e594c000 	ldr	ip, [r4]
  5ee438:	e1a00004 	mov	r0, r4
  5ee43c:	e1a0100d 	mov	r1, sp
  5ee440:	e1a0e00f 	mov	lr, pc
  5ee444:	e59cf014 	ldr	pc, [ip, #20]
  5ee448:	e1a0000d 	mov	r0, sp
  5ee44c:	eb009f53 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ee450:	e59d1000 	ldr	r1, [sp]
  5ee454:	e1a00005 	mov	r0, r5
  5ee458:	ebfd6932 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ee45c:	e1a00005 	mov	r0, r5
  5ee460:	eb00a69f 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ee464:	e1a03007 	mov	r3, r7
  5ee468:	e59d2000 	ldr	r2, [sp]
  5ee46c:	e1a01000 	mov	r1, r0
  5ee470:	e1a00004 	mov	r0, r4
  5ee474:	ebf683e9 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ee478:	e28dd00c 	add	sp, sp, #12	; 0xc
  5ee47c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}

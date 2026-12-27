/* _ZN4Data14StoryWaitPhoto4readEP11IStreamBase
 * Data::StoryWaitPhoto::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26931
 * Address: 0x005f8414  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::StoryWaitPhoto
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26931
 * Status: analysis listing
 */

005f8414 <_ZN4Data14StoryWaitPhoto4readEP11IStreamBase>:
  5f8414:	e92d4070 	push	{r4, r5, r6, lr}
  5f8418:	e1a04001 	mov	r4, r1
  5f841c:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f8420:	e2801004 	add	r1, r0, #4	; 0x4
  5f8424:	e3a03000 	mov	r3, #0	; 0x0
  5f8428:	e1a05000 	mov	r5, r0
  5f842c:	e594c000 	ldr	ip, [r4]
  5f8430:	e1a00004 	mov	r0, r4
  5f8434:	e3a02004 	mov	r2, #4	; 0x4
  5f8438:	e1a0e00f 	mov	lr, pc
  5f843c:	e59cf014 	ldr	pc, [ip, #20]
  5f8440:	e3a03001 	mov	r3, #1	; 0x1
  5f8444:	e3530000 	cmp	r3, #0	; 0x0
  5f8448:	e58d3000 	str	r3, [sp]
  5f844c:	1a00000f 	bne	5f8490 <_ZN4Data14StoryWaitPhoto4readEP11IStreamBase+0x7c>
  5f8450:	e2853005 	add	r3, r5, #5	; 0x5
  5f8454:	e2852006 	add	r2, r5, #6	; 0x6
  5f8458:	e5d20001 	ldrb	r0, [r2, #1]
  5f845c:	e1530002 	cmp	r3, r2
  5f8460:	e5531001 	ldrb	r1, [r3, #-1]
  5f8464:	e0201001 	eor	r1, r0, r1
  5f8468:	e5431001 	strb	r1, [r3, #-1]
  5f846c:	e5d20001 	ldrb	r0, [r2, #1]
  5f8470:	e0211000 	eor	r1, r1, r0
  5f8474:	e5c21001 	strb	r1, [r2, #1]
  5f8478:	e5530001 	ldrb	r0, [r3, #-1]
  5f847c:	e2422001 	sub	r2, r2, #1	; 0x1
  5f8480:	e0211000 	eor	r1, r1, r0
  5f8484:	e5431001 	strb	r1, [r3, #-1]
  5f8488:	e2833001 	add	r3, r3, #1	; 0x1
  5f848c:	3afffff1 	bcc	5f8458 <_ZN4Data14StoryWaitPhoto4readEP11IStreamBase+0x44>
  5f8490:	e28d6004 	add	r6, sp, #4	; 0x4
  5f8494:	e3a02004 	mov	r2, #4	; 0x4
  5f8498:	e3a03000 	mov	r3, #0	; 0x0
  5f849c:	e594c000 	ldr	ip, [r4]
  5f84a0:	e1a00004 	mov	r0, r4
  5f84a4:	e1a01006 	mov	r1, r6
  5f84a8:	e1a0e00f 	mov	lr, pc
  5f84ac:	e59cf014 	ldr	pc, [ip, #20]
  5f84b0:	e2855008 	add	r5, r5, #8	; 0x8
  5f84b4:	e1a00006 	mov	r0, r6
  5f84b8:	eb007738 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f84bc:	e59d1004 	ldr	r1, [sp, #4]
  5f84c0:	e1a00005 	mov	r0, r5
  5f84c4:	ebfd4117 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f84c8:	e1a00005 	mov	r0, r5
  5f84cc:	eb007e84 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f84d0:	e59d2004 	ldr	r2, [sp, #4]
  5f84d4:	e3a03000 	mov	r3, #0	; 0x0
  5f84d8:	e1a01000 	mov	r1, r0
  5f84dc:	e1a00004 	mov	r0, r4
  5f84e0:	ebf65bce 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f84e4:	e28dd008 	add	sp, sp, #8	; 0x8
  5f84e8:	e8bd8070 	pop	{r4, r5, r6, pc}

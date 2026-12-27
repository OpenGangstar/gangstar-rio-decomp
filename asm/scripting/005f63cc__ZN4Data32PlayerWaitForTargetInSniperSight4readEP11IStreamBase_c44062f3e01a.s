/* _ZN4Data32PlayerWaitForTargetInSniperSight4readEP11IStreamBase
 * Data::PlayerWaitForTargetInSniperSight::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3711
 * Address: 0x005f63cc  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::PlayerWaitForTargetInSniperSight
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3711
 * Status: analysis listing
 */

005f63cc <_ZN4Data32PlayerWaitForTargetInSniperSight4readEP11IStreamBase>:
  5f63cc:	e92d4070 	push	{r4, r5, r6, lr}
  5f63d0:	e1a04001 	mov	r4, r1
  5f63d4:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f63d8:	e2801004 	add	r1, r0, #4	; 0x4
  5f63dc:	e3a03000 	mov	r3, #0	; 0x0
  5f63e0:	e1a05000 	mov	r5, r0
  5f63e4:	e594c000 	ldr	ip, [r4]
  5f63e8:	e1a00004 	mov	r0, r4
  5f63ec:	e3a02004 	mov	r2, #4	; 0x4
  5f63f0:	e1a0e00f 	mov	lr, pc
  5f63f4:	e59cf014 	ldr	pc, [ip, #20]
  5f63f8:	e3a03001 	mov	r3, #1	; 0x1
  5f63fc:	e3530000 	cmp	r3, #0	; 0x0
  5f6400:	e58d3000 	str	r3, [sp]
  5f6404:	1a00000f 	bne	5f6448 <_ZN4Data32PlayerWaitForTargetInSniperSight4readEP11IStreamBase+0x7c>
  5f6408:	e2853005 	add	r3, r5, #5	; 0x5
  5f640c:	e2852006 	add	r2, r5, #6	; 0x6
  5f6410:	e5d20001 	ldrb	r0, [r2, #1]
  5f6414:	e1520003 	cmp	r2, r3
  5f6418:	e5531001 	ldrb	r1, [r3, #-1]
  5f641c:	e0201001 	eor	r1, r0, r1
  5f6420:	e5431001 	strb	r1, [r3, #-1]
  5f6424:	e5d20001 	ldrb	r0, [r2, #1]
  5f6428:	e0211000 	eor	r1, r1, r0
  5f642c:	e5c21001 	strb	r1, [r2, #1]
  5f6430:	e5530001 	ldrb	r0, [r3, #-1]
  5f6434:	e2422001 	sub	r2, r2, #1	; 0x1
  5f6438:	e0211000 	eor	r1, r1, r0
  5f643c:	e5431001 	strb	r1, [r3, #-1]
  5f6440:	e2833001 	add	r3, r3, #1	; 0x1
  5f6444:	8afffff1 	bhi	5f6410 <_ZN4Data32PlayerWaitForTargetInSniperSight4readEP11IStreamBase+0x44>
  5f6448:	e28d6004 	add	r6, sp, #4	; 0x4
  5f644c:	e594c000 	ldr	ip, [r4]
  5f6450:	e3a02001 	mov	r2, #1	; 0x1
  5f6454:	e3a03000 	mov	r3, #0	; 0x0
  5f6458:	e1a00004 	mov	r0, r4
  5f645c:	e2851008 	add	r1, r5, #8	; 0x8
  5f6460:	e1a0e00f 	mov	lr, pc
  5f6464:	e59cf014 	ldr	pc, [ip, #20]
  5f6468:	e3a02004 	mov	r2, #4	; 0x4
  5f646c:	e3a03000 	mov	r3, #0	; 0x0
  5f6470:	e594c000 	ldr	ip, [r4]
  5f6474:	e1a00004 	mov	r0, r4
  5f6478:	e1a01006 	mov	r1, r6
  5f647c:	e1a0e00f 	mov	lr, pc
  5f6480:	e59cf014 	ldr	pc, [ip, #20]
  5f6484:	e285500c 	add	r5, r5, #12	; 0xc
  5f6488:	e1a00006 	mov	r0, r6
  5f648c:	eb007f43 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f6490:	e59d1004 	ldr	r1, [sp, #4]
  5f6494:	e1a00005 	mov	r0, r5
  5f6498:	ebfd4922 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f649c:	e1a00005 	mov	r0, r5
  5f64a0:	eb00868f 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f64a4:	e59d2004 	ldr	r2, [sp, #4]
  5f64a8:	e3a03000 	mov	r3, #0	; 0x0
  5f64ac:	e1a01000 	mov	r1, r0
  5f64b0:	e1a00004 	mov	r0, r4
  5f64b4:	ebf663d9 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f64b8:	e28dd008 	add	sp, sp, #8	; 0x8
  5f64bc:	e8bd8070 	pop	{r4, r5, r6, pc}

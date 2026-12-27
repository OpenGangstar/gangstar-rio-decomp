/* _ZN4Data17ObjectSetProperty4readEP11IStreamBase
 * Data::ObjectSetProperty::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27401
 * Address: 0x005f53e8  Size: 0x128
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectSetProperty
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27401
 * Status: analysis listing
 */

005f53e8 <_ZN4Data17ObjectSetProperty4readEP11IStreamBase>:
  5f53e8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f53ec:	e1a04001 	mov	r4, r1
  5f53f0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f53f4:	e2801004 	add	r1, r0, #4	; 0x4
  5f53f8:	e3a03000 	mov	r3, #0	; 0x0
  5f53fc:	e1a05000 	mov	r5, r0
  5f5400:	e594c000 	ldr	ip, [r4]
  5f5404:	e1a00004 	mov	r0, r4
  5f5408:	e3a02004 	mov	r2, #4	; 0x4
  5f540c:	e1a0e00f 	mov	lr, pc
  5f5410:	e59cf014 	ldr	pc, [ip, #20]
  5f5414:	e3a03001 	mov	r3, #1	; 0x1
  5f5418:	e3530000 	cmp	r3, #0	; 0x0
  5f541c:	e58d3000 	str	r3, [sp]
  5f5420:	1a00000f 	bne	5f5464 <_ZN4Data17ObjectSetProperty4readEP11IStreamBase+0x7c>
  5f5424:	e2853005 	add	r3, r5, #5	; 0x5
  5f5428:	e2852006 	add	r2, r5, #6	; 0x6
  5f542c:	e5d20001 	ldrb	r0, [r2, #1]
  5f5430:	e1530002 	cmp	r3, r2
  5f5434:	e5531001 	ldrb	r1, [r3, #-1]
  5f5438:	e0201001 	eor	r1, r0, r1
  5f543c:	e5431001 	strb	r1, [r3, #-1]
  5f5440:	e5d20001 	ldrb	r0, [r2, #1]
  5f5444:	e0211000 	eor	r1, r1, r0
  5f5448:	e5c21001 	strb	r1, [r2, #1]
  5f544c:	e5530001 	ldrb	r0, [r3, #-1]
  5f5450:	e2422001 	sub	r2, r2, #1	; 0x1
  5f5454:	e0211000 	eor	r1, r1, r0
  5f5458:	e5431001 	strb	r1, [r3, #-1]
  5f545c:	e2833001 	add	r3, r3, #1	; 0x1
  5f5460:	3afffff1 	bcc	5f542c <_ZN4Data17ObjectSetProperty4readEP11IStreamBase+0x44>
  5f5464:	e2857008 	add	r7, r5, #8	; 0x8
  5f5468:	e594c000 	ldr	ip, [r4]
  5f546c:	e3a02004 	mov	r2, #4	; 0x4
  5f5470:	e3a03000 	mov	r3, #0	; 0x0
  5f5474:	e1a00004 	mov	r0, r4
  5f5478:	e1a01007 	mov	r1, r7
  5f547c:	e1a0e00f 	mov	lr, pc
  5f5480:	e59cf014 	ldr	pc, [ip, #20]
  5f5484:	e28d6004 	add	r6, sp, #4	; 0x4
  5f5488:	e1a00007 	mov	r0, r7
  5f548c:	e285700c 	add	r7, r5, #12	; 0xc
  5f5490:	ebfd4acc 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f5494:	e594c000 	ldr	ip, [r4]
  5f5498:	e3a02004 	mov	r2, #4	; 0x4
  5f549c:	e3a03000 	mov	r3, #0	; 0x0
  5f54a0:	e1a00004 	mov	r0, r4
  5f54a4:	e1a01006 	mov	r1, r6
  5f54a8:	e1a0e00f 	mov	lr, pc
  5f54ac:	e59cf014 	ldr	pc, [ip, #20]
  5f54b0:	e1a00006 	mov	r0, r6
  5f54b4:	eb008339 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f54b8:	e59d1004 	ldr	r1, [sp, #4]
  5f54bc:	e1a00007 	mov	r0, r7
  5f54c0:	e2855010 	add	r5, r5, #16	; 0x10
  5f54c4:	ebfd4d17 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f54c8:	e1a00007 	mov	r0, r7
  5f54cc:	eb008a84 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f54d0:	e59d2004 	ldr	r2, [sp, #4]
  5f54d4:	e3a03000 	mov	r3, #0	; 0x0
  5f54d8:	e1a01000 	mov	r1, r0
  5f54dc:	e1a00004 	mov	r0, r4
  5f54e0:	ebf667ce 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f54e4:	e1a00004 	mov	r0, r4
  5f54e8:	e594c000 	ldr	ip, [r4]
  5f54ec:	e1a01005 	mov	r1, r5
  5f54f0:	e3a02004 	mov	r2, #4	; 0x4
  5f54f4:	e3a03000 	mov	r3, #0	; 0x0
  5f54f8:	e1a0e00f 	mov	lr, pc
  5f54fc:	e59cf014 	ldr	pc, [ip, #20]
  5f5500:	e1a00005 	mov	r0, r5
  5f5504:	ebfd4aaf 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f5508:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f550c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}

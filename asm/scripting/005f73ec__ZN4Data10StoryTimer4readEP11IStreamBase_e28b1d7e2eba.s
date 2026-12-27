/* _ZN4Data10StoryTimer4readEP11IStreamBase
 * Data::StoryTimer::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30958
 * Address: 0x005f73ec  Size: 0xd4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::StoryTimer
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30958
 * Status: analysis listing
 */

005f73ec <_ZN4Data10StoryTimer4readEP11IStreamBase>:
  5f73ec:	e92d4070 	push	{r4, r5, r6, lr}
  5f73f0:	e1a04001 	mov	r4, r1
  5f73f4:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f73f8:	e2801004 	add	r1, r0, #4	; 0x4
  5f73fc:	e3a03000 	mov	r3, #0	; 0x0
  5f7400:	e1a05000 	mov	r5, r0
  5f7404:	e594c000 	ldr	ip, [r4]
  5f7408:	e1a00004 	mov	r0, r4
  5f740c:	e3a02004 	mov	r2, #4	; 0x4
  5f7410:	e1a0e00f 	mov	lr, pc
  5f7414:	e59cf014 	ldr	pc, [ip, #20]
  5f7418:	e3a03001 	mov	r3, #1	; 0x1
  5f741c:	e3530000 	cmp	r3, #0	; 0x0
  5f7420:	e58d3004 	str	r3, [sp, #4]
  5f7424:	1a00000f 	bne	5f7468 <_ZN4Data10StoryTimer4readEP11IStreamBase+0x7c>
  5f7428:	e2853005 	add	r3, r5, #5	; 0x5
  5f742c:	e2852006 	add	r2, r5, #6	; 0x6
  5f7430:	e5d20001 	ldrb	r0, [r2, #1]
  5f7434:	e1530002 	cmp	r3, r2
  5f7438:	e5531001 	ldrb	r1, [r3, #-1]
  5f743c:	e0201001 	eor	r1, r0, r1
  5f7440:	e5431001 	strb	r1, [r3, #-1]
  5f7444:	e5d20001 	ldrb	r0, [r2, #1]
  5f7448:	e0211000 	eor	r1, r1, r0
  5f744c:	e5c21001 	strb	r1, [r2, #1]
  5f7450:	e5530001 	ldrb	r0, [r3, #-1]
  5f7454:	e2422001 	sub	r2, r2, #1	; 0x1
  5f7458:	e0211000 	eor	r1, r1, r0
  5f745c:	e5431001 	strb	r1, [r3, #-1]
  5f7460:	e2833001 	add	r3, r3, #1	; 0x1
  5f7464:	3afffff1 	bcc	5f7430 <_ZN4Data10StoryTimer4readEP11IStreamBase+0x44>
  5f7468:	e2856008 	add	r6, r5, #8	; 0x8
  5f746c:	e594c000 	ldr	ip, [r4]
  5f7470:	e3a02004 	mov	r2, #4	; 0x4
  5f7474:	e3a03000 	mov	r3, #0	; 0x0
  5f7478:	e1a00004 	mov	r0, r4
  5f747c:	e1a01006 	mov	r1, r6
  5f7480:	e1a0e00f 	mov	lr, pc
  5f7484:	e59cf014 	ldr	pc, [ip, #20]
  5f7488:	e285500c 	add	r5, r5, #12	; 0xc
  5f748c:	e1a00006 	mov	r0, r6
  5f7490:	ebfd42cc 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f7494:	e1a00004 	mov	r0, r4
  5f7498:	e594c000 	ldr	ip, [r4]
  5f749c:	e1a01005 	mov	r1, r5
  5f74a0:	e3a02004 	mov	r2, #4	; 0x4
  5f74a4:	e3a03000 	mov	r3, #0	; 0x0
  5f74a8:	e1a0e00f 	mov	lr, pc
  5f74ac:	e59cf014 	ldr	pc, [ip, #20]
  5f74b0:	e1a00005 	mov	r0, r5
  5f74b4:	ebfd42c3 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f74b8:	e28dd008 	add	sp, sp, #8	; 0x8
  5f74bc:	e8bd8070 	pop	{r4, r5, r6, pc}

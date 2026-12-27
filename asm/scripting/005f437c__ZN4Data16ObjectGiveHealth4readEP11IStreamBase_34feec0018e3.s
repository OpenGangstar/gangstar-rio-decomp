/* _ZN4Data16ObjectGiveHealth4readEP11IStreamBase
 * Data::ObjectGiveHealth::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28435
 * Address: 0x005f437c  Size: 0x11c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectGiveHealth
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28435
 * Status: analysis listing
 */

005f437c <_ZN4Data16ObjectGiveHealth4readEP11IStreamBase>:
  5f437c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f4380:	e1a04001 	mov	r4, r1
  5f4384:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f4388:	e2801004 	add	r1, r0, #4	; 0x4
  5f438c:	e3a03000 	mov	r3, #0	; 0x0
  5f4390:	e1a05000 	mov	r5, r0
  5f4394:	e594c000 	ldr	ip, [r4]
  5f4398:	e1a00004 	mov	r0, r4
  5f439c:	e3a02004 	mov	r2, #4	; 0x4
  5f43a0:	e1a0e00f 	mov	lr, pc
  5f43a4:	e59cf014 	ldr	pc, [ip, #20]
  5f43a8:	e3a03001 	mov	r3, #1	; 0x1
  5f43ac:	e3530000 	cmp	r3, #0	; 0x0
  5f43b0:	e58d3000 	str	r3, [sp]
  5f43b4:	1a00000f 	bne	5f43f8 <_ZN4Data16ObjectGiveHealth4readEP11IStreamBase+0x7c>
  5f43b8:	e2853005 	add	r3, r5, #5	; 0x5
  5f43bc:	e2852006 	add	r2, r5, #6	; 0x6
  5f43c0:	e5d20001 	ldrb	r0, [r2, #1]
  5f43c4:	e1520003 	cmp	r2, r3
  5f43c8:	e5531001 	ldrb	r1, [r3, #-1]
  5f43cc:	e0201001 	eor	r1, r0, r1
  5f43d0:	e5431001 	strb	r1, [r3, #-1]
  5f43d4:	e5d20001 	ldrb	r0, [r2, #1]
  5f43d8:	e0211000 	eor	r1, r1, r0
  5f43dc:	e5c21001 	strb	r1, [r2, #1]
  5f43e0:	e5530001 	ldrb	r0, [r3, #-1]
  5f43e4:	e2422001 	sub	r2, r2, #1	; 0x1
  5f43e8:	e0211000 	eor	r1, r1, r0
  5f43ec:	e5431001 	strb	r1, [r3, #-1]
  5f43f0:	e2833001 	add	r3, r3, #1	; 0x1
  5f43f4:	8afffff1 	bhi	5f43c0 <_ZN4Data16ObjectGiveHealth4readEP11IStreamBase+0x44>
  5f43f8:	e285700c 	add	r7, r5, #12	; 0xc
  5f43fc:	e594c000 	ldr	ip, [r4]
  5f4400:	e3a02001 	mov	r2, #1	; 0x1
  5f4404:	e3a03000 	mov	r3, #0	; 0x0
  5f4408:	e1a00004 	mov	r0, r4
  5f440c:	e2851008 	add	r1, r5, #8	; 0x8
  5f4410:	e1a0e00f 	mov	lr, pc
  5f4414:	e59cf014 	ldr	pc, [ip, #20]
  5f4418:	e594c000 	ldr	ip, [r4]
  5f441c:	e3a02004 	mov	r2, #4	; 0x4
  5f4420:	e3a03000 	mov	r3, #0	; 0x0
  5f4424:	e1a00004 	mov	r0, r4
  5f4428:	e1a01007 	mov	r1, r7
  5f442c:	e1a0e00f 	mov	lr, pc
  5f4430:	e59cf014 	ldr	pc, [ip, #20]
  5f4434:	e28d6004 	add	r6, sp, #4	; 0x4
  5f4438:	e1a00007 	mov	r0, r7
  5f443c:	e2855010 	add	r5, r5, #16	; 0x10
  5f4440:	ebfd4ee0 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f4444:	e3a02004 	mov	r2, #4	; 0x4
  5f4448:	e3a03000 	mov	r3, #0	; 0x0
  5f444c:	e594c000 	ldr	ip, [r4]
  5f4450:	e1a00004 	mov	r0, r4
  5f4454:	e1a01006 	mov	r1, r6
  5f4458:	e1a0e00f 	mov	lr, pc
  5f445c:	e59cf014 	ldr	pc, [ip, #20]
  5f4460:	e1a00006 	mov	r0, r6
  5f4464:	eb00874d 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f4468:	e59d1004 	ldr	r1, [sp, #4]
  5f446c:	e1a00005 	mov	r0, r5
  5f4470:	ebfd512c 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f4474:	e1a00005 	mov	r0, r5
  5f4478:	eb008e99 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f447c:	e59d2004 	ldr	r2, [sp, #4]
  5f4480:	e3a03000 	mov	r3, #0	; 0x0
  5f4484:	e1a01000 	mov	r1, r0
  5f4488:	e1a00004 	mov	r0, r4
  5f448c:	ebf66be3 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f4490:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f4494:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}

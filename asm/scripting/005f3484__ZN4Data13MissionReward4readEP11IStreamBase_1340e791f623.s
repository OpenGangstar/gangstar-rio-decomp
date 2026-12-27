/* _ZN4Data13MissionReward4readEP11IStreamBase
 * Data::MissionReward::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12917
 * Address: 0x005f3484  Size: 0x128
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::MissionReward
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12917
 * Status: analysis listing
 */

005f3484 <_ZN4Data13MissionReward4readEP11IStreamBase>:
  5f3484:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f3488:	e1a04001 	mov	r4, r1
  5f348c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f3490:	e2801004 	add	r1, r0, #4	; 0x4
  5f3494:	e3a03000 	mov	r3, #0	; 0x0
  5f3498:	e1a05000 	mov	r5, r0
  5f349c:	e594c000 	ldr	ip, [r4]
  5f34a0:	e1a00004 	mov	r0, r4
  5f34a4:	e3a02004 	mov	r2, #4	; 0x4
  5f34a8:	e1a0e00f 	mov	lr, pc
  5f34ac:	e59cf014 	ldr	pc, [ip, #20]
  5f34b0:	e3a03001 	mov	r3, #1	; 0x1
  5f34b4:	e3530000 	cmp	r3, #0	; 0x0
  5f34b8:	e58d3000 	str	r3, [sp]
  5f34bc:	1a00000f 	bne	5f3500 <_ZN4Data13MissionReward4readEP11IStreamBase+0x7c>
  5f34c0:	e2853005 	add	r3, r5, #5	; 0x5
  5f34c4:	e2852006 	add	r2, r5, #6	; 0x6
  5f34c8:	e5d20001 	ldrb	r0, [r2, #1]
  5f34cc:	e1530002 	cmp	r3, r2
  5f34d0:	e5531001 	ldrb	r1, [r3, #-1]
  5f34d4:	e0201001 	eor	r1, r0, r1
  5f34d8:	e5431001 	strb	r1, [r3, #-1]
  5f34dc:	e5d20001 	ldrb	r0, [r2, #1]
  5f34e0:	e0211000 	eor	r1, r1, r0
  5f34e4:	e5c21001 	strb	r1, [r2, #1]
  5f34e8:	e5530001 	ldrb	r0, [r3, #-1]
  5f34ec:	e2422001 	sub	r2, r2, #1	; 0x1
  5f34f0:	e0211000 	eor	r1, r1, r0
  5f34f4:	e5431001 	strb	r1, [r3, #-1]
  5f34f8:	e2833001 	add	r3, r3, #1	; 0x1
  5f34fc:	3afffff1 	bcc	5f34c8 <_ZN4Data13MissionReward4readEP11IStreamBase+0x44>
  5f3500:	e2857008 	add	r7, r5, #8	; 0x8
  5f3504:	e594c000 	ldr	ip, [r4]
  5f3508:	e3a02004 	mov	r2, #4	; 0x4
  5f350c:	e3a03000 	mov	r3, #0	; 0x0
  5f3510:	e1a00004 	mov	r0, r4
  5f3514:	e1a01007 	mov	r1, r7
  5f3518:	e1a0e00f 	mov	lr, pc
  5f351c:	e59cf014 	ldr	pc, [ip, #20]
  5f3520:	e285600c 	add	r6, r5, #12	; 0xc
  5f3524:	e1a00007 	mov	r0, r7
  5f3528:	e28d7004 	add	r7, sp, #4	; 0x4
  5f352c:	ebfd52a5 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f3530:	e594c000 	ldr	ip, [r4]
  5f3534:	e3a02004 	mov	r2, #4	; 0x4
  5f3538:	e3a03000 	mov	r3, #0	; 0x0
  5f353c:	e1a00004 	mov	r0, r4
  5f3540:	e1a01006 	mov	r1, r6
  5f3544:	e1a0e00f 	mov	lr, pc
  5f3548:	e59cf014 	ldr	pc, [ip, #20]
  5f354c:	e1a00006 	mov	r0, r6
  5f3550:	ebfd529c 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f3554:	e3a02004 	mov	r2, #4	; 0x4
  5f3558:	e3a03000 	mov	r3, #0	; 0x0
  5f355c:	e594c000 	ldr	ip, [r4]
  5f3560:	e1a00004 	mov	r0, r4
  5f3564:	e1a01007 	mov	r1, r7
  5f3568:	e1a0e00f 	mov	lr, pc
  5f356c:	e59cf014 	ldr	pc, [ip, #20]
  5f3570:	e2855010 	add	r5, r5, #16	; 0x10
  5f3574:	e1a00007 	mov	r0, r7
  5f3578:	eb008b08 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f357c:	e59d1004 	ldr	r1, [sp, #4]
  5f3580:	e1a00005 	mov	r0, r5
  5f3584:	ebfd54e7 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f3588:	e1a00005 	mov	r0, r5
  5f358c:	eb009254 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f3590:	e59d2004 	ldr	r2, [sp, #4]
  5f3594:	e3a03000 	mov	r3, #0	; 0x0
  5f3598:	e1a01000 	mov	r1, r0
  5f359c:	e1a00004 	mov	r0, r4
  5f35a0:	ebf66f9e 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f35a4:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f35a8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}

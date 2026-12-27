/* _ZN4Data21ActorSetMoveAnimation4readEP11IStreamBase
 * Data::ActorSetMoveAnimation::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24628
 * Address: 0x005f04a0  Size: 0x11c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorSetMoveAnimation
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24628
 * Status: analysis listing
 */

005f04a0 <_ZN4Data21ActorSetMoveAnimation4readEP11IStreamBase>:
  5f04a0:	e92d4070 	push	{r4, r5, r6, lr}
  5f04a4:	e2806004 	add	r6, r0, #4	; 0x4
  5f04a8:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f04ac:	e1a04001 	mov	r4, r1
  5f04b0:	e591c000 	ldr	ip, [r1]
  5f04b4:	e1a05000 	mov	r5, r0
  5f04b8:	e3a02004 	mov	r2, #4	; 0x4
  5f04bc:	e3a03000 	mov	r3, #0	; 0x0
  5f04c0:	e1a00001 	mov	r0, r1
  5f04c4:	e1a01006 	mov	r1, r6
  5f04c8:	e1a0e00f 	mov	lr, pc
  5f04cc:	e59cf014 	ldr	pc, [ip, #20]
  5f04d0:	e1a00006 	mov	r0, r6
  5f04d4:	ebfd5ebb 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f04d8:	e3a02001 	mov	r2, #1	; 0x1
  5f04dc:	e3a03000 	mov	r3, #0	; 0x0
  5f04e0:	e594c000 	ldr	ip, [r4]
  5f04e4:	e1a00004 	mov	r0, r4
  5f04e8:	e2851008 	add	r1, r5, #8	; 0x8
  5f04ec:	e1a0e00f 	mov	lr, pc
  5f04f0:	e59cf014 	ldr	pc, [ip, #20]
  5f04f4:	e3a03000 	mov	r3, #0	; 0x0
  5f04f8:	e594c000 	ldr	ip, [r4]
  5f04fc:	e1a00004 	mov	r0, r4
  5f0500:	e285100c 	add	r1, r5, #12	; 0xc
  5f0504:	e3a02004 	mov	r2, #4	; 0x4
  5f0508:	e1a0e00f 	mov	lr, pc
  5f050c:	e59cf014 	ldr	pc, [ip, #20]
  5f0510:	e3a03001 	mov	r3, #1	; 0x1
  5f0514:	e3530000 	cmp	r3, #0	; 0x0
  5f0518:	e58d3000 	str	r3, [sp]
  5f051c:	1a00000f 	bne	5f0560 <_ZN4Data21ActorSetMoveAnimation4readEP11IStreamBase+0xc0>
  5f0520:	e285300d 	add	r3, r5, #13	; 0xd
  5f0524:	e285200e 	add	r2, r5, #14	; 0xe
  5f0528:	e5d20001 	ldrb	r0, [r2, #1]
  5f052c:	e1520003 	cmp	r2, r3
  5f0530:	e5531001 	ldrb	r1, [r3, #-1]
  5f0534:	e0201001 	eor	r1, r0, r1
  5f0538:	e5431001 	strb	r1, [r3, #-1]
  5f053c:	e5d20001 	ldrb	r0, [r2, #1]
  5f0540:	e0211000 	eor	r1, r1, r0
  5f0544:	e5c21001 	strb	r1, [r2, #1]
  5f0548:	e5530001 	ldrb	r0, [r3, #-1]
  5f054c:	e2422001 	sub	r2, r2, #1	; 0x1
  5f0550:	e0211000 	eor	r1, r1, r0
  5f0554:	e5431001 	strb	r1, [r3, #-1]
  5f0558:	e2833001 	add	r3, r3, #1	; 0x1
  5f055c:	8afffff1 	bhi	5f0528 <_ZN4Data21ActorSetMoveAnimation4readEP11IStreamBase+0x88>
  5f0560:	e28d6004 	add	r6, sp, #4	; 0x4
  5f0564:	e3a02004 	mov	r2, #4	; 0x4
  5f0568:	e3a03000 	mov	r3, #0	; 0x0
  5f056c:	e594c000 	ldr	ip, [r4]
  5f0570:	e1a00004 	mov	r0, r4
  5f0574:	e1a01006 	mov	r1, r6
  5f0578:	e1a0e00f 	mov	lr, pc
  5f057c:	e59cf014 	ldr	pc, [ip, #20]
  5f0580:	e2855010 	add	r5, r5, #16	; 0x10
  5f0584:	e1a00006 	mov	r0, r6
  5f0588:	eb009704 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f058c:	e59d1004 	ldr	r1, [sp, #4]
  5f0590:	e1a00005 	mov	r0, r5
  5f0594:	ebfd60e3 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f0598:	e1a00005 	mov	r0, r5
  5f059c:	eb009e50 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f05a0:	e59d2004 	ldr	r2, [sp, #4]
  5f05a4:	e3a03000 	mov	r3, #0	; 0x0
  5f05a8:	e1a01000 	mov	r1, r0
  5f05ac:	e1a00004 	mov	r0, r4
  5f05b0:	ebf67b9a 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f05b4:	e28dd008 	add	sp, sp, #8	; 0x8
  5f05b8:	e8bd8070 	pop	{r4, r5, r6, pc}

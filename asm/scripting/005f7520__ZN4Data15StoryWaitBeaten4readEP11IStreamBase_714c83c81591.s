/* _ZN4Data15StoryWaitBeaten4readEP11IStreamBase
 * Data::StoryWaitBeaten::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2673
 * Address: 0x005f7520  Size: 0x228
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::StoryWaitBeaten
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2673
 * Status: analysis listing
 */

005f7520 <_ZN4Data15StoryWaitBeaten4readEP11IStreamBase>:
  5f7520:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f7524:	e1a04001 	mov	r4, r1
  5f7528:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  5f752c:	e2801004 	add	r1, r0, #4	; 0x4
  5f7530:	e3a03000 	mov	r3, #0	; 0x0
  5f7534:	e1a05000 	mov	r5, r0
  5f7538:	e594c000 	ldr	ip, [r4]
  5f753c:	e1a00004 	mov	r0, r4
  5f7540:	e3a02004 	mov	r2, #4	; 0x4
  5f7544:	e1a0e00f 	mov	lr, pc
  5f7548:	e59cf014 	ldr	pc, [ip, #20]
  5f754c:	e3a03001 	mov	r3, #1	; 0x1
  5f7550:	e3530000 	cmp	r3, #0	; 0x0
  5f7554:	e58d3000 	str	r3, [sp]
  5f7558:	1a00000f 	bne	5f759c <_ZN4Data15StoryWaitBeaten4readEP11IStreamBase+0x7c>
  5f755c:	e2853005 	add	r3, r5, #5	; 0x5
  5f7560:	e2852006 	add	r2, r5, #6	; 0x6
  5f7564:	e5d20001 	ldrb	r0, [r2, #1]
  5f7568:	e1530002 	cmp	r3, r2
  5f756c:	e5531001 	ldrb	r1, [r3, #-1]
  5f7570:	e0201001 	eor	r1, r0, r1
  5f7574:	e5431001 	strb	r1, [r3, #-1]
  5f7578:	e5d20001 	ldrb	r0, [r2, #1]
  5f757c:	e0211000 	eor	r1, r1, r0
  5f7580:	e5c21001 	strb	r1, [r2, #1]
  5f7584:	e5530001 	ldrb	r0, [r3, #-1]
  5f7588:	e2422001 	sub	r2, r2, #1	; 0x1
  5f758c:	e0211000 	eor	r1, r1, r0
  5f7590:	e5431001 	strb	r1, [r3, #-1]
  5f7594:	e2833001 	add	r3, r3, #1	; 0x1
  5f7598:	3afffff1 	bcc	5f7564 <_ZN4Data15StoryWaitBeaten4readEP11IStreamBase+0x44>
  5f759c:	e28d7014 	add	r7, sp, #20	; 0x14
  5f75a0:	e594c000 	ldr	ip, [r4]
  5f75a4:	e3a02004 	mov	r2, #4	; 0x4
  5f75a8:	e3a03000 	mov	r3, #0	; 0x0
  5f75ac:	e1a00004 	mov	r0, r4
  5f75b0:	e1a01007 	mov	r1, r7
  5f75b4:	e1a0e00f 	mov	lr, pc
  5f75b8:	e59cf014 	ldr	pc, [ip, #20]
  5f75bc:	e2856008 	add	r6, r5, #8	; 0x8
  5f75c0:	e1a00007 	mov	r0, r7
  5f75c4:	e28d7010 	add	r7, sp, #16	; 0x10
  5f75c8:	eb007af4 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f75cc:	e59d1014 	ldr	r1, [sp, #20]
  5f75d0:	e1a00006 	mov	r0, r6
  5f75d4:	ebfd44d3 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f75d8:	e1a00006 	mov	r0, r6
  5f75dc:	eb008240 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f75e0:	e59d2014 	ldr	r2, [sp, #20]
  5f75e4:	e3a03000 	mov	r3, #0	; 0x0
  5f75e8:	e285600c 	add	r6, r5, #12	; 0xc
  5f75ec:	e1a01000 	mov	r1, r0
  5f75f0:	e1a00004 	mov	r0, r4
  5f75f4:	ebf65f89 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f75f8:	e594c000 	ldr	ip, [r4]
  5f75fc:	e3a02004 	mov	r2, #4	; 0x4
  5f7600:	e3a03000 	mov	r3, #0	; 0x0
  5f7604:	e1a00004 	mov	r0, r4
  5f7608:	e1a01007 	mov	r1, r7
  5f760c:	e1a0e00f 	mov	lr, pc
  5f7610:	e59cf014 	ldr	pc, [ip, #20]
  5f7614:	e1a00007 	mov	r0, r7
  5f7618:	eb007ae0 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f761c:	e59d1010 	ldr	r1, [sp, #16]
  5f7620:	e1a00006 	mov	r0, r6
  5f7624:	e28d700c 	add	r7, sp, #12	; 0xc
  5f7628:	ebfd44be 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f762c:	e1a00006 	mov	r0, r6
  5f7630:	eb00822b 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f7634:	e59d2010 	ldr	r2, [sp, #16]
  5f7638:	e3a03000 	mov	r3, #0	; 0x0
  5f763c:	e2856010 	add	r6, r5, #16	; 0x10
  5f7640:	e1a01000 	mov	r1, r0
  5f7644:	e1a00004 	mov	r0, r4
  5f7648:	ebf65f74 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f764c:	e594c000 	ldr	ip, [r4]
  5f7650:	e3a02004 	mov	r2, #4	; 0x4
  5f7654:	e3a03000 	mov	r3, #0	; 0x0
  5f7658:	e1a00004 	mov	r0, r4
  5f765c:	e1a01007 	mov	r1, r7
  5f7660:	e1a0e00f 	mov	lr, pc
  5f7664:	e59cf014 	ldr	pc, [ip, #20]
  5f7668:	e1a00007 	mov	r0, r7
  5f766c:	eb007acb 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f7670:	e59d100c 	ldr	r1, [sp, #12]
  5f7674:	e1a00006 	mov	r0, r6
  5f7678:	e28d7008 	add	r7, sp, #8	; 0x8
  5f767c:	ebfd44a9 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f7680:	e1a00006 	mov	r0, r6
  5f7684:	eb008216 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f7688:	e59d200c 	ldr	r2, [sp, #12]
  5f768c:	e3a03000 	mov	r3, #0	; 0x0
  5f7690:	e2856014 	add	r6, r5, #20	; 0x14
  5f7694:	e2855018 	add	r5, r5, #24	; 0x18
  5f7698:	e1a01000 	mov	r1, r0
  5f769c:	e1a00004 	mov	r0, r4
  5f76a0:	ebf65f5e 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f76a4:	e594c000 	ldr	ip, [r4]
  5f76a8:	e3a02004 	mov	r2, #4	; 0x4
  5f76ac:	e3a03000 	mov	r3, #0	; 0x0
  5f76b0:	e1a00004 	mov	r0, r4
  5f76b4:	e1a01007 	mov	r1, r7
  5f76b8:	e1a0e00f 	mov	lr, pc
  5f76bc:	e59cf014 	ldr	pc, [ip, #20]
  5f76c0:	e1a00007 	mov	r0, r7
  5f76c4:	eb007ab5 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f76c8:	e59d1008 	ldr	r1, [sp, #8]
  5f76cc:	e1a00006 	mov	r0, r6
  5f76d0:	e28d7004 	add	r7, sp, #4	; 0x4
  5f76d4:	ebfd4493 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f76d8:	e1a00006 	mov	r0, r6
  5f76dc:	eb008200 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f76e0:	e59d2008 	ldr	r2, [sp, #8]
  5f76e4:	e3a03000 	mov	r3, #0	; 0x0
  5f76e8:	e1a01000 	mov	r1, r0
  5f76ec:	e1a00004 	mov	r0, r4
  5f76f0:	ebf65f4a 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f76f4:	e3a02004 	mov	r2, #4	; 0x4
  5f76f8:	e3a03000 	mov	r3, #0	; 0x0
  5f76fc:	e594c000 	ldr	ip, [r4]
  5f7700:	e1a00004 	mov	r0, r4
  5f7704:	e1a01007 	mov	r1, r7
  5f7708:	e1a0e00f 	mov	lr, pc
  5f770c:	e59cf014 	ldr	pc, [ip, #20]
  5f7710:	e1a00007 	mov	r0, r7
  5f7714:	eb007aa1 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f7718:	e59d1004 	ldr	r1, [sp, #4]
  5f771c:	e1a00005 	mov	r0, r5
  5f7720:	ebfd4480 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f7724:	e1a00005 	mov	r0, r5
  5f7728:	eb0081ed 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f772c:	e59d2004 	ldr	r2, [sp, #4]
  5f7730:	e3a03000 	mov	r3, #0	; 0x0
  5f7734:	e1a01000 	mov	r1, r0
  5f7738:	e1a00004 	mov	r0, r4
  5f773c:	ebf65f37 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f7740:	e28dd01c 	add	sp, sp, #28	; 0x1c
  5f7744:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}

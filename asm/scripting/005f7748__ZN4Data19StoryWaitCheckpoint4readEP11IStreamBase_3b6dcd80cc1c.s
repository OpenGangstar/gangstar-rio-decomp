/* _ZN4Data19StoryWaitCheckpoint4readEP11IStreamBase
 * Data::StoryWaitCheckpoint::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22363
 * Address: 0x005f7748  Size: 0x160
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::StoryWaitCheckpoint
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22363
 * Status: analysis listing
 */

005f7748 <_ZN4Data19StoryWaitCheckpoint4readEP11IStreamBase>:
  5f7748:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f774c:	e1a04001 	mov	r4, r1
  5f7750:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f7754:	e2801004 	add	r1, r0, #4	; 0x4
  5f7758:	e3a03000 	mov	r3, #0	; 0x0
  5f775c:	e1a05000 	mov	r5, r0
  5f7760:	e594c000 	ldr	ip, [r4]
  5f7764:	e1a00004 	mov	r0, r4
  5f7768:	e3a02004 	mov	r2, #4	; 0x4
  5f776c:	e1a0e00f 	mov	lr, pc
  5f7770:	e59cf014 	ldr	pc, [ip, #20]
  5f7774:	e3a03001 	mov	r3, #1	; 0x1
  5f7778:	e3530000 	cmp	r3, #0	; 0x0
  5f777c:	e58d3000 	str	r3, [sp]
  5f7780:	1a00000f 	bne	5f77c4 <_ZN4Data19StoryWaitCheckpoint4readEP11IStreamBase+0x7c>
  5f7784:	e2853005 	add	r3, r5, #5	; 0x5
  5f7788:	e2852006 	add	r2, r5, #6	; 0x6
  5f778c:	e5d20001 	ldrb	r0, [r2, #1]
  5f7790:	e1530002 	cmp	r3, r2
  5f7794:	e5531001 	ldrb	r1, [r3, #-1]
  5f7798:	e0201001 	eor	r1, r0, r1
  5f779c:	e5431001 	strb	r1, [r3, #-1]
  5f77a0:	e5d20001 	ldrb	r0, [r2, #1]
  5f77a4:	e0211000 	eor	r1, r1, r0
  5f77a8:	e5c21001 	strb	r1, [r2, #1]
  5f77ac:	e5530001 	ldrb	r0, [r3, #-1]
  5f77b0:	e2422001 	sub	r2, r2, #1	; 0x1
  5f77b4:	e0211000 	eor	r1, r1, r0
  5f77b8:	e5431001 	strb	r1, [r3, #-1]
  5f77bc:	e2833001 	add	r3, r3, #1	; 0x1
  5f77c0:	3afffff1 	bcc	5f778c <_ZN4Data19StoryWaitCheckpoint4readEP11IStreamBase+0x44>
  5f77c4:	e28d7004 	add	r7, sp, #4	; 0x4
  5f77c8:	e594c000 	ldr	ip, [r4]
  5f77cc:	e3a02004 	mov	r2, #4	; 0x4
  5f77d0:	e3a03000 	mov	r3, #0	; 0x0
  5f77d4:	e1a00004 	mov	r0, r4
  5f77d8:	e1a01007 	mov	r1, r7
  5f77dc:	e1a0e00f 	mov	lr, pc
  5f77e0:	e59cf014 	ldr	pc, [ip, #20]
  5f77e4:	e2856008 	add	r6, r5, #8	; 0x8
  5f77e8:	e1a00007 	mov	r0, r7
  5f77ec:	e285700c 	add	r7, r5, #12	; 0xc
  5f77f0:	eb007a6a 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f77f4:	e59d1004 	ldr	r1, [sp, #4]
  5f77f8:	e1a00006 	mov	r0, r6
  5f77fc:	ebfd4449 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f7800:	e1a00006 	mov	r0, r6
  5f7804:	eb0081b6 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f7808:	e59d2004 	ldr	r2, [sp, #4]
  5f780c:	e3a03000 	mov	r3, #0	; 0x0
  5f7810:	e2856010 	add	r6, r5, #16	; 0x10
  5f7814:	e1a01000 	mov	r1, r0
  5f7818:	e1a00004 	mov	r0, r4
  5f781c:	ebf65eff 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f7820:	e594c000 	ldr	ip, [r4]
  5f7824:	e3a02004 	mov	r2, #4	; 0x4
  5f7828:	e3a03000 	mov	r3, #0	; 0x0
  5f782c:	e1a00004 	mov	r0, r4
  5f7830:	e1a01007 	mov	r1, r7
  5f7834:	e1a0e00f 	mov	lr, pc
  5f7838:	e59cf014 	ldr	pc, [ip, #20]
  5f783c:	e1a00007 	mov	r0, r7
  5f7840:	ebfd41e0 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f7844:	e594c000 	ldr	ip, [r4]
  5f7848:	e3a02004 	mov	r2, #4	; 0x4
  5f784c:	e3a03000 	mov	r3, #0	; 0x0
  5f7850:	e1a00004 	mov	r0, r4
  5f7854:	e1a01006 	mov	r1, r6
  5f7858:	e1a0e00f 	mov	lr, pc
  5f785c:	e59cf014 	ldr	pc, [ip, #20]
  5f7860:	e1a00006 	mov	r0, r6
  5f7864:	ebfd41d7 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f7868:	e594c000 	ldr	ip, [r4]
  5f786c:	e3a02001 	mov	r2, #1	; 0x1
  5f7870:	e3a03000 	mov	r3, #0	; 0x0
  5f7874:	e1a00004 	mov	r0, r4
  5f7878:	e2851014 	add	r1, r5, #20	; 0x14
  5f787c:	e1a0e00f 	mov	lr, pc
  5f7880:	e59cf014 	ldr	pc, [ip, #20]
  5f7884:	e1a00004 	mov	r0, r4
  5f7888:	e2851015 	add	r1, r5, #21	; 0x15
  5f788c:	e594c000 	ldr	ip, [r4]
  5f7890:	e3a02001 	mov	r2, #1	; 0x1
  5f7894:	e3a03000 	mov	r3, #0	; 0x0
  5f7898:	e1a0e00f 	mov	lr, pc
  5f789c:	e59cf014 	ldr	pc, [ip, #20]
  5f78a0:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f78a4:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}

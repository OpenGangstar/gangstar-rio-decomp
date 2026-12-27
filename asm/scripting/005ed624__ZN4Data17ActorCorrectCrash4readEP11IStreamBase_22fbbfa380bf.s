/* _ZN4Data17ActorCorrectCrash4readEP11IStreamBase
 * Data::ActorCorrectCrash::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12258
 * Address: 0x005ed624  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorCorrectCrash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12258
 * Status: analysis listing
 */

005ed624 <_ZN4Data17ActorCorrectCrash4readEP11IStreamBase>:
  5ed624:	e92d4070 	push	{r4, r5, r6, lr}
  5ed628:	e1a04001 	mov	r4, r1
  5ed62c:	e24dd008 	sub	sp, sp, #8	; 0x8
  5ed630:	e2801004 	add	r1, r0, #4	; 0x4
  5ed634:	e3a03000 	mov	r3, #0	; 0x0
  5ed638:	e1a05000 	mov	r5, r0
  5ed63c:	e594c000 	ldr	ip, [r4]
  5ed640:	e1a00004 	mov	r0, r4
  5ed644:	e3a02004 	mov	r2, #4	; 0x4
  5ed648:	e1a0e00f 	mov	lr, pc
  5ed64c:	e59cf014 	ldr	pc, [ip, #20]
  5ed650:	e3a03001 	mov	r3, #1	; 0x1
  5ed654:	e3530000 	cmp	r3, #0	; 0x0
  5ed658:	e58d3000 	str	r3, [sp]
  5ed65c:	1a00000f 	bne	5ed6a0 <_ZN4Data17ActorCorrectCrash4readEP11IStreamBase+0x7c>
  5ed660:	e2853005 	add	r3, r5, #5	; 0x5
  5ed664:	e2852006 	add	r2, r5, #6	; 0x6
  5ed668:	e5d20001 	ldrb	r0, [r2, #1]
  5ed66c:	e1530002 	cmp	r3, r2
  5ed670:	e5531001 	ldrb	r1, [r3, #-1]
  5ed674:	e0201001 	eor	r1, r0, r1
  5ed678:	e5431001 	strb	r1, [r3, #-1]
  5ed67c:	e5d20001 	ldrb	r0, [r2, #1]
  5ed680:	e0211000 	eor	r1, r1, r0
  5ed684:	e5c21001 	strb	r1, [r2, #1]
  5ed688:	e5530001 	ldrb	r0, [r3, #-1]
  5ed68c:	e2422001 	sub	r2, r2, #1	; 0x1
  5ed690:	e0211000 	eor	r1, r1, r0
  5ed694:	e5431001 	strb	r1, [r3, #-1]
  5ed698:	e2833001 	add	r3, r3, #1	; 0x1
  5ed69c:	3afffff1 	bcc	5ed668 <_ZN4Data17ActorCorrectCrash4readEP11IStreamBase+0x44>
  5ed6a0:	e28d6004 	add	r6, sp, #4	; 0x4
  5ed6a4:	e3a02004 	mov	r2, #4	; 0x4
  5ed6a8:	e3a03000 	mov	r3, #0	; 0x0
  5ed6ac:	e594c000 	ldr	ip, [r4]
  5ed6b0:	e1a00004 	mov	r0, r4
  5ed6b4:	e1a01006 	mov	r1, r6
  5ed6b8:	e1a0e00f 	mov	lr, pc
  5ed6bc:	e59cf014 	ldr	pc, [ip, #20]
  5ed6c0:	e2855008 	add	r5, r5, #8	; 0x8
  5ed6c4:	e1a00006 	mov	r0, r6
  5ed6c8:	eb00a2b4 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ed6cc:	e59d1004 	ldr	r1, [sp, #4]
  5ed6d0:	e1a00005 	mov	r0, r5
  5ed6d4:	ebfd6c93 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ed6d8:	e1a00005 	mov	r0, r5
  5ed6dc:	eb00aa00 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ed6e0:	e59d2004 	ldr	r2, [sp, #4]
  5ed6e4:	e3a03000 	mov	r3, #0	; 0x0
  5ed6e8:	e1a01000 	mov	r1, r0
  5ed6ec:	e1a00004 	mov	r0, r4
  5ed6f0:	ebf6874a 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ed6f4:	e28dd008 	add	sp, sp, #8	; 0x8
  5ed6f8:	e8bd8070 	pop	{r4, r5, r6, pc}

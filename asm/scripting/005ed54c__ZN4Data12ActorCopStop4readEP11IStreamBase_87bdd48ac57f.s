/* _ZN4Data12ActorCopStop4readEP11IStreamBase
 * Data::ActorCopStop::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1671
 * Address: 0x005ed54c  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorCopStop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1671
 * Status: analysis listing
 */

005ed54c <_ZN4Data12ActorCopStop4readEP11IStreamBase>:
  5ed54c:	e92d4070 	push	{r4, r5, r6, lr}
  5ed550:	e1a04001 	mov	r4, r1
  5ed554:	e24dd008 	sub	sp, sp, #8	; 0x8
  5ed558:	e2801004 	add	r1, r0, #4	; 0x4
  5ed55c:	e3a03000 	mov	r3, #0	; 0x0
  5ed560:	e1a05000 	mov	r5, r0
  5ed564:	e594c000 	ldr	ip, [r4]
  5ed568:	e1a00004 	mov	r0, r4
  5ed56c:	e3a02004 	mov	r2, #4	; 0x4
  5ed570:	e1a0e00f 	mov	lr, pc
  5ed574:	e59cf014 	ldr	pc, [ip, #20]
  5ed578:	e3a03001 	mov	r3, #1	; 0x1
  5ed57c:	e3530000 	cmp	r3, #0	; 0x0
  5ed580:	e58d3000 	str	r3, [sp]
  5ed584:	1a00000f 	bne	5ed5c8 <_ZN4Data12ActorCopStop4readEP11IStreamBase+0x7c>
  5ed588:	e2853005 	add	r3, r5, #5	; 0x5
  5ed58c:	e2852006 	add	r2, r5, #6	; 0x6
  5ed590:	e5d20001 	ldrb	r0, [r2, #1]
  5ed594:	e1530002 	cmp	r3, r2
  5ed598:	e5531001 	ldrb	r1, [r3, #-1]
  5ed59c:	e0201001 	eor	r1, r0, r1
  5ed5a0:	e5431001 	strb	r1, [r3, #-1]
  5ed5a4:	e5d20001 	ldrb	r0, [r2, #1]
  5ed5a8:	e0211000 	eor	r1, r1, r0
  5ed5ac:	e5c21001 	strb	r1, [r2, #1]
  5ed5b0:	e5530001 	ldrb	r0, [r3, #-1]
  5ed5b4:	e2422001 	sub	r2, r2, #1	; 0x1
  5ed5b8:	e0211000 	eor	r1, r1, r0
  5ed5bc:	e5431001 	strb	r1, [r3, #-1]
  5ed5c0:	e2833001 	add	r3, r3, #1	; 0x1
  5ed5c4:	3afffff1 	bcc	5ed590 <_ZN4Data12ActorCopStop4readEP11IStreamBase+0x44>
  5ed5c8:	e28d6004 	add	r6, sp, #4	; 0x4
  5ed5cc:	e3a02004 	mov	r2, #4	; 0x4
  5ed5d0:	e3a03000 	mov	r3, #0	; 0x0
  5ed5d4:	e594c000 	ldr	ip, [r4]
  5ed5d8:	e1a00004 	mov	r0, r4
  5ed5dc:	e1a01006 	mov	r1, r6
  5ed5e0:	e1a0e00f 	mov	lr, pc
  5ed5e4:	e59cf014 	ldr	pc, [ip, #20]
  5ed5e8:	e2855008 	add	r5, r5, #8	; 0x8
  5ed5ec:	e1a00006 	mov	r0, r6
  5ed5f0:	eb00a2ea 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ed5f4:	e59d1004 	ldr	r1, [sp, #4]
  5ed5f8:	e1a00005 	mov	r0, r5
  5ed5fc:	ebfd6cc9 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ed600:	e1a00005 	mov	r0, r5
  5ed604:	eb00aa36 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ed608:	e59d2004 	ldr	r2, [sp, #4]
  5ed60c:	e3a03000 	mov	r3, #0	; 0x0
  5ed610:	e1a01000 	mov	r1, r0
  5ed614:	e1a00004 	mov	r0, r4
  5ed618:	ebf68780 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ed61c:	e28dd008 	add	sp, sp, #8	; 0x8
  5ed620:	e8bd8070 	pop	{r4, r5, r6, pc}

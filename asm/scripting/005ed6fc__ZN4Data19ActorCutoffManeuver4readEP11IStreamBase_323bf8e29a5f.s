/* _ZN4Data19ActorCutoffManeuver4readEP11IStreamBase
 * Data::ActorCutoffManeuver::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29010
 * Address: 0x005ed6fc  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorCutoffManeuver
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29010
 * Status: analysis listing
 */

005ed6fc <_ZN4Data19ActorCutoffManeuver4readEP11IStreamBase>:
  5ed6fc:	e92d4070 	push	{r4, r5, r6, lr}
  5ed700:	e1a04001 	mov	r4, r1
  5ed704:	e24dd008 	sub	sp, sp, #8	; 0x8
  5ed708:	e2801004 	add	r1, r0, #4	; 0x4
  5ed70c:	e3a03000 	mov	r3, #0	; 0x0
  5ed710:	e1a05000 	mov	r5, r0
  5ed714:	e594c000 	ldr	ip, [r4]
  5ed718:	e1a00004 	mov	r0, r4
  5ed71c:	e3a02004 	mov	r2, #4	; 0x4
  5ed720:	e1a0e00f 	mov	lr, pc
  5ed724:	e59cf014 	ldr	pc, [ip, #20]
  5ed728:	e3a03001 	mov	r3, #1	; 0x1
  5ed72c:	e3530000 	cmp	r3, #0	; 0x0
  5ed730:	e58d3000 	str	r3, [sp]
  5ed734:	1a00000f 	bne	5ed778 <_ZN4Data19ActorCutoffManeuver4readEP11IStreamBase+0x7c>
  5ed738:	e2853005 	add	r3, r5, #5	; 0x5
  5ed73c:	e2852006 	add	r2, r5, #6	; 0x6
  5ed740:	e5d20001 	ldrb	r0, [r2, #1]
  5ed744:	e1530002 	cmp	r3, r2
  5ed748:	e5531001 	ldrb	r1, [r3, #-1]
  5ed74c:	e0201001 	eor	r1, r0, r1
  5ed750:	e5431001 	strb	r1, [r3, #-1]
  5ed754:	e5d20001 	ldrb	r0, [r2, #1]
  5ed758:	e0211000 	eor	r1, r1, r0
  5ed75c:	e5c21001 	strb	r1, [r2, #1]
  5ed760:	e5530001 	ldrb	r0, [r3, #-1]
  5ed764:	e2422001 	sub	r2, r2, #1	; 0x1
  5ed768:	e0211000 	eor	r1, r1, r0
  5ed76c:	e5431001 	strb	r1, [r3, #-1]
  5ed770:	e2833001 	add	r3, r3, #1	; 0x1
  5ed774:	3afffff1 	bcc	5ed740 <_ZN4Data19ActorCutoffManeuver4readEP11IStreamBase+0x44>
  5ed778:	e28d6004 	add	r6, sp, #4	; 0x4
  5ed77c:	e3a02004 	mov	r2, #4	; 0x4
  5ed780:	e3a03000 	mov	r3, #0	; 0x0
  5ed784:	e594c000 	ldr	ip, [r4]
  5ed788:	e1a00004 	mov	r0, r4
  5ed78c:	e1a01006 	mov	r1, r6
  5ed790:	e1a0e00f 	mov	lr, pc
  5ed794:	e59cf014 	ldr	pc, [ip, #20]
  5ed798:	e2855008 	add	r5, r5, #8	; 0x8
  5ed79c:	e1a00006 	mov	r0, r6
  5ed7a0:	eb00a27e 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ed7a4:	e59d1004 	ldr	r1, [sp, #4]
  5ed7a8:	e1a00005 	mov	r0, r5
  5ed7ac:	ebfd6c5d 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ed7b0:	e1a00005 	mov	r0, r5
  5ed7b4:	eb00a9ca 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ed7b8:	e59d2004 	ldr	r2, [sp, #4]
  5ed7bc:	e3a03000 	mov	r3, #0	; 0x0
  5ed7c0:	e1a01000 	mov	r1, r0
  5ed7c4:	e1a00004 	mov	r0, r4
  5ed7c8:	ebf68714 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ed7cc:	e28dd008 	add	sp, sp, #8	; 0x8
  5ed7d0:	e8bd8070 	pop	{r4, r5, r6, pc}

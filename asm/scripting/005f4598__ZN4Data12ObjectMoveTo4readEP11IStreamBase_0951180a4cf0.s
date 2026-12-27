/* _ZN4Data12ObjectMoveTo4readEP11IStreamBase
 * Data::ObjectMoveTo::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27116
 * Address: 0x005f4598  Size: 0x12c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectMoveTo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27116
 * Status: analysis listing
 */

005f4598 <_ZN4Data12ObjectMoveTo4readEP11IStreamBase>:
  5f4598:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f459c:	e1a04001 	mov	r4, r1
  5f45a0:	e24dd014 	sub	sp, sp, #20	; 0x14
  5f45a4:	e2801004 	add	r1, r0, #4	; 0x4
  5f45a8:	e3a03000 	mov	r3, #0	; 0x0
  5f45ac:	e1a05000 	mov	r5, r0
  5f45b0:	e594c000 	ldr	ip, [r4]
  5f45b4:	e1a00004 	mov	r0, r4
  5f45b8:	e3a02004 	mov	r2, #4	; 0x4
  5f45bc:	e1a0e00f 	mov	lr, pc
  5f45c0:	e59cf014 	ldr	pc, [ip, #20]
  5f45c4:	e3a03001 	mov	r3, #1	; 0x1
  5f45c8:	e3530000 	cmp	r3, #0	; 0x0
  5f45cc:	e58d3004 	str	r3, [sp, #4]
  5f45d0:	1a00000f 	bne	5f4614 <_ZN4Data12ObjectMoveTo4readEP11IStreamBase+0x7c>
  5f45d4:	e2853005 	add	r3, r5, #5	; 0x5
  5f45d8:	e2852006 	add	r2, r5, #6	; 0x6
  5f45dc:	e5d20001 	ldrb	r0, [r2, #1]
  5f45e0:	e1530002 	cmp	r3, r2
  5f45e4:	e5531001 	ldrb	r1, [r3, #-1]
  5f45e8:	e0201001 	eor	r1, r0, r1
  5f45ec:	e5431001 	strb	r1, [r3, #-1]
  5f45f0:	e5d20001 	ldrb	r0, [r2, #1]
  5f45f4:	e0211000 	eor	r1, r1, r0
  5f45f8:	e5c21001 	strb	r1, [r2, #1]
  5f45fc:	e5530001 	ldrb	r0, [r3, #-1]
  5f4600:	e2422001 	sub	r2, r2, #1	; 0x1
  5f4604:	e0211000 	eor	r1, r1, r0
  5f4608:	e5431001 	strb	r1, [r3, #-1]
  5f460c:	e2833001 	add	r3, r3, #1	; 0x1
  5f4610:	3afffff1 	bcc	5f45dc <_ZN4Data12ObjectMoveTo4readEP11IStreamBase+0x44>
  5f4614:	e28d700c 	add	r7, sp, #12	; 0xc
  5f4618:	e594c000 	ldr	ip, [r4]
  5f461c:	e3a02004 	mov	r2, #4	; 0x4
  5f4620:	e3a03000 	mov	r3, #0	; 0x0
  5f4624:	e1a00004 	mov	r0, r4
  5f4628:	e1a01007 	mov	r1, r7
  5f462c:	e1a0e00f 	mov	lr, pc
  5f4630:	e59cf014 	ldr	pc, [ip, #20]
  5f4634:	e2856008 	add	r6, r5, #8	; 0x8
  5f4638:	e1a00007 	mov	r0, r7
  5f463c:	e28d7008 	add	r7, sp, #8	; 0x8
  5f4640:	eb0086d6 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f4644:	e59d100c 	ldr	r1, [sp, #12]
  5f4648:	e1a00006 	mov	r0, r6
  5f464c:	e285500c 	add	r5, r5, #12	; 0xc
  5f4650:	ebfd50b4 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f4654:	e1a00006 	mov	r0, r6
  5f4658:	eb008e21 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f465c:	e59d200c 	ldr	r2, [sp, #12]
  5f4660:	e3a03000 	mov	r3, #0	; 0x0
  5f4664:	e1a01000 	mov	r1, r0
  5f4668:	e1a00004 	mov	r0, r4
  5f466c:	ebf66b6b 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f4670:	e3a02004 	mov	r2, #4	; 0x4
  5f4674:	e3a03000 	mov	r3, #0	; 0x0
  5f4678:	e594c000 	ldr	ip, [r4]
  5f467c:	e1a00004 	mov	r0, r4
  5f4680:	e1a01007 	mov	r1, r7
  5f4684:	e1a0e00f 	mov	lr, pc
  5f4688:	e59cf014 	ldr	pc, [ip, #20]
  5f468c:	e1a00007 	mov	r0, r7
  5f4690:	eb0086c2 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f4694:	e59d1008 	ldr	r1, [sp, #8]
  5f4698:	e1a00005 	mov	r0, r5
  5f469c:	ebfd50a1 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f46a0:	e1a00005 	mov	r0, r5
  5f46a4:	eb008e0e 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f46a8:	e59d2008 	ldr	r2, [sp, #8]
  5f46ac:	e3a03000 	mov	r3, #0	; 0x0
  5f46b0:	e1a01000 	mov	r1, r0
  5f46b4:	e1a00004 	mov	r0, r4
  5f46b8:	ebf66b58 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f46bc:	e28dd014 	add	sp, sp, #20	; 0x14
  5f46c0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}

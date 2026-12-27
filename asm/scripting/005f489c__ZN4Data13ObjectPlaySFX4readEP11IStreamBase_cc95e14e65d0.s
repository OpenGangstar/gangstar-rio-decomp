/* _ZN4Data13ObjectPlaySFX4readEP11IStreamBase
 * Data::ObjectPlaySFX::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13257
 * Address: 0x005f489c  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectPlaySFX
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13257
 * Status: analysis listing
 */

005f489c <_ZN4Data13ObjectPlaySFX4readEP11IStreamBase>:
  5f489c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f48a0:	e1a04001 	mov	r4, r1
  5f48a4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f48a8:	e2801004 	add	r1, r0, #4	; 0x4
  5f48ac:	e3a03000 	mov	r3, #0	; 0x0
  5f48b0:	e1a05000 	mov	r5, r0
  5f48b4:	e594c000 	ldr	ip, [r4]
  5f48b8:	e1a00004 	mov	r0, r4
  5f48bc:	e3a02004 	mov	r2, #4	; 0x4
  5f48c0:	e1a0e00f 	mov	lr, pc
  5f48c4:	e59cf014 	ldr	pc, [ip, #20]
  5f48c8:	e3a03001 	mov	r3, #1	; 0x1
  5f48cc:	e3530000 	cmp	r3, #0	; 0x0
  5f48d0:	e58d3000 	str	r3, [sp]
  5f48d4:	1a00000f 	bne	5f4918 <_ZN4Data13ObjectPlaySFX4readEP11IStreamBase+0x7c>
  5f48d8:	e2853005 	add	r3, r5, #5	; 0x5
  5f48dc:	e2852006 	add	r2, r5, #6	; 0x6
  5f48e0:	e5d20001 	ldrb	r0, [r2, #1]
  5f48e4:	e1530002 	cmp	r3, r2
  5f48e8:	e5531001 	ldrb	r1, [r3, #-1]
  5f48ec:	e0201001 	eor	r1, r0, r1
  5f48f0:	e5431001 	strb	r1, [r3, #-1]
  5f48f4:	e5d20001 	ldrb	r0, [r2, #1]
  5f48f8:	e0211000 	eor	r1, r1, r0
  5f48fc:	e5c21001 	strb	r1, [r2, #1]
  5f4900:	e5530001 	ldrb	r0, [r3, #-1]
  5f4904:	e2422001 	sub	r2, r2, #1	; 0x1
  5f4908:	e0211000 	eor	r1, r1, r0
  5f490c:	e5431001 	strb	r1, [r3, #-1]
  5f4910:	e2833001 	add	r3, r3, #1	; 0x1
  5f4914:	3afffff1 	bcc	5f48e0 <_ZN4Data13ObjectPlaySFX4readEP11IStreamBase+0x44>
  5f4918:	e2857008 	add	r7, r5, #8	; 0x8
  5f491c:	e594c000 	ldr	ip, [r4]
  5f4920:	e3a02004 	mov	r2, #4	; 0x4
  5f4924:	e3a03000 	mov	r3, #0	; 0x0
  5f4928:	e1a00004 	mov	r0, r4
  5f492c:	e1a01007 	mov	r1, r7
  5f4930:	e1a0e00f 	mov	lr, pc
  5f4934:	e59cf014 	ldr	pc, [ip, #20]
  5f4938:	e28d6004 	add	r6, sp, #4	; 0x4
  5f493c:	e1a00007 	mov	r0, r7
  5f4940:	e285500c 	add	r5, r5, #12	; 0xc
  5f4944:	ebfd4d9f 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f4948:	e3a02004 	mov	r2, #4	; 0x4
  5f494c:	e3a03000 	mov	r3, #0	; 0x0
  5f4950:	e594c000 	ldr	ip, [r4]
  5f4954:	e1a00004 	mov	r0, r4
  5f4958:	e1a01006 	mov	r1, r6
  5f495c:	e1a0e00f 	mov	lr, pc
  5f4960:	e59cf014 	ldr	pc, [ip, #20]
  5f4964:	e1a00006 	mov	r0, r6
  5f4968:	eb00860c 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f496c:	e59d1004 	ldr	r1, [sp, #4]
  5f4970:	e1a00005 	mov	r0, r5
  5f4974:	ebfd4feb 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f4978:	e1a00005 	mov	r0, r5
  5f497c:	eb008d58 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f4980:	e59d2004 	ldr	r2, [sp, #4]
  5f4984:	e3a03000 	mov	r3, #0	; 0x0
  5f4988:	e1a01000 	mov	r1, r0
  5f498c:	e1a00004 	mov	r0, r4
  5f4990:	ebf66aa2 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f4994:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f4998:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}

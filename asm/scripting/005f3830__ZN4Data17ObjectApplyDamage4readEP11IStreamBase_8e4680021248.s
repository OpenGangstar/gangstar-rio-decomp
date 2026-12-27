/* _ZN4Data17ObjectApplyDamage4readEP11IStreamBase
 * Data::ObjectApplyDamage::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29722
 * Address: 0x005f3830  Size: 0x128
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectApplyDamage
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29722
 * Status: analysis listing
 */

005f3830 <_ZN4Data17ObjectApplyDamage4readEP11IStreamBase>:
  5f3830:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f3834:	e1a04001 	mov	r4, r1
  5f3838:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f383c:	e2801004 	add	r1, r0, #4	; 0x4
  5f3840:	e3a03000 	mov	r3, #0	; 0x0
  5f3844:	e1a05000 	mov	r5, r0
  5f3848:	e594c000 	ldr	ip, [r4]
  5f384c:	e1a00004 	mov	r0, r4
  5f3850:	e3a02004 	mov	r2, #4	; 0x4
  5f3854:	e1a0e00f 	mov	lr, pc
  5f3858:	e59cf014 	ldr	pc, [ip, #20]
  5f385c:	e3a03001 	mov	r3, #1	; 0x1
  5f3860:	e3530000 	cmp	r3, #0	; 0x0
  5f3864:	e58d3000 	str	r3, [sp]
  5f3868:	1a00000f 	bne	5f38ac <_ZN4Data17ObjectApplyDamage4readEP11IStreamBase+0x7c>
  5f386c:	e2853005 	add	r3, r5, #5	; 0x5
  5f3870:	e2852006 	add	r2, r5, #6	; 0x6
  5f3874:	e5d20001 	ldrb	r0, [r2, #1]
  5f3878:	e1530002 	cmp	r3, r2
  5f387c:	e5531001 	ldrb	r1, [r3, #-1]
  5f3880:	e0201001 	eor	r1, r0, r1
  5f3884:	e5431001 	strb	r1, [r3, #-1]
  5f3888:	e5d20001 	ldrb	r0, [r2, #1]
  5f388c:	e0211000 	eor	r1, r1, r0
  5f3890:	e5c21001 	strb	r1, [r2, #1]
  5f3894:	e5530001 	ldrb	r0, [r3, #-1]
  5f3898:	e2422001 	sub	r2, r2, #1	; 0x1
  5f389c:	e0211000 	eor	r1, r1, r0
  5f38a0:	e5431001 	strb	r1, [r3, #-1]
  5f38a4:	e2833001 	add	r3, r3, #1	; 0x1
  5f38a8:	3afffff1 	bcc	5f3874 <_ZN4Data17ObjectApplyDamage4readEP11IStreamBase+0x44>
  5f38ac:	e2857008 	add	r7, r5, #8	; 0x8
  5f38b0:	e594c000 	ldr	ip, [r4]
  5f38b4:	e3a02004 	mov	r2, #4	; 0x4
  5f38b8:	e3a03000 	mov	r3, #0	; 0x0
  5f38bc:	e1a00004 	mov	r0, r4
  5f38c0:	e1a01007 	mov	r1, r7
  5f38c4:	e1a0e00f 	mov	lr, pc
  5f38c8:	e59cf014 	ldr	pc, [ip, #20]
  5f38cc:	e285600c 	add	r6, r5, #12	; 0xc
  5f38d0:	e1a00007 	mov	r0, r7
  5f38d4:	e28d7004 	add	r7, sp, #4	; 0x4
  5f38d8:	ebfd51ba 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f38dc:	e594c000 	ldr	ip, [r4]
  5f38e0:	e3a02004 	mov	r2, #4	; 0x4
  5f38e4:	e3a03000 	mov	r3, #0	; 0x0
  5f38e8:	e1a00004 	mov	r0, r4
  5f38ec:	e1a01006 	mov	r1, r6
  5f38f0:	e1a0e00f 	mov	lr, pc
  5f38f4:	e59cf014 	ldr	pc, [ip, #20]
  5f38f8:	e1a00006 	mov	r0, r6
  5f38fc:	ebfd51b1 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f3900:	e3a02004 	mov	r2, #4	; 0x4
  5f3904:	e3a03000 	mov	r3, #0	; 0x0
  5f3908:	e594c000 	ldr	ip, [r4]
  5f390c:	e1a00004 	mov	r0, r4
  5f3910:	e1a01007 	mov	r1, r7
  5f3914:	e1a0e00f 	mov	lr, pc
  5f3918:	e59cf014 	ldr	pc, [ip, #20]
  5f391c:	e2855010 	add	r5, r5, #16	; 0x10
  5f3920:	e1a00007 	mov	r0, r7
  5f3924:	eb008a1d 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f3928:	e59d1004 	ldr	r1, [sp, #4]
  5f392c:	e1a00005 	mov	r0, r5
  5f3930:	ebfd53fc 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f3934:	e1a00005 	mov	r0, r5
  5f3938:	eb009169 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f393c:	e59d2004 	ldr	r2, [sp, #4]
  5f3940:	e3a03000 	mov	r3, #0	; 0x0
  5f3944:	e1a01000 	mov	r1, r0
  5f3948:	e1a00004 	mov	r0, r4
  5f394c:	ebf66eb3 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f3950:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f3954:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}

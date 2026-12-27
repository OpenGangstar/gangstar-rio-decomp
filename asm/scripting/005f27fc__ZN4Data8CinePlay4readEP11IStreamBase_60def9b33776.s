/* _ZN4Data8CinePlay4readEP11IStreamBase
 * Data::CinePlay::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20172
 * Address: 0x005f27fc  Size: 0x180
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::CinePlay
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20172
 * Status: analysis listing
 */

005f27fc <_ZN4Data8CinePlay4readEP11IStreamBase>:
  5f27fc:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f2800:	e1a04001 	mov	r4, r1
  5f2804:	e24dd014 	sub	sp, sp, #20	; 0x14
  5f2808:	e2801004 	add	r1, r0, #4	; 0x4
  5f280c:	e3a03000 	mov	r3, #0	; 0x0
  5f2810:	e1a05000 	mov	r5, r0
  5f2814:	e594c000 	ldr	ip, [r4]
  5f2818:	e1a00004 	mov	r0, r4
  5f281c:	e3a02004 	mov	r2, #4	; 0x4
  5f2820:	e1a0e00f 	mov	lr, pc
  5f2824:	e59cf014 	ldr	pc, [ip, #20]
  5f2828:	e3a03001 	mov	r3, #1	; 0x1
  5f282c:	e3530000 	cmp	r3, #0	; 0x0
  5f2830:	e58d3000 	str	r3, [sp]
  5f2834:	1a00000f 	bne	5f2878 <_ZN4Data8CinePlay4readEP11IStreamBase+0x7c>
  5f2838:	e2853005 	add	r3, r5, #5	; 0x5
  5f283c:	e2852006 	add	r2, r5, #6	; 0x6
  5f2840:	e5d20001 	ldrb	r0, [r2, #1]
  5f2844:	e1530002 	cmp	r3, r2
  5f2848:	e5531001 	ldrb	r1, [r3, #-1]
  5f284c:	e0201001 	eor	r1, r0, r1
  5f2850:	e5431001 	strb	r1, [r3, #-1]
  5f2854:	e5d20001 	ldrb	r0, [r2, #1]
  5f2858:	e0211000 	eor	r1, r1, r0
  5f285c:	e5c21001 	strb	r1, [r2, #1]
  5f2860:	e5530001 	ldrb	r0, [r3, #-1]
  5f2864:	e2422001 	sub	r2, r2, #1	; 0x1
  5f2868:	e0211000 	eor	r1, r1, r0
  5f286c:	e5431001 	strb	r1, [r3, #-1]
  5f2870:	e2833001 	add	r3, r3, #1	; 0x1
  5f2874:	3afffff1 	bcc	5f2840 <_ZN4Data8CinePlay4readEP11IStreamBase+0x44>
  5f2878:	e28d700c 	add	r7, sp, #12	; 0xc
  5f287c:	e594c000 	ldr	ip, [r4]
  5f2880:	e3a02004 	mov	r2, #4	; 0x4
  5f2884:	e3a03000 	mov	r3, #0	; 0x0
  5f2888:	e1a00004 	mov	r0, r4
  5f288c:	e1a01007 	mov	r1, r7
  5f2890:	e1a0e00f 	mov	lr, pc
  5f2894:	e59cf014 	ldr	pc, [ip, #20]
  5f2898:	e2856008 	add	r6, r5, #8	; 0x8
  5f289c:	e1a00007 	mov	r0, r7
  5f28a0:	e28d7008 	add	r7, sp, #8	; 0x8
  5f28a4:	eb008e3d 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f28a8:	e59d100c 	ldr	r1, [sp, #12]
  5f28ac:	e1a00006 	mov	r0, r6
  5f28b0:	ebfd581c 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f28b4:	e1a00006 	mov	r0, r6
  5f28b8:	eb009589 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f28bc:	e59d200c 	ldr	r2, [sp, #12]
  5f28c0:	e3a03000 	mov	r3, #0	; 0x0
  5f28c4:	e285600c 	add	r6, r5, #12	; 0xc
  5f28c8:	e2855010 	add	r5, r5, #16	; 0x10
  5f28cc:	e1a01000 	mov	r1, r0
  5f28d0:	e1a00004 	mov	r0, r4
  5f28d4:	ebf672d1 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f28d8:	e594c000 	ldr	ip, [r4]
  5f28dc:	e3a02004 	mov	r2, #4	; 0x4
  5f28e0:	e3a03000 	mov	r3, #0	; 0x0
  5f28e4:	e1a00004 	mov	r0, r4
  5f28e8:	e1a01007 	mov	r1, r7
  5f28ec:	e1a0e00f 	mov	lr, pc
  5f28f0:	e59cf014 	ldr	pc, [ip, #20]
  5f28f4:	e1a00007 	mov	r0, r7
  5f28f8:	eb008e28 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f28fc:	e59d1008 	ldr	r1, [sp, #8]
  5f2900:	e1a00006 	mov	r0, r6
  5f2904:	e28d7004 	add	r7, sp, #4	; 0x4
  5f2908:	ebfd5806 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f290c:	e1a00006 	mov	r0, r6
  5f2910:	eb009573 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f2914:	e59d2008 	ldr	r2, [sp, #8]
  5f2918:	e3a03000 	mov	r3, #0	; 0x0
  5f291c:	e1a01000 	mov	r1, r0
  5f2920:	e1a00004 	mov	r0, r4
  5f2924:	ebf672bd 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f2928:	e3a02004 	mov	r2, #4	; 0x4
  5f292c:	e3a03000 	mov	r3, #0	; 0x0
  5f2930:	e594c000 	ldr	ip, [r4]
  5f2934:	e1a00004 	mov	r0, r4
  5f2938:	e1a01007 	mov	r1, r7
  5f293c:	e1a0e00f 	mov	lr, pc
  5f2940:	e59cf014 	ldr	pc, [ip, #20]
  5f2944:	e1a00007 	mov	r0, r7
  5f2948:	eb008e14 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f294c:	e59d1004 	ldr	r1, [sp, #4]
  5f2950:	e1a00005 	mov	r0, r5
  5f2954:	ebfd57f3 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f2958:	e1a00005 	mov	r0, r5
  5f295c:	eb009560 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f2960:	e59d2004 	ldr	r2, [sp, #4]
  5f2964:	e3a03000 	mov	r3, #0	; 0x0
  5f2968:	e1a01000 	mov	r1, r0
  5f296c:	e1a00004 	mov	r0, r4
  5f2970:	ebf672aa 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f2974:	e28dd014 	add	sp, sp, #20	; 0x14
  5f2978:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}

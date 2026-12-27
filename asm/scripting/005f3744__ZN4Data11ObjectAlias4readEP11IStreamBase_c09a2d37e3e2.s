/* _ZN4Data11ObjectAlias4readEP11IStreamBase
 * Data::ObjectAlias::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3562
 * Address: 0x005f3744  Size: 0xec
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectAlias
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3562
 * Status: analysis listing
 */

005f3744 <_ZN4Data11ObjectAlias4readEP11IStreamBase>:
  5f3744:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f3748:	e2806004 	add	r6, r0, #4	; 0x4
  5f374c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f3750:	e1a04001 	mov	r4, r1
  5f3754:	e591c000 	ldr	ip, [r1]
  5f3758:	e1a05000 	mov	r5, r0
  5f375c:	e3a02004 	mov	r2, #4	; 0x4
  5f3760:	e3a03000 	mov	r3, #0	; 0x0
  5f3764:	e1a00001 	mov	r0, r1
  5f3768:	e1a01006 	mov	r1, r6
  5f376c:	e1a0e00f 	mov	lr, pc
  5f3770:	e59cf014 	ldr	pc, [ip, #20]
  5f3774:	e28d7004 	add	r7, sp, #4	; 0x4
  5f3778:	e1a00006 	mov	r0, r6
  5f377c:	e2856008 	add	r6, r5, #8	; 0x8
  5f3780:	ebfd5210 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f3784:	e594c000 	ldr	ip, [r4]
  5f3788:	e3a02004 	mov	r2, #4	; 0x4
  5f378c:	e3a03000 	mov	r3, #0	; 0x0
  5f3790:	e1a00004 	mov	r0, r4
  5f3794:	e1a01007 	mov	r1, r7
  5f3798:	e1a0e00f 	mov	lr, pc
  5f379c:	e59cf014 	ldr	pc, [ip, #20]
  5f37a0:	e1a00007 	mov	r0, r7
  5f37a4:	eb008a7d 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f37a8:	e59d1004 	ldr	r1, [sp, #4]
  5f37ac:	e1a00006 	mov	r0, r6
  5f37b0:	e3a07000 	mov	r7, #0	; 0x0
  5f37b4:	ebfd545b 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f37b8:	e1a00006 	mov	r0, r6
  5f37bc:	eb0091c8 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f37c0:	e59d2004 	ldr	r2, [sp, #4]
  5f37c4:	e1a03007 	mov	r3, r7
  5f37c8:	e285500c 	add	r5, r5, #12	; 0xc
  5f37cc:	e1a0600d 	mov	r6, sp
  5f37d0:	e1a01000 	mov	r1, r0
  5f37d4:	e1a00004 	mov	r0, r4
  5f37d8:	ebf66f10 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f37dc:	e3a02004 	mov	r2, #4	; 0x4
  5f37e0:	e3a03000 	mov	r3, #0	; 0x0
  5f37e4:	e594c000 	ldr	ip, [r4]
  5f37e8:	e1a00004 	mov	r0, r4
  5f37ec:	e1a0100d 	mov	r1, sp
  5f37f0:	e1a0e00f 	mov	lr, pc
  5f37f4:	e59cf014 	ldr	pc, [ip, #20]
  5f37f8:	e1a0000d 	mov	r0, sp
  5f37fc:	eb008a67 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f3800:	e59d1000 	ldr	r1, [sp]
  5f3804:	e1a00005 	mov	r0, r5
  5f3808:	ebfd5446 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f380c:	e1a00005 	mov	r0, r5
  5f3810:	eb0091b3 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f3814:	e1a03007 	mov	r3, r7
  5f3818:	e59d2000 	ldr	r2, [sp]
  5f381c:	e1a01000 	mov	r1, r0
  5f3820:	e1a00004 	mov	r0, r4
  5f3824:	ebf66efd 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f3828:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f382c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}

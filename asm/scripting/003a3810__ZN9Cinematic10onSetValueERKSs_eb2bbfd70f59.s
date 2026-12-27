/* _ZN9Cinematic10onSetValueERKSs
 * Cinematic::onSetValue(std::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22393
 * Address: 0x003a3810  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Cinematic
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22393
 * Status: analysis listing
 */

003a3810 <_ZN9Cinematic10onSetValueERKSs>:
  3a3810:	e92d4070 	push	{r4, r5, r6, lr}
  3a3814:	e1a05000 	mov	r5, r0
  3a3818:	e1a00001 	mov	r0, r1
  3a381c:	e59f1070 	ldr	r1, [pc, #112]	; 3a3894 <_ZN9Cinematic10onSetValueERKSs+0x84>
  3a3820:	e24dd010 	sub	sp, sp, #16	; 0x10
  3a3824:	e08f1001 	add	r1, pc, r1
  3a3828:	eb232b96 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3a382c:	e3500000 	cmp	r0, #0	; 0x0
  3a3830:	1a000015 	bne	3a388c <_ZN9Cinematic10onSetValueERKSs+0x7c>
  3a3834:	ebffb4f9 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3a3838:	e59f3058 	ldr	r3, [pc, #88]	; 3a3898 <_ZN9Cinematic10onSetValueERKSs+0x88>
  3a383c:	e595c058 	ldr	ip, [r5, #88]
  3a3840:	e28d4004 	add	r4, sp, #4	; 0x4
  3a3844:	e59f1050 	ldr	r1, [pc, #80]	; 3a389c <_ZN9Cinematic10onSetValueERKSs+0x8c>
  3a3848:	e79f3003 	ldr	r3, [pc, r3]
  3a384c:	e28d200c 	add	r2, sp, #12	; 0xc
  3a3850:	e08f1001 	add	r1, pc, r1
  3a3854:	e793510c 	ldr	r5, [r3, ip, lsl #2]
  3a3858:	e1a06000 	mov	r6, r0
  3a385c:	e1a00004 	mov	r0, r4
  3a3860:	eb0145f8 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3a3864:	e59f2034 	ldr	r2, [pc, #52]	; 3a38a0 <_ZN9Cinematic10onSetValueERKSs+0x90>
  3a3868:	e1a00006 	mov	r0, r6
  3a386c:	e1a01005 	mov	r1, r5
  3a3870:	e08f2002 	add	r2, pc, r2
  3a3874:	e1a03004 	mov	r3, r4
  3a3878:	eb06d90e 	bl	559cb8 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3a387c:	e59d0004 	ldr	r0, [sp, #4]
  3a3880:	e28d1008 	add	r1, sp, #8	; 0x8
  3a3884:	e240000c 	sub	r0, r0, #12	; 0xc
  3a3888:	eb0185f4 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  3a388c:	e28dd010 	add	sp, sp, #16	; 0x10
  3a3890:	e8bd8070 	pop	{r4, r5, r6, pc}
  3a3894:	009b0710 	.word	0x009b0710
  3a3898:	00ae2d78 	.word	0x00ae2d78
  3a389c:	009d0c94 	.word	0x009d0c94
  3a38a0:	009882ac 	.word	0x009882ac

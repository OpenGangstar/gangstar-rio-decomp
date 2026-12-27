/* _ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUID
 * PhysicAttributes::GetRandomDestination(unsigned short, TriangleUID&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26351
 * Address: 0x003df5e4  Size: 0x2a8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 26351
 * Status: analysis listing
 */

003df5e4 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUID>:
  3df5e4:	e59f3298 	ldr	r3, [pc, #664]	; 3df884 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUID+0x2a0>
  3df5e8:	e308ce39 	movw	ip, #36409	; 0x8e39
  3df5ec:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3df5f0:	ed2d8b02 	vstmdb	sp!, {d8}
  3df5f4:	e24dd054 	sub	sp, sp, #84	; 0x54
  3df5f8:	eddf7a9f 	flds	s15, [pc, #636]
  3df5fc:	e1a09002 	mov	r9, r2
  3df600:	e343c8e3 	movt	ip, #14563	; 0x38e3
  3df604:	e58d3008 	str	r3, [sp, #8]
  3df608:	e1a04000 	mov	r4, r0
  3df60c:	e59f3274 	ldr	r3, [pc, #628]	; 3df888 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUID+0x2a4>
  3df610:	e1a05001 	mov	r5, r1
  3df614:	e58d3014 	str	r3, [sp, #20]
  3df618:	e59d3008 	ldr	r3, [sp, #8]
  3df61c:	e59d2014 	ldr	r2, [sp, #20]
  3df620:	e08f3003 	add	r3, pc, r3
  3df624:	e58d3008 	str	r3, [sp, #8]
  3df628:	e7938002 	ldr	r8, [r3, r2]
  3df62c:	e3a03000 	mov	r3, #0	; 0x0
  3df630:	e58d3030 	str	r3, [sp, #48]
  3df634:	e58d3034 	str	r3, [sp, #52]
  3df638:	e598a010 	ldr	sl, [r8, #16]
  3df63c:	e598200c 	ldr	r2, [r8, #12]
  3df640:	edc07a02 	fsts	s15, [r0, #8]
  3df644:	e58d3038 	str	r3, [sp, #56]
  3df648:	edc07a00 	fsts	s15, [r0]
  3df64c:	e062a00a 	rsb	sl, r2, sl
  3df650:	edc07a01 	fsts	s15, [r0, #4]
  3df654:	e58d304c 	str	r3, [sp, #76]
  3df658:	e1a0a14a 	asr	sl, sl, #2
  3df65c:	e00a0a9c 	mul	sl, ip, sl
  3df660:	e15a0003 	cmp	sl, r3
  3df664:	da000045 	ble	3df780 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUID+0x19c>
  3df668:	e1a01003 	mov	r1, r3
  3df66c:	e28db024 	add	fp, sp, #36	; 0x24
  3df670:	e28d2044 	add	r2, sp, #68	; 0x44
  3df674:	ed9f8a81 	flds	s16, [pc, #516]
  3df678:	e58d2004 	str	r2, [sp, #4]
  3df67c:	e28d2030 	add	r2, sp, #48	; 0x30
  3df680:	e58d200c 	str	r2, [sp, #12]
  3df684:	e28d204c 	add	r2, sp, #76	; 0x4c
  3df688:	e58d2010 	str	r2, [sp, #16]
  3df68c:	e0811181 	add	r1, r1, r1, lsl #3
  3df690:	e598200c 	ldr	r2, [r8, #12]
  3df694:	e0822101 	add	r2, r2, r1, lsl #2
  3df698:	e7d26005 	ldrb	r6, [r2, r5]
  3df69c:	e35600fe 	cmp	r6, #254	; 0xfe
  3df6a0:	0a000031 	beq	3df76c <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUID+0x188>
  3df6a4:	ebfe478f 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  3df6a8:	e59d704c 	ldr	r7, [sp, #76]
  3df6ac:	e598200c 	ldr	r2, [r8, #12]
  3df6b0:	e1a03286 	lsl	r3, r6, #5
  3df6b4:	e0871187 	add	r1, r7, r7, lsl #3
  3df6b8:	e0433106 	sub	r3, r3, r6, lsl #2
  3df6bc:	e0822101 	add	r2, r2, r1, lsl #2
  3df6c0:	e5922008 	ldr	r2, [r2, #8]
  3df6c4:	e082c003 	add	ip, r2, r3
  3df6c8:	e7923003 	ldr	r3, [r2, r3]
  3df6cc:	e59c1004 	ldr	r1, [ip, #4]
  3df6d0:	e0631001 	rsb	r1, r3, r1
  3df6d4:	e1a012c1 	asr	r1, r1, #5
  3df6d8:	ebfe878e 	bl	381518 <__aeabi_uidivmod>
  3df6dc:	e5dd2048 	ldrb	r2, [sp, #72]
  3df6e0:	e5dd304a 	ldrb	r3, [sp, #74]
  3df6e4:	e1a0000b 	mov	r0, fp
  3df6e8:	e3822001 	orr	r2, r2, #1	; 0x1
  3df6ec:	e5cd2048 	strb	r2, [sp, #72]
  3df6f0:	e7c23016 	bfi	r3, r6, #0, #3
  3df6f4:	e5cd304a 	strb	r3, [sp, #74]
  3df6f8:	e1dd34b8 	ldrh	r3, [sp, #72]
  3df6fc:	e1dd24ba 	ldrh	r2, [sp, #74]
  3df700:	e7cf2197 	bfi	r2, r7, #3, #13
  3df704:	e1cd24ba 	strh	r2, [sp, #74]
  3df708:	e7cf3091 	bfi	r3, r1, #1, #15
  3df70c:	e1cd34b8 	strh	r3, [sp, #72]
  3df710:	e59d3048 	ldr	r3, [sp, #72]
  3df714:	e59d1004 	ldr	r1, [sp, #4]
  3df718:	e5893000 	str	r3, [r9]
  3df71c:	e58d3044 	str	r3, [sp, #68]
  3df720:	ebffdf98 	bl	3d7588 <_ZN16PhysicAttributes12GetTriCenterE11TriangleUID>
  3df724:	eddd7a09 	flds	s15, [sp, #36]
  3df728:	edc47a00 	fsts	s15, [r4]
  3df72c:	eef07ae7 	fabss	s15, s15
  3df730:	ed9d7a0a 	flds	s14, [sp, #40]
  3df734:	ed847a01 	fsts	s14, [r4, #4]
  3df738:	eddd6a0b 	flds	s13, [sp, #44]
  3df73c:	edc46a02 	fsts	s13, [r4, #8]
  3df740:	eef47ac8 	fcmpes	s15, s16
  3df744:	eef1fa10 	fmstat
  3df748:	5a000006 	bpl	3df768 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUID+0x184>
  3df74c:	eeb07ac7 	fabss	s14, s14
  3df750:	e59d000c 	ldr	r0, [sp, #12]
  3df754:	e59d1010 	ldr	r1, [sp, #16]
  3df758:	eeb47ac8 	fcmpes	s14, s16
  3df75c:	eef1fa10 	fmstat
  3df760:	5a000000 	bpl	3df768 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUID+0x184>
  3df764:	eb005924 	bl	3f5bfc <_ZNSt6vectorIi13GameAllocatorIiEE9push_backERKi>
  3df768:	e59d304c 	ldr	r3, [sp, #76]
  3df76c:	e2831001 	add	r1, r3, #1	; 0x1
  3df770:	e58d104c 	str	r1, [sp, #76]
  3df774:	e151000a 	cmp	r1, sl
  3df778:	e1a03001 	mov	r3, r1
  3df77c:	baffffc2 	blt	3df68c <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUID+0xa8>
  3df780:	e59d0030 	ldr	r0, [sp, #48]
  3df784:	e59d1034 	ldr	r1, [sp, #52]
  3df788:	e1500001 	cmp	r0, r1
  3df78c:	0a000031 	beq	3df858 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUID+0x274>
  3df790:	eb006104 	bl	3f7ba8 <_ZSt14random_shuffleIN9__gnu_cxx17__normal_iteratorIPiSt6vectorIi13GameAllocatorIiEEEEEvT_S8_>
  3df794:	e59d2008 	ldr	r2, [sp, #8]
  3df798:	e59d3014 	ldr	r3, [sp, #20]
  3df79c:	e7927003 	ldr	r7, [r2, r3]
  3df7a0:	e59d3030 	ldr	r3, [sp, #48]
  3df7a4:	e597200c 	ldr	r2, [r7, #12]
  3df7a8:	e5933000 	ldr	r3, [r3]
  3df7ac:	e0831183 	add	r1, r3, r3, lsl #3
  3df7b0:	e58d304c 	str	r3, [sp, #76]
  3df7b4:	e0823101 	add	r3, r2, r1, lsl #2
  3df7b8:	e7d36005 	ldrb	r6, [r3, r5]
  3df7bc:	ebfe4749 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  3df7c0:	e59d504c 	ldr	r5, [sp, #76]
  3df7c4:	e597200c 	ldr	r2, [r7, #12]
  3df7c8:	e1a03286 	lsl	r3, r6, #5
  3df7cc:	e0851185 	add	r1, r5, r5, lsl #3
  3df7d0:	e0433106 	sub	r3, r3, r6, lsl #2
  3df7d4:	e0822101 	add	r2, r2, r1, lsl #2
  3df7d8:	e5922008 	ldr	r2, [r2, #8]
  3df7dc:	e0821003 	add	r1, r2, r3
  3df7e0:	e7923003 	ldr	r3, [r2, r3]
  3df7e4:	e5911004 	ldr	r1, [r1, #4]
  3df7e8:	e0631001 	rsb	r1, r3, r1
  3df7ec:	e1a012c1 	asr	r1, r1, #5
  3df7f0:	ebfe8748 	bl	381518 <__aeabi_uidivmod>
  3df7f4:	e5dd2040 	ldrb	r2, [sp, #64]
  3df7f8:	e5dd3042 	ldrb	r3, [sp, #66]
  3df7fc:	e28d0018 	add	r0, sp, #24	; 0x18
  3df800:	e3822001 	orr	r2, r2, #1	; 0x1
  3df804:	e5cd2040 	strb	r2, [sp, #64]
  3df808:	e7c23016 	bfi	r3, r6, #0, #3
  3df80c:	e5cd3042 	strb	r3, [sp, #66]
  3df810:	e1dd34b0 	ldrh	r3, [sp, #64]
  3df814:	e1dd24b2 	ldrh	r2, [sp, #66]
  3df818:	e7cf2195 	bfi	r2, r5, #3, #13
  3df81c:	e1cd24b2 	strh	r2, [sp, #66]
  3df820:	e7cf3091 	bfi	r3, r1, #1, #15
  3df824:	e1cd34b0 	strh	r3, [sp, #64]
  3df828:	e59d3040 	ldr	r3, [sp, #64]
  3df82c:	e28d103c 	add	r1, sp, #60	; 0x3c
  3df830:	e5893000 	str	r3, [r9]
  3df834:	e58d303c 	str	r3, [sp, #60]
  3df838:	ebffdf52 	bl	3d7588 <_ZN16PhysicAttributes12GetTriCenterE11TriangleUID>
  3df83c:	eddd7a06 	flds	s15, [sp, #24]
  3df840:	e59d1030 	ldr	r1, [sp, #48]
  3df844:	edc47a00 	fsts	s15, [r4]
  3df848:	eddd7a07 	flds	s15, [sp, #28]
  3df84c:	edc47a01 	fsts	s15, [r4, #4]
  3df850:	eddd7a08 	flds	s15, [sp, #32]
  3df854:	edc47a02 	fsts	s15, [r4, #8]
  3df858:	e3510000 	cmp	r1, #0	; 0x0
  3df85c:	0a000002 	beq	3df86c <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUID+0x288>
  3df860:	e1a00001 	mov	r0, r1
  3df864:	e3a01000 	mov	r1, #0	; 0x0
  3df868:	ebfeb2c4 	bl	38c380 <_Z10CustomFreePvi>
  3df86c:	e1a00004 	mov	r0, r4
  3df870:	e28dd054 	add	sp, sp, #84	; 0x54
  3df874:	ecbd8b02 	vldmia	sp!, {d8}
  3df878:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3df87c:	00000000 	.word	0x00000000
  3df880:	47bf6800 	.word	0x47bf6800
  3df884:	00aa5e84 	.word	0x00aa5e84
  3df888:	00004680 	.word	0x00004680

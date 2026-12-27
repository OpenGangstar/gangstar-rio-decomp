/* _ZN12AllInOneInfoD1Ev
 * AllInOneInfo::~AllInOneInfo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5183
 * Address: 0x00560698  Size: 0x2bc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:AllInOneInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5183
 * Status: analysis listing
 */

00560698 <_ZN12AllInOneInfoD1Ev>:
  560698:	e59f32a8 	ldr	r3, [pc, #680]	; 560948 <_ZN12AllInOneInfoD1Ev+0x2b0>
  56069c:	e59f22a8 	ldr	r2, [pc, #680]	; 56094c <_ZN12AllInOneInfoD1Ev+0x2b4>
  5606a0:	e59f12a8 	ldr	r1, [pc, #680]	; 560950 <_ZN12AllInOneInfoD1Ev+0x2b8>
  5606a4:	e08f3003 	add	r3, pc, r3
  5606a8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5606ac:	e5904064 	ldr	r4, [r0, #100]
  5606b0:	e5906068 	ldr	r6, [r0, #104]
  5606b4:	e1a07000 	mov	r7, r0
  5606b8:	e7931001 	ldr	r1, [r3, r1]
  5606bc:	e7932002 	ldr	r2, [r3, r2]
  5606c0:	e1540006 	cmp	r4, r6
  5606c4:	e2811008 	add	r1, r1, #8	; 0x8
  5606c8:	e5801070 	str	r1, [r0, #112]
  5606cc:	e2822008 	add	r2, r2, #8	; 0x8
  5606d0:	e5802000 	str	r2, [r0]
  5606d4:	0a00007b 	beq	5608c8 <_ZN12AllInOneInfoD1Ev+0x230>
  5606d8:	e3540000 	cmp	r4, #0	; 0x0
  5606dc:	0a000076 	beq	5608bc <_ZN12AllInOneInfoD1Ev+0x224>
  5606e0:	e5945028 	ldr	r5, [r4, #40]
  5606e4:	e2848028 	add	r8, r4, #40	; 0x28
  5606e8:	e3550000 	cmp	r5, #0	; 0x0
  5606ec:	0a00000f 	beq	560730 <_ZN12AllInOneInfoD1Ev+0x98>
  5606f0:	e5953000 	ldr	r3, [r5]
  5606f4:	e3a01001 	mov	r1, #1	; 0x1
  5606f8:	e513900c 	ldr	r9, [r3, #-12]
  5606fc:	e085a009 	add	sl, r5, r9
  560700:	e28a0004 	add	r0, sl, #4	; 0x4
  560704:	ebf8995b 	bl	386c78 <__aeabi_uwrite8+0x648>
  560708:	e3500000 	cmp	r0, #0	; 0x0
  56070c:	1a000007 	bne	560730 <_ZN12AllInOneInfoD1Ev+0x98>
  560710:	e1a0000a 	mov	r0, sl
  560714:	e7953009 	ldr	r3, [r5, r9]
  560718:	e1a0e00f 	mov	lr, pc
  56071c:	e593f008 	ldr	pc, [r3, #8]
  560720:	e7953009 	ldr	r3, [r5, r9]
  560724:	e1a0000a 	mov	r0, sl
  560728:	e1a0e00f 	mov	lr, pc
  56072c:	e593f004 	ldr	pc, [r3, #4]
  560730:	e5185008 	ldr	r5, [r8, #-8]
  560734:	e2488008 	sub	r8, r8, #8	; 0x8
  560738:	e3550000 	cmp	r5, #0	; 0x0
  56073c:	0a00000f 	beq	560780 <_ZN12AllInOneInfoD1Ev+0xe8>
  560740:	e5953000 	ldr	r3, [r5]
  560744:	e3a01001 	mov	r1, #1	; 0x1
  560748:	e513900c 	ldr	r9, [r3, #-12]
  56074c:	e085a009 	add	sl, r5, r9
  560750:	e28a0004 	add	r0, sl, #4	; 0x4
  560754:	ebf89947 	bl	386c78 <__aeabi_uwrite8+0x648>
  560758:	e3500000 	cmp	r0, #0	; 0x0
  56075c:	1a000007 	bne	560780 <_ZN12AllInOneInfoD1Ev+0xe8>
  560760:	e1a0000a 	mov	r0, sl
  560764:	e7953009 	ldr	r3, [r5, r9]
  560768:	e1a0e00f 	mov	lr, pc
  56076c:	e593f008 	ldr	pc, [r3, #8]
  560770:	e7953009 	ldr	r3, [r5, r9]
  560774:	e1a0000a 	mov	r0, sl
  560778:	e1a0e00f 	mov	lr, pc
  56077c:	e593f004 	ldr	pc, [r3, #4]
  560780:	e5185008 	ldr	r5, [r8, #-8]
  560784:	e2488008 	sub	r8, r8, #8	; 0x8
  560788:	e3550000 	cmp	r5, #0	; 0x0
  56078c:	0a00000f 	beq	5607d0 <_ZN12AllInOneInfoD1Ev+0x138>
  560790:	e5953000 	ldr	r3, [r5]
  560794:	e3a01001 	mov	r1, #1	; 0x1
  560798:	e513900c 	ldr	r9, [r3, #-12]
  56079c:	e085a009 	add	sl, r5, r9
  5607a0:	e28a0004 	add	r0, sl, #4	; 0x4
  5607a4:	ebf89933 	bl	386c78 <__aeabi_uwrite8+0x648>
  5607a8:	e3500000 	cmp	r0, #0	; 0x0
  5607ac:	1a000007 	bne	5607d0 <_ZN12AllInOneInfoD1Ev+0x138>
  5607b0:	e1a0000a 	mov	r0, sl
  5607b4:	e7953009 	ldr	r3, [r5, r9]
  5607b8:	e1a0e00f 	mov	lr, pc
  5607bc:	e593f008 	ldr	pc, [r3, #8]
  5607c0:	e7953009 	ldr	r3, [r5, r9]
  5607c4:	e1a0000a 	mov	r0, sl
  5607c8:	e1a0e00f 	mov	lr, pc
  5607cc:	e593f004 	ldr	pc, [r3, #4]
  5607d0:	e5185008 	ldr	r5, [r8, #-8]
  5607d4:	e2488008 	sub	r8, r8, #8	; 0x8
  5607d8:	e3550000 	cmp	r5, #0	; 0x0
  5607dc:	0a00000f 	beq	560820 <_ZN12AllInOneInfoD1Ev+0x188>
  5607e0:	e5953000 	ldr	r3, [r5]
  5607e4:	e3a01001 	mov	r1, #1	; 0x1
  5607e8:	e513900c 	ldr	r9, [r3, #-12]
  5607ec:	e085a009 	add	sl, r5, r9
  5607f0:	e28a0004 	add	r0, sl, #4	; 0x4
  5607f4:	ebf8991f 	bl	386c78 <__aeabi_uwrite8+0x648>
  5607f8:	e3500000 	cmp	r0, #0	; 0x0
  5607fc:	1a000007 	bne	560820 <_ZN12AllInOneInfoD1Ev+0x188>
  560800:	e1a0000a 	mov	r0, sl
  560804:	e7953009 	ldr	r3, [r5, r9]
  560808:	e1a0e00f 	mov	lr, pc
  56080c:	e593f008 	ldr	pc, [r3, #8]
  560810:	e7953009 	ldr	r3, [r5, r9]
  560814:	e1a0000a 	mov	r0, sl
  560818:	e1a0e00f 	mov	lr, pc
  56081c:	e593f004 	ldr	pc, [r3, #4]
  560820:	e5185008 	ldr	r5, [r8, #-8]
  560824:	e2488008 	sub	r8, r8, #8	; 0x8
  560828:	e3550000 	cmp	r5, #0	; 0x0
  56082c:	0a00000f 	beq	560870 <_ZN12AllInOneInfoD1Ev+0x1d8>
  560830:	e5953000 	ldr	r3, [r5]
  560834:	e3a01001 	mov	r1, #1	; 0x1
  560838:	e513900c 	ldr	r9, [r3, #-12]
  56083c:	e085a009 	add	sl, r5, r9
  560840:	e28a0004 	add	r0, sl, #4	; 0x4
  560844:	ebf8990b 	bl	386c78 <__aeabi_uwrite8+0x648>
  560848:	e3500000 	cmp	r0, #0	; 0x0
  56084c:	1a000007 	bne	560870 <_ZN12AllInOneInfoD1Ev+0x1d8>
  560850:	e1a0000a 	mov	r0, sl
  560854:	e7953009 	ldr	r3, [r5, r9]
  560858:	e1a0e00f 	mov	lr, pc
  56085c:	e593f008 	ldr	pc, [r3, #8]
  560860:	e7953009 	ldr	r3, [r5, r9]
  560864:	e1a0000a 	mov	r0, sl
  560868:	e1a0e00f 	mov	lr, pc
  56086c:	e593f004 	ldr	pc, [r3, #4]
  560870:	e5185008 	ldr	r5, [r8, #-8]
  560874:	e3550000 	cmp	r5, #0	; 0x0
  560878:	0a00000f 	beq	5608bc <_ZN12AllInOneInfoD1Ev+0x224>
  56087c:	e5953000 	ldr	r3, [r5]
  560880:	e3a01001 	mov	r1, #1	; 0x1
  560884:	e513a00c 	ldr	sl, [r3, #-12]
  560888:	e085800a 	add	r8, r5, sl
  56088c:	e2880004 	add	r0, r8, #4	; 0x4
  560890:	ebf898f8 	bl	386c78 <__aeabi_uwrite8+0x648>
  560894:	e3500000 	cmp	r0, #0	; 0x0
  560898:	1a000007 	bne	5608bc <_ZN12AllInOneInfoD1Ev+0x224>
  56089c:	e1a00008 	mov	r0, r8
  5608a0:	e795300a 	ldr	r3, [r5, sl]
  5608a4:	e1a0e00f 	mov	lr, pc
  5608a8:	e593f008 	ldr	pc, [r3, #8]
  5608ac:	e795300a 	ldr	r3, [r5, sl]
  5608b0:	e1a00008 	mov	r0, r8
  5608b4:	e1a0e00f 	mov	lr, pc
  5608b8:	e593f004 	ldr	pc, [r3, #4]
  5608bc:	e2844030 	add	r4, r4, #48	; 0x30
  5608c0:	e1560004 	cmp	r6, r4
  5608c4:	1affff83 	bne	5606d8 <_ZN12AllInOneInfoD1Ev+0x40>
  5608c8:	e5970064 	ldr	r0, [r7, #100]
  5608cc:	e3500000 	cmp	r0, #0	; 0x0
  5608d0:	0a000001 	beq	5608dc <_ZN12AllInOneInfoD1Ev+0x244>
  5608d4:	e3a01000 	mov	r1, #0	; 0x0
  5608d8:	ebf8aea8 	bl	38c380 <_Z10CustomFreePvi>
  5608dc:	e2870054 	add	r0, r7, #84	; 0x54
  5608e0:	ebfda6a3 	bl	4ca374 <_ZN12AnimatorTreeD1Ev>
  5608e4:	e2870010 	add	r0, r7, #16	; 0x10
  5608e8:	ebfdba45 	bl	4cf204 <_ZN17SceneAnimationSetD1Ev>
  5608ec:	e597400c 	ldr	r4, [r7, #12]
  5608f0:	e3540000 	cmp	r4, #0	; 0x0
  5608f4:	0a000007 	beq	560918 <_ZN12AllInOneInfoD1Ev+0x280>
  5608f8:	e5943000 	ldr	r3, [r4]
  5608fc:	e3a01001 	mov	r1, #1	; 0x1
  560900:	e513600c 	ldr	r6, [r3, #-12]
  560904:	e0845006 	add	r5, r4, r6
  560908:	e2850004 	add	r0, r5, #4	; 0x4
  56090c:	ebf898d9 	bl	386c78 <__aeabi_uwrite8+0x648>
  560910:	e3500000 	cmp	r0, #0	; 0x0
  560914:	0a000001 	beq	560920 <_ZN12AllInOneInfoD1Ev+0x288>
  560918:	e1a00007 	mov	r0, r7
  56091c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  560920:	e1a00005 	mov	r0, r5
  560924:	e7943006 	ldr	r3, [r4, r6]
  560928:	e1a0e00f 	mov	lr, pc
  56092c:	e593f008 	ldr	pc, [r3, #8]
  560930:	e7943006 	ldr	r3, [r4, r6]
  560934:	e1a00005 	mov	r0, r5
  560938:	e1a0e00f 	mov	lr, pc
  56093c:	e593f004 	ldr	pc, [r3, #4]
  560940:	e1a00007 	mov	r0, r7
  560944:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  560948:	00924e00 	.word	0x00924e00
  56094c:	00004488 	.word	0x00004488
  560950:	00001510 	.word	0x00001510

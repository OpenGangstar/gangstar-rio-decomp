/* _ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli
 * TouchScreenBase::touchBegan(glf::Point<short> const&, long, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12560
 * Address: 0x0052f5dc  Size: 0x4d0
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12560
 * Status: analysis listing
 */

0052f5dc <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli>:
  52f5dc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  52f5e0:	e59f447c 	ldr	r4, [pc, #1148]	; 52fa64 <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x488>
  52f5e4:	e59f947c 	ldr	r9, [pc, #1148]	; 52fa68 <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x48c>
  52f5e8:	e1a08003 	mov	r8, r3
  52f5ec:	e08f4004 	add	r4, pc, r4
  52f5f0:	e24dd07c 	sub	sp, sp, #124	; 0x7c
  52f5f4:	e1a06002 	mov	r6, r2
  52f5f8:	e1a05000 	mov	r5, r0
  52f5fc:	e7943009 	ldr	r3, [r4, r9]
  52f600:	e58d1008 	str	r1, [sp, #8]
  52f604:	e59f1460 	ldr	r1, [pc, #1120]	; 52fa6c <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x490>
  52f608:	e5933000 	ldr	r3, [r3]
  52f60c:	e08f1001 	add	r1, pc, r1
  52f610:	e58d3074 	str	r3, [sp, #116]
  52f614:	ebffffde 	bl	52f594 <_ZNK15TouchScreenBase6_traceEPKc>
  52f618:	e2483001 	sub	r3, r8, #1	; 0x1
  52f61c:	e3530001 	cmp	r3, #1	; 0x1
  52f620:	9a000047 	bls	52f744 <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x168>
  52f624:	e59531d4 	ldr	r3, [r5, #468]
  52f628:	e1530006 	cmp	r3, r6
  52f62c:	a2863001 	addge	r3, r6, #1	; 0x1
  52f630:	ba000035 	blt	52f70c <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x130>
  52f634:	e1a07186 	lsl	r7, r6, #3
  52f638:	e1a0c306 	lsl	ip, r6, #6
  52f63c:	e067b00c 	rsb	fp, r7, ip
  52f640:	e085b00b 	add	fp, r5, fp
  52f644:	e5db1034 	ldrb	r1, [fp, #52]
  52f648:	e3510000 	cmp	r1, #0	; 0x0
  52f64c:	e58d100c 	str	r1, [sp, #12]
  52f650:	0a00001c 	beq	52f6c8 <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0xec>
  52f654:	e0666007 	rsb	r6, r6, r7
  52f658:	e1a02303 	lsl	r2, r3, #6
  52f65c:	e2866001 	add	r6, r6, #1	; 0x1
  52f660:	e59d1008 	ldr	r1, [sp, #8]
  52f664:	e0423183 	sub	r3, r2, r3, lsl #3
  52f668:	e067700c 	rsb	r7, r7, ip
  52f66c:	e0856186 	add	r6, r5, r6, lsl #3
  52f670:	e0853003 	add	r3, r5, r3
  52f674:	e0857007 	add	r7, r5, r7
  52f678:	e2860004 	add	r0, r6, #4	; 0x4
  52f67c:	e5838004 	str	r8, [r3, #4]
  52f680:	e3a02004 	mov	r2, #4	; 0x4
  52f684:	e5963004 	ldr	r3, [r6, #4]
  52f688:	e5873018 	str	r3, [r7, #24]
  52f68c:	ebf90648 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  52f690:	e3a03001 	mov	r3, #1	; 0x1
  52f694:	e5c73034 	strb	r3, [r7, #52]
  52f698:	e5c73028 	strb	r3, [r7, #40]
  52f69c:	e3a03f72 	mov	r3, #456	; 0x1c8
  52f6a0:	e0833005 	add	r3, r3, r5
  52f6a4:	ed937b00 	vldr	d7, [r3]
  52f6a8:	ed877b08 	vstr	d7, [r7, #32]
  52f6ac:	e7943009 	ldr	r3, [r4, r9]
  52f6b0:	e59d2074 	ldr	r2, [sp, #116]
  52f6b4:	e5933000 	ldr	r3, [r3]
  52f6b8:	e1520003 	cmp	r2, r3
  52f6bc:	1a0000e6 	bne	52fa5c <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x480>
  52f6c0:	e28dd07c 	add	sp, sp, #124	; 0x7c
  52f6c4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  52f6c8:	e066a007 	rsb	sl, r6, r7
  52f6cc:	e59d1008 	ldr	r1, [sp, #8]
  52f6d0:	e28aa001 	add	sl, sl, #1	; 0x1
  52f6d4:	e3a02004 	mov	r2, #4	; 0x4
  52f6d8:	e58d3004 	str	r3, [sp, #4]
  52f6dc:	e085018a 	add	r0, r5, sl, lsl #3
  52f6e0:	e58dc000 	str	ip, [sp]
  52f6e4:	ebf90632 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  52f6e8:	e59d100c 	ldr	r1, [sp, #12]
  52f6ec:	e795218a 	ldr	r2, [r5, sl, lsl #3]
  52f6f0:	e58b1030 	str	r1, [fp, #48]
  52f6f4:	e3a01001 	mov	r1, #1	; 0x1
  52f6f8:	e58b2010 	str	r2, [fp, #16]
  52f6fc:	e58b102c 	str	r1, [fp, #44]
  52f700:	e59dc000 	ldr	ip, [sp]
  52f704:	e59d3004 	ldr	r3, [sp, #4]
  52f708:	eaffffd1 	b	52f654 <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x78>
  52f70c:	e1a07186 	lsl	r7, r6, #3
  52f710:	e1a0c306 	lsl	ip, r6, #6
  52f714:	e067b00c 	rsb	fp, r7, ip
  52f718:	e2863001 	add	r3, r6, #1	; 0x1
  52f71c:	e085b00b 	add	fp, r5, fp
  52f720:	e3530007 	cmp	r3, #7	; 0x7
  52f724:	b1a02003 	movlt	r2, r3
  52f728:	a3a02007 	movge	r2, #7	; 0x7
  52f72c:	e58521d4 	str	r2, [r5, #468]
  52f730:	e5db1034 	ldrb	r1, [fp, #52]
  52f734:	e3510000 	cmp	r1, #0	; 0x0
  52f738:	e58d100c 	str	r1, [sp, #12]
  52f73c:	1affffc4 	bne	52f654 <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x78>
  52f740:	eaffffe0 	b	52f6c8 <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0xec>
  52f744:	e3580001 	cmp	r8, #1	; 0x1
  52f748:	0a00000d 	beq	52f784 <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x1a8>
  52f74c:	e59d2008 	ldr	r2, [sp, #8]
  52f750:	e59f3318 	ldr	r3, [pc, #792]	; 52fa70 <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x494>
  52f754:	e59dc008 	ldr	ip, [sp, #8]
  52f758:	e1d210f0 	ldrsh	r1, [r2]
  52f75c:	e7943003 	ldr	r3, [r4, r3]
  52f760:	e59f230c 	ldr	r2, [pc, #780]	; 52fa74 <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x498>
  52f764:	e5831000 	str	r1, [r3]
  52f768:	e59f3308 	ldr	r3, [pc, #776]	; 52fa78 <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x49c>
  52f76c:	e7940002 	ldr	r0, [r4, r2]
  52f770:	e7942003 	ldr	r2, [r4, r3]
  52f774:	e1dc30f2 	ldrsh	r3, [ip, #2]
  52f778:	e882000a 	stm	r2, {r1, r3}
  52f77c:	e5803000 	str	r3, [r0]
  52f780:	eaffffc9 	b	52f6ac <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0xd0>
  52f784:	e59d2008 	ldr	r2, [sp, #8]
  52f788:	e59f32ec 	ldr	r3, [pc, #748]	; 52fa7c <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x4a0>
  52f78c:	e59dc008 	ldr	ip, [sp, #8]
  52f790:	e1d210f0 	ldrsh	r1, [r2]
  52f794:	e7942003 	ldr	r2, [r4, r3]
  52f798:	e59f32e0 	ldr	r3, [pc, #736]	; 52fa80 <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x4a4>
  52f79c:	e5d22000 	ldrb	r2, [r2]
  52f7a0:	e7943003 	ldr	r3, [r4, r3]
  52f7a4:	e3520000 	cmp	r2, #0	; 0x0
  52f7a8:	e5831000 	str	r1, [r3]
  52f7ac:	e59f32d0 	ldr	r3, [pc, #720]	; 52fa84 <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x4a8>
  52f7b0:	e1dc20f2 	ldrsh	r2, [ip, #2]
  52f7b4:	e7943003 	ldr	r3, [r4, r3]
  52f7b8:	e5832000 	str	r2, [r3]
  52f7bc:	1a000004 	bne	52f7d4 <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x1f8>
  52f7c0:	e59f32c0 	ldr	r3, [pc, #704]	; 52fa88 <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x4ac>
  52f7c4:	e7943003 	ldr	r3, [r4, r3]
  52f7c8:	e5d33000 	ldrb	r3, [r3]
  52f7cc:	e3530000 	cmp	r3, #0	; 0x0
  52f7d0:	0a000022 	beq	52f860 <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x284>
  52f7d4:	e59d1008 	ldr	r1, [sp, #8]
  52f7d8:	e28d5014 	add	r5, sp, #20	; 0x14
  52f7dc:	e1a00005 	mov	r0, r5
  52f7e0:	e1d130f2 	ldrsh	r3, [r1, #2]
  52f7e4:	e30f1da2 	movw	r1, #64930	; 0xfda2
  52f7e8:	e34f1fff 	movt	r1, #65535	; 0xffff
  52f7ec:	e0631001 	rsb	r1, r3, r1
  52f7f0:	ebffc9ce 	bl	521f30 <_ZN7gameswf7ASValueC1Ei>
  52f7f4:	e59d2008 	ldr	r2, [sp, #8]
  52f7f8:	e285000c 	add	r0, r5, #12	; 0xc
  52f7fc:	e1d210f0 	ldrsh	r1, [r2]
  52f800:	ebffc9ca 	bl	521f30 <_ZN7gameswf7ASValueC1Ei>
  52f804:	ebf98480 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  52f808:	e5903018 	ldr	r3, [r0, #24]
  52f80c:	e3530000 	cmp	r3, #0	; 0x0
  52f810:	0a000055 	beq	52f96c <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x390>
  52f814:	ebf9847c 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  52f818:	e28d6050 	add	r6, sp, #80	; 0x50
  52f81c:	e5903018 	ldr	r3, [r0, #24]
  52f820:	e1a00006 	mov	r0, r6
  52f824:	e5931004 	ldr	r1, [r3, #4]
  52f828:	eb13baf6 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  52f82c:	e59f1258 	ldr	r1, [pc, #600]	; 52fa8c <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x4b0>
  52f830:	e1a00006 	mov	r0, r6
  52f834:	e1a02005 	mov	r2, r5
  52f838:	e08f1001 	add	r1, pc, r1
  52f83c:	e3a03002 	mov	r3, #2	; 0x2
  52f840:	eb11acb9 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  52f844:	e1a00006 	mov	r0, r6
  52f848:	eb11a866 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  52f84c:	e285000c 	add	r0, r5, #12	; 0xc
  52f850:	eb13a41c 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  52f854:	e1a00005 	mov	r0, r5
  52f858:	eb13a41a 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  52f85c:	eaffff92 	b	52f6ac <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0xd0>
  52f860:	e59f6228 	ldr	r6, [pc, #552]	; 52fa90 <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x4b4>
  52f864:	e7945006 	ldr	r5, [r4, r6]
  52f868:	e5953000 	ldr	r3, [r5]
  52f86c:	e1a00003 	mov	r0, r3
  52f870:	e5933000 	ldr	r3, [r3]
  52f874:	e1a0e00f 	mov	lr, pc
  52f878:	e593f140 	ldr	pc, [r3, #320]
  52f87c:	e3500000 	cmp	r0, #0	; 0x0
  52f880:	0affff89 	beq	52f6ac <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0xd0>
  52f884:	e5953000 	ldr	r3, [r5]
  52f888:	e1a00003 	mov	r0, r3
  52f88c:	e5933000 	ldr	r3, [r3]
  52f890:	e1a0e00f 	mov	lr, pc
  52f894:	e593f140 	ldr	pc, [r3, #320]
  52f898:	e59f31f4 	ldr	r3, [pc, #500]	; 52fa94 <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x4b8>
  52f89c:	e7943003 	ldr	r3, [r4, r3]
  52f8a0:	e5933010 	ldr	r3, [r3, #16]
  52f8a4:	e5902050 	ldr	r2, [r0, #80]
  52f8a8:	e1a01302 	lsl	r1, r2, #6
  52f8ac:	e0412182 	sub	r2, r1, r2, lsl #3
  52f8b0:	e0833002 	add	r3, r3, r2
  52f8b4:	e5933010 	ldr	r3, [r3, #16]
  52f8b8:	e3530007 	cmp	r3, #7	; 0x7
  52f8bc:	1a00003d 	bne	52f9b8 <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x3dc>
  52f8c0:	e59d3008 	ldr	r3, [sp, #8]
  52f8c4:	e1d320f0 	ldrsh	r2, [r3]
  52f8c8:	e3083e39 	movw	r3, #36409	; 0x8e39
  52f8cc:	e59f11c4 	ldr	r1, [pc, #452]	; 52fa98 <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x4bc>
  52f8d0:	e34338e3 	movt	r3, #14563	; 0x38e3
  52f8d4:	e0c3c293 	smull	ip, r3, r3, r2
  52f8d8:	e1a02fc2 	asr	r2, r2, #31
  52f8dc:	e7941001 	ldr	r1, [r4, r1]
  52f8e0:	e0623243 	rsb	r3, r2, r3, asr #4
  52f8e4:	e6bf3073 	sxth	r3, r3
  52f8e8:	e2433002 	sub	r3, r3, #2	; 0x2
  52f8ec:	e5813000 	str	r3, [r1]
  52f8f0:	e3530000 	cmp	r3, #0	; 0x0
  52f8f4:	0a000050 	beq	52fa3c <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x460>
  52f8f8:	e59d1008 	ldr	r1, [sp, #8]
  52f8fc:	e3083e39 	movw	r3, #36409	; 0x8e39
  52f900:	e34338e3 	movt	r3, #14563	; 0x38e3
  52f904:	e1d120f2 	ldrsh	r2, [r1, #2]
  52f908:	e59f118c 	ldr	r1, [pc, #396]	; 52fa9c <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x4c0>
  52f90c:	e0c3c293 	smull	ip, r3, r3, r2
  52f910:	e1a02fc2 	asr	r2, r2, #31
  52f914:	e7941001 	ldr	r1, [r4, r1]
  52f918:	e0623243 	rsb	r3, r2, r3, asr #4
  52f91c:	e6bf3073 	sxth	r3, r3
  52f920:	e2433002 	sub	r3, r3, #2	; 0x2
  52f924:	e5813000 	str	r3, [r1]
  52f928:	e3530000 	cmp	r3, #0	; 0x0
  52f92c:	1a000007 	bne	52f950 <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x374>
  52f930:	e7943006 	ldr	r3, [r4, r6]
  52f934:	e5933000 	ldr	r3, [r3]
  52f938:	e1a00003 	mov	r0, r3
  52f93c:	e5933000 	ldr	r3, [r3]
  52f940:	e1a0e00f 	mov	lr, pc
  52f944:	e593f140 	ldr	pc, [r3, #320]
  52f948:	eddf7a44 	flds	s15, [pc, #272]
  52f94c:	edc07a25 	fsts	s15, [r0, #148]
  52f950:	e59f3148 	ldr	r3, [pc, #328]	; 52faa0 <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x4c4>
  52f954:	e59f0148 	ldr	r0, [pc, #328]	; 52faa4 <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x4c8>
  52f958:	e7943003 	ldr	r3, [r4, r3]
  52f95c:	e08f0000 	add	r0, pc, r0
  52f960:	e5931000 	ldr	r1, [r3]
  52f964:	eb0f5567 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  52f968:	eaffff4f 	b	52f6ac <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0xd0>
  52f96c:	ebf98426 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  52f970:	e5903010 	ldr	r3, [r0, #16]
  52f974:	e3530000 	cmp	r3, #0	; 0x0
  52f978:	0affffb3 	beq	52f84c <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x270>
  52f97c:	ebf98422 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  52f980:	e28d602c 	add	r6, sp, #44	; 0x2c
  52f984:	e5903010 	ldr	r3, [r0, #16]
  52f988:	e1a00006 	mov	r0, r6
  52f98c:	e5931004 	ldr	r1, [r3, #4]
  52f990:	eb13ba9c 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  52f994:	e59f110c 	ldr	r1, [pc, #268]	; 52faa8 <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x4cc>
  52f998:	e1a00006 	mov	r0, r6
  52f99c:	e1a02005 	mov	r2, r5
  52f9a0:	e08f1001 	add	r1, pc, r1
  52f9a4:	e3a03002 	mov	r3, #2	; 0x2
  52f9a8:	eb11ac5f 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  52f9ac:	e1a00006 	mov	r0, r6
  52f9b0:	eb11a80c 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  52f9b4:	eaffffa4 	b	52f84c <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x270>
  52f9b8:	e5953000 	ldr	r3, [r5]
  52f9bc:	e1a00003 	mov	r0, r3
  52f9c0:	e5933000 	ldr	r3, [r3]
  52f9c4:	e1a0e00f 	mov	lr, pc
  52f9c8:	e593f140 	ldr	pc, [r3, #320]
  52f9cc:	e5900050 	ldr	r0, [r0, #80]
  52f9d0:	eb02abff 	bl	5da9d4 <_ZN17GameObjectManager10isAirplaneEi>
  52f9d4:	e3500000 	cmp	r0, #0	; 0x0
  52f9d8:	159d1008 	ldrne	r1, [sp, #8]
  52f9dc:	11d120f0 	ldrshne	r2, [r1]
  52f9e0:	1affffb8 	bne	52f8c8 <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x2ec>
  52f9e4:	e59d1008 	ldr	r1, [sp, #8]
  52f9e8:	e3083e39 	movw	r3, #36409	; 0x8e39
  52f9ec:	e34338e3 	movt	r3, #14563	; 0x38e3
  52f9f0:	e1d120f0 	ldrsh	r2, [r1]
  52f9f4:	e59f109c 	ldr	r1, [pc, #156]	; 52fa98 <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x4bc>
  52f9f8:	e0c3c293 	smull	ip, r3, r3, r2
  52f9fc:	e1a02fc2 	asr	r2, r2, #31
  52fa00:	e7941001 	ldr	r1, [r4, r1]
  52fa04:	e0623243 	rsb	r3, r2, r3, asr #4
  52fa08:	e6bf3073 	sxth	r3, r3
  52fa0c:	e2433002 	sub	r3, r3, #2	; 0x2
  52fa10:	e5813000 	str	r3, [r1]
  52fa14:	e3530000 	cmp	r3, #0	; 0x0
  52fa18:	1affffcc 	bne	52f950 <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x374>
  52fa1c:	e5953000 	ldr	r3, [r5]
  52fa20:	e1a00003 	mov	r0, r3
  52fa24:	e5933000 	ldr	r3, [r3]
  52fa28:	e1a0e00f 	mov	lr, pc
  52fa2c:	e593f140 	ldr	pc, [r3, #320]
  52fa30:	eddf7a0a 	flds	s15, [pc, #40]
  52fa34:	edc07a24 	fsts	s15, [r0, #144]
  52fa38:	eaffffc4 	b	52f950 <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x374>
  52fa3c:	e5953000 	ldr	r3, [r5]
  52fa40:	e1a00003 	mov	r0, r3
  52fa44:	e5933000 	ldr	r3, [r3]
  52fa48:	e1a0e00f 	mov	lr, pc
  52fa4c:	e593f140 	ldr	pc, [r3, #320]
  52fa50:	eddf7a02 	flds	s15, [pc, #8]
  52fa54:	edc07a24 	fsts	s15, [r0, #144]
  52fa58:	eaffffa6 	b	52f8f8 <_ZN15TouchScreenBase10touchBeganERKN3glf5PointIsEEli+0x31c>
  52fa5c:	ebf903f2 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  52fa60:	00000000 	.word	0x00000000
  52fa64:	00955eb8 	.word	0x00955eb8
  52fa68:	00004038 	.word	0x00004038
  52fa6c:	00816b08 	.word	0x00816b08
  52fa70:	0000300c 	.word	0x0000300c
  52fa74:	000015a0 	.word	0x000015a0
  52fa78:	0000218c 	.word	0x0000218c
  52fa7c:	00003ec8 	.word	0x00003ec8
  52fa80:	00001f00 	.word	0x00001f00
  52fa84:	00001d0c 	.word	0x00001d0c
  52fa88:	0000469c 	.word	0x0000469c
  52fa8c:	008168f8 	.word	0x008168f8
  52fa90:	00003748 	.word	0x00003748
  52fa94:	00003600 	.word	0x00003600
  52fa98:	00002154 	.word	0x00002154
  52fa9c:	000015e8 	.word	0x000015e8
  52faa0:	000010c0 	.word	0x000010c0
  52faa4:	008167ec 	.word	0x008167ec
  52faa8:	00816790 	.word	0x00816790

/* _ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi
 * CharacterAnimator::setMainAnimation(AnimationManager::Clip const&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18860
 * Address: 0x004cd5a0  Size: 0x298
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18860
 * Status: analysis listing
 */

004cd5a0 <_ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi>:
  4cd5a0:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4cd5a4:	ed2d8b02 	vstmdb	sp!, {d8}
  4cd5a8:	e1a0a002 	mov	sl, r2
  4cd5ac:	e5903418 	ldr	r3, [r0, #1048]
  4cd5b0:	e24dd054 	sub	sp, sp, #84	; 0x54
  4cd5b4:	e5912008 	ldr	r2, [r1, #8]
  4cd5b8:	e1a05000 	mov	r5, r0
  4cd5bc:	e1a04001 	mov	r4, r1
  4cd5c0:	e1520003 	cmp	r2, r3
  4cd5c4:	0a000078 	beq	4cd7ac <_ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi+0x20c>
  4cd5c8:	e1a06001 	mov	r6, r1
  4cd5cc:	e28dc020 	add	ip, sp, #32	; 0x20
  4cd5d0:	e2857e41 	add	r7, r5, #1040	; 0x410
  4cd5d4:	e8b6000f 	ldm	r6!, {r0, r1, r2, r3}
  4cd5d8:	e287e008 	add	lr, r7, #8	; 0x8
  4cd5dc:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  4cd5e0:	e8b6000f 	ldm	r6!, {r0, r1, r2, r3}
  4cd5e4:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  4cd5e8:	e8960003 	ldm	r6, {r0, r1}
  4cd5ec:	e88c0003 	stm	ip, {r0, r1}
  4cd5f0:	e1a0c00d 	mov	ip, sp
  4cd5f4:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  4cd5f8:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  4cd5fc:	e89e000f 	ldm	lr, {r0, r1, r2, r3}
  4cd600:	e88c000f 	stm	ip, {r0, r1, r2, r3}
  4cd604:	e28d104c 	add	r1, sp, #76	; 0x4c
  4cd608:	e897000c 	ldm	r7, {r2, r3}
  4cd60c:	e1a00005 	mov	r0, r5
  4cd610:	eb0000fa 	bl	4cda00 <_ZN17CharacterAnimator11synchronizeERiN16AnimationManager4ClipES2_>
  4cd614:	e1a0c007 	mov	ip, r7
  4cd618:	e1a08000 	mov	r8, r0
  4cd61c:	e8b4000f 	ldm	r4!, {r0, r1, r2, r3}
  4cd620:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  4cd624:	e8b4000f 	ldm	r4!, {r0, r1, r2, r3}
  4cd628:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  4cd62c:	e8960003 	ldm	r6, {r0, r1}
  4cd630:	e48c0004 	str	r0, [ip], #4
  4cd634:	e5cc1000 	strb	r1, [ip]
  4cd638:	e585a430 	str	sl, [r5, #1072]
  4cd63c:	e595041c 	ldr	r0, [r5, #1052]
  4cd640:	eb046194 	bl	5e5c98 <_ZN16AnimationManager15isFullAnimationEi>
  4cd644:	e3500000 	cmp	r0, #0	; 0x0
  4cd648:	0a000016 	beq	4cd6a8 <_ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi+0x108>
  4cd64c:	e5d5343a 	ldrb	r3, [r5, #1082]
  4cd650:	e3530000 	cmp	r3, #0	; 0x0
  4cd654:	0a00000f 	beq	4cd698 <_ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi+0xf8>
  4cd658:	e59503bc 	ldr	r0, [r5, #956]
  4cd65c:	e3a04000 	mov	r4, #0	; 0x0
  4cd660:	e59563e0 	ldr	r6, [r5, #992]
  4cd664:	eb0258a4 	bl	5638fc <_ZN9Character22getAnimationDataBaseIDEv>
  4cd668:	e1a03007 	mov	r3, r7
  4cd66c:	e1a02004 	mov	r2, r4
  4cd670:	e58d4000 	str	r4, [sp]
  4cd674:	e1a01000 	mov	r1, r0
  4cd678:	e1a00006 	mov	r0, r6
  4cd67c:	ebfff804 	bl	4cb694 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_>
  4cd680:	e3a03001 	mov	r3, #1	; 0x1
  4cd684:	e5c54439 	strb	r4, [r5, #1081]
  4cd688:	e5c5343a 	strb	r3, [r5, #1082]
  4cd68c:	e3e03001 	mvn	r3, #1	; 0x1
  4cd690:	e5853440 	str	r3, [r5, #1088]
  4cd694:	ea000016 	b	4cd6f4 <_ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi+0x154>
  4cd698:	e5953450 	ldr	r3, [r5, #1104]
  4cd69c:	e35300a9 	cmp	r3, #169	; 0xa9
  4cd6a0:	13530090 	cmpne	r3, #144	; 0x90
  4cd6a4:	1a00003d 	bne	4cd7a0 <_ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi+0x200>
  4cd6a8:	e5953440 	ldr	r3, [r5, #1088]
  4cd6ac:	e3730002 	cmn	r3, #2	; 0x2
  4cd6b0:	0affffe8 	beq	4cd658 <_ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi+0xb8>
  4cd6b4:	e2854e43 	add	r4, r5, #1072	; 0x430
  4cd6b8:	e1a01007 	mov	r1, r7
  4cd6bc:	e2844008 	add	r4, r4, #8	; 0x8
  4cd6c0:	e59503bc 	ldr	r0, [r5, #956]
  4cd6c4:	e1a02004 	mov	r2, r4
  4cd6c8:	eb0461a0 	bl	5e5d50 <_ZN16AnimationManager9getFilterERK9CharacterRKNS_4ClipES5_>
  4cd6cc:	e595a3e0 	ldr	sl, [r5, #992]
  4cd6d0:	e1a06000 	mov	r6, r0
  4cd6d4:	e59503bc 	ldr	r0, [r5, #956]
  4cd6d8:	eb025887 	bl	5638fc <_ZN9Character22getAnimationDataBaseIDEv>
  4cd6dc:	e1a02006 	mov	r2, r6
  4cd6e0:	e1a03007 	mov	r3, r7
  4cd6e4:	e58d4000 	str	r4, [sp]
  4cd6e8:	e1a01000 	mov	r1, r0
  4cd6ec:	e1a0000a 	mov	r0, sl
  4cd6f0:	ebfff7e7 	bl	4cb694 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_>
  4cd6f4:	e3580000 	cmp	r8, #0	; 0x0
  4cd6f8:	1a000003 	bne	4cd70c <_ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi+0x16c>
  4cd6fc:	e3a00001 	mov	r0, #1	; 0x1
  4cd700:	e28dd054 	add	sp, sp, #84	; 0x54
  4cd704:	ecbd8b02 	vldmia	sp!, {d8}
  4cd708:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4cd70c:	e3a01000 	mov	r1, #0	; 0x0
  4cd710:	e59503e0 	ldr	r0, [r5, #992]
  4cd714:	ebfff60a 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cd718:	e5903000 	ldr	r3, [r0]
  4cd71c:	e1a0e00f 	mov	lr, pc
  4cd720:	e593f044 	ldr	pc, [r3, #68]
  4cd724:	e5903000 	ldr	r3, [r0]
  4cd728:	e1a04000 	mov	r4, r0
  4cd72c:	e3530000 	cmp	r3, #0	; 0x0
  4cd730:	0a000030 	beq	4cd7f8 <_ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi+0x258>
  4cd734:	e1a00003 	mov	r0, r3
  4cd738:	e5933000 	ldr	r3, [r3]
  4cd73c:	e1a0e00f 	mov	lr, pc
  4cd740:	e593f030 	ldr	pc, [r3, #48]
  4cd744:	e3a01000 	mov	r1, #0	; 0x0
  4cd748:	ee070a90 	fmsr	s15, r0
  4cd74c:	e59503e0 	ldr	r0, [r5, #992]
  4cd750:	eebd8ae7 	ftosizs	s16, s15
  4cd754:	ebfff5fa 	bl	4caf44 <_ZNK12AnimatorTree11getAnimatorEi>
  4cd758:	e5903000 	ldr	r3, [r0]
  4cd75c:	e1a0e00f 	mov	lr, pc
  4cd760:	e593f044 	ldr	pc, [r3, #68]
  4cd764:	e5903000 	ldr	r3, [r0]
  4cd768:	e1a04000 	mov	r4, r0
  4cd76c:	e3530000 	cmp	r3, #0	; 0x0
  4cd770:	0a000016 	beq	4cd7d0 <_ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi+0x230>
  4cd774:	e59d204c 	ldr	r2, [sp, #76]
  4cd778:	ee181a10 	fmrs	r1, s16
  4cd77c:	e1a00003 	mov	r0, r3
  4cd780:	e5933000 	ldr	r3, [r3]
  4cd784:	e0811002 	add	r1, r1, r2
  4cd788:	ee081a10 	fmsr	s16, r1
  4cd78c:	eeb88ac8 	fsitos	s16, s16
  4cd790:	ee181a10 	fmrs	r1, s16
  4cd794:	e1a0e00f 	mov	lr, pc
  4cd798:	e593f010 	ldr	pc, [r3, #16]
  4cd79c:	eaffffd6 	b	4cd6fc <_ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi+0x15c>
  4cd7a0:	e3530096 	cmp	r3, #150	; 0x96
  4cd7a4:	1affffab 	bne	4cd658 <_ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi+0xb8>
  4cd7a8:	eaffffbe 	b	4cd6a8 <_ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi+0x108>
  4cd7ac:	e59003e0 	ldr	r0, [r0, #992]
  4cd7b0:	edd17a05 	flds	s15, [r1, #20]
  4cd7b4:	ee171a90 	fmrs	r1, s15
  4cd7b8:	e5851424 	str	r1, [r5, #1060]
  4cd7bc:	e3a01000 	mov	r1, #0	; 0x0
  4cd7c0:	e5942014 	ldr	r2, [r4, #20]
  4cd7c4:	ebfff66e 	bl	4cb184 <_ZN12AnimatorTree16setAnimatorScaleEif>
  4cd7c8:	e3a00000 	mov	r0, #0	; 0x0
  4cd7cc:	eaffffcb 	b	4cd700 <_ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi+0x160>
  4cd7d0:	e59f0048 	ldr	r0, [pc, #72]	; 4cd820 <_ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi+0x280>
  4cd7d4:	e3a010a6 	mov	r1, #166	; 0xa6
  4cd7d8:	e59f2044 	ldr	r2, [pc, #68]	; 4cd824 <_ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi+0x284>
  4cd7dc:	e59f3044 	ldr	r3, [pc, #68]	; 4cd828 <_ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi+0x288>
  4cd7e0:	e08f0000 	add	r0, pc, r0
  4cd7e4:	e08f2002 	add	r2, pc, r2
  4cd7e8:	e08f3003 	add	r3, pc, r3
  4cd7ec:	ebfa8ee3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cd7f0:	e5943000 	ldr	r3, [r4]
  4cd7f4:	eaffffde 	b	4cd774 <_ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi+0x1d4>
  4cd7f8:	e59f002c 	ldr	r0, [pc, #44]	; 4cd82c <_ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi+0x28c>
  4cd7fc:	e3a010a6 	mov	r1, #166	; 0xa6
  4cd800:	e59f2028 	ldr	r2, [pc, #40]	; 4cd830 <_ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi+0x290>
  4cd804:	e59f3028 	ldr	r3, [pc, #40]	; 4cd834 <_ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi+0x294>
  4cd808:	e08f0000 	add	r0, pc, r0
  4cd80c:	e08f2002 	add	r2, pc, r2
  4cd810:	e08f3003 	add	r3, pc, r3
  4cd814:	ebfa8ed9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4cd818:	e5943000 	ldr	r3, [r4]
  4cd81c:	eaffffc4 	b	4cd734 <_ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi+0x194>
  4cd820:	0085c5b4 	.word	0x0085c5b4
  4cd824:	00877604 	.word	0x00877604
  4cd828:	0085c5e8 	.word	0x0085c5e8
  4cd82c:	0085c58c 	.word	0x0085c58c
  4cd830:	008775dc 	.word	0x008775dc
  4cd834:	0085c5c0 	.word	0x0085c5c0

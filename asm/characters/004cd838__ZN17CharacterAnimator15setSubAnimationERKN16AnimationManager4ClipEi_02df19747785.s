/* _ZN17CharacterAnimator15setSubAnimationERKN16AnimationManager4ClipEi
 * CharacterAnimator::setSubAnimation(AnimationManager::Clip const&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28142
 * Address: 0x004cd838  Size: 0x1c8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28142
 * Status: analysis listing
 */

004cd838 <_ZN17CharacterAnimator15setSubAnimationERKN16AnimationManager4ClipEi>:
  4cd838:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4cd83c:	e1a05001 	mov	r5, r1
  4cd840:	e5903440 	ldr	r3, [r0, #1088]
  4cd844:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4cd848:	e5911008 	ldr	r1, [r1, #8]
  4cd84c:	e1a04000 	mov	r4, r0
  4cd850:	e1510003 	cmp	r1, r3
  4cd854:	0a000060 	beq	4cd9dc <_ZN17CharacterAnimator15setSubAnimationERKN16AnimationManager4ClipEi+0x1a4>
  4cd858:	e5903420 	ldr	r3, [r0, #1056]
  4cd85c:	e3530000 	cmp	r3, #0	; 0x0
  4cd860:	d3a02000 	movle	r2, #0	; 0x0
  4cd864:	e5802430 	str	r2, [r0, #1072]
  4cd868:	e5956008 	ldr	r6, [r5, #8]
  4cd86c:	e3760002 	cmn	r6, #2	; 0x2
  4cd870:	0a00001e 	beq	4cd8f0 <_ZN17CharacterAnimator15setSubAnimationERKN16AnimationManager4ClipEi+0xb8>
  4cd874:	e5903418 	ldr	r3, [r0, #1048]
  4cd878:	e3730001 	cmn	r3, #1	; 0x1
  4cd87c:	0a00002b 	beq	4cd930 <_ZN17CharacterAnimator15setSubAnimationERKN16AnimationManager4ClipEi+0xf8>
  4cd880:	e8b5000f 	ldm	r5!, {r0, r1, r2, r3}
  4cd884:	e2846e43 	add	r6, r4, #1072	; 0x430
  4cd888:	e2866008 	add	r6, r6, #8	; 0x8
  4cd88c:	e2847e41 	add	r7, r4, #1040	; 0x410
  4cd890:	e1a0c006 	mov	ip, r6
  4cd894:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  4cd898:	e8b5000f 	ldm	r5!, {r0, r1, r2, r3}
  4cd89c:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  4cd8a0:	e8950003 	ldm	r5, {r0, r1}
  4cd8a4:	e1a02006 	mov	r2, r6
  4cd8a8:	e48c0004 	str	r0, [ip], #4
  4cd8ac:	e5cc1000 	strb	r1, [ip]
  4cd8b0:	e1a01007 	mov	r1, r7
  4cd8b4:	e59403bc 	ldr	r0, [r4, #956]
  4cd8b8:	eb046124 	bl	5e5d50 <_ZN16AnimationManager9getFilterERK9CharacterRKNS_4ClipES5_>
  4cd8bc:	e1a05000 	mov	r5, r0
  4cd8c0:	e59403bc 	ldr	r0, [r4, #956]
  4cd8c4:	e59443e0 	ldr	r4, [r4, #992]
  4cd8c8:	eb02580b 	bl	5638fc <_ZN9Character22getAnimationDataBaseIDEv>
  4cd8cc:	e1a02005 	mov	r2, r5
  4cd8d0:	e1a03007 	mov	r3, r7
  4cd8d4:	e58d6000 	str	r6, [sp]
  4cd8d8:	e1a01000 	mov	r1, r0
  4cd8dc:	e1a00004 	mov	r0, r4
  4cd8e0:	ebfff76b 	bl	4cb694 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_>
  4cd8e4:	e3a00001 	mov	r0, #1	; 0x1
  4cd8e8:	e28dd00c 	add	sp, sp, #12	; 0xc
  4cd8ec:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4cd8f0:	e5903418 	ldr	r3, [r0, #1048]
  4cd8f4:	e3730001 	cmn	r3, #1	; 0x1
  4cd8f8:	0affffe0 	beq	4cd880 <_ZN17CharacterAnimator15setSubAnimationERKN16AnimationManager4ClipEi+0x48>
  4cd8fc:	e59053e0 	ldr	r5, [r0, #992]
  4cd900:	e59003bc 	ldr	r0, [r0, #956]
  4cd904:	eb0257fc 	bl	5638fc <_ZN9Character22getAnimationDataBaseIDEv>
  4cd908:	e3a02001 	mov	r2, #1	; 0x1
  4cd90c:	e2843e41 	add	r3, r4, #1040	; 0x410
  4cd910:	e3a0c000 	mov	ip, #0	; 0x0
  4cd914:	e58dc000 	str	ip, [sp]
  4cd918:	e1a01000 	mov	r1, r0
  4cd91c:	e1a00005 	mov	r0, r5
  4cd920:	ebfff75b 	bl	4cb694 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_>
  4cd924:	e5846440 	str	r6, [r4, #1088]
  4cd928:	e3a00001 	mov	r0, #1	; 0x1
  4cd92c:	eaffffed 	b	4cd8e8 <_ZN17CharacterAnimator15setSubAnimationERKN16AnimationManager4ClipEi+0xb0>
  4cd930:	e1a0e005 	mov	lr, r5
  4cd934:	e2846e41 	add	r6, r4, #1040	; 0x410
  4cd938:	e1a0c006 	mov	ip, r6
  4cd93c:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  4cd940:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  4cd944:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  4cd948:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  4cd94c:	e89e0003 	ldm	lr, {r0, r1}
  4cd950:	e48c0004 	str	r0, [ip], #4
  4cd954:	e5cc1000 	strb	r1, [ip]
  4cd958:	e595000c 	ldr	r0, [r5, #12]
  4cd95c:	eb0460d8 	bl	5e5cc4 <_ZN16AnimationManager14isSubAnimationEi>
  4cd960:	e3500000 	cmp	r0, #0	; 0x0
  4cd964:	0284ce43 	addeq	ip, r4, #1072	; 0x430
  4cd968:	028cc008 	addeq	ip, ip, #8	; 0x8
  4cd96c:	0a000009 	beq	4cd998 <_ZN17CharacterAnimator15setSubAnimationERKN16AnimationManager4ClipEi+0x160>
  4cd970:	e8b5000f 	ldm	r5!, {r0, r1, r2, r3}
  4cd974:	e284ce43 	add	ip, r4, #1072	; 0x430
  4cd978:	e28cc008 	add	ip, ip, #8	; 0x8
  4cd97c:	e1a0e00c 	mov	lr, ip
  4cd980:	e8ae000f 	stmia	lr!, {r0, r1, r2, r3}
  4cd984:	e8b5000f 	ldm	r5!, {r0, r1, r2, r3}
  4cd988:	e8ae000f 	stmia	lr!, {r0, r1, r2, r3}
  4cd98c:	e8950003 	ldm	r5, {r0, r1}
  4cd990:	e48e0004 	str	r0, [lr], #4
  4cd994:	e5ce1000 	strb	r1, [lr]
  4cd998:	e1a0200c 	mov	r2, ip
  4cd99c:	e1a01006 	mov	r1, r6
  4cd9a0:	e59403bc 	ldr	r0, [r4, #956]
  4cd9a4:	eb0460e9 	bl	5e5d50 <_ZN16AnimationManager9getFilterERK9CharacterRKNS_4ClipES5_>
  4cd9a8:	e1a05000 	mov	r5, r0
  4cd9ac:	e59403bc 	ldr	r0, [r4, #956]
  4cd9b0:	e59443e0 	ldr	r4, [r4, #992]
  4cd9b4:	eb0257d0 	bl	5638fc <_ZN9Character22getAnimationDataBaseIDEv>
  4cd9b8:	e1a02005 	mov	r2, r5
  4cd9bc:	e1a03006 	mov	r3, r6
  4cd9c0:	e3a0c000 	mov	ip, #0	; 0x0
  4cd9c4:	e58dc000 	str	ip, [sp]
  4cd9c8:	e1a01000 	mov	r1, r0
  4cd9cc:	e1a00004 	mov	r0, r4
  4cd9d0:	ebfff72f 	bl	4cb694 <_ZN12AnimatorTree12setAnimatorsEiiPN16AnimationManager4ClipES2_>
  4cd9d4:	e3a00001 	mov	r0, #1	; 0x1
  4cd9d8:	eaffffc2 	b	4cd8e8 <_ZN17CharacterAnimator15setSubAnimationERKN16AnimationManager4ClipEi+0xb0>
  4cd9dc:	e59003e0 	ldr	r0, [r0, #992]
  4cd9e0:	edd57a05 	flds	s15, [r5, #20]
  4cd9e4:	e3a01001 	mov	r1, #1	; 0x1
  4cd9e8:	ee173a90 	fmrs	r3, s15
  4cd9ec:	e584344c 	str	r3, [r4, #1100]
  4cd9f0:	e5952014 	ldr	r2, [r5, #20]
  4cd9f4:	ebfff5e2 	bl	4cb184 <_ZN12AnimatorTree16setAnimatorScaleEif>
  4cd9f8:	e3a00000 	mov	r0, #0	; 0x0
  4cd9fc:	eaffffb9 	b	4cd8e8 <_ZN17CharacterAnimator15setSubAnimationERKN16AnimationManager4ClipEi+0xb0>

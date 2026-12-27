/* _ZNK19CustomTexturePolicy22useOnlySmallSubstituteEPKN6glitch5video8ITextureE
 * CustomTexturePolicy::useOnlySmallSubstitute(glitch::video::ITexture const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31047
 * Address: 0x0046861c  Size: 0x118
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomTexturePolicy
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31047
 * Status: analysis listing
 */

0046861c <_ZNK19CustomTexturePolicy22useOnlySmallSubstituteEPKN6glitch5video8ITextureE>:
  46861c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  468620:	e1a0b001 	mov	fp, r1
  468624:	e59f80f4 	ldr	r8, [pc, #244]	; 468720 <_ZNK19CustomTexturePolicy22useOnlySmallSubstituteEPKN6glitch5video8ITextureE+0x104>
  468628:	e24dd00c 	sub	sp, sp, #12	; 0xc
  46862c:	e59f10f0 	ldr	r1, [pc, #240]	; 468724 <_ZNK19CustomTexturePolicy22useOnlySmallSubstituteEPKN6glitch5video8ITextureE+0x108>
  468630:	e3a07000 	mov	r7, #0	; 0x0
  468634:	e59f00ec 	ldr	r0, [pc, #236]	; 468728 <_ZNK19CustomTexturePolicy22useOnlySmallSubstituteEPKN6glitch5video8ITextureE+0x10c>
  468638:	e08f8008 	add	r8, pc, r8
  46863c:	e59f30e8 	ldr	r3, [pc, #232]	; 46872c <_ZNK19CustomTexturePolicy22useOnlySmallSubstituteEPKN6glitch5video8ITextureE+0x110>
  468640:	e58d1000 	str	r1, [sp]
  468644:	e58d0004 	str	r0, [sp, #4]
  468648:	e7981003 	ldr	r1, [r8, r3]
  46864c:	e7982000 	ldr	r2, [r8, r0]
  468650:	e59d0000 	ldr	r0, [sp]
  468654:	e5919000 	ldr	r9, [r1]
  468658:	e5827000 	str	r7, [r2]
  46865c:	e7983000 	ldr	r3, [r8, r0]
  468660:	e5837000 	str	r7, [r3]
  468664:	e59950f0 	ldr	r5, [r9, #240]
  468668:	e599a0f4 	ldr	sl, [r9, #244]
  46866c:	e59b600c 	ldr	r6, [fp, #12]
  468670:	e065a00a 	rsb	sl, r5, sl
  468674:	e1b0a1ca 	asrs	sl, sl, #3
  468678:	0a00001a 	beq	4686e8 <_ZNK19CustomTexturePolicy22useOnlySmallSubstituteEPKN6glitch5video8ITextureE+0xcc>
  46867c:	e1a04007 	mov	r4, r7
  468680:	e7953187 	ldr	r3, [r5, r7, lsl #3]
  468684:	e1a00006 	mov	r0, r6
  468688:	e2844001 	add	r4, r4, #1	; 0x1
  46868c:	e0857187 	add	r7, r5, r7, lsl #3
  468690:	e1a01003 	mov	r1, r3
  468694:	e513300c 	ldr	r3, [r3, #-12]
  468698:	e3530000 	cmp	r3, #0	; 0x0
  46869c:	0a00000e 	beq	4686dc <_ZNK19CustomTexturePolicy22useOnlySmallSubstituteEPKN6glitch5video8ITextureE+0xc0>
  4686a0:	ebfc2315 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  4686a4:	e3500000 	cmp	r0, #0	; 0x0
  4686a8:	0a00000b 	beq	4686dc <_ZNK19CustomTexturePolicy22useOnlySmallSubstituteEPKN6glitch5video8ITextureE+0xc0>
  4686ac:	e59d1000 	ldr	r1, [sp]
  4686b0:	e59d0004 	ldr	r0, [sp, #4]
  4686b4:	e7982001 	ldr	r2, [r8, r1]
  4686b8:	e7983000 	ldr	r3, [r8, r0]
  4686bc:	e5827000 	str	r7, [r2]
  4686c0:	e583b000 	str	fp, [r3]
  4686c4:	e5973004 	ldr	r3, [r7, #4]
  4686c8:	e3530000 	cmp	r3, #0	; 0x0
  4686cc:	1a00000e 	bne	46870c <_ZNK19CustomTexturePolicy22useOnlySmallSubstituteEPKN6glitch5video8ITextureE+0xf0>
  4686d0:	e3a00000 	mov	r0, #0	; 0x0
  4686d4:	e28dd00c 	add	sp, sp, #12	; 0xc
  4686d8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4686dc:	e154000a 	cmp	r4, sl
  4686e0:	e1a07004 	mov	r7, r4
  4686e4:	1affffe5 	bne	468680 <_ZNK19CustomTexturePolicy22useOnlySmallSubstituteEPKN6glitch5video8ITextureE+0x64>
  4686e8:	e59f1040 	ldr	r1, [pc, #64]	; 468730 <_ZNK19CustomTexturePolicy22useOnlySmallSubstituteEPKN6glitch5video8ITextureE+0x114>
  4686ec:	e1a00006 	mov	r0, r6
  4686f0:	e08f1001 	add	r1, pc, r1
  4686f4:	ebfc2300 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  4686f8:	e3500000 	cmp	r0, #0	; 0x0
  4686fc:	1afffff3 	bne	4686d0 <_ZNK19CustomTexturePolicy22useOnlySmallSubstituteEPKN6glitch5video8ITextureE+0xb4>
  468700:	e59930fc 	ldr	r3, [r9, #252]
  468704:	e3530000 	cmp	r3, #0	; 0x0
  468708:	0afffff0 	beq	4686d0 <_ZNK19CustomTexturePolicy22useOnlySmallSubstituteEPKN6glitch5video8ITextureE+0xb4>
  46870c:	e5db003b 	ldrb	r0, [fp, #59]
  468710:	e3500001 	cmp	r0, #1	; 0x1
  468714:	93a00000 	movls	r0, #0	; 0x0
  468718:	83a00001 	movhi	r0, #1	; 0x1
  46871c:	eaffffec 	b	4686d4 <_ZNK19CustomTexturePolicy22useOnlySmallSubstituteEPKN6glitch5video8ITextureE+0xb8>
  468720:	00a1ce6c 	.word	0x00a1ce6c
  468724:	00003690 	.word	0x00003690
  468728:	000042c0 	.word	0x000042c0
  46872c:	000019f8 	.word	0x000019f8
  468730:	008cf5c8 	.word	0x008cf5c8

/* _ZN11TimedValuesC1ERKS_
 * TimedValues::TimedValues(TimedValues const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29704
 * Address: 0x0050e6b0  Size: 0x210
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:TimedValues
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29704
 * Status: analysis listing
 */

0050e6b0 <_ZN11TimedValuesC1ERKS_>:
  50e6b0:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  50e6b4:	e1a05001 	mov	r5, r1
  50e6b8:	e5911000 	ldr	r1, [r1]
  50e6bc:	e1a04000 	mov	r4, r0
  50e6c0:	e3063db7 	movw	r3, #28087	; 0x6db7
  50e6c4:	e3a02000 	mov	r2, #0	; 0x0
  50e6c8:	e34b36db 	movt	r3, #46811	; 0xb6db
  50e6cc:	e5801000 	str	r1, [r0]
  50e6d0:	e1c500d8 	ldrd	r0, [r5, #8]
  50e6d4:	e1c400f8 	strd	r0, [r4, #8]
  50e6d8:	e5956014 	ldr	r6, [r5, #20]
  50e6dc:	e5951010 	ldr	r1, [r5, #16]
  50e6e0:	e5842018 	str	r2, [r4, #24]
  50e6e4:	e0616006 	rsb	r6, r1, r6
  50e6e8:	e5842010 	str	r2, [r4, #16]
  50e6ec:	e5842014 	str	r2, [r4, #20]
  50e6f0:	e1a06146 	asr	r6, r6, #2
  50e6f4:	e0060693 	mul	r6, r3, r6
  50e6f8:	e1560002 	cmp	r6, r2
  50e6fc:	01a00006 	moveq	r0, r6
  50e700:	0a000007 	beq	50e724 <_ZN11TimedValuesC1ERKS_+0x74>
  50e704:	e3093249 	movw	r3, #37449	; 0x9249
  50e708:	e3403924 	movt	r3, #2340	; 0x924
  50e70c:	e1560003 	cmp	r6, r3
  50e710:	8a000069 	bhi	50e8bc <_ZN11TimedValuesC1ERKS_+0x20c>
  50e714:	e1a03286 	lsl	r3, r6, #5
  50e718:	e0436106 	sub	r6, r3, r6, lsl #2
  50e71c:	e1a00006 	mov	r0, r6
  50e720:	ebf9f7cd 	bl	38c65c <_Znwj>
  50e724:	e5840010 	str	r0, [r4, #16]
  50e728:	e0806006 	add	r6, r0, r6
  50e72c:	e5840014 	str	r0, [r4, #20]
  50e730:	e5846018 	str	r6, [r4, #24]
  50e734:	e5956010 	ldr	r6, [r5, #16]
  50e738:	e595c014 	ldr	ip, [r5, #20]
  50e73c:	e156000c 	cmp	r6, ip
  50e740:	0a000020 	beq	50e7c8 <_ZN11TimedValuesC1ERKS_+0x118>
  50e744:	e1a02006 	mov	r2, r6
  50e748:	e1a03000 	mov	r3, r0
  50e74c:	e3530000 	cmp	r3, #0	; 0x0
  50e750:	0a00000d 	beq	50e78c <_ZN11TimedValuesC1ERKS_+0xdc>
  50e754:	e5d21000 	ldrb	r1, [r2]
  50e758:	e5c31000 	strb	r1, [r3]
  50e75c:	e5921004 	ldr	r1, [r2, #4]
  50e760:	e5831004 	str	r1, [r3, #4]
  50e764:	e5921008 	ldr	r1, [r2, #8]
  50e768:	e5831008 	str	r1, [r3, #8]
  50e76c:	e592100c 	ldr	r1, [r2, #12]
  50e770:	e583100c 	str	r1, [r3, #12]
  50e774:	edd27a04 	flds	s15, [r2, #16]
  50e778:	edc37a04 	fsts	s15, [r3, #16]
  50e77c:	edd27a05 	flds	s15, [r2, #20]
  50e780:	edc37a05 	fsts	s15, [r3, #20]
  50e784:	edd27a06 	flds	s15, [r2, #24]
  50e788:	edc37a06 	fsts	s15, [r3, #24]
  50e78c:	e282201c 	add	r2, r2, #28	; 0x1c
  50e790:	e283301c 	add	r3, r3, #28	; 0x1c
  50e794:	e15c0002 	cmp	ip, r2
  50e798:	1affffeb 	bne	50e74c <_ZN11TimedValuesC1ERKS_+0x9c>
  50e79c:	e286601c 	add	r6, r6, #28	; 0x1c
  50e7a0:	e3063db7 	movw	r3, #28087	; 0x6db7
  50e7a4:	e066c00c 	rsb	ip, r6, ip
  50e7a8:	e34336db 	movt	r3, #14043	; 0x36db
  50e7ac:	e1a0c12c 	lsr	ip, ip, #2
  50e7b0:	e0030c93 	mul	r3, r3, ip
  50e7b4:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  50e7b8:	e2833001 	add	r3, r3, #1	; 0x1
  50e7bc:	e1a02283 	lsl	r2, r3, #5
  50e7c0:	e0423103 	sub	r3, r2, r3, lsl #2
  50e7c4:	e0800003 	add	r0, r0, r3
  50e7c8:	e5840014 	str	r0, [r4, #20]
  50e7cc:	e2853024 	add	r3, r5, #36	; 0x24
  50e7d0:	e5d5201c 	ldrb	r2, [r5, #28]
  50e7d4:	e284b024 	add	fp, r4, #36	; 0x24
  50e7d8:	e285606c 	add	r6, r5, #108	; 0x6c
  50e7dc:	e284c06c 	add	ip, r4, #108	; 0x6c
  50e7e0:	e28570a4 	add	r7, r5, #164	; 0xa4
  50e7e4:	e28480a4 	add	r8, r4, #164	; 0xa4
  50e7e8:	e5c4201c 	strb	r2, [r4, #28]
  50e7ec:	e28590b8 	add	r9, r5, #184	; 0xb8
  50e7f0:	e5952020 	ldr	r2, [r5, #32]
  50e7f4:	e284a0b8 	add	sl, r4, #184	; 0xb8
  50e7f8:	e5842020 	str	r2, [r4, #32]
  50e7fc:	e893000f 	ldm	r3, {r0, r1, r2, r3}
  50e800:	e88b000f 	stm	fp, {r0, r1, r2, r3}
  50e804:	edd57a0d 	flds	s15, [r5, #52]
  50e808:	edc47a0d 	fsts	s15, [r4, #52]
  50e80c:	edd57a0e 	flds	s15, [r5, #56]
  50e810:	edc47a0e 	fsts	s15, [r4, #56]
  50e814:	edd57a0f 	flds	s15, [r5, #60]
  50e818:	edc47a0f 	fsts	s15, [r4, #60]
  50e81c:	edd57a10 	flds	s15, [r5, #64]
  50e820:	edc47a10 	fsts	s15, [r4, #64]
  50e824:	edd57a11 	flds	s15, [r5, #68]
  50e828:	edc47a11 	fsts	s15, [r4, #68]
  50e82c:	edd57a12 	flds	s15, [r5, #72]
  50e830:	edc47a12 	fsts	s15, [r4, #72]
  50e834:	edd57a13 	flds	s15, [r5, #76]
  50e838:	edc47a13 	fsts	s15, [r4, #76]
  50e83c:	edd57a14 	flds	s15, [r5, #80]
  50e840:	edc47a14 	fsts	s15, [r4, #80]
  50e844:	edd57a15 	flds	s15, [r5, #84]
  50e848:	edc47a15 	fsts	s15, [r4, #84]
  50e84c:	edd57a16 	flds	s15, [r5, #88]
  50e850:	edc47a16 	fsts	s15, [r4, #88]
  50e854:	edd57a17 	flds	s15, [r5, #92]
  50e858:	edc47a17 	fsts	s15, [r4, #92]
  50e85c:	edd57a18 	flds	s15, [r5, #96]
  50e860:	edc47a18 	fsts	s15, [r4, #96]
  50e864:	edd57a19 	flds	s15, [r5, #100]
  50e868:	edc47a19 	fsts	s15, [r4, #100]
  50e86c:	edd57a1a 	flds	s15, [r5, #104]
  50e870:	edc47a1a 	fsts	s15, [r4, #104]
  50e874:	e8b6000f 	ldm	r6!, {r0, r1, r2, r3}
  50e878:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  50e87c:	e8b6000f 	ldm	r6!, {r0, r1, r2, r3}
  50e880:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  50e884:	e8b6000f 	ldm	r6!, {r0, r1, r2, r3}
  50e888:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  50e88c:	e8960003 	ldm	r6, {r0, r1}
  50e890:	e88c0003 	stm	ip, {r0, r1}
  50e894:	e8b7000f 	ldm	r7!, {r0, r1, r2, r3}
  50e898:	e8a8000f 	stmia	r8!, {r0, r1, r2, r3}
  50e89c:	e5973000 	ldr	r3, [r7]
  50e8a0:	e5883000 	str	r3, [r8]
  50e8a4:	e8b9000f 	ldm	r9!, {r0, r1, r2, r3}
  50e8a8:	e8aa000f 	stmia	sl!, {r0, r1, r2, r3}
  50e8ac:	e8990007 	ldm	r9, {r0, r1, r2}
  50e8b0:	e88a0007 	stm	sl, {r0, r1, r2}
  50e8b4:	e1a00004 	mov	r0, r4
  50e8b8:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  50e8bc:	eb1ca97f 	bl	c38ec0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0xd84>

/* _ZN6CarBar6updateEd
 * CarBar::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 351
 * Address: 0x00428740  Size: 0x154
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CarBar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 351
 * Status: analysis listing
 */

00428740 <_ZN6CarBar6updateEd>:
  428740:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  428744:	ed2d8b02 	vstmdb	sp!, {d8}
  428748:	e1a07003 	mov	r7, r3
  42874c:	e59f313c 	ldr	r3, [pc, #316]	; 428890 <_ZN6CarBar6updateEd+0x150>
  428750:	e1a04000 	mov	r4, r0
  428754:	e1a06002 	mov	r6, r2
  428758:	e79f3003 	ldr	r3, [pc, r3]
  42875c:	e5935000 	ldr	r5, [r3]
  428760:	e3550000 	cmp	r5, #0	; 0x0
  428764:	0a000045 	beq	428880 <_ZN6CarBar6updateEd+0x140>
  428768:	e5953884 	ldr	r3, [r5, #2180]
  42876c:	e3530000 	cmp	r3, #0	; 0x0
  428770:	0a000007 	beq	428794 <_ZN6CarBar6updateEd+0x54>
  428774:	e30038b8 	movw	r3, #2232	; 0x8b8
  428778:	e3a00c01 	mov	r0, #256	; 0x100
  42877c:	e3a01000 	mov	r1, #0	; 0x0
  428780:	e18580d3 	ldrd	r8, [r5, r3]
  428784:	e0082000 	and	r2, r8, r0
  428788:	e0093001 	and	r3, r9, r1
  42878c:	e3520c01 	cmp	r2, #256	; 0x100
  428790:	0a000005 	beq	4287ac <_ZN6CarBar6updateEd+0x6c>
  428794:	e1a00004 	mov	r0, r4
  428798:	e1a02006 	mov	r2, r6
  42879c:	e1a03007 	mov	r3, r7
  4287a0:	ecbd8b02 	vldmia	sp!, {d8}
  4287a4:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  4287a8:	ea0006e9 	b	42a354 <_ZN5Gauge6updateEd>
  4287ac:	e3530000 	cmp	r3, #0	; 0x0
  4287b0:	1afffff7 	bne	428794 <_ZN6CarBar6updateEd+0x54>
  4287b4:	e5953000 	ldr	r3, [r5]
  4287b8:	e1a00005 	mov	r0, r5
  4287bc:	e1a0e00f 	mov	lr, pc
  4287c0:	e593f140 	ldr	pc, [r3, #320]
  4287c4:	e5903000 	ldr	r3, [r0]
  4287c8:	e1a0e00f 	mov	lr, pc
  4287cc:	e593f094 	ldr	pc, [r3, #148]
  4287d0:	e5953000 	ldr	r3, [r5]
  4287d4:	ee080a10 	fmsr	s16, r0
  4287d8:	e1a00005 	mov	r0, r5
  4287dc:	e1a0e00f 	mov	lr, pc
  4287e0:	e593f140 	ldr	pc, [r3, #320]
  4287e4:	eeb88ac8 	fsitos	s16, s16
  4287e8:	e5903000 	ldr	r3, [r0]
  4287ec:	e1a0e00f 	mov	lr, pc
  4287f0:	e593f090 	ldr	pc, [r3, #144]
  4287f4:	ee070a10 	fmsr	s14, r0
  4287f8:	eef87ac7 	fsitos	s15, s14
  4287fc:	ee886a27 	fdivs	s12, s16, s15
  428800:	ed9f7b20 	vldr	d7, [pc, #128]	; 428888 <_ZN6CarBar6updateEd+0x148>
  428804:	eeb76ac6 	fcvtds	d6, s12
  428808:	eeb46bc7 	fcmped	d6, d7
  42880c:	eef1fa10 	fmstat
  428810:	4a000015 	bmi	42886c <_ZN6CarBar6updateEd+0x12c>
  428814:	e5953000 	ldr	r3, [r5]
  428818:	e1a00005 	mov	r0, r5
  42881c:	e5948068 	ldr	r8, [r4, #104]
  428820:	e1a0e00f 	mov	lr, pc
  428824:	e593f140 	ldr	pc, [r3, #320]
  428828:	e5903000 	ldr	r3, [r0]
  42882c:	e1a0e00f 	mov	lr, pc
  428830:	e593f094 	ldr	pc, [r3, #148]
  428834:	e5953000 	ldr	r3, [r5]
  428838:	e1a0a000 	mov	sl, r0
  42883c:	e1a00005 	mov	r0, r5
  428840:	e1a0e00f 	mov	lr, pc
  428844:	e593f140 	ldr	pc, [r3, #320]
  428848:	e5903000 	ldr	r3, [r0]
  42884c:	e1a0e00f 	mov	lr, pc
  428850:	e593f090 	ldr	pc, [r3, #144]
  428854:	e1a01000 	mov	r1, r0
  428858:	e0000a98 	mul	r0, r8, sl
  42885c:	ebfd6333 	bl	381530 <__aeabi_idiv>
  428860:	e0600008 	rsb	r0, r0, r8
  428864:	e5840080 	str	r0, [r4, #128]
  428868:	eaffffc9 	b	428794 <_ZN6CarBar6updateEd+0x54>
  42886c:	e1a00004 	mov	r0, r4
  428870:	e3a010fa 	mov	r1, #250	; 0xfa
  428874:	e3e02000 	mvn	r2, #0	; 0x0
  428878:	eb0007e6 	bl	42a818 <_ZN5Gauge12triggerFlashEii>
  42887c:	eaffffe4 	b	428814 <_ZN6CarBar6updateEd+0xd4>
  428880:	ecbd8b02 	vldmia	sp!, {d8}
  428884:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  428888:	33333333 	.word	0x33333333
  42888c:	3fd33333 	.word	0x3fd33333
  428890:	00a60494 	.word	0x00a60494

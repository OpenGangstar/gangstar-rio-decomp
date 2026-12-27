/* _ZN12SlideControlC2EP7ASpriteiiNS_16SlideControlModeE
 * SlideControl::SlideControl(ASprite*, int, int, SlideControl::SlideControlMode)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3114
 * Address: 0x0043980c  Size: 0x2cc
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SlideControl
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3114
 * Status: analysis listing
 */

0043980c <_ZN12SlideControlC2EP7ASpriteiiNS_16SlideControlModeE>:
  43980c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  439810:	ed2d8b02 	vstmdb	sp!, {d8}
  439814:	e1a04000 	mov	r4, r0
  439818:	ed9f8aab 	flds	s16, [pc, #684]
  43981c:	e1a06003 	mov	r6, r3
  439820:	e59f52a8 	ldr	r5, [pc, #680]	; 439ad0 <_ZN12SlideControlC2EP7ASpriteiiNS_16SlideControlModeE+0x2c4>
  439824:	e3a03001 	mov	r3, #1	; 0x1
  439828:	e3a08000 	mov	r8, #0	; 0x0
  43982c:	ebffe276 	bl	43220c <_ZN10HudElementC2EP7ASpriteib>
  439830:	e59f329c 	ldr	r3, [pc, #668]	; 439ad4 <_ZN12SlideControlC2EP7ASpriteiiNS_16SlideControlModeE+0x2c8>
  439834:	e08f5005 	add	r5, pc, r5
  439838:	e5846094 	str	r6, [r4, #148]
  43983c:	e59d2028 	ldr	r2, [sp, #40]
  439840:	ed848a1f 	fsts	s16, [r4, #124]
  439844:	e7953003 	ldr	r3, [r5, r3]
  439848:	ed848a20 	fsts	s16, [r4, #128]
  43984c:	e5941030 	ldr	r1, [r4, #48]
  439850:	ed848a21 	fsts	s16, [r4, #132]
  439854:	e5842078 	str	r2, [r4, #120]
  439858:	ed848a22 	fsts	s16, [r4, #136]
  43985c:	e2832080 	add	r2, r3, #128	; 0x80
  439860:	ed848a23 	fsts	s16, [r4, #140]
  439864:	e584200c 	str	r2, [r4, #12]
  439868:	e2832008 	add	r2, r3, #8	; 0x8
  43986c:	e5c48090 	strb	r8, [r4, #144]
  439870:	e2833060 	add	r3, r3, #96	; 0x60
  439874:	e884000c 	stm	r4, {r2, r3}
  439878:	e5c48091 	strb	r8, [r4, #145]
  43987c:	e594002c 	ldr	r0, [r4, #44]
  439880:	eb06c65d 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  439884:	e1a03000 	mov	r3, r0
  439888:	e594002c 	ldr	r0, [r4, #44]
  43988c:	e5d31015 	ldrb	r1, [r3, #21]
  439890:	e5d33014 	ldrb	r3, [r3, #20]
  439894:	e1831401 	orr	r1, r3, r1, lsl #8
  439898:	e6bf1071 	sxth	r1, r1
  43989c:	eb06c65d 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  4398a0:	e1a06000 	mov	r6, r0
  4398a4:	e594002c 	ldr	r0, [r4, #44]
  4398a8:	e5d61001 	ldrb	r1, [r6, #1]
  4398ac:	e5d63000 	ldrb	r3, [r6]
  4398b0:	e1831401 	orr	r1, r3, r1, lsl #8
  4398b4:	eb06c65c 	bl	5eb22c <_ZNK7ASprite9GetModuleEi>
  4398b8:	e5941094 	ldr	r1, [r4, #148]
  4398bc:	e1a07000 	mov	r7, r0
  4398c0:	e594002c 	ldr	r0, [r4, #44]
  4398c4:	eb06c64c 	bl	5eb1fc <_ZNK7ASprite8GetFrameEi>
  4398c8:	e1a03000 	mov	r3, r0
  4398cc:	e594002c 	ldr	r0, [r4, #44]
  4398d0:	e5d31015 	ldrb	r1, [r3, #21]
  4398d4:	e5d33014 	ldrb	r3, [r3, #20]
  4398d8:	e1831401 	orr	r1, r3, r1, lsl #8
  4398dc:	e6bf1071 	sxth	r1, r1
  4398e0:	eb06c64c 	bl	5eb218 <_ZNK7ASprite10GetFModuleEi>
  4398e4:	ed848a21 	fsts	s16, [r4, #132]
  4398e8:	ed848a20 	fsts	s16, [r4, #128]
  4398ec:	e5d01001 	ldrb	r1, [r0, #1]
  4398f0:	e1a05000 	mov	r5, r0
  4398f4:	e5d03000 	ldrb	r3, [r0]
  4398f8:	e594002c 	ldr	r0, [r4, #44]
  4398fc:	e1831401 	orr	r1, r3, r1, lsl #8
  439900:	eb06c649 	bl	5eb22c <_ZNK7ASprite9GetModuleEi>
  439904:	e5d59005 	ldrb	r9, [r5, #5]
  439908:	e5d5a003 	ldrb	sl, [r5, #3]
  43990c:	e5d0c009 	ldrb	ip, [r0, #9]
  439910:	e5d02007 	ldrb	r2, [r0, #7]
  439914:	e5d01008 	ldrb	r1, [r0, #8]
  439918:	e5d03006 	ldrb	r3, [r0, #6]
  43991c:	e181140c 	orr	r1, r1, ip, lsl #8
  439920:	e5d5c004 	ldrb	ip, [r5, #4]
  439924:	e1833402 	orr	r3, r3, r2, lsl #8
  439928:	e5d52002 	ldrb	r2, [r5, #2]
  43992c:	e7ae30d3 	sbfx	r3, r3, #1, #15
  439930:	e7ae10d1 	sbfx	r1, r1, #1, #15
  439934:	e18cc409 	orr	ip, ip, r9, lsl #8
  439938:	e182240a 	orr	r2, r2, sl, lsl #8
  43993c:	e6b32072 	sxtah	r2, r3, r2
  439940:	e6b1c07c 	sxtah	ip, r1, ip
  439944:	ee072a90 	fmsr	s15, r2
  439948:	ee07ca10 	fmsr	s14, ip
  43994c:	eef87ae7 	fsitos	s15, s15
  439950:	e5943078 	ldr	r3, [r4, #120]
  439954:	e1530008 	cmp	r3, r8
  439958:	eeb87ac7 	fsitos	s14, s14
  43995c:	edc47a22 	fsts	s15, [r4, #136]
  439960:	ed847a23 	fsts	s14, [r4, #140]
  439964:	0a00002c 	beq	439a1c <_ZN12SlideControlC2EP7ASpriteiiNS_16SlideControlModeE+0x210>
  439968:	e5c48092 	strb	r8, [r4, #146]
  43996c:	e5d78007 	ldrb	r8, [r7, #7]
  439970:	e5d72006 	ldrb	r2, [r7, #6]
  439974:	e5d03007 	ldrb	r3, [r0, #7]
  439978:	e5d01006 	ldrb	r1, [r0, #6]
  43997c:	e1828408 	orr	r8, r2, r8, lsl #8
  439980:	e5d5a005 	ldrb	sl, [r5, #5]
  439984:	e5d62005 	ldrb	r2, [r6, #5]
  439988:	e1813403 	orr	r3, r1, r3, lsl #8
  43998c:	e5d6c004 	ldrb	ip, [r6, #4]
  439990:	e6bf8078 	sxth	r8, r8
  439994:	e5d51004 	ldrb	r1, [r5, #4]
  439998:	e6bf3073 	sxth	r3, r3
  43999c:	e18c2402 	orr	r2, ip, r2, lsl #8
  4399a0:	e0633008 	rsb	r3, r3, r8
  4399a4:	e181140a 	orr	r1, r1, sl, lsl #8
  4399a8:	e6bf2072 	sxth	r2, r2
  4399ac:	e1a030c3 	asr	r3, r3, #1
  4399b0:	e6bf1071 	sxth	r1, r1
  4399b4:	e0622001 	rsb	r2, r2, r1
  4399b8:	e0632002 	rsb	r2, r3, r2
  4399bc:	e5842070 	str	r2, [r4, #112]
  4399c0:	e5d6c005 	ldrb	ip, [r6, #5]
  4399c4:	e5d61004 	ldrb	r1, [r6, #4]
  4399c8:	e5d08009 	ldrb	r8, [r0, #9]
  4399cc:	e5d72009 	ldrb	r2, [r7, #9]
  4399d0:	e181c40c 	orr	ip, r1, ip, lsl #8
  4399d4:	e5d56005 	ldrb	r6, [r5, #5]
  4399d8:	e5d00008 	ldrb	r0, [r0, #8]
  4399dc:	e6bfc07c 	sxth	ip, ip
  4399e0:	e5d77008 	ldrb	r7, [r7, #8]
  4399e4:	e5d51004 	ldrb	r1, [r5, #4]
  4399e8:	e1800408 	orr	r0, r0, r8, lsl #8
  4399ec:	e1872402 	orr	r2, r7, r2, lsl #8
  4399f0:	e1811406 	orr	r1, r1, r6, lsl #8
  4399f4:	e6bc2072 	sxtah	r2, ip, r2
  4399f8:	e6bf0070 	sxth	r0, r0
  4399fc:	e0602002 	rsb	r2, r0, r2
  439a00:	e6bf1071 	sxth	r1, r1
  439a04:	e0612002 	rsb	r2, r1, r2
  439a08:	e0633002 	rsb	r3, r3, r2
  439a0c:	e5843074 	str	r3, [r4, #116]
  439a10:	e1a00004 	mov	r0, r4
  439a14:	ecbd8b02 	vldmia	sp!, {d8}
  439a18:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  439a1c:	e3a03001 	mov	r3, #1	; 0x1
  439a20:	e5c43092 	strb	r3, [r4, #146]
  439a24:	e5d78009 	ldrb	r8, [r7, #9]
  439a28:	e5d03009 	ldrb	r3, [r0, #9]
  439a2c:	e5d72008 	ldrb	r2, [r7, #8]
  439a30:	e5d01008 	ldrb	r1, [r0, #8]
  439a34:	e5d5a003 	ldrb	sl, [r5, #3]
  439a38:	e1828408 	orr	r8, r2, r8, lsl #8
  439a3c:	e5d62003 	ldrb	r2, [r6, #3]
  439a40:	e1813403 	orr	r3, r1, r3, lsl #8
  439a44:	e5d6c002 	ldrb	ip, [r6, #2]
  439a48:	e6bf8078 	sxth	r8, r8
  439a4c:	e5d51002 	ldrb	r1, [r5, #2]
  439a50:	e6bf3073 	sxth	r3, r3
  439a54:	e18c2402 	orr	r2, ip, r2, lsl #8
  439a58:	e0633008 	rsb	r3, r3, r8
  439a5c:	e181140a 	orr	r1, r1, sl, lsl #8
  439a60:	e6bf2072 	sxth	r2, r2
  439a64:	e1a030c3 	asr	r3, r3, #1
  439a68:	e6bf1071 	sxth	r1, r1
  439a6c:	e0622001 	rsb	r2, r2, r1
  439a70:	e0632002 	rsb	r2, r3, r2
  439a74:	e5842068 	str	r2, [r4, #104]
  439a78:	e5d6c003 	ldrb	ip, [r6, #3]
  439a7c:	e5d61002 	ldrb	r1, [r6, #2]
  439a80:	e5d58003 	ldrb	r8, [r5, #3]
  439a84:	e5d06007 	ldrb	r6, [r0, #7]
  439a88:	e181c40c 	orr	ip, r1, ip, lsl #8
  439a8c:	e5d5a002 	ldrb	sl, [r5, #2]
  439a90:	e5d72007 	ldrb	r2, [r7, #7]
  439a94:	e6bfc07c 	sxth	ip, ip
  439a98:	e5d01006 	ldrb	r1, [r0, #6]
  439a9c:	e18a0408 	orr	r0, sl, r8, lsl #8
  439aa0:	e5d75006 	ldrb	r5, [r7, #6]
  439aa4:	e1811406 	orr	r1, r1, r6, lsl #8
  439aa8:	e6bf0070 	sxth	r0, r0
  439aac:	e1852402 	orr	r2, r5, r2, lsl #8
  439ab0:	e6bc2072 	sxtah	r2, ip, r2
  439ab4:	e6bf1071 	sxth	r1, r1
  439ab8:	e0602002 	rsb	r2, r0, r2
  439abc:	e0612002 	rsb	r2, r1, r2
  439ac0:	e0633002 	rsb	r3, r3, r2
  439ac4:	e584306c 	str	r3, [r4, #108]
  439ac8:	eaffffd0 	b	439a10 <_ZN12SlideControlC2EP7ASpriteiiNS_16SlideControlModeE+0x204>
  439acc:	00000000 	.word	0x00000000
  439ad0:	00a4bc70 	.word	0x00a4bc70
  439ad4:	00000dc0 	.word	0x00000dc0

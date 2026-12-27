/* _ZN6MyMath26GetDirectionRotationMatrixENS_6Vect4DEf
 * MyMath::GetDirectionRotationMatrix(MyMath::Vect4D, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 747
 * Address: 0x0038d76c  Size: 0x208
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MyMath
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 747
 * Status: analysis listing
 */

0038d76c <_ZN6MyMath26GetDirectionRotationMatrixENS_6Vect4DEf>:
  38d76c:	e24dd010 	sub	sp, sp, #16	; 0x10
  38d770:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  38d774:	ed2d8b0a 	vstmdb	sp!, {d8-d12}
  38d778:	e24dd080 	sub	sp, sp, #128	; 0x80
  38d77c:	ed9d9a37 	flds	s18, [sp, #220]
  38d780:	eeb79ac9 	fcvtds	d9, s18
  38d784:	e28dc0cc 	add	ip, sp, #204	; 0xcc
  38d788:	e1a04000 	mov	r4, r0
  38d78c:	e28d6030 	add	r6, sp, #48	; 0x30
  38d790:	e88c000e 	stm	ip, {r1, r2, r3}
  38d794:	eddd8a33 	flds	s17, [sp, #204]
  38d798:	e28d5060 	add	r5, sp, #96	; 0x60
  38d79c:	e28d7020 	add	r7, sp, #32	; 0x20
  38d7a0:	e28d8050 	add	r8, sp, #80	; 0x50
  38d7a4:	e28da010 	add	sl, sp, #16	; 0x10
  38d7a8:	e28d9040 	add	r9, sp, #64	; 0x40
  38d7ac:	ec510b19 	vmov	r0, r1, d9
  38d7b0:	ebff8c25 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  38d7b4:	ed9dba34 	flds	s22, [sp, #208]
  38d7b8:	ee287a8b 	fmuls	s14, s17, s22
  38d7bc:	ed9d8a35 	flds	s16, [sp, #212]
  38d7c0:	eeb77ac7 	fcvtds	d7, s14
  38d7c4:	ec410b1c 	vmov	d12, r0, r1
  38d7c8:	ec510b19 	vmov	r0, r1, d9
  38d7cc:	eeb79b00 	fconstd	d9, #112
  38d7d0:	ee399b4c 	fsubd	d9, d9, d12
  38d7d4:	ee29ab07 	fmuld	d10, d9, d7
  38d7d8:	ebff8bc7 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  38d7dc:	eddf7a63 	flds	s15, [pc, #396]
  38d7e0:	edcd7a1f 	fsts	s15, [sp, #124]
  38d7e4:	edcd7a1b 	fsts	s15, [sp, #108]
  38d7e8:	edcd7a12 	fsts	s15, [sp, #72]
  38d7ec:	edcd7a17 	fsts	s15, [sp, #92]
  38d7f0:	edcd7a10 	fsts	s15, [sp, #64]
  38d7f4:	edcd7a11 	fsts	s15, [sp, #68]
  38d7f8:	e28d3070 	add	r3, sp, #112	; 0x70
  38d7fc:	e1a0c00d 	mov	ip, sp
  38d800:	ee280aa8 	fmuls	s0, s17, s17
  38d804:	ee2b5a08 	fmuls	s10, s22, s16
  38d808:	ec410b16 	vmov	d6, r0, r1
  38d80c:	ee284a88 	fmuls	s8, s17, s16
  38d810:	eeb70ac0 	fcvtds	d0, s0
  38d814:	eeb73ac8 	fcvtds	d3, s16
  38d818:	ee281a08 	fmuls	s2, s16, s16
  38d81c:	eeb77ae8 	fcvtds	d7, s17
  38d820:	eeb08b4c 	fcpyd	d8, d12
  38d824:	ee008b09 	fmacd	d8, d0, d9
  38d828:	eeb74ac4 	fcvtds	d4, s8
  38d82c:	eeb7bacb 	fcvtds	d11, s22
  38d830:	eeb75ac5 	fcvtds	d5, s10
  38d834:	eeb71ac1 	fcvtds	d1, s2
  38d838:	ee295b05 	fmuld	d5, d9, d5
  38d83c:	ee232b06 	fmuld	d2, d3, d6
  38d840:	ee267b07 	fmuld	d7, d6, d7
  38d844:	ee293b04 	fmuld	d3, d9, d4
  38d848:	ee264b0b 	fmuld	d4, d6, d11
  38d84c:	ee09cb01 	fmacd	d12, d9, d1
  38d850:	eeb00b48 	fcpyd	d0, d8
  38d854:	ee356b47 	fsubd	d6, d5, d7
  38d858:	ee3a8b42 	fsubd	d8, d10, d2
  38d85c:	ee331b04 	faddd	d1, d3, d4
  38d860:	ee357b07 	faddd	d7, d5, d7
  38d864:	eef75bc0 	fcvtsd	s11, d0
  38d868:	ee3a2b02 	faddd	d2, d10, d2
  38d86c:	edcd5a1c 	fsts	s11, [sp, #112]
  38d870:	eef76bc6 	fcvtsd	s13, d6
  38d874:	ee334b44 	fsubd	d4, d3, d4
  38d878:	edcd6a1a 	fsts	s13, [sp, #104]
  38d87c:	eeb75bc8 	fcvtsd	s10, d8
  38d880:	eef75bc1 	fcvtsd	s11, d1
  38d884:	ed8d5a1d 	fsts	s10, [sp, #116]
  38d888:	eeb7cbcc 	fcvtsd	s24, d12
  38d88c:	edcd5a1e 	fsts	s11, [sp, #120]
  38d890:	e893000f 	ldm	r3, {r0, r1, r2, r3}
  38d894:	e886000f 	stm	r6, {r0, r1, r2, r3}
  38d898:	eeb72bc2 	fcvtsd	s4, d2
  38d89c:	ed8dca19 	fsts	s24, [sp, #100]
  38d8a0:	ed8dca16 	fsts	s24, [sp, #88]
  38d8a4:	eef76a00 	fconsts	s13, #112
  38d8a8:	ed8d2a18 	fsts	s4, [sp, #96]
  38d8ac:	e895000f 	ldm	r5, {r0, r1, r2, r3}
  38d8b0:	eeb77bc7 	fcvtsd	s14, d7
  38d8b4:	edcd6a13 	fsts	s13, [sp, #76]
  38d8b8:	eeb74bc4 	fcvtsd	s8, d4
  38d8bc:	ed8d4a14 	fsts	s8, [sp, #80]
  38d8c0:	ed8d7a15 	fsts	s14, [sp, #84]
  38d8c4:	e887000f 	stm	r7, {r0, r1, r2, r3}
  38d8c8:	eddd7a0c 	flds	s15, [sp, #48]
  38d8cc:	edc47a00 	fsts	s15, [r4]
  38d8d0:	e898000f 	ldm	r8, {r0, r1, r2, r3}
  38d8d4:	eddd7a08 	flds	s15, [sp, #32]
  38d8d8:	edc47a04 	fsts	s15, [r4, #16]
  38d8dc:	eddd7a0d 	flds	s15, [sp, #52]
  38d8e0:	edc47a01 	fsts	s15, [r4, #4]
  38d8e4:	eddd7a09 	flds	s15, [sp, #36]
  38d8e8:	edc47a05 	fsts	s15, [r4, #20]
  38d8ec:	e88a000f 	stm	sl, {r0, r1, r2, r3}
  38d8f0:	eddd7a04 	flds	s15, [sp, #16]
  38d8f4:	edc47a08 	fsts	s15, [r4, #32]
  38d8f8:	e899000f 	ldm	r9, {r0, r1, r2, r3}
  38d8fc:	eddd7a05 	flds	s15, [sp, #20]
  38d900:	edc47a09 	fsts	s15, [r4, #36]
  38d904:	e88c000f 	stm	ip, {r0, r1, r2, r3}
  38d908:	eddd7a00 	flds	s15, [sp]
  38d90c:	edc47a0c 	fsts	s15, [r4, #48]
  38d910:	eddd7a01 	flds	s15, [sp, #4]
  38d914:	edc47a0d 	fsts	s15, [r4, #52]
  38d918:	e1a00004 	mov	r0, r4
  38d91c:	eddd7a0e 	flds	s15, [sp, #56]
  38d920:	edc47a02 	fsts	s15, [r4, #8]
  38d924:	eddd7a0a 	flds	s15, [sp, #40]
  38d928:	edc47a06 	fsts	s15, [r4, #24]
  38d92c:	eddd7a06 	flds	s15, [sp, #24]
  38d930:	edc47a0a 	fsts	s15, [r4, #40]
  38d934:	eddd7a02 	flds	s15, [sp, #8]
  38d938:	edc47a0e 	fsts	s15, [r4, #56]
  38d93c:	eddd7a0f 	flds	s15, [sp, #60]
  38d940:	edc47a03 	fsts	s15, [r4, #12]
  38d944:	eddd7a0b 	flds	s15, [sp, #44]
  38d948:	edc47a07 	fsts	s15, [r4, #28]
  38d94c:	eddd7a07 	flds	s15, [sp, #28]
  38d950:	edc47a0b 	fsts	s15, [r4, #44]
  38d954:	eddd7a03 	flds	s15, [sp, #12]
  38d958:	edc47a0f 	fsts	s15, [r4, #60]
  38d95c:	e28dd080 	add	sp, sp, #128	; 0x80
  38d960:	ecbd8b0a 	vldmia	sp!, {d8-d12}
  38d964:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  38d968:	e28dd010 	add	sp, sp, #16	; 0x10
  38d96c:	e12fff1e 	bx	lr
  38d970:	00000000 	.word	0x00000000

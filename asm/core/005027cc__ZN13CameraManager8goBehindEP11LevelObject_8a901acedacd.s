/* _ZN13CameraManager8goBehindEP11LevelObject
 * CameraManager::goBehind(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11330
 * Address: 0x005027cc  Size: 0x140
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager; source candidate from embedded path
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Alias symbol indices: 11330
 * Status: analysis listing
 */

005027cc <_ZN13CameraManager8goBehindEP11LevelObject>:
  5027cc:	e92d4070 	push	{r4, r5, r6, lr}
  5027d0:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  5027d4:	e590300c 	ldr	r3, [r0, #12]
  5027d8:	eddf9a49 	flds	s19, [pc, #292]
  5027dc:	e1a04000 	mov	r4, r0
  5027e0:	e24dd018 	sub	sp, sp, #24	; 0x18
  5027e4:	e1a00003 	mov	r0, r3
  5027e8:	e1a06001 	mov	r6, r1
  5027ec:	e5933000 	ldr	r3, [r3]
  5027f0:	e3a05001 	mov	r5, #1	; 0x1
  5027f4:	e1a0e00f 	mov	lr, pc
  5027f8:	e593f008 	ldr	pc, [r3, #8]
  5027fc:	e594200c 	ldr	r2, [r4, #12]
  502800:	ed9faa40 	flds	s20, [pc, #256]
  502804:	e1a01002 	mov	r1, r2
  502808:	e1a03000 	mov	r3, r0
  50280c:	e28d000c 	add	r0, sp, #12	; 0xc
  502810:	ed939a02 	flds	s18, [r3, #8]
  502814:	ed938a00 	flds	s16, [r3]
  502818:	edd38a01 	flds	s17, [r3, #4]
  50281c:	e5923000 	ldr	r3, [r2]
  502820:	e1a0e00f 	mov	lr, pc
  502824:	e593f00c 	ldr	pc, [r3, #12]
  502828:	e1a01006 	mov	r1, r6
  50282c:	e594000c 	ldr	r0, [r4, #12]
  502830:	eb000e88 	bl	506258 <_ZN12FollowCamera8goBehindEP11LevelObject>
  502834:	e594300c 	ldr	r3, [r4, #12]
  502838:	e1a00003 	mov	r0, r3
  50283c:	e5933000 	ldr	r3, [r3]
  502840:	e1a0e00f 	mov	lr, pc
  502844:	e593f008 	ldr	pc, [r3, #8]
  502848:	e594300c 	ldr	r3, [r4, #12]
  50284c:	e1a01003 	mov	r1, r3
  502850:	edd07a02 	flds	s15, [r0, #8]
  502854:	edd06a00 	flds	s13, [r0]
  502858:	ed907a01 	flds	s14, [r0, #4]
  50285c:	edc47a13 	fsts	s15, [r4, #76]
  502860:	ed848a14 	fsts	s16, [r4, #80]
  502864:	edc48a15 	fsts	s17, [r4, #84]
  502868:	ed849a16 	fsts	s18, [r4, #88]
  50286c:	edc46a11 	fsts	s13, [r4, #68]
  502870:	ed847a12 	fsts	s14, [r4, #72]
  502874:	ed848a0e 	fsts	s16, [r4, #56]
  502878:	edc48a0f 	fsts	s17, [r4, #60]
  50287c:	ed849a10 	fsts	s18, [r4, #64]
  502880:	edc49a17 	fsts	s19, [r4, #92]
  502884:	e5845060 	str	r5, [r4, #96]
  502888:	ed84aa1a 	fsts	s20, [r4, #104]
  50288c:	e5c45064 	strb	r5, [r4, #100]
  502890:	e1a0000d 	mov	r0, sp
  502894:	e5933000 	ldr	r3, [r3]
  502898:	ed9d8a03 	flds	s16, [sp, #12]
  50289c:	eddd8a04 	flds	s17, [sp, #16]
  5028a0:	ed9d9a05 	flds	s18, [sp, #20]
  5028a4:	e1a0e00f 	mov	lr, pc
  5028a8:	e593f00c 	ldr	pc, [r3, #12]
  5028ac:	ed848a21 	fsts	s16, [r4, #132]
  5028b0:	edc48a22 	fsts	s17, [r4, #136]
  5028b4:	ed849a23 	fsts	s18, [r4, #140]
  5028b8:	edc49a24 	fsts	s19, [r4, #144]
  5028bc:	ed84aa27 	fsts	s20, [r4, #156]
  5028c0:	e5c45035 	strb	r5, [r4, #53]
  5028c4:	ed848a1b 	fsts	s16, [r4, #108]
  5028c8:	edc48a1c 	fsts	s17, [r4, #112]
  5028cc:	ed849a1d 	fsts	s18, [r4, #116]
  5028d0:	e5845094 	str	r5, [r4, #148]
  5028d4:	e5c45098 	strb	r5, [r4, #152]
  5028d8:	e3a03000 	mov	r3, #0	; 0x0
  5028dc:	e5c43036 	strb	r3, [r4, #54]
  5028e0:	eddd7a00 	flds	s15, [sp]
  5028e4:	edc47a1e 	fsts	s15, [r4, #120]
  5028e8:	eddd7a01 	flds	s15, [sp, #4]
  5028ec:	edc47a1f 	fsts	s15, [r4, #124]
  5028f0:	eddd7a02 	flds	s15, [sp, #8]
  5028f4:	edc47a20 	fsts	s15, [r4, #128]
  5028f8:	e28dd018 	add	sp, sp, #24	; 0x18
  5028fc:	ecbd8b06 	vldmia	sp!, {d8-d10}
  502900:	e8bd8070 	pop	{r4, r5, r6, pc}
  502904:	00000000 	.word	0x00000000
  502908:	3e99999a 	.word	0x3e99999a

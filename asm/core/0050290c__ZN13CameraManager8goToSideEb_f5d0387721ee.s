/* _ZN13CameraManager8goToSideEb
 * CameraManager::goToSide(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33583
 * Address: 0x0050290c  Size: 0x160
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager; source candidate from embedded path
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Alias symbol indices: 33583
 * Status: analysis listing
 */

0050290c <_ZN13CameraManager8goToSideEb>:
  50290c:	e92d4070 	push	{r4, r5, r6, lr}
  502910:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  502914:	e590301c 	ldr	r3, [r0, #28]
  502918:	eddf9a51 	flds	s19, [pc, #324]
  50291c:	e1a04000 	mov	r4, r0
  502920:	e24dd018 	sub	sp, sp, #24	; 0x18
  502924:	e1a00003 	mov	r0, r3
  502928:	e1a06001 	mov	r6, r1
  50292c:	e5933000 	ldr	r3, [r3]
  502930:	e3a05001 	mov	r5, #1	; 0x1
  502934:	e1a0e00f 	mov	lr, pc
  502938:	e593f008 	ldr	pc, [r3, #8]
  50293c:	e594201c 	ldr	r2, [r4, #28]
  502940:	ed9faa48 	flds	s20, [pc, #288]
  502944:	e1a01002 	mov	r1, r2
  502948:	e1a03000 	mov	r3, r0
  50294c:	e28d000c 	add	r0, sp, #12	; 0xc
  502950:	ed939a02 	flds	s18, [r3, #8]
  502954:	ed938a00 	flds	s16, [r3]
  502958:	edd38a01 	flds	s17, [r3, #4]
  50295c:	e5923000 	ldr	r3, [r2]
  502960:	e1a0e00f 	mov	lr, pc
  502964:	e593f00c 	ldr	pc, [r3, #12]
  502968:	e594301c 	ldr	r3, [r4, #28]
  50296c:	e1a01006 	mov	r1, r6
  502970:	e1a00003 	mov	r0, r3
  502974:	e5933000 	ldr	r3, [r3]
  502978:	e1a0e00f 	mov	lr, pc
  50297c:	e593f038 	ldr	pc, [r3, #56]
  502980:	e594301c 	ldr	r3, [r4, #28]
  502984:	e1a00003 	mov	r0, r3
  502988:	e5933000 	ldr	r3, [r3]
  50298c:	e1a0e00f 	mov	lr, pc
  502990:	e593f008 	ldr	pc, [r3, #8]
  502994:	e594301c 	ldr	r3, [r4, #28]
  502998:	e1a01003 	mov	r1, r3
  50299c:	edd07a02 	flds	s15, [r0, #8]
  5029a0:	edd06a00 	flds	s13, [r0]
  5029a4:	ed907a01 	flds	s14, [r0, #4]
  5029a8:	edc47a13 	fsts	s15, [r4, #76]
  5029ac:	ed848a14 	fsts	s16, [r4, #80]
  5029b0:	edc48a15 	fsts	s17, [r4, #84]
  5029b4:	ed849a16 	fsts	s18, [r4, #88]
  5029b8:	edc46a11 	fsts	s13, [r4, #68]
  5029bc:	ed847a12 	fsts	s14, [r4, #72]
  5029c0:	ed848a0e 	fsts	s16, [r4, #56]
  5029c4:	edc48a0f 	fsts	s17, [r4, #60]
  5029c8:	ed849a10 	fsts	s18, [r4, #64]
  5029cc:	edc49a17 	fsts	s19, [r4, #92]
  5029d0:	e5845060 	str	r5, [r4, #96]
  5029d4:	ed84aa1a 	fsts	s20, [r4, #104]
  5029d8:	e5c45064 	strb	r5, [r4, #100]
  5029dc:	e1a0000d 	mov	r0, sp
  5029e0:	e5933000 	ldr	r3, [r3]
  5029e4:	ed9d8a03 	flds	s16, [sp, #12]
  5029e8:	eddd8a04 	flds	s17, [sp, #16]
  5029ec:	ed9d9a05 	flds	s18, [sp, #20]
  5029f0:	e1a0e00f 	mov	lr, pc
  5029f4:	e593f00c 	ldr	pc, [r3, #12]
  5029f8:	ed848a21 	fsts	s16, [r4, #132]
  5029fc:	edc48a22 	fsts	s17, [r4, #136]
  502a00:	ed849a23 	fsts	s18, [r4, #140]
  502a04:	edc49a24 	fsts	s19, [r4, #144]
  502a08:	ed84aa27 	fsts	s20, [r4, #156]
  502a0c:	e5c45098 	strb	r5, [r4, #152]
  502a10:	ed848a1b 	fsts	s16, [r4, #108]
  502a14:	edc48a1c 	fsts	s17, [r4, #112]
  502a18:	ed849a1d 	fsts	s18, [r4, #116]
  502a1c:	e5845094 	str	r5, [r4, #148]
  502a20:	e594301c 	ldr	r3, [r4, #28]
  502a24:	e3a02000 	mov	r2, #0	; 0x0
  502a28:	e5c42036 	strb	r2, [r4, #54]
  502a2c:	e5c42035 	strb	r2, [r4, #53]
  502a30:	e1a00003 	mov	r0, r3
  502a34:	eddd7a00 	flds	s15, [sp]
  502a38:	edc47a1e 	fsts	s15, [r4, #120]
  502a3c:	eddd7a01 	flds	s15, [sp, #4]
  502a40:	edc47a1f 	fsts	s15, [r4, #124]
  502a44:	eddd7a02 	flds	s15, [sp, #8]
  502a48:	edc47a20 	fsts	s15, [r4, #128]
  502a4c:	e5933000 	ldr	r3, [r3]
  502a50:	e1a0e00f 	mov	lr, pc
  502a54:	e593f01c 	ldr	pc, [r3, #28]
  502a58:	e28dd018 	add	sp, sp, #24	; 0x18
  502a5c:	ecbd8b06 	vldmia	sp!, {d8-d10}
  502a60:	e8bd8070 	pop	{r4, r5, r6, pc}
  502a64:	00000000 	.word	0x00000000
  502a68:	3e99999a 	.word	0x3e99999a

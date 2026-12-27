/* _ZN10Helicopter12CreateWheelsEP13Box2DUserInfo
 * Helicopter::CreateWheels(Box2DUserInfo*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22258
 * Address: 0x004e66f8  Size: 0x1a0
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 22258
 * Status: analysis listing
 */

004e66f8 <_ZN10Helicopter12CreateWheelsEP13Box2DUserInfo>:
  4e66f8:	e92d4070 	push	{r4, r5, r6, lr}
  4e66fc:	ed2d8b02 	vstmdb	sp!, {d8}
  4e6700:	e59052e0 	ldr	r5, [r0, #736]
  4e6704:	e1a04000 	mov	r4, r0
  4e6708:	e5953050 	ldr	r3, [r5, #80]
  4e670c:	e3530000 	cmp	r3, #0	; 0x0
  4e6710:	0a00005d 	beq	4e688c <_ZN10Helicopter12CreateWheelsEP13Box2DUserInfo+0x194>
  4e6714:	e5953000 	ldr	r3, [r5]
  4e6718:	ed9f8a5d 	flds	s16, [pc, #372]
  4e671c:	e1a00003 	mov	r0, r3
  4e6720:	e5933000 	ldr	r3, [r3]
  4e6724:	e1a0e00f 	mov	lr, pc
  4e6728:	e593f0a4 	ldr	pc, [r3, #164]
  4e672c:	edd06a02 	flds	s13, [r0, #8]
  4e6730:	ed907a00 	flds	s14, [r0]
  4e6734:	edd07a01 	flds	s15, [r0, #4]
  4e6738:	edc56a08 	fsts	s13, [r5, #32]
  4e673c:	ed857a06 	fsts	s14, [r5, #24]
  4e6740:	edc57a07 	fsts	s15, [r5, #28]
  4e6744:	e59432e0 	ldr	r3, [r4, #736]
  4e6748:	ed838a08 	fsts	s16, [r3, #32]
  4e674c:	e59432e0 	ldr	r3, [r4, #736]
  4e6750:	e2835050 	add	r5, r3, #80	; 0x50
  4e6754:	e5933050 	ldr	r3, [r3, #80]
  4e6758:	e1a00003 	mov	r0, r3
  4e675c:	e5933000 	ldr	r3, [r3]
  4e6760:	e1a0e00f 	mov	lr, pc
  4e6764:	e593f0a4 	ldr	pc, [r3, #164]
  4e6768:	edd06a02 	flds	s13, [r0, #8]
  4e676c:	ed907a00 	flds	s14, [r0]
  4e6770:	edd07a01 	flds	s15, [r0, #4]
  4e6774:	edc56a08 	fsts	s13, [r5, #32]
  4e6778:	ed857a06 	fsts	s14, [r5, #24]
  4e677c:	edc57a07 	fsts	s15, [r5, #28]
  4e6780:	e59432e0 	ldr	r3, [r4, #736]
  4e6784:	ed838a1c 	fsts	s16, [r3, #112]
  4e6788:	e59432e0 	ldr	r3, [r4, #736]
  4e678c:	e28350a0 	add	r5, r3, #160	; 0xa0
  4e6790:	e59330a0 	ldr	r3, [r3, #160]
  4e6794:	e1a00003 	mov	r0, r3
  4e6798:	e5933000 	ldr	r3, [r3]
  4e679c:	e1a0e00f 	mov	lr, pc
  4e67a0:	e593f0a4 	ldr	pc, [r3, #164]
  4e67a4:	edd06a02 	flds	s13, [r0, #8]
  4e67a8:	ed907a00 	flds	s14, [r0]
  4e67ac:	edd07a01 	flds	s15, [r0, #4]
  4e67b0:	edc56a08 	fsts	s13, [r5, #32]
  4e67b4:	ed857a06 	fsts	s14, [r5, #24]
  4e67b8:	edc57a07 	fsts	s15, [r5, #28]
  4e67bc:	e59432e0 	ldr	r3, [r4, #736]
  4e67c0:	ed838a30 	fsts	s16, [r3, #192]
  4e67c4:	e59432e0 	ldr	r3, [r4, #736]
  4e67c8:	e28350f0 	add	r5, r3, #240	; 0xf0
  4e67cc:	e59330f0 	ldr	r3, [r3, #240]
  4e67d0:	e1a00003 	mov	r0, r3
  4e67d4:	e5933000 	ldr	r3, [r3]
  4e67d8:	e1a0e00f 	mov	lr, pc
  4e67dc:	e593f0a4 	ldr	pc, [r3, #164]
  4e67e0:	eeb71a00 	fconsts	s2, #112
  4e67e4:	edd06a02 	flds	s13, [r0, #8]
  4e67e8:	ed907a00 	flds	s14, [r0]
  4e67ec:	edd07a01 	flds	s15, [r0, #4]
  4e67f0:	edc56a08 	fsts	s13, [r5, #32]
  4e67f4:	ed857a06 	fsts	s14, [r5, #24]
  4e67f8:	edc57a07 	fsts	s15, [r5, #28]
  4e67fc:	e59432e0 	ldr	r3, [r4, #736]
  4e6800:	ed838a44 	fsts	s16, [r3, #272]
  4e6804:	edd47ab7 	flds	s15, [r4, #732]
  4e6808:	eef87ae7 	fsitos	s15, s15
  4e680c:	e59432e0 	ldr	r3, [r4, #736]
  4e6810:	edd31a06 	flds	s3, [r3, #24]
  4e6814:	ed932a07 	flds	s4, [r3, #28]
  4e6818:	edd32a08 	flds	s5, [r3, #32]
  4e681c:	e2832050 	add	r2, r3, #80	; 0x50
  4e6820:	ed926a08 	flds	s12, [r2, #32]
  4e6824:	ed927a06 	flds	s14, [r2, #24]
  4e6828:	edd26a07 	flds	s13, [r2, #28]
  4e682c:	e28320a0 	add	r2, r3, #160	; 0xa0
  4e6830:	ed924a08 	flds	s8, [r2, #32]
  4e6834:	ed923a06 	flds	s6, [r2, #24]
  4e6838:	edd23a07 	flds	s7, [r2, #28]
  4e683c:	eec17a27 	fdivs	s15, s2, s15
  4e6840:	e28330f0 	add	r3, r3, #240	; 0xf0
  4e6844:	edd35a08 	flds	s11, [r3, #32]
  4e6848:	edd34a06 	flds	s9, [r3, #24]
  4e684c:	ed935a07 	flds	s10, [r3, #28]
  4e6850:	ee317a87 	fadds	s14, s3, s14
  4e6854:	ee726a26 	fadds	s13, s4, s13
  4e6858:	ee326a86 	fadds	s12, s5, s12
  4e685c:	ee377a03 	fadds	s14, s14, s6
  4e6860:	ee766aa3 	fadds	s13, s13, s7
  4e6864:	ee366a04 	fadds	s12, s12, s8
  4e6868:	ee377a24 	fadds	s14, s14, s9
  4e686c:	ee766a85 	fadds	s13, s13, s10
  4e6870:	ee366a25 	fadds	s12, s12, s11
  4e6874:	ee277a27 	fmuls	s14, s14, s15
  4e6878:	ee266a27 	fmuls	s12, s12, s15
  4e687c:	ed847a5e 	fsts	s14, [r4, #376]
  4e6880:	ee667aa7 	fmuls	s15, s13, s15
  4e6884:	ed846a60 	fsts	s12, [r4, #384]
  4e6888:	edc47a5f 	fsts	s15, [r4, #380]
  4e688c:	ecbd8b02 	vldmia	sp!, {d8}
  4e6890:	e8bd8070 	pop	{r4, r5, r6, pc}
  4e6894:	00000000 	.word	0x00000000

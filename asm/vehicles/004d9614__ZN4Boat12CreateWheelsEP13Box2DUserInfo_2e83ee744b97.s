/* _ZN4Boat12CreateWheelsEP13Box2DUserInfo
 * Boat::CreateWheels(Box2DUserInfo*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7671
 * Address: 0x004d9614  Size: 0x108
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 7671
 * Status: analysis listing
 */

004d9614 <_ZN4Boat12CreateWheelsEP13Box2DUserInfo>:
  4d9614:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4d9618:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4d961c:	e59042e0 	ldr	r4, [r0, #736]
  4d9620:	e1a05000 	mov	r5, r0
  4d9624:	e5943000 	ldr	r3, [r4]
  4d9628:	e3530000 	cmp	r3, #0	; 0x0
  4d962c:	0a000036 	beq	4d970c <_ZN4Boat12CreateWheelsEP13Box2DUserInfo+0xf8>
  4d9630:	e1a00003 	mov	r0, r3
  4d9634:	e5933000 	ldr	r3, [r3]
  4d9638:	e1a0e00f 	mov	lr, pc
  4d963c:	e593f0a4 	ldr	pc, [r3, #164]
  4d9640:	eeb38a0e 	fconsts	s16, #62
  4d9644:	e2846050 	add	r6, r4, #80	; 0x50
  4d9648:	eddf8a31 	flds	s17, [pc, #196]
  4d964c:	ed9f9a31 	flds	s18, [pc, #196]
  4d9650:	e28480a0 	add	r8, r4, #160	; 0xa0
  4d9654:	e28470f0 	add	r7, r4, #240	; 0xf0
  4d9658:	edd07a01 	flds	s15, [r0, #4]
  4d965c:	edc48a06 	fsts	s17, [r4, #24]
  4d9660:	edc47a07 	fsts	s15, [r4, #28]
  4d9664:	ed848a08 	fsts	s16, [r4, #32]
  4d9668:	edc67a07 	fsts	s15, [r6, #28]
  4d966c:	ed868a08 	fsts	s16, [r6, #32]
  4d9670:	ed869a06 	fsts	s18, [r6, #24]
  4d9674:	e59532e0 	ldr	r3, [r5, #736]
  4d9678:	e59330a0 	ldr	r3, [r3, #160]
  4d967c:	e1a00003 	mov	r0, r3
  4d9680:	e5933000 	ldr	r3, [r3]
  4d9684:	e1a0e00f 	mov	lr, pc
  4d9688:	e593f0a4 	ldr	pc, [r3, #164]
  4d968c:	eeb74a00 	fconsts	s8, #112
  4d9690:	edd07a01 	flds	s15, [r0, #4]
  4d9694:	ed888a08 	fsts	s16, [r8, #32]
  4d9698:	edc88a06 	fsts	s17, [r8, #24]
  4d969c:	edc87a07 	fsts	s15, [r8, #28]
  4d96a0:	ed878a08 	fsts	s16, [r7, #32]
  4d96a4:	edc77a07 	fsts	s15, [r7, #28]
  4d96a8:	ed879a06 	fsts	s18, [r7, #24]
  4d96ac:	ed957ab7 	flds	s14, [r5, #732]
  4d96b0:	eeb87ac7 	fsitos	s14, s14
  4d96b4:	ed946a08 	flds	s12, [r4, #32]
  4d96b8:	edd66a08 	flds	s13, [r6, #32]
  4d96bc:	edd44a06 	flds	s9, [r4, #24]
  4d96c0:	ed945a07 	flds	s10, [r4, #28]
  4d96c4:	edd65a06 	flds	s11, [r6, #24]
  4d96c8:	ee847a07 	fdivs	s14, s8, s14
  4d96cc:	ee766a26 	fadds	s13, s12, s13
  4d96d0:	ed966a07 	flds	s12, [r6, #28]
  4d96d4:	ee745aa5 	fadds	s11, s9, s11
  4d96d8:	ee356a06 	fadds	s12, s10, s12
  4d96dc:	ee766a88 	fadds	s13, s13, s16
  4d96e0:	ee366a27 	fadds	s12, s12, s15
  4d96e4:	ee755aa8 	fadds	s11, s11, s17
  4d96e8:	ee777a86 	fadds	s15, s15, s12
  4d96ec:	ee368a88 	fadds	s16, s13, s16
  4d96f0:	ee758ae8 	fsubs	s17, s11, s17
  4d96f4:	ee286a07 	fmuls	s12, s16, s14
  4d96f8:	ee686a87 	fmuls	s13, s17, s14
  4d96fc:	ed856a60 	fsts	s12, [r5, #384]
  4d9700:	ee677a87 	fmuls	s15, s15, s14
  4d9704:	edc56a5e 	fsts	s13, [r5, #376]
  4d9708:	edc57a5f 	fsts	s15, [r5, #380]
  4d970c:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4d9710:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4d9714:	42480000 	.word	0x42480000
  4d9718:	c2480000 	.word	0xc2480000

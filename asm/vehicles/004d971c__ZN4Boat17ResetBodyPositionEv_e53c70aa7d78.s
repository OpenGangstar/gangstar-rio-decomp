/* _ZN4Boat17ResetBodyPositionEv
 * Boat::ResetBodyPosition()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26468
 * Address: 0x004d971c  Size: 0x26c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 26468
 * Status: analysis listing
 */

004d971c <_ZN4Boat17ResetBodyPositionEv>:
  4d971c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4d9720:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4d9724:	e24dd048 	sub	sp, sp, #72	; 0x48
  4d9728:	e1a04000 	mov	r4, r0
  4d972c:	ebfbcab0 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  4d9730:	e3500000 	cmp	r0, #0	; 0x0
  4d9734:	0a00007d 	beq	4d9930 <_ZN4Boat17ResetBodyPositionEv+0x214>
  4d9738:	eddf7a89 	flds	s15, [pc, #548]
  4d973c:	e1a00004 	mov	r0, r4
  4d9740:	edcd7a0f 	fsts	s15, [sp, #60]
  4d9744:	edcd7a0d 	fsts	s15, [sp, #52]
  4d9748:	edcd7a0e 	fsts	s15, [sp, #56]
  4d974c:	e5943000 	ldr	r3, [r4]
  4d9750:	e1a0e00f 	mov	lr, pc
  4d9754:	e593f070 	ldr	pc, [r3, #112]
  4d9758:	e28d1034 	add	r1, sp, #52	; 0x34
  4d975c:	ebff275d 	bl	4a34d8 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  4d9760:	e5943000 	ldr	r3, [r4]
  4d9764:	e28d0028 	add	r0, sp, #40	; 0x28
  4d9768:	e1a01004 	mov	r1, r4
  4d976c:	e5945184 	ldr	r5, [r4, #388]
  4d9770:	e1a0e00f 	mov	lr, pc
  4d9774:	e593f06c 	ldr	pc, [r3, #108]
  4d9778:	e5943024 	ldr	r3, [r4, #36]
  4d977c:	eddf7a79 	flds	s15, [pc, #484]
  4d9780:	ed9d7a0c 	flds	s14, [sp, #48]
  4d9784:	ee878a27 	fdivs	s16, s14, s15
  4d9788:	e3530000 	cmp	r3, #0	; 0x0
  4d978c:	0a00006a 	beq	4d993c <_ZN4Boat17ResetBodyPositionEv+0x220>
  4d9790:	e1a00003 	mov	r0, r3
  4d9794:	e5933000 	ldr	r3, [r3]
  4d9798:	e1a0e00f 	mov	lr, pc
  4d979c:	e593f050 	ldr	pc, [r3, #80]
  4d97a0:	e28d201c 	add	r2, sp, #28	; 0x1c
  4d97a4:	ee181a10 	fmrs	r1, s16
  4d97a8:	eddf8a6e 	flds	s17, [pc, #440]
  4d97ac:	e1a03000 	mov	r3, r0
  4d97b0:	e1a00005 	mov	r0, r5
  4d97b4:	edd36a08 	flds	s13, [r3, #32]
  4d97b8:	ed937a09 	flds	s14, [r3, #36]
  4d97bc:	edd37a0a 	flds	s15, [r3, #40]
  4d97c0:	edcd6a07 	fsts	s13, [sp, #28]
  4d97c4:	ed8d7a08 	fsts	s14, [sp, #32]
  4d97c8:	edcd7a09 	fsts	s15, [sp, #36]
  4d97cc:	eb1241c5 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  4d97d0:	e28d0010 	add	r0, sp, #16	; 0x10
  4d97d4:	e1a01004 	mov	r1, r4
  4d97d8:	e5943000 	ldr	r3, [r4]
  4d97dc:	e5945184 	ldr	r5, [r4, #388]
  4d97e0:	e1a0e00f 	mov	lr, pc
  4d97e4:	e593f06c 	ldr	pc, [r3, #108]
  4d97e8:	e5943000 	ldr	r3, [r4]
  4d97ec:	e28d0004 	add	r0, sp, #4	; 0x4
  4d97f0:	e1a01004 	mov	r1, r4
  4d97f4:	eddd7a04 	flds	s15, [sp, #16]
  4d97f8:	ee878aa8 	fdivs	s16, s15, s17
  4d97fc:	e1a0e00f 	mov	lr, pc
  4d9800:	e593f06c 	ldr	pc, [r3, #108]
  4d9804:	eddd7a02 	flds	s15, [sp, #8]
  4d9808:	ed9f7a57 	flds	s14, [pc, #348]
  4d980c:	eddd6a0f 	flds	s13, [sp, #60]
  4d9810:	e1a00005 	mov	r0, r5
  4d9814:	e28d1040 	add	r1, sp, #64	; 0x40
  4d9818:	eec77aa8 	fdivs	s15, s15, s17
  4d981c:	ed8d8a10 	fsts	s16, [sp, #64]
  4d9820:	ee266a87 	fmuls	s12, s13, s14
  4d9824:	edcd7a11 	fsts	s15, [sp, #68]
  4d9828:	ee162a10 	fmrs	r2, s12
  4d982c:	eb12420b 	bl	96a060 <_ZN6b2Body12SetTransformERK6b2Vec2f>
  4d9830:	e1a00004 	mov	r0, r4
  4d9834:	eb054395 	bl	62a690 <_ZN7Vehicle16resetPreviousPosEv>
  4d9838:	e59452e0 	ldr	r5, [r4, #736]
  4d983c:	e5953000 	ldr	r3, [r5]
  4d9840:	e3530000 	cmp	r3, #0	; 0x0
  4d9844:	0a000036 	beq	4d9924 <_ZN4Boat17ResetBodyPositionEv+0x208>
  4d9848:	e1a00003 	mov	r0, r3
  4d984c:	e5933000 	ldr	r3, [r3]
  4d9850:	e1a0e00f 	mov	lr, pc
  4d9854:	e593f0a4 	ldr	pc, [r3, #164]
  4d9858:	eeb38a0e 	fconsts	s16, #62
  4d985c:	e2856050 	add	r6, r5, #80	; 0x50
  4d9860:	eddf8a42 	flds	s17, [pc, #264]
  4d9864:	ed9f9a42 	flds	s18, [pc, #264]
  4d9868:	e28580a0 	add	r8, r5, #160	; 0xa0
  4d986c:	e28570f0 	add	r7, r5, #240	; 0xf0
  4d9870:	edd07a01 	flds	s15, [r0, #4]
  4d9874:	edc58a06 	fsts	s17, [r5, #24]
  4d9878:	edc57a07 	fsts	s15, [r5, #28]
  4d987c:	ed858a08 	fsts	s16, [r5, #32]
  4d9880:	edc67a07 	fsts	s15, [r6, #28]
  4d9884:	ed868a08 	fsts	s16, [r6, #32]
  4d9888:	ed869a06 	fsts	s18, [r6, #24]
  4d988c:	e59432e0 	ldr	r3, [r4, #736]
  4d9890:	e59330a0 	ldr	r3, [r3, #160]
  4d9894:	e1a00003 	mov	r0, r3
  4d9898:	e5933000 	ldr	r3, [r3]
  4d989c:	e1a0e00f 	mov	lr, pc
  4d98a0:	e593f0a4 	ldr	pc, [r3, #164]
  4d98a4:	eeb74a00 	fconsts	s8, #112
  4d98a8:	edd07a01 	flds	s15, [r0, #4]
  4d98ac:	ed888a08 	fsts	s16, [r8, #32]
  4d98b0:	edc88a06 	fsts	s17, [r8, #24]
  4d98b4:	edc87a07 	fsts	s15, [r8, #28]
  4d98b8:	ed878a08 	fsts	s16, [r7, #32]
  4d98bc:	edc77a07 	fsts	s15, [r7, #28]
  4d98c0:	ed879a06 	fsts	s18, [r7, #24]
  4d98c4:	ed947ab7 	flds	s14, [r4, #732]
  4d98c8:	eeb87ac7 	fsitos	s14, s14
  4d98cc:	ed956a08 	flds	s12, [r5, #32]
  4d98d0:	edd66a08 	flds	s13, [r6, #32]
  4d98d4:	edd54a06 	flds	s9, [r5, #24]
  4d98d8:	ed955a07 	flds	s10, [r5, #28]
  4d98dc:	edd65a06 	flds	s11, [r6, #24]
  4d98e0:	ee847a07 	fdivs	s14, s8, s14
  4d98e4:	ee766a26 	fadds	s13, s12, s13
  4d98e8:	ed966a07 	flds	s12, [r6, #28]
  4d98ec:	ee745aa5 	fadds	s11, s9, s11
  4d98f0:	ee356a06 	fadds	s12, s10, s12
  4d98f4:	ee766a88 	fadds	s13, s13, s16
  4d98f8:	ee366a27 	fadds	s12, s12, s15
  4d98fc:	ee755aa8 	fadds	s11, s11, s17
  4d9900:	ee777a86 	fadds	s15, s15, s12
  4d9904:	ee368a88 	fadds	s16, s13, s16
  4d9908:	ee758ae8 	fsubs	s17, s11, s17
  4d990c:	ee286a07 	fmuls	s12, s16, s14
  4d9910:	ee686a87 	fmuls	s13, s17, s14
  4d9914:	ed846a60 	fsts	s12, [r4, #384]
  4d9918:	ee677a87 	fmuls	s15, s15, s14
  4d991c:	edc46a5e 	fsts	s13, [r4, #376]
  4d9920:	edc47a5f 	fsts	s15, [r4, #380]
  4d9924:	eddf7a13 	flds	s15, [pc, #76]
  4d9928:	ee173a90 	fmrs	r3, s15
  4d992c:	e58436d4 	str	r3, [r4, #1748]
  4d9930:	e28dd048 	add	sp, sp, #72	; 0x48
  4d9934:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4d9938:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4d993c:	e59f0038 	ldr	r0, [pc, #56]	; 4d997c <_ZN4Boat17ResetBodyPositionEv+0x260>
  4d9940:	e3a010a6 	mov	r1, #166	; 0xa6
  4d9944:	e59f2034 	ldr	r2, [pc, #52]	; 4d9980 <_ZN4Boat17ResetBodyPositionEv+0x264>
  4d9948:	e59f3034 	ldr	r3, [pc, #52]	; 4d9984 <_ZN4Boat17ResetBodyPositionEv+0x268>
  4d994c:	e08f0000 	add	r0, pc, r0
  4d9950:	e08f2002 	add	r2, pc, r2
  4d9954:	e08f3003 	add	r3, pc, r3
  4d9958:	ebfa5e88 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d995c:	e5943024 	ldr	r3, [r4, #36]
  4d9960:	eaffff8a 	b	4d9790 <_ZN4Boat17ResetBodyPositionEv+0x74>
  4d9964:	00000000 	.word	0x00000000
  4d9968:	42c80000 	.word	0x42c80000
  4d996c:	3c8efa35 	.word	0x3c8efa35
  4d9970:	42480000 	.word	0x42480000
  4d9974:	c2480000 	.word	0xc2480000
  4d9978:	447a0000 	.word	0x447a0000
  4d997c:	00850448 	.word	0x00850448
  4d9980:	0086b130 	.word	0x0086b130
  4d9984:	0085047c 	.word	0x0085047c

/* _ZN20OnFootControlHandler18handleAccelerationEPK14EvAcceleration
 * OnFootControlHandler::handleAcceleration(EvAcceleration const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31719
 * Address: 0x004418dc  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31719
 * Status: analysis listing
 */

004418dc <_ZN20OnFootControlHandler18handleAccelerationEPK14EvAcceleration>:
  4418dc:	e92d4070 	push	{r4, r5, r6, lr}
  4418e0:	e1a04000 	mov	r4, r0
  4418e4:	e5913000 	ldr	r3, [r1]
  4418e8:	e1a00001 	mov	r0, r1
  4418ec:	e1a05001 	mov	r5, r1
  4418f0:	e1a0e00f 	mov	lr, pc
  4418f4:	e593f008 	ldr	pc, [r3, #8]
  4418f8:	edd57a02 	flds	s15, [r5, #8]
  4418fc:	ed947a02 	flds	s14, [r4, #8]
  441900:	ee377ac7 	fsubs	s14, s15, s14
  441904:	edc47a02 	fsts	s15, [r4, #8]
  441908:	eddf7a1a 	flds	s15, [pc, #104]
  44190c:	eeb47ae7 	fcmpes	s14, s15
  441910:	eef1fa10 	fmstat
  441914:	4a000008 	bmi	44193c <_ZN20OnFootControlHandler18handleAccelerationEPK14EvAcceleration+0x60>
  441918:	e59f305c 	ldr	r3, [pc, #92]	; 44197c <_ZN20OnFootControlHandler18handleAccelerationEPK14EvAcceleration+0xa0>
  44191c:	e79f3003 	ldr	r3, [pc, r3]
  441920:	e5933000 	ldr	r3, [r3]
  441924:	e5932670 	ldr	r2, [r3, #1648]
  441928:	e3120004 	tst	r2, #4	; 0x4
  44192c:	0a000009 	beq	441958 <_ZN20OnFootControlHandler18handleAccelerationEPK14EvAcceleration+0x7c>
  441930:	e5940004 	ldr	r0, [r4, #4]
  441934:	e8bd4070 	pop	{r4, r5, r6, lr}
  441938:	ea04fa8d 	b	580374 <_ZN9Character14startSprintingEv>
  44193c:	e59f303c 	ldr	r3, [pc, #60]	; 441980 <_ZN20OnFootControlHandler18handleAccelerationEPK14EvAcceleration+0xa4>
  441940:	e79f3003 	ldr	r3, [pc, r3]
  441944:	e5933000 	ldr	r3, [r3]
  441948:	e5d32ba4 	ldrb	r2, [r3, #2980]
  44194c:	e3520000 	cmp	r2, #0	; 0x0
  441950:	1afffff6 	bne	441930 <_ZN20OnFootControlHandler18handleAccelerationEPK14EvAcceleration+0x54>
  441954:	eafffff2 	b	441924 <_ZN20OnFootControlHandler18handleAccelerationEPK14EvAcceleration+0x48>
  441958:	e1a00003 	mov	r0, r3
  44195c:	e3a01093 	mov	r1, #147	; 0x93
  441960:	e5933000 	ldr	r3, [r3]
  441964:	e1a0e00f 	mov	lr, pc
  441968:	e593f024 	ldr	pc, [r3, #36]
  44196c:	e3500000 	cmp	r0, #0	; 0x0
  441970:	08bd8070 	popeq	{r4, r5, r6, pc}
  441974:	eaffffed 	b	441930 <_ZN20OnFootControlHandler18handleAccelerationEPK14EvAcceleration+0x54>
  441978:	be99999a 	.word	0xbe99999a
  44197c:	00a472d0 	.word	0x00a472d0
  441980:	00a472ac 	.word	0x00a472ac

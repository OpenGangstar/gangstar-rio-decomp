/* _ZN17AccelerometerBase5movedEfff
 * AccelerometerBase::moved(float, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8081
 * Address: 0x0052e824  Size: 0x1d4
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8081
 * Status: analysis listing
 */

0052e824 <_ZN17AccelerometerBase5movedEfff>:
  52e824:	e92d4070 	push	{r4, r5, r6, lr}
  52e828:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  52e82c:	e24dd018 	sub	sp, sp, #24	; 0x18
  52e830:	ee081a10 	fmsr	s16, r1
  52e834:	ee082a90 	fmsr	s17, r2
  52e838:	ee093a10 	fmsr	s18, r3
  52e83c:	e1a04000 	mov	r4, r0
  52e840:	ebf98871 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  52e844:	e59f519c 	ldr	r5, [pc, #412]	; 52e9e8 <_ZN17AccelerometerBase5movedEfff+0x1c4>
  52e848:	e59f319c 	ldr	r3, [pc, #412]	; 52e9ec <_ZN17AccelerometerBase5movedEfff+0x1c8>
  52e84c:	e08f5005 	add	r5, pc, r5
  52e850:	e7956003 	ldr	r6, [r5, r3]
  52e854:	e5d63000 	ldrb	r3, [r6]
  52e858:	e2233001 	eor	r3, r3, #1	; 0x1
  52e85c:	ee073a90 	fmsr	s15, r3
  52e860:	eef87ae7 	fsitos	s15, s15
  52e864:	ed907a18 	flds	s14, [r0, #96]
  52e868:	ee287a07 	fmuls	s14, s16, s14
  52e86c:	ee679a27 	fmuls	s19, s14, s15
  52e870:	ebf98865 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  52e874:	e5d63000 	ldrb	r3, [r6]
  52e878:	e2233001 	eor	r3, r3, #1	; 0x1
  52e87c:	ee073a90 	fmsr	s15, r3
  52e880:	eef87ae7 	fsitos	s15, s15
  52e884:	ed907a18 	flds	s14, [r0, #96]
  52e888:	ee287a87 	fmuls	s14, s17, s14
  52e88c:	ee27aa27 	fmuls	s20, s14, s15
  52e890:	ebf9885d 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  52e894:	e5d63000 	ldrb	r3, [r6]
  52e898:	e2233001 	eor	r3, r3, #1	; 0x1
  52e89c:	ee073a90 	fmsr	s15, r3
  52e8a0:	e59f3148 	ldr	r3, [pc, #328]	; 52e9f0 <_ZN17AccelerometerBase5movedEfff+0x1cc>
  52e8a4:	e7953003 	ldr	r3, [r5, r3]
  52e8a8:	e5933000 	ldr	r3, [r3]
  52e8ac:	eef87ae7 	fsitos	s15, s15
  52e8b0:	e2433001 	sub	r3, r3, #1	; 0x1
  52e8b4:	ed907a18 	flds	s14, [r0, #96]
  52e8b8:	ee297a07 	fmuls	s14, s18, s14
  52e8bc:	ee677a27 	fmuls	s15, s14, s15
  52e8c0:	e3530003 	cmp	r3, #3	; 0x3
  52e8c4:	908ff103 	addls	pc, pc, r3, lsl #2
  52e8c8:	ea000007 	b	52e8ec <_ZN17AccelerometerBase5movedEfff+0xc8>
  52e8cc:	ea000041 	b	52e9d8 <_ZN17AccelerometerBase5movedEfff+0x1b4>
  52e8d0:	ea00003b 	b	52e9c4 <_ZN17AccelerometerBase5movedEfff+0x1a0>
  52e8d4:	ea000036 	b	52e9b4 <_ZN17AccelerometerBase5movedEfff+0x190>
  52e8d8:	eaffffff 	b	52e8dc <_ZN17AccelerometerBase5movedEfff+0xb8>
  52e8dc:	eef19a69 	fnegs	s19, s19
  52e8e0:	edc47a01 	fsts	s15, [r4, #4]
  52e8e4:	ed84aa03 	fsts	s20, [r4, #12]
  52e8e8:	edc49a02 	fsts	s19, [r4, #8]
  52e8ec:	edd46a07 	flds	s13, [r4, #28]
  52e8f0:	eef46a48 	fcmps	s13, s16
  52e8f4:	ed945a0a 	flds	s10, [r4, #40]
  52e8f8:	ed947a08 	flds	s14, [r4, #32]
  52e8fc:	edd45a0b 	flds	s11, [r4, #44]
  52e900:	edd47a09 	flds	s15, [r4, #36]
  52e904:	ed946a0c 	flds	s12, [r4, #48]
  52e908:	e1a00004 	mov	r0, r4
  52e90c:	eef1fa10 	fmstat
  52e910:	eeb45ac8 	fcmpes	s10, s16
  52e914:	cef06a48 	fcpysgt	s13, s16
  52e918:	eef1fa10 	fmstat
  52e91c:	eeb47a68 	fcmps	s14, s17
  52e920:	edc46a07 	fsts	s13, [r4, #28]
  52e924:	5eb08a45 	fcpyspl	s16, s10
  52e928:	eef1fa10 	fmstat
  52e92c:	eef45ae8 	fcmpes	s11, s17
  52e930:	ed848a0a 	fsts	s16, [r4, #40]
  52e934:	ceb07a68 	fcpysgt	s14, s17
  52e938:	eef1fa10 	fmstat
  52e93c:	eef47a49 	fcmps	s15, s18
  52e940:	ed847a08 	fsts	s14, [r4, #32]
  52e944:	5ef08a65 	fcpyspl	s17, s11
  52e948:	eef1fa10 	fmstat
  52e94c:	eeb46ac9 	fcmpes	s12, s18
  52e950:	edc48a0b 	fsts	s17, [r4, #44]
  52e954:	cef07a49 	fcpysgt	s15, s18
  52e958:	eef1fa10 	fmstat
  52e95c:	5eb09a46 	fcpyspl	s18, s12
  52e960:	edc47a09 	fsts	s15, [r4, #36]
  52e964:	ed849a0c 	fsts	s18, [r4, #48]
  52e968:	ebffff48 	bl	52e690 <_ZN17AccelerometerBase11_calcAnglesEv>
  52e96c:	ebf9884e 	bl	390aac <_ZN12EventManager11getInstanceEv>
  52e970:	e59f307c 	ldr	r3, [pc, #124]	; 52e9f4 <_ZN17AccelerometerBase5movedEfff+0x1d0>
  52e974:	e28d1004 	add	r1, sp, #4	; 0x4
  52e978:	edd47a03 	flds	s15, [r4, #12]
  52e97c:	e3a02006 	mov	r2, #6	; 0x6
  52e980:	edcd7a05 	fsts	s15, [sp, #20]
  52e984:	e7953003 	ldr	r3, [r5, r3]
  52e988:	ed947a01 	flds	s14, [r4, #4]
  52e98c:	edd47a02 	flds	s15, [r4, #8]
  52e990:	ed8d7a03 	fsts	s14, [sp, #12]
  52e994:	e2833008 	add	r3, r3, #8	; 0x8
  52e998:	edcd7a04 	fsts	s15, [sp, #16]
  52e99c:	e58d2008 	str	r2, [sp, #8]
  52e9a0:	e58d3004 	str	r3, [sp, #4]
  52e9a4:	eb026943 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  52e9a8:	e28dd018 	add	sp, sp, #24	; 0x18
  52e9ac:	ecbd8b06 	vldmia	sp!, {d8-d10}
  52e9b0:	e8bd8070 	pop	{r4, r5, r6, pc}
  52e9b4:	edc47a01 	fsts	s15, [r4, #4]
  52e9b8:	edc49a02 	fsts	s19, [r4, #8]
  52e9bc:	ed84aa03 	fsts	s20, [r4, #12]
  52e9c0:	eaffffc9 	b	52e8ec <_ZN17AccelerometerBase5movedEfff+0xc8>
  52e9c4:	eef19a69 	fnegs	s19, s19
  52e9c8:	ed84aa01 	fsts	s20, [r4, #4]
  52e9cc:	edc47a03 	fsts	s15, [r4, #12]
  52e9d0:	edc49a02 	fsts	s19, [r4, #8]
  52e9d4:	eaffffc4 	b	52e8ec <_ZN17AccelerometerBase5movedEfff+0xc8>
  52e9d8:	edc49a01 	fsts	s19, [r4, #4]
  52e9dc:	ed84aa02 	fsts	s20, [r4, #8]
  52e9e0:	edc47a03 	fsts	s15, [r4, #12]
  52e9e4:	eaffffc0 	b	52e8ec <_ZN17AccelerometerBase5movedEfff+0xc8>
  52e9e8:	00956c58 	.word	0x00956c58
  52e9ec:	00003c28 	.word	0x00003c28
  52e9f0:	00003414 	.word	0x00003414
  52e9f4:	000038fc 	.word	0x000038fc

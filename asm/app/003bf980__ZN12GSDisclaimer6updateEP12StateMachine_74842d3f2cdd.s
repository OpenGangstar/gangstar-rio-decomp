/* _ZN12GSDisclaimer6updateEP12StateMachine
 * GSDisclaimer::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2118
 * Address: 0x003bf980  Size: 0xdc
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSDisclaimer
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2118
 * Status: analysis listing
 */

003bf980 <_ZN12GSDisclaimer6updateEP12StateMachine>:
  3bf980:	e92d4070 	push	{r4, r5, r6, lr}
  3bf984:	ed2d8b02 	vstmdb	sp!, {d8}
  3bf988:	e1a05000 	mov	r5, r0
  3bf98c:	ed958a01 	flds	s16, [r5, #4]
  3bf990:	e1a00001 	mov	r0, r1
  3bf994:	e1a04001 	mov	r4, r1
  3bf998:	ebff9abc 	bl	3a6490 <_ZNK12StateMachine12getTimeStampEv>
  3bf99c:	eeb88bc8 	fsitod	d8, s16
  3bf9a0:	e3002bb7 	movw	r2, #2999	; 0xbb7
  3bf9a4:	ec410b17 	vmov	d7, r0, r1
  3bf9a8:	ee388b07 	faddd	d8, d8, d7
  3bf9ac:	eefd7bc8 	ftosizd	s15, d8
  3bf9b0:	ee173a90 	fmrs	r3, s15
  3bf9b4:	e1530002 	cmp	r3, r2
  3bf9b8:	edc57a01 	fsts	s15, [r5, #4]
  3bf9bc:	ca000001 	bgt	3bf9c8 <_ZN12GSDisclaimer6updateEP12StateMachine+0x48>
  3bf9c0:	ecbd8b02 	vldmia	sp!, {d8}
  3bf9c4:	e8bd8070 	pop	{r4, r5, r6, pc}
  3bf9c8:	e59f5088 	ldr	r5, [pc, #136]	; 3bfa58 <_ZN12GSDisclaimer6updateEP12StateMachine+0xd8>
  3bf9cc:	ebff2c49 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3bf9d0:	e3a02059 	mov	r2, #89	; 0x59
  3bf9d4:	e3a03001 	mov	r3, #1	; 0x1
  3bf9d8:	e08f5005 	add	r5, pc, r5
  3bf9dc:	e3a00024 	mov	r0, #36	; 0x24
  3bf9e0:	e1a01005 	mov	r1, r5
  3bf9e4:	ebff3230 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3bf9e8:	e1a06000 	mov	r6, r0
  3bf9ec:	ebffa0cc 	bl	3a7d24 <_ZN9GS3DStuffC1Ev>
  3bf9f0:	e1a00004 	mov	r0, r4
  3bf9f4:	e1a01006 	mov	r1, r6
  3bf9f8:	ebff99e0 	bl	3a6180 <_ZN12StateMachine12_switchStateEP9StateBase>
  3bf9fc:	e1a01005 	mov	r1, r5
  3bfa00:	e3a03001 	mov	r3, #1	; 0x1
  3bfa04:	e3a0205f 	mov	r2, #95	; 0x5f
  3bfa08:	e3a00010 	mov	r0, #16	; 0x10
  3bfa0c:	ebff3226 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3bfa10:	e1a05000 	mov	r5, r0
  3bfa14:	eb0011ec 	bl	3c41cc <_ZN6GSMainC1Ev>
  3bfa18:	e1a00004 	mov	r0, r4
  3bfa1c:	e1a01005 	mov	r1, r5
  3bfa20:	ebff99f7 	bl	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  3bfa24:	e5953004 	ldr	r3, [r5, #4]
  3bfa28:	e3530000 	cmp	r3, #0	; 0x0
  3bfa2c:	0a000003 	beq	3bfa40 <_ZN12GSDisclaimer6updateEP12StateMachine+0xc0>
  3bfa30:	e1a00003 	mov	r0, r3
  3bfa34:	e5933000 	ldr	r3, [r3]
  3bfa38:	e1a0e00f 	mov	lr, pc
  3bfa3c:	e593f004 	ldr	pc, [r3, #4]
  3bfa40:	e3a00010 	mov	r0, #16	; 0x10
  3bfa44:	ebff3304 	bl	38c65c <_Znwj>
  3bfa48:	e1a04000 	mov	r4, r0
  3bfa4c:	eb001b46 	bl	3c676c <_ZN6GSMain11LoadingMenuC1Ev>
  3bfa50:	e5854004 	str	r4, [r5, #4]
  3bfa54:	eaffffd9 	b	3bf9c0 <_ZN12GSDisclaimer6updateEP12StateMachine+0x40>
  3bfa58:	0096aa78 	.word	0x0096aa78

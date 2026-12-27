/* _ZN12GSInGameMenu10_scrollMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE
 * GSInGameMenu::_scrollMap(std::list<glf::Point<short>*, GameAllocator<glf::Point<short>*> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29863
 * Address: 0x003c29f0  Size: 0x258
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29863
 * Status: analysis listing
 */

003c29f0 <_ZN12GSInGameMenu10_scrollMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE>:
  3c29f0:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  3c29f4:	ed2d8b02 	vstmdb	sp!, {d8}
  3c29f8:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  3c29fc:	ed9f8a8c 	flds	s16, [pc, #560]
  3c2a00:	e1a04000 	mov	r4, r0
  3c2a04:	e1a05001 	mov	r5, r1
  3c2a08:	ebfeca4b 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  3c2a0c:	edd07a04 	flds	s15, [r0, #16]
  3c2a10:	eef47a48 	fcmps	s15, s16
  3c2a14:	eef1fa10 	fmstat
  3c2a18:	0a00003f 	beq	3c2b1c <_ZN12GSInGameMenu10_scrollMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x12c>
  3c2a1c:	ebfeca46 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  3c2a20:	edd07a04 	flds	s15, [r0, #16]
  3c2a24:	eef57a40 	fcmpzs	s15
  3c2a28:	eef1fa10 	fmstat
  3c2a2c:	0a000034 	beq	3c2b04 <_ZN12GSInGameMenu10_scrollMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x114>
  3c2a30:	e59f3200 	ldr	r3, [pc, #512]	; 3c2c38 <_ZN12GSInGameMenu10_scrollMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x248>
  3c2a34:	e28d1014 	add	r1, sp, #20	; 0x14
  3c2a38:	e28d2010 	add	r2, sp, #16	; 0x10
  3c2a3c:	e3a0a001 	mov	sl, #1	; 0x1
  3c2a40:	e79f3003 	ldr	r3, [pc, r3]
  3c2a44:	e5c4a07c 	strb	sl, [r4, #124]
  3c2a48:	eddf7a79 	flds	s15, [pc, #484]
  3c2a4c:	edcd7a04 	fsts	s15, [sp, #16]
  3c2a50:	e5930000 	ldr	r0, [r3]
  3c2a54:	edcd7a05 	fsts	s15, [sp, #20]
  3c2a58:	ebff57f5 	bl	398a34 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  3c2a5c:	eeba8a04 	fconsts	s16, #164
  3c2a60:	ebfeca35 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  3c2a64:	edd07a04 	flds	s15, [r0, #16]
  3c2a68:	ee677a88 	fmuls	s15, s15, s16
  3c2a6c:	eefd7ae7 	ftosizs	s15, s15
  3c2a70:	ee178a90 	fmrs	r8, s15
  3c2a74:	ebfeca30 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  3c2a78:	e5d4307d 	ldrb	r3, [r4, #125]
  3c2a7c:	e3530000 	cmp	r3, #0	; 0x0
  3c2a80:	edd07a05 	flds	s15, [r0, #20]
  3c2a84:	ee677a88 	fmuls	s15, s15, s16
  3c2a88:	eefd7ae7 	ftosizs	s15, s15
  3c2a8c:	ee177a90 	fmrs	r7, s15
  3c2a90:	1a00003f 	bne	3c2b94 <_ZN12GSInGameMenu10_scrollMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x1a4>
  3c2a94:	ee078a90 	fmsr	s15, r8
  3c2a98:	eeb87ae7 	fsitos	s14, s15
  3c2a9c:	ee077a90 	fmsr	s15, r7
  3c2aa0:	e59f0194 	ldr	r0, [pc, #404]	; 3c2c3c <_ZN12GSInGameMenu10_scrollMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x24c>
  3c2aa4:	e08f0000 	add	r0, pc, r0
  3c2aa8:	eef86ae7 	fsitos	s13, s15
  3c2aac:	eddd7a05 	flds	s15, [sp, #20]
  3c2ab0:	ee877a27 	fdivs	s14, s14, s15
  3c2ab4:	eddd7a04 	flds	s15, [sp, #16]
  3c2ab8:	eec67aa7 	fdivs	s15, s13, s15
  3c2abc:	eebd7ac7 	ftosizs	s14, s14
  3c2ac0:	eefd7ae7 	ftosizs	s15, s15
  3c2ac4:	ee171a10 	fmrs	r1, s14
  3c2ac8:	ee175a10 	fmrs	r5, s14
  3c2acc:	ee172a90 	fmrs	r2, s15
  3c2ad0:	ee176a90 	fmrs	r6, s15
  3c2ad4:	ebfeb6ab 	bl	370588 <_ZN3glf11GlobalsBaseD1Ev-0xfc0>
  3c2ad8:	e3550000 	cmp	r5, #0	; 0x0
  3c2adc:	1a000029 	bne	3c2b88 <_ZN12GSInGameMenu10_scrollMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x198>
  3c2ae0:	e1c486b0 	strh	r8, [r4, #96]
  3c2ae4:	e1a00004 	mov	r0, r4
  3c2ae8:	e1c476b2 	strh	r7, [r4, #98]
  3c2aec:	e1a0100d 	mov	r1, sp
  3c2af0:	e88d0060 	stm	sp, {r5, r6}
  3c2af4:	ebffff25 	bl	3c2790 <_ZN12GSInGameMenu9translateEN6glitch4core8vector2dIiEE>
  3c2af8:	e28dd01c 	add	sp, sp, #28	; 0x1c
  3c2afc:	ecbd8b02 	vldmia	sp!, {d8}
  3c2b00:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  3c2b04:	ebfeca0c 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  3c2b08:	edd07a05 	flds	s15, [r0, #20]
  3c2b0c:	eef57a40 	fcmpzs	s15
  3c2b10:	eef1fa10 	fmstat
  3c2b14:	0afffff7 	beq	3c2af8 <_ZN12GSInGameMenu10_scrollMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x108>
  3c2b18:	eaffffc4 	b	3c2a30 <_ZN12GSInGameMenu10_scrollMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x40>
  3c2b1c:	ebfeca06 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  3c2b20:	edd07a05 	flds	s15, [r0, #20]
  3c2b24:	eef47a48 	fcmps	s15, s16
  3c2b28:	eef1fa10 	fmstat
  3c2b2c:	1affffba 	bne	3c2a1c <_ZN12GSInGameMenu10_scrollMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x2c>
  3c2b30:	e59f3108 	ldr	r3, [pc, #264]	; 3c2c40 <_ZN12GSInGameMenu10_scrollMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x250>
  3c2b34:	e28d2014 	add	r2, sp, #20	; 0x14
  3c2b38:	e3a08001 	mov	r8, #1	; 0x1
  3c2b3c:	e28d1010 	add	r1, sp, #16	; 0x10
  3c2b40:	e79f3003 	ldr	r3, [pc, r3]
  3c2b44:	e5c4807c 	strb	r8, [r4, #124]
  3c2b48:	ed8d8a05 	fsts	s16, [sp, #20]
  3c2b4c:	ed8d8a04 	fsts	s16, [sp, #16]
  3c2b50:	e5930000 	ldr	r0, [r3]
  3c2b54:	ebff57b6 	bl	398a34 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  3c2b58:	e5953000 	ldr	r3, [r5]
  3c2b5c:	e5d4207d 	ldrb	r2, [r4, #125]
  3c2b60:	e5933008 	ldr	r3, [r3, #8]
  3c2b64:	e3520000 	cmp	r2, #0	; 0x0
  3c2b68:	e1d360b2 	ldrh	r6, [r3, #2]
  3c2b6c:	e1d370b0 	ldrh	r7, [r3]
  3c2b70:	0a00000c 	beq	3c2ba8 <_ZN12GSInGameMenu10_scrollMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x1b8>
  3c2b74:	e3a03000 	mov	r3, #0	; 0x0
  3c2b78:	e1c476b0 	strh	r7, [r4, #96]
  3c2b7c:	e1c466b2 	strh	r6, [r4, #98]
  3c2b80:	e5c4307d 	strb	r3, [r4, #125]
  3c2b84:	eaffffa4 	b	3c2a1c <_ZN12GSInGameMenu10_scrollMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x2c>
  3c2b88:	e3560000 	cmp	r6, #0	; 0x0
  3c2b8c:	15c4a07e 	strbne	sl, [r4, #126]
  3c2b90:	eaffffd2 	b	3c2ae0 <_ZN12GSInGameMenu10_scrollMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0xf0>
  3c2b94:	e3a03000 	mov	r3, #0	; 0x0
  3c2b98:	e1c486b0 	strh	r8, [r4, #96]
  3c2b9c:	e5c4307d 	strb	r3, [r4, #125]
  3c2ba0:	e1c476b2 	strh	r7, [r4, #98]
  3c2ba4:	eaffffd3 	b	3c2af8 <_ZN12GSInGameMenu10_scrollMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x108>
  3c2ba8:	e1d416f0 	ldrsh	r1, [r4, #96]
  3c2bac:	e6bf0077 	sxth	r0, r7
  3c2bb0:	e1d436f2 	ldrsh	r3, [r4, #98]
  3c2bb4:	e6bf2076 	sxth	r2, r6
  3c2bb8:	e0610000 	rsb	r0, r1, r0
  3c2bbc:	ee070a10 	fmsr	s14, r0
  3c2bc0:	e0632002 	rsb	r2, r3, r2
  3c2bc4:	eeb87ac7 	fsitos	s14, s14
  3c2bc8:	ee062a90 	fmsr	s13, r2
  3c2bcc:	eddd7a04 	flds	s15, [sp, #16]
  3c2bd0:	e59f006c 	ldr	r0, [pc, #108]	; 3c2c44 <_ZN12GSInGameMenu10_scrollMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x254>
  3c2bd4:	e08f0000 	add	r0, pc, r0
  3c2bd8:	eef86ae6 	fsitos	s13, s13
  3c2bdc:	ee877a27 	fdivs	s14, s14, s15
  3c2be0:	eddd7a05 	flds	s15, [sp, #20]
  3c2be4:	eec67aa7 	fdivs	s15, s13, s15
  3c2be8:	eebd7ac7 	ftosizs	s14, s14
  3c2bec:	eefd7ae7 	ftosizs	s15, s15
  3c2bf0:	ee171a10 	fmrs	r1, s14
  3c2bf4:	ee175a10 	fmrs	r5, s14
  3c2bf8:	ee172a90 	fmrs	r2, s15
  3c2bfc:	ee17aa90 	fmrs	sl, s15
  3c2c00:	ebfeb660 	bl	370588 <_ZN3glf11GlobalsBaseD1Ev-0xfc0>
  3c2c04:	e3550000 	cmp	r5, #0	; 0x0
  3c2c08:	0a000001 	beq	3c2c14 <_ZN12GSInGameMenu10_scrollMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x224>
  3c2c0c:	e35a0000 	cmp	sl, #0	; 0x0
  3c2c10:	15c4807e 	strbne	r8, [r4, #126]
  3c2c14:	e1c476b0 	strh	r7, [r4, #96]
  3c2c18:	e1a00004 	mov	r0, r4
  3c2c1c:	e1c466b2 	strh	r6, [r4, #98]
  3c2c20:	e28d1008 	add	r1, sp, #8	; 0x8
  3c2c24:	e58d5008 	str	r5, [sp, #8]
  3c2c28:	e58da00c 	str	sl, [sp, #12]
  3c2c2c:	ebfffed7 	bl	3c2790 <_ZN12GSInGameMenu9translateEN6glitch4core8vector2dIiEE>
  3c2c30:	eaffff79 	b	3c2a1c <_ZN12GSInGameMenu10_scrollMapERKSt4listIPN3glf5PointIsEE13GameAllocatorIS4_EE+0x2c>
  3c2c34:	00000000 	.word	0x00000000
  3c2c38:	00ac7244 	.word	0x00ac7244
  3c2c3c:	0096ad04 	.word	0x0096ad04
  3c2c40:	00ac7144 	.word	0x00ac7144
  3c2c44:	0096abd4 	.word	0x0096abd4

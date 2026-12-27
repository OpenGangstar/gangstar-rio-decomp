/* _ZN11DataSharing14getSharedValueEPKc
 * DataSharing::getSharedValue(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 149
 * Address: 0x0037f83c  Size: 0x160
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataSharing
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 149
 * Status: analysis listing
 */

0037f83c <_ZN11DataSharing14getSharedValueEPKc>:
  37f83c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  37f840:	e59f4144 	ldr	r4, [pc, #324]	; 37f98c <_ZN11DataSharing14getSharedValueEPKc+0x150>
  37f844:	e59fa144 	ldr	sl, [pc, #324]	; 37f990 <_ZN11DataSharing14getSharedValueEPKc+0x154>
  37f848:	e24dd008 	sub	sp, sp, #8	; 0x8
  37f84c:	e08f4004 	add	r4, pc, r4
  37f850:	e28d6008 	add	r6, sp, #8	; 0x8
  37f854:	e3002006 	movw	r2, #6	; 0x6
  37f858:	e1a05000 	mov	r5, r0
  37f85c:	e794800a 	ldr	r8, [r4, sl]
  37f860:	e1a09001 	mov	r9, r1
  37f864:	e3402001 	movt	r2, #1	; 0x1
  37f868:	e3a07000 	mov	r7, #0	; 0x0
  37f86c:	e1a0100d 	mov	r1, sp
  37f870:	e5267008 	str	r7, [r6, #-8]!
  37f874:	e5983000 	ldr	r3, [r8]
  37f878:	e1a00003 	mov	r0, r3
  37f87c:	e5933000 	ldr	r3, [r3]
  37f880:	e1a0e00f 	mov	lr, pc
  37f884:	e593f018 	ldr	pc, [r3, #24]
  37f888:	e3700002 	cmn	r0, #2	; 0x2
  37f88c:	1a000007 	bne	37f8b0 <_ZN11DataSharing14getSharedValueEPKc+0x74>
  37f890:	e5983000 	ldr	r3, [r8]
  37f894:	e1a02007 	mov	r2, r7
  37f898:	e1a0100d 	mov	r1, sp
  37f89c:	e3a07001 	mov	r7, #1	; 0x1
  37f8a0:	e1a00003 	mov	r0, r3
  37f8a4:	e5933000 	ldr	r3, [r3]
  37f8a8:	e1a0e00f 	mov	lr, pc
  37f8ac:	e593f010 	ldr	pc, [r3, #16]
  37f8b0:	e1a00009 	mov	r0, r9
  37f8b4:	eb0000d3 	bl	37fc08 <_ZN11DataSharing12charToStringEPKc>
  37f8b8:	e59f20d4 	ldr	r2, [pc, #212]	; 37f994 <_ZN11DataSharing14getSharedValueEPKc+0x158>
  37f8bc:	e7941002 	ldr	r1, [r4, r2]
  37f8c0:	e59f20d0 	ldr	r2, [pc, #208]	; 37f998 <_ZN11DataSharing14getSharedValueEPKc+0x15c>
  37f8c4:	e5911000 	ldr	r1, [r1]
  37f8c8:	e7942002 	ldr	r2, [r4, r2]
  37f8cc:	e5922000 	ldr	r2, [r2]
  37f8d0:	e1a06000 	mov	r6, r0
  37f8d4:	e1a03000 	mov	r3, r0
  37f8d8:	e59d0000 	ldr	r0, [sp]
  37f8dc:	ebffc79d 	bl	371758 <_ZN7_JNIEnv22CallStaticObjectMethodEP7_jclassP10_jmethodIDz>
  37f8e0:	e59d3000 	ldr	r3, [sp]
  37f8e4:	e1a01006 	mov	r1, r6
  37f8e8:	e1a08000 	mov	r8, r0
  37f8ec:	e1a00003 	mov	r0, r3
  37f8f0:	e5933000 	ldr	r3, [r3]
  37f8f4:	e1a0e00f 	mov	lr, pc
  37f8f8:	e593f05c 	ldr	pc, [r3, #92]
  37f8fc:	e59d3000 	ldr	r3, [sp]
  37f900:	e3a02000 	mov	r2, #0	; 0x0
  37f904:	e1a01008 	mov	r1, r8
  37f908:	e1a00003 	mov	r0, r3
  37f90c:	e5933000 	ldr	r3, [r3]
  37f910:	e1a0e00f 	mov	lr, pc
  37f914:	e593f2a4 	ldr	pc, [r3, #676]
  37f918:	e28d2004 	add	r2, sp, #4	; 0x4
  37f91c:	e1a06000 	mov	r6, r0
  37f920:	e1a00005 	mov	r0, r5
  37f924:	e1a01006 	mov	r1, r6
  37f928:	eb23bbfb 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  37f92c:	e59d3000 	ldr	r3, [sp]
  37f930:	e1a02006 	mov	r2, r6
  37f934:	e1a01008 	mov	r1, r8
  37f938:	e1a00003 	mov	r0, r3
  37f93c:	e5933000 	ldr	r3, [r3]
  37f940:	e1a0e00f 	mov	lr, pc
  37f944:	e593f2a8 	ldr	pc, [r3, #680]
  37f948:	e59d3000 	ldr	r3, [sp]
  37f94c:	e1a01008 	mov	r1, r8
  37f950:	e1a00003 	mov	r0, r3
  37f954:	e5933000 	ldr	r3, [r3]
  37f958:	e1a0e00f 	mov	lr, pc
  37f95c:	e593f05c 	ldr	pc, [r3, #92]
  37f960:	e3570000 	cmp	r7, #0	; 0x0
  37f964:	0a000005 	beq	37f980 <_ZN11DataSharing14getSharedValueEPKc+0x144>
  37f968:	e794300a 	ldr	r3, [r4, sl]
  37f96c:	e5933000 	ldr	r3, [r3]
  37f970:	e1a00003 	mov	r0, r3
  37f974:	e5933000 	ldr	r3, [r3]
  37f978:	e1a0e00f 	mov	lr, pc
  37f97c:	e593f014 	ldr	pc, [r3, #20]
  37f980:	e1a00005 	mov	r0, r5
  37f984:	e28dd008 	add	sp, sp, #8	; 0x8
  37f988:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  37f98c:	00b05c58 	.word	0x00b05c58
  37f990:	000030c4 	.word	0x000030c4
  37f994:	00000ffc 	.word	0x00000ffc
  37f998:	00004694 	.word	0x00004694

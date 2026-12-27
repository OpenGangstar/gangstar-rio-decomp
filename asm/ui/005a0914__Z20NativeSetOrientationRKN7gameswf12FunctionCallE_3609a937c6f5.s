/* _Z20NativeSetOrientationRKN7gameswf12FunctionCallE
 * NativeSetOrientation(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1134
 * Address: 0x005a0914  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1134
 * Status: analysis listing
 */

005a0914 <_Z20NativeSetOrientationRKN7gameswf12FunctionCallE>:
  5a0914:	e92d4010 	push	{r4, lr}
  5a0918:	e5903014 	ldr	r3, [r0, #20]
  5a091c:	e590200c 	ldr	r2, [r0, #12]
  5a0920:	e24dd008 	sub	sp, sp, #8	; 0x8
  5a0924:	e59f4068 	ldr	r4, [pc, #104]	; 5a0994 <_Z20NativeSetOrientationRKN7gameswf12FunctionCallE+0x80>
  5a0928:	e0833083 	add	r3, r3, r3, lsl #1
  5a092c:	e5922000 	ldr	r2, [r2]
  5a0930:	e08f4004 	add	r4, pc, r4
  5a0934:	e0820103 	add	r0, r2, r3, lsl #2
  5a0938:	eb11de5e 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5a093c:	ec410b17 	vmov	d7, r0, r1
  5a0940:	eefd7bc7 	ftosizd	s15, d7
  5a0944:	ee171a90 	fmrs	r1, s15
  5a0948:	e3510000 	cmp	r1, #0	; 0x0
  5a094c:	0a000001 	beq	5a0958 <_Z20NativeSetOrientationRKN7gameswf12FunctionCallE+0x44>
  5a0950:	e3510002 	cmp	r1, #2	; 0x2
  5a0954:	13a01001 	movne	r1, #1	; 0x1
  5a0958:	e59f3038 	ldr	r3, [pc, #56]	; 5a0998 <_Z20NativeSetOrientationRKN7gameswf12FunctionCallE+0x84>
  5a095c:	e7943003 	ldr	r3, [r4, r3]
  5a0960:	e1a0400d 	mov	r4, sp
  5a0964:	e5930000 	ldr	r0, [r3]
  5a0968:	ebf7fc28 	bl	39fa10 <_ZN11Application21SetOrientationSettingENS_18OrientationSettingE>
  5a096c:	e1a0000d 	mov	r0, sp
  5a0970:	ebfad42a 	bl	455a20 <_ZN11PreferencesC1Ev>
  5a0974:	ebfada53 	bl	4572c8 <_ZN11Preferences18GetDefaultFilenameEv>
  5a0978:	e1a01000 	mov	r1, r0
  5a097c:	e1a0000d 	mov	r0, sp
  5a0980:	ebfad454 	bl	455ad8 <_ZN11Preferences13SampleAndSaveEPKc>
  5a0984:	e1a0000d 	mov	r0, sp
  5a0988:	ebfad43e 	bl	455a88 <_ZN11PreferencesD1Ev>
  5a098c:	e28dd008 	add	sp, sp, #8	; 0x8
  5a0990:	e8bd8010 	pop	{r4, pc}
  5a0994:	008e4b74 	.word	0x008e4b74
  5a0998:	000047e0 	.word	0x000047e0

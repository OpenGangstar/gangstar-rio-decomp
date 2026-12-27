/* _Z16NativeReleaseMapRKN7gameswf12FunctionCallE
 * NativeReleaseMap(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25452
 * Address: 0x005a57f4  Size: 0x214
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25452
 * Status: analysis listing
 */

005a57f4 <_Z16NativeReleaseMapRKN7gameswf12FunctionCallE>:
  5a57f4:	e92d4070 	push	{r4, r5, r6, lr}
  5a57f8:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  5a57fc:	e590200c 	ldr	r2, [r0, #12]
  5a5800:	e5903014 	ldr	r3, [r0, #20]
  5a5804:	e1a04000 	mov	r4, r0
  5a5808:	e24dd080 	sub	sp, sp, #128	; 0x80
  5a580c:	e5922000 	ldr	r2, [r2]
  5a5810:	e0833083 	add	r3, r3, r3, lsl #1
  5a5814:	e0820103 	add	r0, r2, r3, lsl #2
  5a5818:	eb11caa6 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5a581c:	e5943014 	ldr	r3, [r4, #20]
  5a5820:	e594200c 	ldr	r2, [r4, #12]
  5a5824:	e2433001 	sub	r3, r3, #1	; 0x1
  5a5828:	e5922000 	ldr	r2, [r2]
  5a582c:	e0833083 	add	r3, r3, r3, lsl #1
  5a5830:	ec410b19 	vmov	d9, r0, r1
  5a5834:	e0820103 	add	r0, r2, r3, lsl #2
  5a5838:	eb11ca9e 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5a583c:	eeb59bc0 	fcmpezd	d9
  5a5840:	eef1fa10 	fmstat
  5a5844:	ec410b18 	vmov	d8, r0, r1
  5a5848:	ca000002 	bgt	5a5858 <_Z16NativeReleaseMapRKN7gameswf12FunctionCallE+0x64>
  5a584c:	eeb58bc0 	fcmpezd	d8
  5a5850:	eef1fa10 	fmstat
  5a5854:	da00000d 	ble	5a5890 <_Z16NativeReleaseMapRKN7gameswf12FunctionCallE+0x9c>
  5a5858:	ebf7ad9f 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5a585c:	e5903014 	ldr	r3, [r0, #20]
  5a5860:	e5902010 	ldr	r2, [r0, #16]
  5a5864:	e0620003 	rsb	r0, r2, r3
  5a5868:	e1b00140 	asrs	r0, r0, #2
  5a586c:	15130004 	ldrne	r0, [r3, #-4]
  5a5870:	ebf97f3d 	bl	40556c <_ZN3glf11DynamicCastI12GSInGameMenu9StateBaseEEPT_PT0_>
  5a5874:	e2505000 	subs	r5, r0, #0	; 0x0
  5a5878:	0a000004 	beq	5a5890 <_Z16NativeReleaseMapRKN7gameswf12FunctionCallE+0x9c>
  5a587c:	e5d5307e 	ldrb	r3, [r5, #126]
  5a5880:	e3a02000 	mov	r2, #0	; 0x0
  5a5884:	e5c52078 	strb	r2, [r5, #120]
  5a5888:	e1530002 	cmp	r3, r2
  5a588c:	0a000002 	beq	5a589c <_Z16NativeReleaseMapRKN7gameswf12FunctionCallE+0xa8>
  5a5890:	e28dd080 	add	sp, sp, #128	; 0x80
  5a5894:	ecbd8b04 	vldmia	sp!, {d8-d9}
  5a5898:	e8bd8070 	pop	{r4, r5, r6, pc}
  5a589c:	e5c5307e 	strb	r3, [r5, #126]
  5a58a0:	ebfa2e87 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  5a58a4:	e1a04000 	mov	r4, r0
  5a58a8:	e5900004 	ldr	r0, [r0, #4]
  5a58ac:	ebfa2b61 	bl	430638 <_ZNK3GPS12isGPSEnabledEv>
  5a58b0:	e3500000 	cmp	r0, #0	; 0x0
  5a58b4:	1a00002c 	bne	5a596c <_Z16NativeReleaseMapRKN7gameswf12FunctionCallE+0x178>
  5a58b8:	eefd7bc9 	ftosizd	s15, d9
  5a58bc:	e1a00005 	mov	r0, r5
  5a58c0:	e28d1078 	add	r1, sp, #120	; 0x78
  5a58c4:	ee176a90 	fmrs	r6, s15
  5a58c8:	eefd7bc8 	ftosizd	s15, d8
  5a58cc:	e58d6078 	str	r6, [sp, #120]
  5a58d0:	ee175a90 	fmrs	r5, s15
  5a58d4:	edcd7a1f 	fsts	s15, [sp, #124]
  5a58d8:	ebf875aa 	bl	3c2f88 <_ZN12GSInGameMenu17setNewGPSPositionEN6glitch4core8vector2dIiEE>
  5a58dc:	e3500000 	cmp	r0, #0	; 0x0
  5a58e0:	0a000021 	beq	5a596c <_Z16NativeReleaseMapRKN7gameswf12FunctionCallE+0x178>
  5a58e4:	e59f310c 	ldr	r3, [pc, #268]	; 5a59f8 <_Z16NativeReleaseMapRKN7gameswf12FunctionCallE+0x204>
  5a58e8:	e28d0070 	add	r0, sp, #112	; 0x70
  5a58ec:	e28d2068 	add	r2, sp, #104	; 0x68
  5a58f0:	e58d6068 	str	r6, [sp, #104]
  5a58f4:	e79f3003 	ldr	r3, [pc, r3]
  5a58f8:	e58d506c 	str	r5, [sp, #108]
  5a58fc:	e5931000 	ldr	r1, [r3]
  5a5900:	ebfa3964 	bl	433e98 <_ZN3Map26getWorldPointInWorldCoordsERKN6glitch4core8vector2dIiEE>
  5a5904:	ed9d8a1c 	flds	s16, [sp, #112]
  5a5908:	eddd8a1d 	flds	s17, [sp, #116]
  5a590c:	ebf79479 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5a5910:	e59000c8 	ldr	r0, [r0, #200]
  5a5914:	e3500000 	cmp	r0, #0	; 0x0
  5a5918:	0a000009 	beq	5a5944 <_Z16NativeReleaseMapRKN7gameswf12FunctionCallE+0x150>
  5a591c:	eeb88ac8 	fsitos	s16, s16
  5a5920:	e28d1054 	add	r1, sp, #84	; 0x54
  5a5924:	e3a0202a 	mov	r2, #42	; 0x2a
  5a5928:	e3a03001 	mov	r3, #1	; 0x1
  5a592c:	eddf7a30 	flds	s15, [pc, #192]
  5a5930:	edcd7a17 	fsts	s15, [sp, #92]
  5a5934:	eef88ae8 	fsitos	s17, s17
  5a5938:	ed8d8a15 	fsts	s16, [sp, #84]
  5a593c:	edcd8a16 	fsts	s17, [sp, #88]
  5a5940:	ebfa3ccb 	bl	434c74 <_ZN7MiniMap22registerForMapTrackingEN6glitch4core8vector3dIfEEib>
  5a5944:	ebf7acf9 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5a5948:	e59f20ac 	ldr	r2, [pc, #172]	; 5a59fc <_Z16NativeReleaseMapRKN7gameswf12FunctionCallE+0x208>
  5a594c:	e28d4028 	add	r4, sp, #40	; 0x28
  5a5950:	e08f2002 	add	r2, pc, r2
  5a5954:	e1a01000 	mov	r1, r0
  5a5958:	e1a00004 	mov	r0, r4
  5a595c:	eb004065 	bl	5b5af8 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x2bd4>
  5a5960:	e1a00004 	mov	r0, r4
  5a5964:	eb0dcba3 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5a5968:	eaffffc8 	b	5a5890 <_Z16NativeReleaseMapRKN7gameswf12FunctionCallE+0x9c>
  5a596c:	e5940004 	ldr	r0, [r4, #4]
  5a5970:	ebfa2b30 	bl	430638 <_ZNK3GPS12isGPSEnabledEv>
  5a5974:	e3500000 	cmp	r0, #0	; 0x0
  5a5978:	1a000013 	bne	5a59cc <_Z16NativeReleaseMapRKN7gameswf12FunctionCallE+0x1d8>
  5a597c:	e1a00004 	mov	r0, r4
  5a5980:	ebfa2e7d 	bl	43137c <_ZN10GPSManager16disableManualGPSEv>
  5a5984:	ebf7945b 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  5a5988:	e59000c8 	ldr	r0, [r0, #200]
  5a598c:	e3500000 	cmp	r0, #0	; 0x0
  5a5990:	0a000001 	beq	5a599c <_Z16NativeReleaseMapRKN7gameswf12FunctionCallE+0x1a8>
  5a5994:	e3a0102a 	mov	r1, #42	; 0x2a
  5a5998:	ebfa3cfc 	bl	434d90 <_ZN7MiniMap24deregisterForMapTrackingEi>
  5a599c:	e59f305c 	ldr	r3, [pc, #92]	; 5a5a00 <_Z16NativeReleaseMapRKN7gameswf12FunctionCallE+0x20c>
  5a59a0:	e3e04000 	mvn	r4, #0	; 0x0
  5a59a4:	e79f3003 	ldr	r3, [pc, r3]
  5a59a8:	e5834004 	str	r4, [r3, #4]
  5a59ac:	e5834000 	str	r4, [r3]
  5a59b0:	ebf7ac15 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5a59b4:	e28d1060 	add	r1, sp, #96	; 0x60
  5a59b8:	e5900018 	ldr	r0, [r0, #24]
  5a59bc:	e58d4064 	str	r4, [sp, #100]
  5a59c0:	e58d4060 	str	r4, [sp, #96]
  5a59c4:	eb00754a 	bl	5c2ef4 <_ZN16InGameMenuLayout18drawGpsDestinationEN6glitch4core8vector2dIiEE>
  5a59c8:	eaffffb0 	b	5a5890 <_Z16NativeReleaseMapRKN7gameswf12FunctionCallE+0x9c>
  5a59cc:	ebf7acd7 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5a59d0:	e59f202c 	ldr	r2, [pc, #44]	; 5a5a04 <_Z16NativeReleaseMapRKN7gameswf12FunctionCallE+0x210>
  5a59d4:	e1a0500d 	mov	r5, sp
  5a59d8:	e08f2002 	add	r2, pc, r2
  5a59dc:	e1a01000 	mov	r1, r0
  5a59e0:	e1a0000d 	mov	r0, sp
  5a59e4:	eb004043 	bl	5b5af8 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x2bd4>
  5a59e8:	e1a0000d 	mov	r0, sp
  5a59ec:	eb0dcb81 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5a59f0:	eaffffe1 	b	5a597c <_Z16NativeReleaseMapRKN7gameswf12FunctionCallE+0x188>
  5a59f4:	00000000 	.word	0x00000000
  5a59f8:	008e30f4 	.word	0x008e30f4
  5a59fc:	007aa4f0 	.word	0x007aa4f0
  5a5a00:	008e203c 	.word	0x008e203c
  5a5a04:	007aa468 	.word	0x007aa468

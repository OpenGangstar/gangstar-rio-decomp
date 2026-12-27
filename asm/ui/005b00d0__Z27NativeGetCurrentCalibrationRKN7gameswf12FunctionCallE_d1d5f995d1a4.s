/* _Z27NativeGetCurrentCalibrationRKN7gameswf12FunctionCallE
 * NativeGetCurrentCalibration(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35822
 * Address: 0x005b00d0  Size: 0x110
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35822
 * Status: analysis listing
 */

005b00d0 <_Z27NativeGetCurrentCalibrationRKN7gameswf12FunctionCallE>:
  5b00d0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5b00d4:	ed2d8b02 	vstmdb	sp!, {d8}
  5b00d8:	e59f40f0 	ldr	r4, [pc, #240]	; 5b01d0 <_Z27NativeGetCurrentCalibrationRKN7gameswf12FunctionCallE+0x100>
  5b00dc:	e59f20f0 	ldr	r2, [pc, #240]	; 5b01d4 <_Z27NativeGetCurrentCalibrationRKN7gameswf12FunctionCallE+0x104>
  5b00e0:	e3073ad8 	movw	r3, #31448	; 0x7ad8
  5b00e4:	e08f4004 	add	r4, pc, r4
  5b00e8:	e3403001 	movt	r3, #1	; 0x1
  5b00ec:	e24dd0d4 	sub	sp, sp, #212	; 0xd4
  5b00f0:	e1a07000 	mov	r7, r0
  5b00f4:	e7942002 	ldr	r2, [r4, r2]
  5b00f8:	e28d60bc 	add	r6, sp, #188	; 0xbc
  5b00fc:	e1a0500d 	mov	r5, sp
  5b0100:	e5922000 	ldr	r2, [r2]
  5b0104:	e1a00002 	mov	r0, r2
  5b0108:	e7923003 	ldr	r3, [r2, r3]
  5b010c:	ed938a12 	flds	s16, [r3, #72]
  5b0110:	ebf7becc 	bl	39fc48 <_ZNK11Application19isLandscapeReversedEv>
  5b0114:	eddf7a2b 	flds	s15, [pc, #172]
  5b0118:	e3500000 	cmp	r0, #0	; 0x0
  5b011c:	e59f00b4 	ldr	r0, [pc, #180]	; 5b01d8 <_Z27NativeGetCurrentCalibrationRKN7gameswf12FunctionCallE+0x108>
  5b0120:	1eb18a48 	fnegsne	s16, s16
  5b0124:	e08f0000 	add	r0, pc, r0
  5b0128:	ee287a27 	fmuls	s14, s16, s15
  5b012c:	eddf7a26 	flds	s15, [pc, #152]
  5b0130:	ee878a27 	fdivs	s16, s14, s15
  5b0134:	eeb77ac8 	fcvtds	d7, s16
  5b0138:	eebd8ac8 	ftosizs	s16, s16
  5b013c:	ec532b17 	vmov	r2, r3, d7
  5b0140:	ebf70110 	bl	370588 <_ZN3glf11GlobalsBaseD1Ev-0xfc0>
  5b0144:	e1a0000d 	mov	r0, sp
  5b0148:	eb001d61 	bl	5b76d4 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x47b0>
  5b014c:	e28d0008 	add	r0, sp, #8	; 0x8
  5b0150:	ee181a10 	fmrs	r1, s16
  5b0154:	eb1ad662 	bl	c65ae4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2d9a8>
  5b0158:	e59f307c 	ldr	r3, [pc, #124]	; 5b01dc <_Z27NativeGetCurrentCalibrationRKN7gameswf12FunctionCallE+0x10c>
  5b015c:	e28d10d0 	add	r1, sp, #208	; 0xd0
  5b0160:	e1a0000d 	mov	r0, sp
  5b0164:	e7943003 	ldr	r3, [r4, r3]
  5b0168:	e283300c 	add	r3, r3, #12	; 0xc
  5b016c:	e5213008 	str	r3, [r1, #-8]!
  5b0170:	eb000a58 	bl	5b2ad8 <_ZStrsIcSt11char_traitsIcE13GameAllocatorIcEERSt13basic_istreamIT_T0_ES8_RSbIS5_S6_T1_E>
  5b0174:	e5974000 	ldr	r4, [r7]
  5b0178:	e1a00006 	mov	r0, r6
  5b017c:	e59d10c8 	ldr	r1, [sp, #200]
  5b0180:	e3a03000 	mov	r3, #0	; 0x0
  5b0184:	e5cd30bd 	strb	r3, [sp, #189]
  5b0188:	e5cd30bc 	strb	r3, [sp, #188]
  5b018c:	eb11a446 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5b0190:	e1a01006 	mov	r1, r6
  5b0194:	e1a00004 	mov	r0, r4
  5b0198:	eb11a0ef 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  5b019c:	e1a00006 	mov	r0, r6
  5b01a0:	eb11a1c8 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5b01a4:	e59d00c8 	ldr	r0, [sp, #200]
  5b01a8:	e28d10cc 	add	r1, sp, #204	; 0xcc
  5b01ac:	e240000c 	sub	r0, r0, #12	; 0xc
  5b01b0:	ebf953aa 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5b01b4:	e1a0000d 	mov	r0, sp
  5b01b8:	eb1ae5a8 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  5b01bc:	e28dd0d4 	add	sp, sp, #212	; 0xd4
  5b01c0:	ecbd8b02 	vldmia	sp!, {d8}
  5b01c4:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5b01c8:	43340000 	.word	0x43340000
  5b01cc:	4048f5c3 	.word	0x4048f5c3
  5b01d0:	008d53c0 	.word	0x008d53c0
  5b01d4:	000047e0 	.word	0x000047e0
  5b01d8:	007a0350 	.word	0x007a0350
  5b01dc:	000041b8 	.word	0x000041b8

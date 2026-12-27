/* _ZN7JetpackC1Eb
 * Jetpack::Jetpack(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4900
 * Address: 0x004ebcf4  Size: 0x2e4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 4900
 * Status: analysis listing
 */

004ebcf4 <_ZN7JetpackC1Eb>:
  4ebcf4:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  4ebcf8:	ed2d8b02 	vstmdb	sp!, {d8}
  4ebcfc:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  4ebd00:	ed9f8aae 	flds	s16, [pc, #696]
  4ebd04:	e1a04000 	mov	r4, r0
  4ebd08:	eb04b82f 	bl	619dcc <_ZN7VehicleC2Eb>
  4ebd0c:	eef77a00 	fconsts	s15, #112
  4ebd10:	e59f62ac 	ldr	r6, [pc, #684]	; 4ebfc4 <_ZN7JetpackC1Eb+0x2d0>
  4ebd14:	e59f32ac 	ldr	r3, [pc, #684]	; 4ebfc8 <_ZN7JetpackC1Eb+0x2d4>
  4ebd18:	e2840e8e 	add	r0, r4, #2272	; 0x8e0
  4ebd1c:	e08f6006 	add	r6, pc, r6
  4ebd20:	e59f22a4 	ldr	r2, [pc, #676]	; 4ebfcc <_ZN7JetpackC1Eb+0x2d8>
  4ebd24:	e59f72a4 	ldr	r7, [pc, #676]	; 4ebfd0 <_ZN7JetpackC1Eb+0x2dc>
  4ebd28:	e3a05000 	mov	r5, #0	; 0x0
  4ebd2c:	e7963003 	ldr	r3, [r6, r3]
  4ebd30:	e2800008 	add	r0, r0, #8	; 0x8
  4ebd34:	e7962002 	ldr	r2, [r6, r2]
  4ebd38:	e3e08000 	mvn	r8, #0	; 0x0
  4ebd3c:	e7961007 	ldr	r1, [r6, r7]
  4ebd40:	e283cf7b 	add	ip, r3, #492	; 0x1ec
  4ebd44:	e2833008 	add	r3, r3, #8	; 0x8
  4ebd48:	e5843000 	str	r3, [r4]
  4ebd4c:	e3a03e85 	mov	r3, #2128	; 0x850
  4ebd50:	e584c004 	str	ip, [r4, #4]
  4ebd54:	e282200c 	add	r2, r2, #12	; 0xc
  4ebd58:	e3e09000 	mvn	r9, #0	; 0x0
  4ebd5c:	e5842844 	str	r2, [r4, #2116]
  4ebd60:	e2812008 	add	r2, r1, #8	; 0x8
  4ebd64:	e5842848 	str	r2, [r4, #2120]
  4ebd68:	ee172a90 	fmrs	r2, s15
  4ebd6c:	e584283c 	str	r2, [r4, #2108]
  4ebd70:	e3e02000 	mvn	r2, #0	; 0x0
  4ebd74:	e584287c 	str	r2, [r4, #2172]
  4ebd78:	e18480f3 	strd	r8, [r4, r3]
  4ebd7c:	ee183a10 	fmrs	r3, s16
  4ebd80:	e5842874 	str	r2, [r4, #2164]
  4ebd84:	e584381c 	str	r3, [r4, #2076]
  4ebd88:	e5843880 	str	r3, [r4, #2176]
  4ebd8c:	e5843884 	str	r3, [r4, #2180]
  4ebd90:	e5843888 	str	r3, [r4, #2184]
  4ebd94:	e584388c 	str	r3, [r4, #2188]
  4ebd98:	e5843890 	str	r3, [r4, #2192]
  4ebd9c:	e5843894 	str	r3, [r4, #2196]
  4ebda0:	e5843898 	str	r3, [r4, #2200]
  4ebda4:	e5842878 	str	r2, [r4, #2168]
  4ebda8:	ee172a90 	fmrs	r2, s15
  4ebdac:	e5845820 	str	r5, [r4, #2080]
  4ebdb0:	e5845824 	str	r5, [r4, #2084]
  4ebdb4:	e5845828 	str	r5, [r4, #2088]
  4ebdb8:	e584582c 	str	r5, [r4, #2092]
  4ebdbc:	e5845830 	str	r5, [r4, #2096]
  4ebdc0:	e5845834 	str	r5, [r4, #2100]
  4ebdc4:	e5845838 	str	r5, [r4, #2104]
  4ebdc8:	e5845858 	str	r5, [r4, #2136]
  4ebdcc:	e584585c 	str	r5, [r4, #2140]
  4ebdd0:	e5845860 	str	r5, [r4, #2144]
  4ebdd4:	e5845864 	str	r5, [r4, #2148]
  4ebdd8:	e5845868 	str	r5, [r4, #2152]
  4ebddc:	e5c45870 	strb	r5, [r4, #2160]
  4ebde0:	e584389c 	str	r3, [r4, #2204]
  4ebde4:	e58428a0 	str	r2, [r4, #2208]
  4ebde8:	e58438a4 	str	r3, [r4, #2212]
  4ebdec:	e58438a8 	str	r3, [r4, #2216]
  4ebdf0:	e58438ac 	str	r3, [r4, #2220]
  4ebdf4:	e58438b0 	str	r3, [r4, #2224]
  4ebdf8:	e58458b4 	str	r5, [r4, #2228]
  4ebdfc:	e58458b8 	str	r5, [r4, #2232]
  4ebe00:	e58458bc 	str	r5, [r4, #2236]
  4ebe04:	e58458c0 	str	r5, [r4, #2240]
  4ebe08:	e58458c4 	str	r5, [r4, #2244]
  4ebe0c:	e58458c8 	str	r5, [r4, #2248]
  4ebe10:	e58458cc 	str	r5, [r4, #2252]
  4ebe14:	e58458d0 	str	r5, [r4, #2256]
  4ebe18:	e58458d4 	str	r5, [r4, #2260]
  4ebe1c:	e58458d8 	str	r5, [r4, #2264]
  4ebe20:	e58458dc 	str	r5, [r4, #2268]
  4ebe24:	e58458e0 	str	r5, [r4, #2272]
  4ebe28:	e5c458e4 	strb	r5, [r4, #2276]
  4ebe2c:	e5c458e5 	strb	r5, [r4, #2277]
  4ebe30:	eb04b66d 	bl	6197ec <_ZN7Vehicle13LightNodeInfoC1Ev>
  4ebe34:	e59f1198 	ldr	r1, [pc, #408]	; 4ebfd4 <_ZN7JetpackC1Eb+0x2e0>
  4ebe38:	e3a03001 	mov	r3, #1	; 0x1
  4ebe3c:	e5c45324 	strb	r5, [r4, #804]
  4ebe40:	e58432dc 	str	r3, [r4, #732]
  4ebe44:	e08f1001 	add	r1, pc, r1
  4ebe48:	e3a03002 	mov	r3, #2	; 0x2
  4ebe4c:	e3a00050 	mov	r0, #80	; 0x50
  4ebe50:	e3a02084 	mov	r2, #132	; 0x84
  4ebe54:	ebfa8114 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4ebe58:	ed808a03 	fsts	s16, [r0, #12]
  4ebe5c:	ed808a04 	fsts	s16, [r0, #16]
  4ebe60:	e5805000 	str	r5, [r0]
  4ebe64:	ed808a05 	fsts	s16, [r0, #20]
  4ebe68:	e5805004 	str	r5, [r0, #4]
  4ebe6c:	ed808a06 	fsts	s16, [r0, #24]
  4ebe70:	e5c05008 	strb	r5, [r0, #8]
  4ebe74:	ed808a07 	fsts	s16, [r0, #28]
  4ebe78:	ed808a08 	fsts	s16, [r0, #32]
  4ebe7c:	ed808a09 	fsts	s16, [r0, #36]
  4ebe80:	ed808a0a 	fsts	s16, [r0, #40]
  4ebe84:	ed808a0b 	fsts	s16, [r0, #44]
  4ebe88:	ed808a0c 	fsts	s16, [r0, #48]
  4ebe8c:	e5c05034 	strb	r5, [r0, #52]
  4ebe90:	ed808a0e 	fsts	s16, [r0, #56]
  4ebe94:	ed808a0f 	fsts	s16, [r0, #60]
  4ebe98:	ed808a10 	fsts	s16, [r0, #64]
  4ebe9c:	e5805044 	str	r5, [r0, #68]
  4ebea0:	e5c05048 	strb	r5, [r0, #72]
  4ebea4:	ed808a13 	fsts	s16, [r0, #76]
  4ebea8:	e59432dc 	ldr	r3, [r4, #732]
  4ebeac:	e58402e0 	str	r0, [r4, #736]
  4ebeb0:	e1530005 	cmp	r3, r5
  4ebeb4:	da00001d 	ble	4ebf30 <_ZN7JetpackC1Eb+0x23c>
  4ebeb8:	e1a01005 	mov	r1, r5
  4ebebc:	e1a02005 	mov	r2, r5
  4ebec0:	ea000000 	b	4ebec8 <_ZN7JetpackC1Eb+0x1d4>
  4ebec4:	e59402e0 	ldr	r0, [r4, #736]
  4ebec8:	e0803005 	add	r3, r0, r5
  4ebecc:	e7802005 	str	r2, [r0, r5]
  4ebed0:	ed838a13 	fsts	s16, [r3, #76]
  4ebed4:	ed838a03 	fsts	s16, [r3, #12]
  4ebed8:	e5832004 	str	r2, [r3, #4]
  4ebedc:	ed838a04 	fsts	s16, [r3, #16]
  4ebee0:	e5c32008 	strb	r2, [r3, #8]
  4ebee4:	ed838a05 	fsts	s16, [r3, #20]
  4ebee8:	ed838a06 	fsts	s16, [r3, #24]
  4ebeec:	ed838a07 	fsts	s16, [r3, #28]
  4ebef0:	ed838a08 	fsts	s16, [r3, #32]
  4ebef4:	ed838a09 	fsts	s16, [r3, #36]
  4ebef8:	ed838a0a 	fsts	s16, [r3, #40]
  4ebefc:	ed838a0b 	fsts	s16, [r3, #44]
  4ebf00:	ed838a0c 	fsts	s16, [r3, #48]
  4ebf04:	e5c32034 	strb	r2, [r3, #52]
  4ebf08:	ed838a10 	fsts	s16, [r3, #64]
  4ebf0c:	ed838a0f 	fsts	s16, [r3, #60]
  4ebf10:	ed838a0e 	fsts	s16, [r3, #56]
  4ebf14:	e5832044 	str	r2, [r3, #68]
  4ebf18:	e5c32048 	strb	r2, [r3, #72]
  4ebf1c:	e2811001 	add	r1, r1, #1	; 0x1
  4ebf20:	e59432dc 	ldr	r3, [r4, #732]
  4ebf24:	e2855050 	add	r5, r5, #80	; 0x50
  4ebf28:	e1530001 	cmp	r3, r1
  4ebf2c:	caffffe4 	bgt	4ebec4 <_ZN7JetpackC1Eb+0x1d0>
  4ebf30:	e7962007 	ldr	r2, [r6, r7]
  4ebf34:	e28d5028 	add	r5, sp, #40	; 0x28
  4ebf38:	e2840e82 	add	r0, r4, #2080	; 0x820
  4ebf3c:	e1a0100d 	mov	r1, sp
  4ebf40:	e2822008 	add	r2, r2, #8	; 0x8
  4ebf44:	e2800004 	add	r0, r0, #4	; 0x4
  4ebf48:	e5252028 	str	r2, [r5, #-40]!
  4ebf4c:	e3a03000 	mov	r3, #0	; 0x0
  4ebf50:	e3e06000 	mvn	r6, #0	; 0x0
  4ebf54:	e58d3020 	str	r3, [sp, #32]
  4ebf58:	e58d3010 	str	r3, [sp, #16]
  4ebf5c:	e3e07000 	mvn	r7, #0	; 0x0
  4ebf60:	e58d3014 	str	r3, [sp, #20]
  4ebf64:	e58d3018 	str	r3, [sp, #24]
  4ebf68:	e58d301c 	str	r3, [sp, #28]
  4ebf6c:	e1cd60f8 	strd	r6, [sp, #8]
  4ebf70:	eb00c72a 	bl	51dc20 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2d64>
  4ebf74:	e1a0000d 	mov	r0, sp
  4ebf78:	e2846d23 	add	r6, r4, #2240	; 0x8c0
  4ebf7c:	eb10b21d 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4ebf80:	e2840e83 	add	r0, r4, #2096	; 0x830
  4ebf84:	eb00c5aa 	bl	51d634 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2778>
  4ebf88:	e2840e8d 	add	r0, r4, #2256	; 0x8d0
  4ebf8c:	e2800008 	add	r0, r0, #8	; 0x8
  4ebf90:	eb00c7e5 	bl	51df2c <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x3070>
  4ebf94:	e2840e8b 	add	r0, r4, #2224	; 0x8b0
  4ebf98:	e2800004 	add	r0, r0, #4	; 0x4
  4ebf9c:	eb00c7e2 	bl	51df2c <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x3070>
  4ebfa0:	e1a00006 	mov	r0, r6
  4ebfa4:	eb00c7e0 	bl	51df2c <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x3070>
  4ebfa8:	e286000c 	add	r0, r6, #12	; 0xc
  4ebfac:	eb00c7de 	bl	51df2c <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x3070>
  4ebfb0:	e1a00004 	mov	r0, r4
  4ebfb4:	e28dd02c 	add	sp, sp, #44	; 0x2c
  4ebfb8:	ecbd8b02 	vldmia	sp!, {d8}
  4ebfbc:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  4ebfc0:	00000000 	.word	0x00000000
  4ebfc4:	00999788 	.word	0x00999788
  4ebfc8:	00004518 	.word	0x00004518
  4ebfcc:	000041b8 	.word	0x000041b8
  4ebfd0:	00002e28 	.word	0x00002e28
  4ebfd4:	00857c50 	.word	0x00857c50

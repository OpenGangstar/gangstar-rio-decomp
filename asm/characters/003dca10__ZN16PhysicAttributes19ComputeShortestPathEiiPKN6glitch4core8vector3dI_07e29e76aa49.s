/* _ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi
 * PhysicAttributes::ComputeShortestPath(int, int, glitch::core::vector3d<float> const*, LevelObject*, TriangleUID*, glitch::core::vector3d<float> const*, LevelObject*, TriangleUID*, bool, bool, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18155
 * Address: 0x003dca10  Size: 0x1b58
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 18155
 * Status: analysis listing
 */

003dca10 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi>:
  3dca10:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3dca14:	ed2d8b0e 	vstmdb	sp!, {d8-d14}
  3dca18:	e1a04000 	mov	r4, r0
  3dca1c:	ed9f8af2 	flds	s16, [pc, #968]
  3dca20:	e24ddfb1 	sub	sp, sp, #708	; 0x2c4
  3dca24:	e59f0398 	ldr	r0, [pc, #920]	; 3dcdc4 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x3b4>
  3dca28:	e1a09002 	mov	r9, r2
  3dca2c:	ed8d8a97 	fsts	s16, [sp, #604]
  3dca30:	e28d2f9e 	add	r2, sp, #632	; 0x278
  3dca34:	e59dc320 	ldr	ip, [sp, #800]
  3dca38:	e58d2044 	str	r2, [sp, #68]
  3dca3c:	e08f0000 	add	r0, pc, r0
  3dca40:	e58d1040 	str	r1, [sp, #64]
  3dca44:	ed8d8a98 	fsts	s16, [sp, #608]
  3dca48:	e28d1d0a 	add	r1, sp, #640	; 0x280
  3dca4c:	e58d0020 	str	r0, [sp, #32]
  3dca50:	e58d1024 	str	r1, [sp, #36]
  3dca54:	e28d0e27 	add	r0, sp, #624	; 0x270
  3dca58:	e58d1280 	str	r1, [sp, #640]
  3dca5c:	ed8d8a99 	fsts	s16, [sp, #612]
  3dca60:	e58d0028 	str	r0, [sp, #40]
  3dca64:	e35c0000 	cmp	ip, #0	; 0x0
  3dca68:	e58d1284 	str	r1, [sp, #644]
  3dca6c:	e28d1f9a 	add	r1, sp, #616	; 0x268
  3dca70:	e58d2278 	str	r2, [sp, #632]
  3dca74:	e3e02000 	mvn	r2, #0	; 0x0
  3dca78:	e58d1048 	str	r1, [sp, #72]
  3dca7c:	e3a01001 	mov	r1, #1	; 0x1
  3dca80:	e58d22b0 	str	r2, [sp, #688]
  3dca84:	e5c41085 	strb	r1, [r4, #133]
  3dca88:	ed8d8a94 	fsts	s16, [sp, #592]
  3dca8c:	e59d1028 	ldr	r1, [sp, #40]
  3dca90:	ed8d8a95 	fsts	s16, [sp, #596]
  3dca94:	e59d0044 	ldr	r0, [sp, #68]
  3dca98:	ed8d8a96 	fsts	s16, [sp, #600]
  3dca9c:	e58d22b4 	str	r2, [sp, #692]
  3dcaa0:	e58d1270 	str	r1, [sp, #624]
  3dcaa4:	e58d027c 	str	r0, [sp, #636]
  3dcaa8:	e58d1274 	str	r1, [sp, #628]
  3dcaac:	e59d0048 	ldr	r0, [sp, #72]
  3dcab0:	e5dd1338 	ldrb	r1, [sp, #824]
  3dcab4:	e59da32c 	ldr	sl, [sp, #812]
  3dcab8:	e58d0268 	str	r0, [sp, #616]
  3dcabc:	e58d026c 	str	r0, [sp, #620]
  3dcac0:	e58d102c 	str	r1, [sp, #44]
  3dcac4:	0a000411 	beq	3ddb10 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1100>
  3dcac8:	e59c302c 	ldr	r3, [ip, #44]
  3dcacc:	e5933094 	ldr	r3, [r3, #148]
  3dcad0:	e5933000 	ldr	r3, [r3]
  3dcad4:	e1530002 	cmp	r3, r2
  3dcad8:	e58d32b4 	str	r3, [sp, #692]
  3dcadc:	0a0003eb 	beq	3dda90 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1080>
  3dcae0:	e1a0100c 	mov	r1, ip
  3dcae4:	e59c3000 	ldr	r3, [ip]
  3dcae8:	e28d0f91 	add	r0, sp, #580	; 0x244
  3dcaec:	e1a0e00f 	mov	lr, pc
  3dcaf0:	e593f06c 	ldr	pc, [r3, #108]
  3dcaf4:	eddd7a91 	flds	s15, [sp, #580]
  3dcaf8:	edcd7a97 	fsts	s15, [sp, #604]
  3dcafc:	eddd7a92 	flds	s15, [sp, #584]
  3dcb00:	edcd7a98 	fsts	s15, [sp, #608]
  3dcb04:	eddd7a93 	flds	s15, [sp, #588]
  3dcb08:	edcd7a99 	fsts	s15, [sp, #612]
  3dcb0c:	e35a0000 	cmp	sl, #0	; 0x0
  3dcb10:	0a0003e3 	beq	3ddaa4 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1094>
  3dcb14:	e59a302c 	ldr	r3, [sl, #44]
  3dcb18:	e28d0f79 	add	r0, sp, #484	; 0x1e4
  3dcb1c:	e59a2000 	ldr	r2, [sl]
  3dcb20:	e1a0100a 	mov	r1, sl
  3dcb24:	e5933094 	ldr	r3, [r3, #148]
  3dcb28:	e5933000 	ldr	r3, [r3]
  3dcb2c:	e58d32b0 	str	r3, [sp, #688]
  3dcb30:	e1a0e00f 	mov	lr, pc
  3dcb34:	e592f06c 	ldr	pc, [r2, #108]
  3dcb38:	e59d32b0 	ldr	r3, [sp, #688]
  3dcb3c:	eddd7a79 	flds	s15, [sp, #484]
  3dcb40:	edc47a12 	fsts	s15, [r4, #72]
  3dcb44:	e3730001 	cmn	r3, #1	; 0x1
  3dcb48:	eddd7a7a 	flds	s15, [sp, #488]
  3dcb4c:	edc47a13 	fsts	s15, [r4, #76]
  3dcb50:	eddd7a7b 	flds	s15, [sp, #492]
  3dcb54:	edc47a14 	fsts	s15, [r4, #80]
  3dcb58:	0a0003e7 	beq	3ddafc <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x10ec>
  3dcb5c:	e1a0100a 	mov	r1, sl
  3dcb60:	e59a3000 	ldr	r3, [sl]
  3dcb64:	e28d0f76 	add	r0, sp, #472	; 0x1d8
  3dcb68:	e1a0e00f 	mov	lr, pc
  3dcb6c:	e593f06c 	ldr	pc, [r3, #108]
  3dcb70:	eddd7a76 	flds	s15, [sp, #472]
  3dcb74:	edcd7a94 	fsts	s15, [sp, #592]
  3dcb78:	eddd7a77 	flds	s15, [sp, #476]
  3dcb7c:	edcd7a95 	fsts	s15, [sp, #596]
  3dcb80:	eddd7a78 	flds	s15, [sp, #480]
  3dcb84:	edcd7a96 	fsts	s15, [sp, #600]
  3dcb88:	e5d43085 	ldrb	r3, [r4, #133]
  3dcb8c:	e3530000 	cmp	r3, #0	; 0x0
  3dcb90:	0a000002 	beq	3dcba0 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x190>
  3dcb94:	e59d102c 	ldr	r1, [sp, #44]
  3dcb98:	e3510000 	cmp	r1, #0	; 0x0
  3dcb9c:	0a0003ed 	beq	3ddb58 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1148>
  3dcba0:	eddf7a91 	flds	s15, [pc, #580]
  3dcba4:	edc47a1c 	fsts	s15, [r4, #112]
  3dcba8:	edc47a18 	fsts	s15, [r4, #96]
  3dcbac:	edc47a1b 	fsts	s15, [r4, #108]
  3dcbb0:	edc47a1a 	fsts	s15, [r4, #104]
  3dcbb4:	e59fa20c 	ldr	sl, [pc, #524]	; 3dcdc8 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x3b8>
  3dcbb8:	e59d0020 	ldr	r0, [sp, #32]
  3dcbbc:	e3a03000 	mov	r3, #0	; 0x0
  3dcbc0:	edc47a1d 	fsts	s15, [r4, #116]
  3dcbc4:	e5c43064 	strb	r3, [r4, #100]
  3dcbc8:	e5c43065 	strb	r3, [r4, #101]
  3dcbcc:	e790200a 	ldr	r2, [r0, sl]
  3dcbd0:	e3a00020 	mov	r0, #32	; 0x20
  3dcbd4:	e5c43066 	strb	r3, [r4, #102]
  3dcbd8:	e5c43084 	strb	r3, [r4, #132]
  3dcbdc:	e1d210b0 	ldrh	r1, [r2]
  3dcbe0:	ed9d8a97 	flds	s16, [sp, #604]
  3dcbe4:	e59d72b4 	ldr	r7, [sp, #692]
  3dcbe8:	eddd8a94 	flds	s17, [sp, #592]
  3dcbec:	e2811001 	add	r1, r1, #1	; 0x1
  3dcbf0:	ed9d9a98 	flds	s18, [sp, #608]
  3dcbf4:	eddd9a95 	flds	s19, [sp, #596]
  3dcbf8:	e6ff1071 	uxth	r1, r1
  3dcbfc:	e1c210b0 	strh	r1, [r2]
  3dcc00:	e3510b01 	cmp	r1, #1024	; 0x400
  3dcc04:	a1c230b0 	strhge	r3, [r2]
  3dcc08:	ebfebdd6 	bl	38c368 <_Z11CustomAllocj>
  3dcc0c:	e3700008 	cmn	r0, #8	; 0x8
  3dcc10:	0a00000e 	beq	3dcc50 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x240>
  3dcc14:	ee387a68 	fsubs	s14, s16, s17
  3dcc18:	eddf7a73 	flds	s15, [pc, #460]
  3dcc1c:	edc07a05 	fsts	s15, [r0, #20]
  3dcc20:	e3a03000 	mov	r3, #0	; 0x0
  3dcc24:	e5807008 	str	r7, [r0, #8]
  3dcc28:	e1c031bc 	strh	r3, [r0, #28]
  3dcc2c:	e580300c 	str	r3, [r0, #12]
  3dcc30:	e1c031b8 	strh	r3, [r0, #24]
  3dcc34:	e1c031ba 	strh	r3, [r0, #26]
  3dcc38:	ee399a69 	fsubs	s18, s18, s19
  3dcc3c:	eeb07ac7 	fabss	s14, s14
  3dcc40:	eeb09ac9 	fabss	s18, s18
  3dcc44:	ee377a09 	fadds	s14, s14, s18
  3dcc48:	ee777a27 	fadds	s15, s14, s15
  3dcc4c:	edc07a04 	fsts	s15, [r0, #16]
  3dcc50:	e59d1044 	ldr	r1, [sp, #68]
  3dcc54:	eb2179f1 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  3dcc58:	e59d1270 	ldr	r1, [sp, #624]
  3dcc5c:	e59d32b0 	ldr	r3, [sp, #688]
  3dcc60:	e28d0d0b 	add	r0, sp, #704	; 0x2c0
  3dcc64:	e58d1050 	str	r1, [sp, #80]
  3dcc68:	e5203028 	str	r3, [r0, #-40]!
  3dcc6c:	ebffe9ba 	bl	3d735c <_ZN16PhysicAttributes14FindMaterialIDE11TriangleUID>
  3dcc70:	e59f3154 	ldr	r3, [pc, #340]	; 3dcdcc <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x3bc>
  3dcc74:	e59dc020 	ldr	ip, [sp, #32]
  3dcc78:	e0892189 	add	r2, r9, r9, lsl #3
  3dcc7c:	eddf7a4f 	flds	s15, [pc, #316]
  3dcc80:	e79c3003 	ldr	r3, [ip, r3]
  3dcc84:	e0822000 	add	r2, r2, r0
  3dcc88:	e0832102 	add	r2, r3, r2, lsl #2
  3dcc8c:	ed927a00 	flds	s14, [r2]
  3dcc90:	eeb47a67 	fcmps	s14, s15
  3dcc94:	eef1fa10 	fmstat
  3dcc98:	13a0e000 	movne	lr, #0	; 0x0
  3dcc9c:	1a000055 	bne	3dcdf8 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x3e8>
  3dcca0:	e28d1f55 	add	r1, sp, #340	; 0x154
  3dcca4:	e28d2f52 	add	r2, sp, #328	; 0x148
  3dcca8:	e1a00004 	mov	r0, r4
  3dccac:	eddd7a94 	flds	s15, [sp, #592]
  3dccb0:	e59d72b0 	ldr	r7, [sp, #688]
  3dccb4:	edcd7a55 	fsts	s15, [sp, #340]
  3dccb8:	eddd7a95 	flds	s15, [sp, #596]
  3dccbc:	edcd7a56 	fsts	s15, [sp, #344]
  3dccc0:	eddd7a96 	flds	s15, [sp, #600]
  3dccc4:	edcd7a57 	fsts	s15, [sp, #348]
  3dccc8:	eddd7a97 	flds	s15, [sp, #604]
  3dcccc:	edcd7a52 	fsts	s15, [sp, #328]
  3dccd0:	eddd7a98 	flds	s15, [sp, #608]
  3dccd4:	edcd7a53 	fsts	s15, [sp, #332]
  3dccd8:	eddd7a99 	flds	s15, [sp, #612]
  3dccdc:	edcd7a54 	fsts	s15, [sp, #336]
  3dcce0:	ebfffca3 	bl	3dbf74 <_ZN16PhysicAttributes14AStarHeuristicEN6glitch4core8vector3dIfEES3_>
  3dcce4:	ee080a10 	fmsr	s16, r0
  3dcce8:	e3a00020 	mov	r0, #32	; 0x20
  3dccec:	ebfebd9d 	bl	38c368 <_Z11CustomAllocj>
  3dccf0:	e3700008 	cmn	r0, #8	; 0x8
  3dccf4:	0a00000a 	beq	3dcd24 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x314>
  3dccf8:	eeb27a04 	fconsts	s14, #36
  3dccfc:	eddf7a3a 	flds	s15, [pc, #232]
  3dcd00:	edc07a05 	fsts	s15, [r0, #20]
  3dcd04:	e3a03000 	mov	r3, #0	; 0x0
  3dcd08:	e5807008 	str	r7, [r0, #8]
  3dcd0c:	e1c031bc 	strh	r3, [r0, #28]
  3dcd10:	e580300c 	str	r3, [r0, #12]
  3dcd14:	e1c031b8 	strh	r3, [r0, #24]
  3dcd18:	e1c031ba 	strh	r3, [r0, #26]
  3dcd1c:	ee487a07 	fmacs	s15, s16, s14
  3dcd20:	edc07a04 	fsts	s15, [r0, #16]
  3dcd24:	e59d1048 	ldr	r1, [sp, #72]
  3dcd28:	e3a07001 	mov	r7, #1	; 0x1
  3dcd2c:	eb2179bb 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  3dcd30:	e28dce2b 	add	ip, sp, #688	; 0x2b0
  3dcd34:	e58dc000 	str	ip, [sp]
  3dcd38:	e28dcfad 	add	ip, sp, #692	; 0x2b4
  3dcd3c:	e58dc004 	str	ip, [sp, #4]
  3dcd40:	e28dcf4f 	add	ip, sp, #316	; 0x13c
  3dcd44:	e58dc008 	str	ip, [sp, #8]
  3dcd48:	e28d0fa5 	add	r0, sp, #660	; 0x294
  3dcd4c:	e59dc02c 	ldr	ip, [sp, #44]
  3dcd50:	e1a01004 	mov	r1, r4
  3dcd54:	e59d2048 	ldr	r2, [sp, #72]
  3dcd58:	eddd7a97 	flds	s15, [sp, #604]
  3dcd5c:	e59d3028 	ldr	r3, [sp, #40]
  3dcd60:	edcd7a4f 	fsts	s15, [sp, #316]
  3dcd64:	e58dc010 	str	ip, [sp, #16]
  3dcd68:	eddd7a98 	flds	s15, [sp, #608]
  3dcd6c:	e59dc33c 	ldr	ip, [sp, #828]
  3dcd70:	edcd7a50 	fsts	s15, [sp, #320]
  3dcd74:	e58d900c 	str	r9, [sp, #12]
  3dcd78:	eddd7a99 	flds	s15, [sp, #612]
  3dcd7c:	e58d7014 	str	r7, [sp, #20]
  3dcd80:	edcd7a51 	fsts	s15, [sp, #324]
  3dcd84:	e58dc018 	str	ip, [sp, #24]
  3dcd88:	ebfffc8b 	bl	3dbfbc <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi>
  3dcd8c:	e59d0020 	ldr	r0, [sp, #32]
  3dcd90:	e1a0e007 	mov	lr, r7
  3dcd94:	e59d1294 	ldr	r1, [sp, #660]
  3dcd98:	e790300a 	ldr	r3, [r0, sl]
  3dcd9c:	e58d1050 	str	r1, [sp, #80]
  3dcda0:	e1d320b0 	ldrh	r2, [r3]
  3dcda4:	e0822007 	add	r2, r2, r7
  3dcda8:	e6ff2072 	uxth	r2, r2
  3dcdac:	e1c320b0 	strh	r2, [r3]
  3dcdb0:	e3520b01 	cmp	r2, #1024	; 0x400
  3dcdb4:	a3a02000 	movge	r2, #0	; 0x0
  3dcdb8:	a1c320b0 	strhge	r2, [r3]
  3dcdbc:	ea00000d 	b	3dcdf8 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x3e8>
  3dcdc0:	43fa0000 	.word	0x43fa0000
  3dcdc4:	00aa8a68 	.word	0x00aa8a68
  3dcdc8:	000037ec 	.word	0x000037ec
  3dcdcc:	00001370 	.word	0x00001370
  3dcdd0:	000034e4 	.word	0x000034e4
  3dcdd4:	00950f8c 	.word	0x00950f8c
  3dcdd8:	00950f58 	.word	0x00950f58
  3dcddc:	00001528 	.word	0x00001528
  3dcde0:	00000e8c 	.word	0x00000e8c
  3dcde4:	00950238 	.word	0x00950238
  3dcde8:	0095025c 	.word	0x0095025c
  3dcdec:	00000000 	.word	0x00000000
  3dcdf0:	00950208 	.word	0x00950208
  3dcdf4:	00004680 	.word	0x00004680
  3dcdf8:	e59d3280 	ldr	r3, [sp, #640]
  3dcdfc:	e35e0000 	cmp	lr, #0	; 0x0
  3dce00:	e58d3054 	str	r3, [sp, #84]
  3dce04:	0a000307 	beq	3dda28 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1018>
  3dce08:	e59d3270 	ldr	r3, [sp, #624]
  3dce0c:	e59dc050 	ldr	ip, [sp, #80]
  3dce10:	e153000c 	cmp	r3, ip
  3dce14:	0a0005b1 	beq	3de4e0 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1ad0>
  3dce18:	e59c3004 	ldr	r3, [ip, #4]
  3dce1c:	e28d7e13 	add	r7, sp, #304	; 0x130
  3dce20:	e1a00007 	mov	r0, r7
  3dce24:	e28d1e29 	add	r1, sp, #656	; 0x290
  3dce28:	e283a008 	add	sl, r3, #8	; 0x8
  3dce2c:	e5933008 	ldr	r3, [r3, #8]
  3dce30:	e58d3290 	str	r3, [sp, #656]
  3dce34:	ebffe9d3 	bl	3d7588 <_ZN16PhysicAttributes12GetTriCenterE11TriangleUID>
  3dce38:	e28dcfad 	add	ip, sp, #692	; 0x2b4
  3dce3c:	e58dc000 	str	ip, [sp]
  3dce40:	e59dc02c 	ldr	ip, [sp, #44]
  3dce44:	e28d0fa3 	add	r0, sp, #652	; 0x28c
  3dce48:	e1a01004 	mov	r1, r4
  3dce4c:	e59d2044 	ldr	r2, [sp, #68]
  3dce50:	e59d3024 	ldr	r3, [sp, #36]
  3dce54:	e58dc010 	str	ip, [sp, #16]
  3dce58:	e3a0c000 	mov	ip, #0	; 0x0
  3dce5c:	e58dc014 	str	ip, [sp, #20]
  3dce60:	e59dc33c 	ldr	ip, [sp, #828]
  3dce64:	e58da004 	str	sl, [sp, #4]
  3dce68:	e58d7008 	str	r7, [sp, #8]
  3dce6c:	e58d900c 	str	r9, [sp, #12]
  3dce70:	e58dc018 	str	ip, [sp, #24]
  3dce74:	ebfffc50 	bl	3dbfbc <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi>
  3dce78:	e59d028c 	ldr	r0, [sp, #652]
  3dce7c:	e58d0054 	str	r0, [sp, #84]
  3dce80:	e51f30b8 	ldr	r3, [pc, #-184]	; 3dcdd0 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x3c0>
  3dce84:	e59d1020 	ldr	r1, [sp, #32]
  3dce88:	e7913003 	ldr	r3, [r1, r3]
  3dce8c:	e5d33000 	ldrb	r3, [r3]
  3dce90:	e3530000 	cmp	r3, #0	; 0x0
  3dce94:	0a00022c 	beq	3dd74c <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xd3c>
  3dce98:	e59d3280 	ldr	r3, [sp, #640]
  3dce9c:	e59d2024 	ldr	r2, [sp, #36]
  3dcea0:	e1530002 	cmp	r3, r2
  3dcea4:	03a01000 	moveq	r1, #0	; 0x0
  3dcea8:	0a000004 	beq	3dcec0 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x4b0>
  3dceac:	e3a01000 	mov	r1, #0	; 0x0
  3dceb0:	e5933000 	ldr	r3, [r3]
  3dceb4:	e2811001 	add	r1, r1, #1	; 0x1
  3dceb8:	e1530002 	cmp	r3, r2
  3dcebc:	1afffffb 	bne	3dceb0 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x4a0>
  3dcec0:	e59d3278 	ldr	r3, [sp, #632]
  3dcec4:	e59dc044 	ldr	ip, [sp, #68]
  3dcec8:	e153000c 	cmp	r3, ip
  3dcecc:	03a02000 	moveq	r2, #0	; 0x0
  3dced0:	0a000005 	beq	3dceec <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x4dc>
  3dced4:	e1a0000c 	mov	r0, ip
  3dced8:	e3a02000 	mov	r2, #0	; 0x0
  3dcedc:	e5933000 	ldr	r3, [r3]
  3dcee0:	e2822001 	add	r2, r2, #1	; 0x1
  3dcee4:	e1530000 	cmp	r3, r0
  3dcee8:	1afffffb 	bne	3dcedc <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x4cc>
  3dceec:	e51f0120 	ldr	r0, [pc, #-288]	; 3dcdd4 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x3c4>
  3dcef0:	e08f0000 	add	r0, pc, r0
  3dcef4:	eb14a003 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3dcef8:	e59d3270 	ldr	r3, [sp, #624]
  3dcefc:	e59d0028 	ldr	r0, [sp, #40]
  3dcf00:	e1530000 	cmp	r3, r0
  3dcf04:	03a01000 	moveq	r1, #0	; 0x0
  3dcf08:	0a000005 	beq	3dcf24 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x514>
  3dcf0c:	e1a02000 	mov	r2, r0
  3dcf10:	e3a01000 	mov	r1, #0	; 0x0
  3dcf14:	e5933000 	ldr	r3, [r3]
  3dcf18:	e2811001 	add	r1, r1, #1	; 0x1
  3dcf1c:	e1530002 	cmp	r3, r2
  3dcf20:	1afffffb 	bne	3dcf14 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x504>
  3dcf24:	e59d2048 	ldr	r2, [sp, #72]
  3dcf28:	e59d3268 	ldr	r3, [sp, #616]
  3dcf2c:	e1530002 	cmp	r3, r2
  3dcf30:	03a02000 	moveq	r2, #0	; 0x0
  3dcf34:	0a000005 	beq	3dcf50 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x540>
  3dcf38:	e1a00002 	mov	r0, r2
  3dcf3c:	e3a02000 	mov	r2, #0	; 0x0
  3dcf40:	e5933000 	ldr	r3, [r3]
  3dcf44:	e2822001 	add	r2, r2, #1	; 0x1
  3dcf48:	e1530000 	cmp	r3, r0
  3dcf4c:	1afffffb 	bne	3dcf40 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x530>
  3dcf50:	e51f3164 	ldr	r3, [pc, #-356]	; 3dcdf4 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x3e4>
  3dcf54:	e28dcf43 	add	ip, sp, #268	; 0x10c
  3dcf58:	e51f0188 	ldr	r0, [pc, #-392]	; 3dcdd8 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x3c8>
  3dcf5c:	e58dc030 	str	ip, [sp, #48]
  3dcf60:	e08f0000 	add	r0, pc, r0
  3dcf64:	e58d302c 	str	r3, [sp, #44]
  3dcf68:	eb149fe6 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3dcf6c:	e59d2020 	ldr	r2, [sp, #32]
  3dcf70:	e51f319c 	ldr	r3, [pc, #-412]	; 3dcddc <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x3cc>
  3dcf74:	e28d1f46 	add	r1, sp, #280	; 0x118
  3dcf78:	e28d0c01 	add	r0, sp, #256	; 0x100
  3dcf7c:	e58d0034 	str	r0, [sp, #52]
  3dcf80:	ed5f7a67 	flds	s15, [pc, #-412]
  3dcf84:	e28dc0e8 	add	ip, sp, #232	; 0xe8
  3dcf88:	e7920003 	ldr	r0, [r2, r3]
  3dcf8c:	edcd7a48 	fsts	s15, [sp, #288]
  3dcf90:	e28d30f4 	add	r3, sp, #244	; 0xf4
  3dcf94:	edcd7a46 	fsts	s15, [sp, #280]
  3dcf98:	e58d3038 	str	r3, [sp, #56]
  3dcf9c:	edcd7a47 	fsts	s15, [sp, #284]
  3dcfa0:	e58dc03c 	str	ip, [sp, #60]
  3dcfa4:	eb00f9ae 	bl	41b664 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x2e4c>
  3dcfa8:	e3a00000 	mov	r0, #0	; 0x0
  3dcfac:	e28d10dc 	add	r1, sp, #220	; 0xdc
  3dcfb0:	e58d1040 	str	r1, [sp, #64]
  3dcfb4:	eb00f9b5 	bl	41b690 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x2e78>
  3dcfb8:	e51f31e0 	ldr	r3, [pc, #-480]	; 3dcde0 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x3d0>
  3dcfbc:	e3a01000 	mov	r1, #0	; 0x0
  3dcfc0:	e59dc020 	ldr	ip, [sp, #32]
  3dcfc4:	e28d20d0 	add	r2, sp, #208	; 0xd0
  3dcfc8:	e58d204c 	str	r2, [sp, #76]
  3dcfcc:	e79c0003 	ldr	r0, [ip, r3]
  3dcfd0:	eb00f9b7 	bl	41b6b4 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x2e9c>
  3dcfd4:	e59d7280 	ldr	r7, [sp, #640]
  3dcfd8:	e58db058 	str	fp, [sp, #88]
  3dcfdc:	e58d405c 	str	r4, [sp, #92]
  3dcfe0:	ea0000de 	b	3dd360 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x950>
  3dcfe4:	e59d1020 	ldr	r1, [sp, #32]
  3dcfe8:	e7c7601f 	bfc	r6, #0, #8
  3dcfec:	e59d002c 	ldr	r0, [sp, #44]
  3dcff0:	e7cf641f 	bfc	r6, #8, #8
  3dcff4:	e1d730ba 	ldrh	r3, [r7, #10]
  3dcff8:	e38668ff 	orr	r6, r6, #16711680	; 0xff0000
  3dcffc:	e5d7c00a 	ldrb	ip, [r7, #10]
  3dd000:	e38664ff 	orr	r6, r6, #-16777216	; 0xff000000
  3dd004:	e7914000 	ldr	r4, [r1, r0]
  3dd008:	e7c7501f 	bfc	r5, #0, #8
  3dd00c:	e1a031a3 	lsr	r3, r3, #3
  3dd010:	e20cc007 	and	ip, ip, #7	; 0x7
  3dd014:	e1d7a0b8 	ldrh	sl, [r7, #8]
  3dd018:	e7cf541f 	bfc	r5, #8, #8
  3dd01c:	e594b00c 	ldr	fp, [r4, #12]
  3dd020:	e0833183 	add	r3, r3, r3, lsl #3
  3dd024:	e1a0228c 	lsl	r2, ip, #5
  3dd028:	e59d0030 	ldr	r0, [sp, #48]
  3dd02c:	e08b3103 	add	r3, fp, r3, lsl #2
  3dd030:	e1a0a0aa 	lsr	sl, sl, #1
  3dd034:	e042c10c 	sub	ip, r2, ip, lsl #2
  3dd038:	e59d1034 	ldr	r1, [sp, #52]
  3dd03c:	e593e008 	ldr	lr, [r3, #8]
  3dd040:	e1a02006 	mov	r2, r6
  3dd044:	e5933014 	ldr	r3, [r3, #20]
  3dd048:	e38558ff 	orr	r5, r5, #16711680	; 0xff0000
  3dd04c:	e38554ff 	orr	r5, r5, #-16777216	; 0xff000000
  3dd050:	e7c7801f 	bfc	r8, #0, #8
  3dd054:	e79ec00c 	ldr	ip, [lr, ip]
  3dd058:	e7cf841f 	bfc	r8, #8, #8
  3dd05c:	e38888ff 	orr	r8, r8, #16711680	; 0xff0000
  3dd060:	e08ca28a 	add	sl, ip, sl, lsl #5
  3dd064:	e38884ff 	orr	r8, r8, #-16777216	; 0xff000000
  3dd068:	e1dae0bc 	ldrh	lr, [sl, #12]
  3dd06c:	e08ee08e 	add	lr, lr, lr, lsl #1
  3dd070:	e1a0e08e 	lsl	lr, lr, #1
  3dd074:	e083c00e 	add	ip, r3, lr
  3dd078:	e193e0fe 	ldrsh	lr, [r3, lr]
  3dd07c:	e1dc30f2 	ldrsh	r3, [ip, #2]
  3dd080:	e1dcc0f4 	ldrsh	ip, [ip, #4]
  3dd084:	ee06ca90 	fmsr	s13, ip
  3dd088:	e1a0e10e 	lsl	lr, lr, #2
  3dd08c:	eef86ae6 	fsitos	s13, s13
  3dd090:	ee07ea90 	fmsr	s15, lr
  3dd094:	e1a03103 	lsl	r3, r3, #2
  3dd098:	ee073a10 	fmsr	s14, r3
  3dd09c:	eef87ae7 	fsitos	s15, s15
  3dd0a0:	edcd6a45 	fsts	s13, [sp, #276]
  3dd0a4:	eeb87ac7 	fsitos	s14, s14
  3dd0a8:	edcd7a43 	fsts	s15, [sp, #268]
  3dd0ac:	ed8d7a44 	fsts	s14, [sp, #272]
  3dd0b0:	e1d7c0ba 	ldrh	ip, [r7, #10]
  3dd0b4:	e5d7300a 	ldrb	r3, [r7, #10]
  3dd0b8:	e1d7e0b8 	ldrh	lr, [r7, #8]
  3dd0bc:	e1a0c1ac 	lsr	ip, ip, #3
  3dd0c0:	e2033007 	and	r3, r3, #7	; 0x7
  3dd0c4:	e08cc18c 	add	ip, ip, ip, lsl #3
  3dd0c8:	e1a0a283 	lsl	sl, r3, #5
  3dd0cc:	e1a090ae 	lsr	r9, lr, #1
  3dd0d0:	e08bc10c 	add	ip, fp, ip, lsl #2
  3dd0d4:	e04a3103 	sub	r3, sl, r3, lsl #2
  3dd0d8:	e59ce008 	ldr	lr, [ip, #8]
  3dd0dc:	e59cc014 	ldr	ip, [ip, #20]
  3dd0e0:	e79ee003 	ldr	lr, [lr, r3]
  3dd0e4:	e08ee289 	add	lr, lr, r9, lsl #5
  3dd0e8:	e1dee0be 	ldrh	lr, [lr, #14]
  3dd0ec:	e08ee08e 	add	lr, lr, lr, lsl #1
  3dd0f0:	e1a0e08e 	lsl	lr, lr, #1
  3dd0f4:	e08c300e 	add	r3, ip, lr
  3dd0f8:	e19ce0fe 	ldrsh	lr, [ip, lr]
  3dd0fc:	e1d3c0f2 	ldrsh	ip, [r3, #2]
  3dd100:	e1d330f4 	ldrsh	r3, [r3, #4]
  3dd104:	ee063a90 	fmsr	s13, r3
  3dd108:	e1a0e10e 	lsl	lr, lr, #2
  3dd10c:	eef86ae6 	fsitos	s13, s13
  3dd110:	ee07ea90 	fmsr	s15, lr
  3dd114:	e1a0c10c 	lsl	ip, ip, #2
  3dd118:	ee07ca10 	fmsr	s14, ip
  3dd11c:	eef87ae7 	fsitos	s15, s15
  3dd120:	edcd6a42 	fsts	s13, [sp, #264]
  3dd124:	eeb87ac7 	fsitos	s14, s14
  3dd128:	edcd7a40 	fsts	s15, [sp, #256]
  3dd12c:	ed8d7a41 	fsts	s14, [sp, #260]
  3dd130:	ebff58b3 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3dd134:	e1d730ba 	ldrh	r3, [r7, #10]
  3dd138:	e1a02005 	mov	r2, r5
  3dd13c:	e5d7c00a 	ldrb	ip, [r7, #10]
  3dd140:	e594b00c 	ldr	fp, [r4, #12]
  3dd144:	e1a031a3 	lsr	r3, r3, #3
  3dd148:	e20cc007 	and	ip, ip, #7	; 0x7
  3dd14c:	e1d7a0b8 	ldrh	sl, [r7, #8]
  3dd150:	e0833183 	add	r3, r3, r3, lsl #3
  3dd154:	e1a0e28c 	lsl	lr, ip, #5
  3dd158:	e59d0038 	ldr	r0, [sp, #56]
  3dd15c:	e08b3103 	add	r3, fp, r3, lsl #2
  3dd160:	e04ee10c 	sub	lr, lr, ip, lsl #2
  3dd164:	e1a0a0aa 	lsr	sl, sl, #1
  3dd168:	e59d103c 	ldr	r1, [sp, #60]
  3dd16c:	e593c008 	ldr	ip, [r3, #8]
  3dd170:	e5933014 	ldr	r3, [r3, #20]
  3dd174:	e79cc00e 	ldr	ip, [ip, lr]
  3dd178:	e08ca28a 	add	sl, ip, sl, lsl #5
  3dd17c:	e1dae0be 	ldrh	lr, [sl, #14]
  3dd180:	e08ee08e 	add	lr, lr, lr, lsl #1
  3dd184:	e1a0e08e 	lsl	lr, lr, #1
  3dd188:	e083c00e 	add	ip, r3, lr
  3dd18c:	e193e0fe 	ldrsh	lr, [r3, lr]
  3dd190:	e1dc30f2 	ldrsh	r3, [ip, #2]
  3dd194:	e1dcc0f4 	ldrsh	ip, [ip, #4]
  3dd198:	ee06ca90 	fmsr	s13, ip
  3dd19c:	e1a0e10e 	lsl	lr, lr, #2
  3dd1a0:	eef86ae6 	fsitos	s13, s13
  3dd1a4:	ee07ea90 	fmsr	s15, lr
  3dd1a8:	e1a03103 	lsl	r3, r3, #2
  3dd1ac:	ee073a10 	fmsr	s14, r3
  3dd1b0:	eef87ae7 	fsitos	s15, s15
  3dd1b4:	edcd6a3f 	fsts	s13, [sp, #252]
  3dd1b8:	eeb87ac7 	fsitos	s14, s14
  3dd1bc:	edcd7a3d 	fsts	s15, [sp, #244]
  3dd1c0:	ed8d7a3e 	fsts	s14, [sp, #248]
  3dd1c4:	e1d7c0ba 	ldrh	ip, [r7, #10]
  3dd1c8:	e5d7300a 	ldrb	r3, [r7, #10]
  3dd1cc:	e1d7e0b8 	ldrh	lr, [r7, #8]
  3dd1d0:	e1a0c1ac 	lsr	ip, ip, #3
  3dd1d4:	e2033007 	and	r3, r3, #7	; 0x7
  3dd1d8:	e08cc18c 	add	ip, ip, ip, lsl #3
  3dd1dc:	e1a0a283 	lsl	sl, r3, #5
  3dd1e0:	e1a090ae 	lsr	r9, lr, #1
  3dd1e4:	e08bc10c 	add	ip, fp, ip, lsl #2
  3dd1e8:	e04a3103 	sub	r3, sl, r3, lsl #2
  3dd1ec:	e59ce008 	ldr	lr, [ip, #8]
  3dd1f0:	e59cc014 	ldr	ip, [ip, #20]
  3dd1f4:	e79ee003 	ldr	lr, [lr, r3]
  3dd1f8:	e08ee289 	add	lr, lr, r9, lsl #5
  3dd1fc:	e1dee1b0 	ldrh	lr, [lr, #16]
  3dd200:	e08ee08e 	add	lr, lr, lr, lsl #1
  3dd204:	e1a0e08e 	lsl	lr, lr, #1
  3dd208:	e08c300e 	add	r3, ip, lr
  3dd20c:	e19ce0fe 	ldrsh	lr, [ip, lr]
  3dd210:	e1d3c0f2 	ldrsh	ip, [r3, #2]
  3dd214:	e1d330f4 	ldrsh	r3, [r3, #4]
  3dd218:	ee063a90 	fmsr	s13, r3
  3dd21c:	e1a0e10e 	lsl	lr, lr, #2
  3dd220:	eef86ae6 	fsitos	s13, s13
  3dd224:	ee07ea90 	fmsr	s15, lr
  3dd228:	e1a0c10c 	lsl	ip, ip, #2
  3dd22c:	ee07ca10 	fmsr	s14, ip
  3dd230:	eef87ae7 	fsitos	s15, s15
  3dd234:	edcd6a3c 	fsts	s13, [sp, #240]
  3dd238:	eeb87ac7 	fsitos	s14, s14
  3dd23c:	edcd7a3a 	fsts	s15, [sp, #232]
  3dd240:	ed8d7a3b 	fsts	s14, [sp, #236]
  3dd244:	ebff586e 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3dd248:	e1d730ba 	ldrh	r3, [r7, #10]
  3dd24c:	e1a02008 	mov	r2, r8
  3dd250:	e5d7e00a 	ldrb	lr, [r7, #10]
  3dd254:	e594a00c 	ldr	sl, [r4, #12]
  3dd258:	e1a031a3 	lsr	r3, r3, #3
  3dd25c:	e20ee007 	and	lr, lr, #7	; 0x7
  3dd260:	e1d7c0b8 	ldrh	ip, [r7, #8]
  3dd264:	e0833183 	add	r3, r3, r3, lsl #3
  3dd268:	e1a0428e 	lsl	r4, lr, #5
  3dd26c:	e59d0040 	ldr	r0, [sp, #64]
  3dd270:	e08a3103 	add	r3, sl, r3, lsl #2
  3dd274:	e044e10e 	sub	lr, r4, lr, lsl #2
  3dd278:	e1a0c0ac 	lsr	ip, ip, #1
  3dd27c:	e59d104c 	ldr	r1, [sp, #76]
  3dd280:	e5934008 	ldr	r4, [r3, #8]
  3dd284:	e5933014 	ldr	r3, [r3, #20]
  3dd288:	e794e00e 	ldr	lr, [r4, lr]
  3dd28c:	e08ec28c 	add	ip, lr, ip, lsl #5
  3dd290:	e1dce1b0 	ldrh	lr, [ip, #16]
  3dd294:	e08ee08e 	add	lr, lr, lr, lsl #1
  3dd298:	e1a0e08e 	lsl	lr, lr, #1
  3dd29c:	e083c00e 	add	ip, r3, lr
  3dd2a0:	e193e0fe 	ldrsh	lr, [r3, lr]
  3dd2a4:	e1dc30f2 	ldrsh	r3, [ip, #2]
  3dd2a8:	e1dcc0f4 	ldrsh	ip, [ip, #4]
  3dd2ac:	ee06ca90 	fmsr	s13, ip
  3dd2b0:	e1a0e10e 	lsl	lr, lr, #2
  3dd2b4:	eef86ae6 	fsitos	s13, s13
  3dd2b8:	ee07ea90 	fmsr	s15, lr
  3dd2bc:	e1a03103 	lsl	r3, r3, #2
  3dd2c0:	ee073a10 	fmsr	s14, r3
  3dd2c4:	eef87ae7 	fsitos	s15, s15
  3dd2c8:	edcd6a39 	fsts	s13, [sp, #228]
  3dd2cc:	eeb87ac7 	fsitos	s14, s14
  3dd2d0:	edcd7a37 	fsts	s15, [sp, #220]
  3dd2d4:	ed8d7a38 	fsts	s14, [sp, #224]
  3dd2d8:	e1d740ba 	ldrh	r4, [r7, #10]
  3dd2dc:	e5d7300a 	ldrb	r3, [r7, #10]
  3dd2e0:	e1d7c0b8 	ldrh	ip, [r7, #8]
  3dd2e4:	e1a041a4 	lsr	r4, r4, #3
  3dd2e8:	e2033007 	and	r3, r3, #7	; 0x7
  3dd2ec:	e0844184 	add	r4, r4, r4, lsl #3
  3dd2f0:	e1a0e283 	lsl	lr, r3, #5
  3dd2f4:	e1a0c0ac 	lsr	ip, ip, #1
  3dd2f8:	e08a4104 	add	r4, sl, r4, lsl #2
  3dd2fc:	e04e3103 	sub	r3, lr, r3, lsl #2
  3dd300:	e594e008 	ldr	lr, [r4, #8]
  3dd304:	e5944014 	ldr	r4, [r4, #20]
  3dd308:	e79e3003 	ldr	r3, [lr, r3]
  3dd30c:	e083c28c 	add	ip, r3, ip, lsl #5
  3dd310:	e1dcc0bc 	ldrh	ip, [ip, #12]
  3dd314:	e08cc08c 	add	ip, ip, ip, lsl #1
  3dd318:	e1a0c08c 	lsl	ip, ip, #1
  3dd31c:	e084300c 	add	r3, r4, ip
  3dd320:	e194e0fc 	ldrsh	lr, [r4, ip]
  3dd324:	e1d3c0f2 	ldrsh	ip, [r3, #2]
  3dd328:	e1d330f4 	ldrsh	r3, [r3, #4]
  3dd32c:	ee063a90 	fmsr	s13, r3
  3dd330:	e1a0e10e 	lsl	lr, lr, #2
  3dd334:	eef86ae6 	fsitos	s13, s13
  3dd338:	ee07ea90 	fmsr	s15, lr
  3dd33c:	e1a0c10c 	lsl	ip, ip, #2
  3dd340:	ee07ca10 	fmsr	s14, ip
  3dd344:	eef87ae7 	fsitos	s15, s15
  3dd348:	edcd6a36 	fsts	s13, [sp, #216]
  3dd34c:	eeb87ac7 	fsitos	s14, s14
  3dd350:	edcd7a34 	fsts	s15, [sp, #208]
  3dd354:	ed8d7a35 	fsts	s14, [sp, #212]
  3dd358:	ebff5829 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3dd35c:	e5977000 	ldr	r7, [r7]
  3dd360:	e59d2024 	ldr	r2, [sp, #36]
  3dd364:	e1570002 	cmp	r7, r2
  3dd368:	1affff1d 	bne	3dcfe4 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x5d4>
  3dd36c:	e59d405c 	ldr	r4, [sp, #92]
  3dd370:	e28da0c4 	add	sl, sp, #196	; 0xc4
  3dd374:	e51f9588 	ldr	r9, [pc, #-1416]	; 3dcdf4 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x3e4>
  3dd378:	e28d30b8 	add	r3, sp, #184	; 0xb8
  3dd37c:	e59db058 	ldr	fp, [sp, #88]
  3dd380:	e28dc0ac 	add	ip, sp, #172	; 0xac
  3dd384:	e28d00a0 	add	r0, sp, #160	; 0xa0
  3dd388:	e28d1094 	add	r1, sp, #148	; 0x94
  3dd38c:	e28d2088 	add	r2, sp, #136	; 0x88
  3dd390:	e58d4058 	str	r4, [sp, #88]
  3dd394:	e59d5270 	ldr	r5, [sp, #624]
  3dd398:	e58d302c 	str	r3, [sp, #44]
  3dd39c:	e58dc030 	str	ip, [sp, #48]
  3dd3a0:	e58d0034 	str	r0, [sp, #52]
  3dd3a4:	e58d1038 	str	r1, [sp, #56]
  3dd3a8:	e58d203c 	str	r2, [sp, #60]
  3dd3ac:	e59d6064 	ldr	r6, [sp, #100]
  3dd3b0:	e59d4060 	ldr	r4, [sp, #96]
  3dd3b4:	e58d9040 	str	r9, [sp, #64]
  3dd3b8:	e58da04c 	str	sl, [sp, #76]
  3dd3bc:	ea0000de 	b	3dd73c <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xd2c>
  3dd3c0:	e59d0020 	ldr	r0, [sp, #32]
  3dd3c4:	e38bb0ff 	orr	fp, fp, #255	; 0xff
  3dd3c8:	e59dc040 	ldr	ip, [sp, #64]
  3dd3cc:	e7cfb41f 	bfc	fp, #8, #8
  3dd3d0:	e1d530ba 	ldrh	r3, [r5, #10]
  3dd3d4:	e7d7b81f 	bfc	fp, #16, #8
  3dd3d8:	e1d580b8 	ldrh	r8, [r5, #8]
  3dd3dc:	e38bb4ff 	orr	fp, fp, #-16777216	; 0xff000000
  3dd3e0:	e790700c 	ldr	r7, [r0, ip]
  3dd3e4:	e38660ff 	orr	r6, r6, #255	; 0xff
  3dd3e8:	e1a031a3 	lsr	r3, r3, #3
  3dd3ec:	e5d5c00a 	ldrb	ip, [r5, #10]
  3dd3f0:	e1a080a8 	lsr	r8, r8, #1
  3dd3f4:	e59d004c 	ldr	r0, [sp, #76]
  3dd3f8:	e597900c 	ldr	r9, [r7, #12]
  3dd3fc:	e0833183 	add	r3, r3, r3, lsl #3
  3dd400:	e20cc007 	and	ip, ip, #7	; 0x7
  3dd404:	e59d102c 	ldr	r1, [sp, #44]
  3dd408:	e0893103 	add	r3, r9, r3, lsl #2
  3dd40c:	e7cf641f 	bfc	r6, #8, #8
  3dd410:	e1a0228c 	lsl	r2, ip, #5
  3dd414:	e7d7681f 	bfc	r6, #16, #8
  3dd418:	e593e008 	ldr	lr, [r3, #8]
  3dd41c:	e38664ff 	orr	r6, r6, #-16777216	; 0xff000000
  3dd420:	e042c10c 	sub	ip, r2, ip, lsl #2
  3dd424:	e5933014 	ldr	r3, [r3, #20]
  3dd428:	e1a0200b 	mov	r2, fp
  3dd42c:	e38440ff 	orr	r4, r4, #255	; 0xff
  3dd430:	e79ec00c 	ldr	ip, [lr, ip]
  3dd434:	e7cf441f 	bfc	r4, #8, #8
  3dd438:	e7d7481f 	bfc	r4, #16, #8
  3dd43c:	e08c8288 	add	r8, ip, r8, lsl #5
  3dd440:	e38444ff 	orr	r4, r4, #-16777216	; 0xff000000
  3dd444:	e1d8e0bc 	ldrh	lr, [r8, #12]
  3dd448:	e08ee08e 	add	lr, lr, lr, lsl #1
  3dd44c:	e1a0e08e 	lsl	lr, lr, #1
  3dd450:	e083c00e 	add	ip, r3, lr
  3dd454:	e193e0fe 	ldrsh	lr, [r3, lr]
  3dd458:	e1dc30f2 	ldrsh	r3, [ip, #2]
  3dd45c:	e1dcc0f4 	ldrsh	ip, [ip, #4]
  3dd460:	ee06ca90 	fmsr	s13, ip
  3dd464:	e1a0e10e 	lsl	lr, lr, #2
  3dd468:	eef86ae6 	fsitos	s13, s13
  3dd46c:	ee07ea90 	fmsr	s15, lr
  3dd470:	e1a03103 	lsl	r3, r3, #2
  3dd474:	ee073a10 	fmsr	s14, r3
  3dd478:	eef87ae7 	fsitos	s15, s15
  3dd47c:	edcd6a33 	fsts	s13, [sp, #204]
  3dd480:	eeb87ac7 	fsitos	s14, s14
  3dd484:	edcd7a31 	fsts	s15, [sp, #196]
  3dd488:	ed8d7a32 	fsts	s14, [sp, #200]
  3dd48c:	e1d5c0ba 	ldrh	ip, [r5, #10]
  3dd490:	e5d5300a 	ldrb	r3, [r5, #10]
  3dd494:	e1d5e0b8 	ldrh	lr, [r5, #8]
  3dd498:	e1a0c1ac 	lsr	ip, ip, #3
  3dd49c:	e2033007 	and	r3, r3, #7	; 0x7
  3dd4a0:	e08cc18c 	add	ip, ip, ip, lsl #3
  3dd4a4:	e1a08283 	lsl	r8, r3, #5
  3dd4a8:	e1a0a0ae 	lsr	sl, lr, #1
  3dd4ac:	e089c10c 	add	ip, r9, ip, lsl #2
  3dd4b0:	e0483103 	sub	r3, r8, r3, lsl #2
  3dd4b4:	e59ce008 	ldr	lr, [ip, #8]
  3dd4b8:	e59cc014 	ldr	ip, [ip, #20]
  3dd4bc:	e79ee003 	ldr	lr, [lr, r3]
  3dd4c0:	e08ee28a 	add	lr, lr, sl, lsl #5
  3dd4c4:	e1dee0be 	ldrh	lr, [lr, #14]
  3dd4c8:	e08ee08e 	add	lr, lr, lr, lsl #1
  3dd4cc:	e1a0e08e 	lsl	lr, lr, #1
  3dd4d0:	e08c300e 	add	r3, ip, lr
  3dd4d4:	e19ce0fe 	ldrsh	lr, [ip, lr]
  3dd4d8:	e1d3c0f2 	ldrsh	ip, [r3, #2]
  3dd4dc:	e1d330f4 	ldrsh	r3, [r3, #4]
  3dd4e0:	ee063a90 	fmsr	s13, r3
  3dd4e4:	e1a0e10e 	lsl	lr, lr, #2
  3dd4e8:	eef86ae6 	fsitos	s13, s13
  3dd4ec:	ee07ea90 	fmsr	s15, lr
  3dd4f0:	e1a0c10c 	lsl	ip, ip, #2
  3dd4f4:	ee07ca10 	fmsr	s14, ip
  3dd4f8:	eef87ae7 	fsitos	s15, s15
  3dd4fc:	edcd6a30 	fsts	s13, [sp, #192]
  3dd500:	eeb87ac7 	fsitos	s14, s14
  3dd504:	edcd7a2e 	fsts	s15, [sp, #184]
  3dd508:	ed8d7a2f 	fsts	s14, [sp, #188]
  3dd50c:	ebff57bc 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3dd510:	e1d530ba 	ldrh	r3, [r5, #10]
  3dd514:	e1a02006 	mov	r2, r6
  3dd518:	e5d5c00a 	ldrb	ip, [r5, #10]
  3dd51c:	e597900c 	ldr	r9, [r7, #12]
  3dd520:	e1a031a3 	lsr	r3, r3, #3
  3dd524:	e20cc007 	and	ip, ip, #7	; 0x7
  3dd528:	e1d580b8 	ldrh	r8, [r5, #8]
  3dd52c:	e0833183 	add	r3, r3, r3, lsl #3
  3dd530:	e1a0e28c 	lsl	lr, ip, #5
  3dd534:	e59d0030 	ldr	r0, [sp, #48]
  3dd538:	e0893103 	add	r3, r9, r3, lsl #2
  3dd53c:	e04ee10c 	sub	lr, lr, ip, lsl #2
  3dd540:	e1a080a8 	lsr	r8, r8, #1
  3dd544:	e59d1034 	ldr	r1, [sp, #52]
  3dd548:	e593c008 	ldr	ip, [r3, #8]
  3dd54c:	e5933014 	ldr	r3, [r3, #20]
  3dd550:	e79cc00e 	ldr	ip, [ip, lr]
  3dd554:	e08c8288 	add	r8, ip, r8, lsl #5
  3dd558:	e1d8e0be 	ldrh	lr, [r8, #14]
  3dd55c:	e08ee08e 	add	lr, lr, lr, lsl #1
  3dd560:	e1a0e08e 	lsl	lr, lr, #1
  3dd564:	e083c00e 	add	ip, r3, lr
  3dd568:	e193e0fe 	ldrsh	lr, [r3, lr]
  3dd56c:	e1dc30f2 	ldrsh	r3, [ip, #2]
  3dd570:	e1dcc0f4 	ldrsh	ip, [ip, #4]
  3dd574:	ee06ca90 	fmsr	s13, ip
  3dd578:	e1a0e10e 	lsl	lr, lr, #2
  3dd57c:	eef86ae6 	fsitos	s13, s13
  3dd580:	ee07ea90 	fmsr	s15, lr
  3dd584:	e1a03103 	lsl	r3, r3, #2
  3dd588:	ee073a10 	fmsr	s14, r3
  3dd58c:	eef87ae7 	fsitos	s15, s15
  3dd590:	edcd6a2d 	fsts	s13, [sp, #180]
  3dd594:	eeb87ac7 	fsitos	s14, s14
  3dd598:	edcd7a2b 	fsts	s15, [sp, #172]
  3dd59c:	ed8d7a2c 	fsts	s14, [sp, #176]
  3dd5a0:	e1d5c0ba 	ldrh	ip, [r5, #10]
  3dd5a4:	e5d5300a 	ldrb	r3, [r5, #10]
  3dd5a8:	e1d5e0b8 	ldrh	lr, [r5, #8]
  3dd5ac:	e1a0c1ac 	lsr	ip, ip, #3
  3dd5b0:	e2033007 	and	r3, r3, #7	; 0x7
  3dd5b4:	e08cc18c 	add	ip, ip, ip, lsl #3
  3dd5b8:	e1a08283 	lsl	r8, r3, #5
  3dd5bc:	e1a0a0ae 	lsr	sl, lr, #1
  3dd5c0:	e089c10c 	add	ip, r9, ip, lsl #2
  3dd5c4:	e0483103 	sub	r3, r8, r3, lsl #2
  3dd5c8:	e59ce008 	ldr	lr, [ip, #8]
  3dd5cc:	e59cc014 	ldr	ip, [ip, #20]
  3dd5d0:	e79ee003 	ldr	lr, [lr, r3]
  3dd5d4:	e08ee28a 	add	lr, lr, sl, lsl #5
  3dd5d8:	e1dee1b0 	ldrh	lr, [lr, #16]
  3dd5dc:	e08ee08e 	add	lr, lr, lr, lsl #1
  3dd5e0:	e1a0e08e 	lsl	lr, lr, #1
  3dd5e4:	e08c300e 	add	r3, ip, lr
  3dd5e8:	e19ce0fe 	ldrsh	lr, [ip, lr]
  3dd5ec:	e1d3c0f2 	ldrsh	ip, [r3, #2]
  3dd5f0:	e1d330f4 	ldrsh	r3, [r3, #4]
  3dd5f4:	ee063a90 	fmsr	s13, r3
  3dd5f8:	e1a0e10e 	lsl	lr, lr, #2
  3dd5fc:	eef86ae6 	fsitos	s13, s13
  3dd600:	ee07ea90 	fmsr	s15, lr
  3dd604:	e1a0c10c 	lsl	ip, ip, #2
  3dd608:	ee07ca10 	fmsr	s14, ip
  3dd60c:	eef87ae7 	fsitos	s15, s15
  3dd610:	edcd6a2a 	fsts	s13, [sp, #168]
  3dd614:	eeb87ac7 	fsitos	s14, s14
  3dd618:	edcd7a28 	fsts	s15, [sp, #160]
  3dd61c:	ed8d7a29 	fsts	s14, [sp, #164]
  3dd620:	ebff5777 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3dd624:	e1d530ba 	ldrh	r3, [r5, #10]
  3dd628:	e1a02004 	mov	r2, r4
  3dd62c:	e5d5e00a 	ldrb	lr, [r5, #10]
  3dd630:	e597800c 	ldr	r8, [r7, #12]
  3dd634:	e1a031a3 	lsr	r3, r3, #3
  3dd638:	e20ee007 	and	lr, lr, #7	; 0x7
  3dd63c:	e1d5c0b8 	ldrh	ip, [r5, #8]
  3dd640:	e0833183 	add	r3, r3, r3, lsl #3
  3dd644:	e1a0728e 	lsl	r7, lr, #5
  3dd648:	e59d0038 	ldr	r0, [sp, #56]
  3dd64c:	e0883103 	add	r3, r8, r3, lsl #2
  3dd650:	e047e10e 	sub	lr, r7, lr, lsl #2
  3dd654:	e1a0c0ac 	lsr	ip, ip, #1
  3dd658:	e59d103c 	ldr	r1, [sp, #60]
  3dd65c:	e5937008 	ldr	r7, [r3, #8]
  3dd660:	e5933014 	ldr	r3, [r3, #20]
  3dd664:	e797e00e 	ldr	lr, [r7, lr]
  3dd668:	e08ec28c 	add	ip, lr, ip, lsl #5
  3dd66c:	e1dce1b0 	ldrh	lr, [ip, #16]
  3dd670:	e08ee08e 	add	lr, lr, lr, lsl #1
  3dd674:	e1a0e08e 	lsl	lr, lr, #1
  3dd678:	e083c00e 	add	ip, r3, lr
  3dd67c:	e193e0fe 	ldrsh	lr, [r3, lr]
  3dd680:	e1dc30f2 	ldrsh	r3, [ip, #2]
  3dd684:	e1dcc0f4 	ldrsh	ip, [ip, #4]
  3dd688:	ee06ca90 	fmsr	s13, ip
  3dd68c:	e1a0e10e 	lsl	lr, lr, #2
  3dd690:	eef86ae6 	fsitos	s13, s13
  3dd694:	ee07ea90 	fmsr	s15, lr
  3dd698:	e1a03103 	lsl	r3, r3, #2
  3dd69c:	ee073a10 	fmsr	s14, r3
  3dd6a0:	eef87ae7 	fsitos	s15, s15
  3dd6a4:	edcd6a27 	fsts	s13, [sp, #156]
  3dd6a8:	eeb87ac7 	fsitos	s14, s14
  3dd6ac:	edcd7a25 	fsts	s15, [sp, #148]
  3dd6b0:	ed8d7a26 	fsts	s14, [sp, #152]
  3dd6b4:	e1d570ba 	ldrh	r7, [r5, #10]
  3dd6b8:	e5d5300a 	ldrb	r3, [r5, #10]
  3dd6bc:	e1d5c0b8 	ldrh	ip, [r5, #8]
  3dd6c0:	e1a071a7 	lsr	r7, r7, #3
  3dd6c4:	e2033007 	and	r3, r3, #7	; 0x7
  3dd6c8:	e0877187 	add	r7, r7, r7, lsl #3
  3dd6cc:	e1a0e283 	lsl	lr, r3, #5
  3dd6d0:	e1a0c0ac 	lsr	ip, ip, #1
  3dd6d4:	e0887107 	add	r7, r8, r7, lsl #2
  3dd6d8:	e04e3103 	sub	r3, lr, r3, lsl #2
  3dd6dc:	e597e008 	ldr	lr, [r7, #8]
  3dd6e0:	e5977014 	ldr	r7, [r7, #20]
  3dd6e4:	e79e3003 	ldr	r3, [lr, r3]
  3dd6e8:	e083c28c 	add	ip, r3, ip, lsl #5
  3dd6ec:	e1dcc0bc 	ldrh	ip, [ip, #12]
  3dd6f0:	e08cc08c 	add	ip, ip, ip, lsl #1
  3dd6f4:	e1a0c08c 	lsl	ip, ip, #1
  3dd6f8:	e087300c 	add	r3, r7, ip
  3dd6fc:	e197e0fc 	ldrsh	lr, [r7, ip]
  3dd700:	e1d3c0f2 	ldrsh	ip, [r3, #2]
  3dd704:	e1d330f4 	ldrsh	r3, [r3, #4]
  3dd708:	ee063a90 	fmsr	s13, r3
  3dd70c:	e1a0e10e 	lsl	lr, lr, #2
  3dd710:	eef86ae6 	fsitos	s13, s13
  3dd714:	ee07ea90 	fmsr	s15, lr
  3dd718:	e1a0c10c 	lsl	ip, ip, #2
  3dd71c:	ee07ca10 	fmsr	s14, ip
  3dd720:	eef87ae7 	fsitos	s15, s15
  3dd724:	edcd6a24 	fsts	s13, [sp, #144]
  3dd728:	eeb87ac7 	fsitos	s14, s14
  3dd72c:	edcd7a22 	fsts	s15, [sp, #136]
  3dd730:	ed8d7a23 	fsts	s14, [sp, #140]
  3dd734:	ebff5732 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3dd738:	e5955000 	ldr	r5, [r5]
  3dd73c:	e59d1028 	ldr	r1, [sp, #40]
  3dd740:	e1550001 	cmp	r5, r1
  3dd744:	1affff1d 	bne	3dd3c0 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x9b0>
  3dd748:	e59d4058 	ldr	r4, [sp, #88]
  3dd74c:	e59d0280 	ldr	r0, [sp, #640]
  3dd750:	e3a03000 	mov	r3, #0	; 0x0
  3dd754:	e59dc054 	ldr	ip, [sp, #84]
  3dd758:	e5941030 	ldr	r1, [r4, #48]
  3dd75c:	e594203c 	ldr	r2, [r4, #60]
  3dd760:	e150000c 	cmp	r0, ip
  3dd764:	e5843058 	str	r3, [r4, #88]
  3dd768:	e584305c 	str	r3, [r4, #92]
  3dd76c:	e5842040 	str	r2, [r4, #64]
  3dd770:	e5841034 	str	r1, [r4, #52]
  3dd774:	0a000240 	beq	3de07c <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x166c>
  3dd778:	e5943038 	ldr	r3, [r4, #56]
  3dd77c:	e2847030 	add	r7, r4, #48	; 0x30
  3dd780:	e59c6004 	ldr	r6, [ip, #4]
  3dd784:	e1510003 	cmp	r1, r3
  3dd788:	e3a03001 	mov	r3, #1	; 0x1
  3dd78c:	e5843058 	str	r3, [r4, #88]
  3dd790:	0a0000a0 	beq	3dda18 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1008>
  3dd794:	e3510000 	cmp	r1, #0	; 0x0
  3dd798:	15963008 	ldrne	r3, [r6, #8]
  3dd79c:	15813000 	strne	r3, [r1]
  3dd7a0:	e5943034 	ldr	r3, [r4, #52]
  3dd7a4:	e2833004 	add	r3, r3, #4	; 0x4
  3dd7a8:	e5843034 	str	r3, [r4, #52]
  3dd7ac:	e596500c 	ldr	r5, [r6, #12]
  3dd7b0:	e1d661b8 	ldrh	r6, [r6, #24]
  3dd7b4:	e3550000 	cmp	r5, #0	; 0x0
  3dd7b8:	0a000030 	beq	3dd880 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xe70>
  3dd7bc:	e28d8faf 	add	r8, sp, #700	; 0x2bc
  3dd7c0:	e284a03c 	add	sl, r4, #60	; 0x3c
  3dd7c4:	e2888003 	add	r8, r8, #3	; 0x3
  3dd7c8:	ea000012 	b	3dd818 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xe08>
  3dd7cc:	e1a00007 	mov	r0, r7
  3dd7d0:	e1a02005 	mov	r2, r5
  3dd7d4:	eb00a188 	bl	405dfc <_ZNSt6vectorI11TriangleUID13GameAllocatorIS0_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS0_S3_EERKS0_>
  3dd7d8:	e5943040 	ldr	r3, [r4, #64]
  3dd7dc:	e6ef6076 	uxtb	r6, r6
  3dd7e0:	e5942044 	ldr	r2, [r4, #68]
  3dd7e4:	e5cd62bf 	strb	r6, [sp, #703]
  3dd7e8:	e1530002 	cmp	r3, r2
  3dd7ec:	e594103c 	ldr	r1, [r4, #60]
  3dd7f0:	0a000001 	beq	3dd7fc <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xdec>
  3dd7f4:	e1510003 	cmp	r1, r3
  3dd7f8:	0a000017 	beq	3dd85c <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xe4c>
  3dd7fc:	e1a0000a 	mov	r0, sl
  3dd800:	e1a02008 	mov	r2, r8
  3dd804:	eb00a1d7 	bl	405f68 <_ZNSt6vectorIh13GameAllocatorIhEE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPhS2_EERKh>
  3dd808:	e1d561b0 	ldrh	r6, [r5, #16]
  3dd80c:	e5955004 	ldr	r5, [r5, #4]
  3dd810:	e3550000 	cmp	r5, #0	; 0x0
  3dd814:	0a000019 	beq	3dd880 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xe70>
  3dd818:	e5941038 	ldr	r1, [r4, #56]
  3dd81c:	e5943034 	ldr	r3, [r4, #52]
  3dd820:	e5942058 	ldr	r2, [r4, #88]
  3dd824:	e1530001 	cmp	r3, r1
  3dd828:	e5941030 	ldr	r1, [r4, #48]
  3dd82c:	e2822001 	add	r2, r2, #1	; 0x1
  3dd830:	e5842058 	str	r2, [r4, #88]
  3dd834:	0affffe4 	beq	3dd7cc <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xdbc>
  3dd838:	e1510003 	cmp	r1, r3
  3dd83c:	1affffe2 	bne	3dd7cc <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xdbc>
  3dd840:	e3510000 	cmp	r1, #0	; 0x0
  3dd844:	15953000 	ldrne	r3, [r5]
  3dd848:	15813000 	strne	r3, [r1]
  3dd84c:	15941034 	ldrne	r1, [r4, #52]
  3dd850:	e2811004 	add	r1, r1, #4	; 0x4
  3dd854:	e5841034 	str	r1, [r4, #52]
  3dd858:	eaffffde 	b	3dd7d8 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xdc8>
  3dd85c:	e3510000 	cmp	r1, #0	; 0x0
  3dd860:	15c16000 	strbne	r6, [r1]
  3dd864:	15941040 	ldrne	r1, [r4, #64]
  3dd868:	e2811001 	add	r1, r1, #1	; 0x1
  3dd86c:	e5841040 	str	r1, [r4, #64]
  3dd870:	e1d561b0 	ldrh	r6, [r5, #16]
  3dd874:	e5955004 	ldr	r5, [r5, #4]
  3dd878:	e3550000 	cmp	r5, #0	; 0x0
  3dd87c:	1affffe5 	bne	3dd818 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xe08>
  3dd880:	e59d3270 	ldr	r3, [sp, #624]
  3dd884:	e59d0050 	ldr	r0, [sp, #80]
  3dd888:	e1530000 	cmp	r3, r0
  3dd88c:	0a000030 	beq	3dd954 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xf44>
  3dd890:	e5903004 	ldr	r3, [r0, #4]
  3dd894:	e593500c 	ldr	r5, [r3, #12]
  3dd898:	e3550000 	cmp	r5, #0	; 0x0
  3dd89c:	0a00002c 	beq	3dd954 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xf44>
  3dd8a0:	e28dafaf 	add	sl, sp, #700	; 0x2bc
  3dd8a4:	e284803c 	add	r8, r4, #60	; 0x3c
  3dd8a8:	e3a06003 	mov	r6, #3	; 0x3
  3dd8ac:	e28aa002 	add	sl, sl, #2	; 0x2
  3dd8b0:	ea000012 	b	3dd900 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xef0>
  3dd8b4:	e3510000 	cmp	r1, #0	; 0x0
  3dd8b8:	15953000 	ldrne	r3, [r5]
  3dd8bc:	15813000 	strne	r3, [r1]
  3dd8c0:	15941034 	ldrne	r1, [r4, #52]
  3dd8c4:	e5943044 	ldr	r3, [r4, #68]
  3dd8c8:	e2811004 	add	r1, r1, #4	; 0x4
  3dd8cc:	e5841034 	str	r1, [r4, #52]
  3dd8d0:	e5941040 	ldr	r1, [r4, #64]
  3dd8d4:	e5cd62be 	strb	r6, [sp, #702]
  3dd8d8:	e1510003 	cmp	r1, r3
  3dd8dc:	0a000016 	beq	3dd93c <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xf2c>
  3dd8e0:	e3510000 	cmp	r1, #0	; 0x0
  3dd8e4:	15c16000 	strbne	r6, [r1]
  3dd8e8:	15941040 	ldrne	r1, [r4, #64]
  3dd8ec:	e2811001 	add	r1, r1, #1	; 0x1
  3dd8f0:	e5841040 	str	r1, [r4, #64]
  3dd8f4:	e5955004 	ldr	r5, [r5, #4]
  3dd8f8:	e3550000 	cmp	r5, #0	; 0x0
  3dd8fc:	0a000014 	beq	3dd954 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xf44>
  3dd900:	e5941034 	ldr	r1, [r4, #52]
  3dd904:	e5942038 	ldr	r2, [r4, #56]
  3dd908:	e5943058 	ldr	r3, [r4, #88]
  3dd90c:	e1510002 	cmp	r1, r2
  3dd910:	e2833001 	add	r3, r3, #1	; 0x1
  3dd914:	e5843058 	str	r3, [r4, #88]
  3dd918:	1affffe5 	bne	3dd8b4 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xea4>
  3dd91c:	e1a00007 	mov	r0, r7
  3dd920:	e1a02005 	mov	r2, r5
  3dd924:	eb00a134 	bl	405dfc <_ZNSt6vectorI11TriangleUID13GameAllocatorIS0_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS0_S3_EERKS0_>
  3dd928:	e5941040 	ldr	r1, [r4, #64]
  3dd92c:	e5943044 	ldr	r3, [r4, #68]
  3dd930:	e5cd62be 	strb	r6, [sp, #702]
  3dd934:	e1510003 	cmp	r1, r3
  3dd938:	1affffe8 	bne	3dd8e0 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xed0>
  3dd93c:	e1a00008 	mov	r0, r8
  3dd940:	e1a0200a 	mov	r2, sl
  3dd944:	eb00a187 	bl	405f68 <_ZNSt6vectorIh13GameAllocatorIhEE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPhS2_EERKh>
  3dd948:	e5955004 	ldr	r5, [r5, #4]
  3dd94c:	e3550000 	cmp	r5, #0	; 0x0
  3dd950:	1affffea 	bne	3dd900 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xef0>
  3dd954:	e3a0a001 	mov	sl, #1	; 0x1
  3dd958:	e59d0268 	ldr	r0, [sp, #616]
  3dd95c:	e59d1048 	ldr	r1, [sp, #72]
  3dd960:	e1500001 	cmp	r0, r1
  3dd964:	0a000006 	beq	3dd984 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xf74>
  3dd968:	e1a05001 	mov	r5, r1
  3dd96c:	e5904000 	ldr	r4, [r0]
  3dd970:	e3a01000 	mov	r1, #0	; 0x0
  3dd974:	ebfeba81 	bl	38c380 <_Z10CustomFreePvi>
  3dd978:	e1540005 	cmp	r4, r5
  3dd97c:	e1a00004 	mov	r0, r4
  3dd980:	1afffff9 	bne	3dd96c <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xf5c>
  3dd984:	e59d0270 	ldr	r0, [sp, #624]
  3dd988:	e59d2028 	ldr	r2, [sp, #40]
  3dd98c:	e1500002 	cmp	r0, r2
  3dd990:	0a000006 	beq	3dd9b0 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xfa0>
  3dd994:	e1a05002 	mov	r5, r2
  3dd998:	e5904000 	ldr	r4, [r0]
  3dd99c:	e3a01000 	mov	r1, #0	; 0x0
  3dd9a0:	ebfeba76 	bl	38c380 <_Z10CustomFreePvi>
  3dd9a4:	e1540005 	cmp	r4, r5
  3dd9a8:	e1a00004 	mov	r0, r4
  3dd9ac:	1afffff9 	bne	3dd998 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xf88>
  3dd9b0:	e59d0278 	ldr	r0, [sp, #632]
  3dd9b4:	e59d3044 	ldr	r3, [sp, #68]
  3dd9b8:	e1500003 	cmp	r0, r3
  3dd9bc:	0a000006 	beq	3dd9dc <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xfcc>
  3dd9c0:	e1a05003 	mov	r5, r3
  3dd9c4:	e5904000 	ldr	r4, [r0]
  3dd9c8:	e3a01000 	mov	r1, #0	; 0x0
  3dd9cc:	ebfeba6b 	bl	38c380 <_Z10CustomFreePvi>
  3dd9d0:	e1540005 	cmp	r4, r5
  3dd9d4:	e1a00004 	mov	r0, r4
  3dd9d8:	1afffff9 	bne	3dd9c4 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xfb4>
  3dd9dc:	e59d0280 	ldr	r0, [sp, #640]
  3dd9e0:	e59dc024 	ldr	ip, [sp, #36]
  3dd9e4:	e150000c 	cmp	r0, ip
  3dd9e8:	0a000006 	beq	3dda08 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xff8>
  3dd9ec:	e1a0500c 	mov	r5, ip
  3dd9f0:	e5904000 	ldr	r4, [r0]
  3dd9f4:	e3a01000 	mov	r1, #0	; 0x0
  3dd9f8:	ebfeba60 	bl	38c380 <_Z10CustomFreePvi>
  3dd9fc:	e1540005 	cmp	r4, r5
  3dda00:	e1a00004 	mov	r0, r4
  3dda04:	1afffff9 	bne	3dd9f0 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xfe0>
  3dda08:	e1a0000a 	mov	r0, sl
  3dda0c:	e28ddfb1 	add	sp, sp, #708	; 0x2c4
  3dda10:	ecbd8b0e 	vldmia	sp!, {d8-d14}
  3dda14:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3dda18:	e1a00007 	mov	r0, r7
  3dda1c:	e2862008 	add	r2, r6, #8	; 0x8
  3dda20:	eb00a0f5 	bl	405dfc <_ZNSt6vectorI11TriangleUID13GameAllocatorIS0_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS0_S3_EERKS0_>
  3dda24:	eaffff60 	b	3dd7ac <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xd9c>
  3dda28:	e28dcfad 	add	ip, sp, #692	; 0x2b4
  3dda2c:	e58dc000 	str	ip, [sp]
  3dda30:	e28dce2b 	add	ip, sp, #688	; 0x2b0
  3dda34:	e58dc004 	str	ip, [sp, #4]
  3dda38:	e28dcf49 	add	ip, sp, #292	; 0x124
  3dda3c:	e58dc008 	str	ip, [sp, #8]
  3dda40:	e59dc02c 	ldr	ip, [sp, #44]
  3dda44:	e28d0fa2 	add	r0, sp, #648	; 0x288
  3dda48:	e1a01004 	mov	r1, r4
  3dda4c:	e59d2044 	ldr	r2, [sp, #68]
  3dda50:	e59d3024 	ldr	r3, [sp, #36]
  3dda54:	eddd7a94 	flds	s15, [sp, #592]
  3dda58:	e58dc010 	str	ip, [sp, #16]
  3dda5c:	edcd7a49 	fsts	s15, [sp, #292]
  3dda60:	e59dc33c 	ldr	ip, [sp, #828]
  3dda64:	eddd7a95 	flds	s15, [sp, #596]
  3dda68:	e58d900c 	str	r9, [sp, #12]
  3dda6c:	edcd7a4a 	fsts	s15, [sp, #296]
  3dda70:	e58de014 	str	lr, [sp, #20]
  3dda74:	eddd7a96 	flds	s15, [sp, #600]
  3dda78:	e58dc018 	str	ip, [sp, #24]
  3dda7c:	edcd7a4b 	fsts	s15, [sp, #300]
  3dda80:	ebfff94d 	bl	3dbfbc <_ZN16PhysicAttributes8RunAStarERSt4listI9AStarNode13GameAllocatorIS1_EES5_R11TriangleUIDS7_N6glitch4core8vector3dIfEEibbi>
  3dda84:	e59d0288 	ldr	r0, [sp, #648]
  3dda88:	e58d0054 	str	r0, [sp, #84]
  3dda8c:	eafffcfb 	b	3dce80 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x470>
  3dda90:	e51f0cb4 	ldr	r0, [pc, #-3252]	; 3dcde4 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x3d4>
  3dda94:	e3a0a000 	mov	sl, #0	; 0x0
  3dda98:	e08f0000 	add	r0, pc, r0
  3dda9c:	eb149d19 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3ddaa0:	eaffffac 	b	3dd958 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xf48>
  3ddaa4:	e59d1330 	ldr	r1, [sp, #816]
  3ddaa8:	e3510000 	cmp	r1, #0	; 0x0
  3ddaac:	0a000054 	beq	3ddc04 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x11f4>
  3ddab0:	e5913000 	ldr	r3, [r1]
  3ddab4:	e3730001 	cmn	r3, #1	; 0x1
  3ddab8:	e58d32b0 	str	r3, [sp, #688]
  3ddabc:	0a000173 	beq	3de090 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1680>
  3ddac0:	e28d0f73 	add	r0, sp, #460	; 0x1cc
  3ddac4:	e28d1fa9 	add	r1, sp, #676	; 0x2a4
  3ddac8:	e58d32a4 	str	r3, [sp, #676]
  3ddacc:	ebffe6ad 	bl	3d7588 <_ZN16PhysicAttributes12GetTriCenterE11TriangleUID>
  3ddad0:	eddd6a73 	flds	s13, [sp, #460]
  3ddad4:	edc46a12 	fsts	s13, [r4, #72]
  3ddad8:	ed9d7a74 	flds	s14, [sp, #464]
  3ddadc:	ed847a13 	fsts	s14, [r4, #76]
  3ddae0:	eddd7a75 	flds	s15, [sp, #468]
  3ddae4:	edc47a14 	fsts	s15, [r4, #80]
  3ddae8:	edcd6a94 	fsts	s13, [sp, #592]
  3ddaec:	ed8d7a95 	fsts	s14, [sp, #596]
  3ddaf0:	edcd7a96 	fsts	s15, [sp, #600]
  3ddaf4:	e5c4a085 	strb	sl, [r4, #133]
  3ddaf8:	eafffc28 	b	3dcba0 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x190>
  3ddafc:	e51f0d1c 	ldr	r0, [pc, #-3356]	; 3dcde8 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x3d8>
  3ddb00:	e3a0a000 	mov	sl, #0	; 0x0
  3ddb04:	e08f0000 	add	r0, pc, r0
  3ddb08:	eb149cfe 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3ddb0c:	eaffff91 	b	3dd958 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xf48>
  3ddb10:	e59d2324 	ldr	r2, [sp, #804]
  3ddb14:	e3520000 	cmp	r2, #0	; 0x0
  3ddb18:	0a000160 	beq	3de0a0 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1690>
  3ddb1c:	e5923000 	ldr	r3, [r2]
  3ddb20:	e3730001 	cmn	r3, #1	; 0x1
  3ddb24:	e58d32b4 	str	r3, [sp, #692]
  3ddb28:	0a000267 	beq	3de4cc <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1abc>
  3ddb2c:	e28d0f8e 	add	r0, sp, #568	; 0x238
  3ddb30:	e28d1fab 	add	r1, sp, #684	; 0x2ac
  3ddb34:	e58d32ac 	str	r3, [sp, #684]
  3ddb38:	ebffe692 	bl	3d7588 <_ZN16PhysicAttributes12GetTriCenterE11TriangleUID>
  3ddb3c:	eddd7a8e 	flds	s15, [sp, #568]
  3ddb40:	edcd7a97 	fsts	s15, [sp, #604]
  3ddb44:	eddd7a8f 	flds	s15, [sp, #572]
  3ddb48:	edcd7a98 	fsts	s15, [sp, #608]
  3ddb4c:	eddd7a90 	flds	s15, [sp, #576]
  3ddb50:	edcd7a99 	fsts	s15, [sp, #612]
  3ddb54:	eafffbec 	b	3dcb0c <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xfc>
  3ddb58:	e28d2c02 	add	r2, sp, #512	; 0x200
  3ddb5c:	e1d435b6 	ldrh	r3, [r4, #86]
  3ddb60:	e1d21bb2 	ldrh	r1, [r2, #178]
  3ddb64:	e30f2ff8 	movw	r2, #65528	; 0xfff8
  3ddb68:	e3402000 	movt	r2, #0	; 0x0
  3ddb6c:	e0213003 	eor	r3, r1, r3
  3ddb70:	e0032002 	and	r2, r3, r2
  3ddb74:	e3520000 	cmp	r2, #0	; 0x0
  3ddb78:	1a00000d 	bne	3ddbb4 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x11a4>
  3ddb7c:	e5dd22b2 	ldrb	r2, [sp, #690]
  3ddb80:	e5d43056 	ldrb	r3, [r4, #86]
  3ddb84:	e0223003 	eor	r3, r2, r3
  3ddb88:	e3130007 	tst	r3, #7	; 0x7
  3ddb8c:	1a000008 	bne	3ddbb4 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x11a4>
  3ddb90:	e28d3c02 	add	r3, sp, #512	; 0x200
  3ddb94:	e30f2ffe 	movw	r2, #65534	; 0xfffe
  3ddb98:	e3402000 	movt	r2, #0	; 0x0
  3ddb9c:	e1d31bb0 	ldrh	r1, [r3, #176]
  3ddba0:	e1d435b4 	ldrh	r3, [r4, #84]
  3ddba4:	e0213003 	eor	r3, r1, r3
  3ddba8:	e0032002 	and	r2, r3, r2
  3ddbac:	e3520000 	cmp	r2, #0	; 0x0
  3ddbb0:	0affff67 	beq	3dd954 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xf44>
  3ddbb4:	e59d32b0 	ldr	r3, [sp, #688]
  3ddbb8:	e1a00004 	mov	r0, r4
  3ddbbc:	e5a03054 	str	r3, [r0, #84]!
  3ddbc0:	ebff08bc 	bl	39feb8 <_ZNK11TriangleUID16getNeighborsFlagEv>
  3ddbc4:	e5d03000 	ldrb	r3, [r0]
  3ddbc8:	e3130001 	tst	r3, #1	; 0x1
  3ddbcc:	0afffbf3 	beq	3dcba0 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x190>
  3ddbd0:	e5943094 	ldr	r3, [r4, #148]
  3ddbd4:	e3a00f9a 	mov	r0, #616	; 0x268
  3ddbd8:	e59dc040 	ldr	ip, [sp, #64]
  3ddbdc:	e0203c90 	mla	r0, r0, ip, r3
  3ddbe0:	ebff08b4 	bl	39feb8 <_ZNK11TriangleUID16getNeighborsFlagEv>
  3ddbe4:	e5d03000 	ldrb	r3, [r0]
  3ddbe8:	e2133001 	ands	r3, r3, #1	; 0x1
  3ddbec:	1afffbeb 	bne	3dcba0 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x190>
  3ddbf0:	e51f0e08 	ldr	r0, [pc, #-3592]	; 3dcdf0 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x3e0>
  3ddbf4:	e1a0a003 	mov	sl, r3
  3ddbf8:	e08f0000 	add	r0, pc, r0
  3ddbfc:	eb149cc1 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3ddc00:	eaffff54 	b	3dd958 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xf48>
  3ddc04:	e59d2328 	ldr	r2, [sp, #808]
  3ddc08:	e3520000 	cmp	r2, #0	; 0x0
  3ddc0c:	0a000237 	beq	3de4f0 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1ae0>
  3ddc10:	e28d3e25 	add	r3, sp, #592	; 0x250
  3ddc14:	e1a0c002 	mov	ip, r2
  3ddc18:	e1a01003 	mov	r1, r3
  3ddc1c:	e28d0e2a 	add	r0, sp, #672	; 0x2a0
  3ddc20:	e28d2fae 	add	r2, sp, #696	; 0x2b8
  3ddc24:	e58d3038 	str	r3, [sp, #56]
  3ddc28:	eddc7a02 	flds	s15, [ip, #8]
  3ddc2c:	edcd7a96 	fsts	s15, [sp, #600]
  3ddc30:	eddc7a00 	flds	s15, [ip]
  3ddc34:	edcd7a94 	fsts	s15, [sp, #592]
  3ddc38:	eddc7a01 	flds	s15, [ip, #4]
  3ddc3c:	edcd7a95 	fsts	s15, [sp, #596]
  3ddc40:	ebffe99a 	bl	3d82b0 <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf>
  3ddc44:	e59d32a0 	ldr	r3, [sp, #672]
  3ddc48:	e3730001 	cmn	r3, #1	; 0x1
  3ddc4c:	e58d32b0 	str	r3, [sp, #688]
  3ddc50:	0a00022a 	beq	3de500 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1af0>
  3ddc54:	e51f0e68 	ldr	r0, [pc, #-3688]	; 3dcdf4 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x3e4>
  3ddc58:	e28d1c02 	add	r1, sp, #512	; 0x200
  3ddc5c:	e59dc020 	ldr	ip, [sp, #32]
  3ddc60:	eddf7afb 	flds	s15, [pc, #1004]
  3ddc64:	e5dd22b2 	ldrb	r2, [sp, #690]
  3ddc68:	e58d004c 	str	r0, [sp, #76]
  3ddc6c:	e1d13bb2 	ldrh	r3, [r1, #178]
  3ddc70:	e2022007 	and	r2, r2, #7	; 0x7
  3ddc74:	e79c1000 	ldr	r1, [ip, r0]
  3ddc78:	edcd7a6c 	fsts	s15, [sp, #432]
  3ddc7c:	e1a00282 	lsl	r0, r2, #5
  3ddc80:	edcd7a70 	fsts	s15, [sp, #448]
  3ddc84:	e1a031a3 	lsr	r3, r3, #3
  3ddc88:	edcd7a71 	fsts	s15, [sp, #452]
  3ddc8c:	e591100c 	ldr	r1, [r1, #12]
  3ddc90:	e0402102 	sub	r2, r0, r2, lsl #2
  3ddc94:	e0833183 	add	r3, r3, r3, lsl #3
  3ddc98:	e28d0c02 	add	r0, sp, #512	; 0x200
  3ddc9c:	edcd7a72 	fsts	s15, [sp, #456]
  3ddca0:	edcd7a6d 	fsts	s15, [sp, #436]
  3ddca4:	e0813103 	add	r3, r1, r3, lsl #2
  3ddca8:	edcd7a6e 	fsts	s15, [sp, #440]
  3ddcac:	edcd7a6f 	fsts	s15, [sp, #444]
  3ddcb0:	edcd7a6a 	fsts	s15, [sp, #424]
  3ddcb4:	edcd7a6b 	fsts	s15, [sp, #428]
  3ddcb8:	e5933008 	ldr	r3, [r3, #8]
  3ddcbc:	e1d01bb0 	ldrh	r1, [r0, #176]
  3ddcc0:	e7933002 	ldr	r3, [r3, r2]
  3ddcc4:	e1a020a1 	lsr	r2, r1, #1
  3ddcc8:	e0832282 	add	r2, r3, r2, lsl #5
  3ddccc:	e1d231bc 	ldrh	r3, [r2, #28]
  3ddcd0:	e3530000 	cmp	r3, #0	; 0x0
  3ddcd4:	0a0000d7 	beq	3de038 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1628>
  3ddcd8:	eeb7aa00 	fconsts	s20, #112
  3ddcdc:	e28def6a 	add	lr, sp, #424	; 0x1a8
  3ddce0:	e28d0f6d 	add	r0, sp, #436	; 0x1b4
  3ddce4:	e28d1d07 	add	r1, sp, #448	; 0x1c0
  3ddce8:	e58d5050 	str	r5, [sp, #80]
  3ddcec:	e28dafa7 	add	sl, sp, #668	; 0x29c
  3ddcf0:	e58d4058 	str	r4, [sp, #88]
  3ddcf4:	e28dcf67 	add	ip, sp, #412	; 0x19c
  3ddcf8:	e59d7330 	ldr	r7, [sp, #816]
  3ddcfc:	e59d4020 	ldr	r4, [sp, #32]
  3ddd00:	e59d504c 	ldr	r5, [sp, #76]
  3ddd04:	e58db034 	str	fp, [sp, #52]
  3ddd08:	e1a0b009 	mov	fp, r9
  3ddd0c:	e58d803c 	str	r8, [sp, #60]
  3ddd10:	e1a0900e 	mov	r9, lr
  3ddd14:	e58d6054 	str	r6, [sp, #84]
  3ddd18:	e1a08000 	mov	r8, r0
  3ddd1c:	eefbba0e 	fconsts	s23, #190
  3ddd20:	e1a06001 	mov	r6, r1
  3ddd24:	e58dc05c 	str	ip, [sp, #92]
  3ddd28:	e28dce19 	add	ip, sp, #400	; 0x190
  3ddd2c:	e58dc068 	str	ip, [sp, #104]
  3ddd30:	e28dcf61 	add	ip, sp, #388	; 0x184
  3ddd34:	e58dc06c 	str	ip, [sp, #108]
  3ddd38:	e28dcf5e 	add	ip, sp, #376	; 0x178
  3ddd3c:	e58dc070 	str	ip, [sp, #112]
  3ddd40:	e28dcf5b 	add	ip, sp, #364	; 0x16c
  3ddd44:	e58dc074 	str	ip, [sp, #116]
  3ddd48:	e28dce16 	add	ip, sp, #352	; 0x160
  3ddd4c:	e58dc078 	str	ip, [sp, #120]
  3ddd50:	eebfca00 	fconsts	s24, #240
  3ddd54:	e3530000 	cmp	r3, #0	; 0x0
  3ddd58:	e1a0000a 	mov	r0, sl
  3ddd5c:	e1a01006 	mov	r1, r6
  3ddd60:	17943005 	ldrne	r3, [r4, r5]
  3ddd64:	15922018 	ldrne	r2, [r2, #24]
  3ddd68:	15933020 	ldrne	r3, [r3, #32]
  3ddd6c:	10833102 	addne	r3, r3, r2, lsl #2
  3ddd70:	e1a02008 	mov	r2, r8
  3ddd74:	e793c107 	ldr	ip, [r3, r7, lsl #2]
  3ddd78:	e1a03009 	mov	r3, r9
  3ddd7c:	e58dc29c 	str	ip, [sp, #668]
  3ddd80:	ebff088c 	bl	39ffb8 <_ZNK11TriangleUID21getHeightmapPositionsERN6glitch4core8vector3dIfEES4_S4_>
  3ddd84:	eddd4a6a 	flds	s9, [sp, #424]
  3ddd88:	eddd7a6d 	flds	s15, [sp, #436]
  3ddd8c:	eef44ae7 	fcmpes	s9, s15
  3ddd90:	ed9d5a70 	flds	s10, [sp, #448]
  3ddd94:	eddd5a6b 	flds	s11, [sp, #428]
  3ddd98:	ed9d7a6e 	flds	s14, [sp, #440]
  3ddd9c:	eddd6a71 	flds	s13, [sp, #452]
  3ddda0:	eddd3a94 	flds	s7, [sp, #592]
  3ddda4:	eef1fa10 	fmstat
  3ddda8:	5eb06a67 	fcpyspl	s12, s15
  3dddac:	4eb06a64 	fcpysmi	s12, s9
  3dddb0:	eeb46ac5 	fcmpes	s12, s10
  3dddb4:	eef1fa10 	fmstat
  3dddb8:	eef45ac7 	fcmpes	s11, s14
  3dddbc:	5eb06a45 	fcpyspl	s12, s10
  3dddc0:	eef1fa10 	fmstat
  3dddc4:	5eb04a47 	fcpyspl	s8, s14
  3dddc8:	4eb04a65 	fcpysmi	s8, s11
  3dddcc:	eeb44ae6 	fcmpes	s8, s13
  3dddd0:	eef1fa10 	fmstat
  3dddd4:	eef44a67 	fcmps	s9, s15
  3dddd8:	5eb04a66 	fcpyspl	s8, s13
  3ddddc:	eef1fa10 	fmstat
  3ddde0:	cef07a64 	fcpysgt	s15, s9
  3ddde4:	eeb45ae7 	fcmpes	s10, s15
  3ddde8:	eef1fa10 	fmstat
  3dddec:	eef45a47 	fcmps	s11, s14
  3dddf0:	5ef07a45 	fcpyspl	s15, s10
  3dddf4:	eef1fa10 	fmstat
  3dddf8:	ceb07a65 	fcpysgt	s14, s11
  3dddfc:	eef46ac7 	fcmpes	s13, s14
  3dde00:	eef1fa10 	fmstat
  3dde04:	eeb46ae3 	fcmpes	s12, s7
  3dde08:	5eb07a66 	fcpyspl	s14, s13
  3dde0c:	eef1fa10 	fmstat
  3dde10:	ca00006e 	bgt	3ddfd0 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x15c0>
  3dde14:	eef47ae3 	fcmpes	s15, s7
  3dde18:	eef1fa10 	fmstat
  3dde1c:	4a00006b 	bmi	3ddfd0 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x15c0>
  3dde20:	eddd7a95 	flds	s15, [sp, #596]
  3dde24:	eeb44ae7 	fcmpes	s8, s15
  3dde28:	eef1fa10 	fmstat
  3dde2c:	ca000067 	bgt	3ddfd0 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x15c0>
  3dde30:	eeb47ae7 	fcmpes	s14, s15
  3dde34:	eef1fa10 	fmstat
  3dde38:	4a000064 	bmi	3ddfd0 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x15c0>
  3dde3c:	e59d005c 	ldr	r0, [sp, #92]
  3dde40:	e1a02006 	mov	r2, r6
  3dde44:	e59d1038 	ldr	r1, [sp, #56]
  3dde48:	eb005a88 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3dde4c:	e59d0068 	ldr	r0, [sp, #104]
  3dde50:	e59d1038 	ldr	r1, [sp, #56]
  3dde54:	e1a02008 	mov	r2, r8
  3dde58:	edddca67 	flds	s25, [sp, #412]
  3dde5c:	ed9dda68 	flds	s26, [sp, #416]
  3dde60:	eb005a82 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3dde64:	e59d006c 	ldr	r0, [sp, #108]
  3dde68:	e59d1038 	ldr	r1, [sp, #56]
  3dde6c:	e1a02009 	mov	r2, r9
  3dde70:	ed9d8a64 	flds	s16, [sp, #400]
  3dde74:	eddd8a65 	flds	s17, [sp, #404]
  3dde78:	eb005a7c 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3dde7c:	e59d0070 	ldr	r0, [sp, #112]
  3dde80:	e1a01008 	mov	r1, r8
  3dde84:	e1a02006 	mov	r2, r6
  3dde88:	edddda61 	flds	s27, [sp, #388]
  3dde8c:	ed9dea62 	flds	s28, [sp, #392]
  3dde90:	eb005a76 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3dde94:	e59d0074 	ldr	r0, [sp, #116]
  3dde98:	e1a01009 	mov	r1, r9
  3dde9c:	e1a02008 	mov	r2, r8
  3ddea0:	ed9dba5f 	flds	s22, [sp, #380]
  3ddea4:	edddaa5e 	flds	s21, [sp, #376]
  3ddea8:	edddea60 	flds	s29, [sp, #384]
  3ddeac:	eb005a6f 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3ddeb0:	e59d0078 	ldr	r0, [sp, #120]
  3ddeb4:	e1a01006 	mov	r1, r6
  3ddeb8:	e1a02009 	mov	r2, r9
  3ddebc:	ed9d9a5b 	flds	s18, [sp, #364]
  3ddec0:	eddd9a5c 	flds	s19, [sp, #368]
  3ddec4:	eb005a69 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3ddec8:	ee6c7a8b 	fmuls	s15, s25, s22
  3ddecc:	eddd6a58 	flds	s13, [sp, #352]
  3dded0:	ed9d7a59 	flds	s14, [sp, #356]
  3dded4:	ed9d3a5a 	flds	s6, [sp, #360]
  3dded8:	ee5d7a2a 	fmscs	s15, s26, s21
  3ddedc:	eef57ac0 	fcmpezs	s15
  3ddee0:	eef1fa10 	fmstat
  3ddee4:	4a000039 	bmi	3ddfd0 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x15c0>
  3ddee8:	ee687a29 	fmuls	s15, s16, s19
  3ddeec:	ee587a89 	fmscs	s15, s17, s18
  3ddef0:	eef57ac0 	fcmpezs	s15
  3ddef4:	eef1fa10 	fmstat
  3ddef8:	4a000034 	bmi	3ddfd0 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x15c0>
  3ddefc:	ee6d7a87 	fmuls	s15, s27, s14
  3ddf00:	ee5e7a26 	fmscs	s15, s28, s13
  3ddf04:	eef57ac0 	fcmpezs	s15
  3ddf08:	eef1fa10 	fmstat
  3ddf0c:	4a00002f 	bmi	3ddfd0 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x15c0>
  3ddf10:	ee6b7a26 	fmuls	s15, s22, s13
  3ddf14:	ee477a6a 	fnmacs	s15, s14, s21
  3ddf18:	eef57a40 	fcmpzs	s15
  3ddf1c:	eef1fa10 	fmstat
  3ddf20:	0a00002a 	beq	3ddfd0 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x15c0>
  3ddf24:	ed9d6a6b 	flds	s12, [sp, #428]
  3ddf28:	eddd6a6a 	flds	s13, [sp, #424]
  3ddf2c:	eddd2a95 	flds	s5, [sp, #596]
  3ddf30:	eddd1a70 	flds	s3, [sp, #448]
  3ddf34:	ee327ac6 	fsubs	s14, s5, s12
  3ddf38:	eddd3a94 	flds	s7, [sp, #592]
  3ddf3c:	ed9d5a6e 	flds	s10, [sp, #440]
  3ddf40:	ed9d4a6d 	flds	s8, [sp, #436]
  3ddf44:	eddd5a96 	flds	s11, [sp, #600]
  3ddf48:	ed9d2aae 	flds	s4, [sp, #696]
  3ddf4c:	ee761ae1 	fsubs	s3, s13, s3
  3ddf50:	eeca4a27 	fdivs	s9, s20, s15
  3ddf54:	eddd7a72 	flds	s15, [sp, #456]
  3ddf58:	ee217a87 	fmuls	s14, s3, s14
  3ddf5c:	eddd1a71 	flds	s3, [sp, #452]
  3ddf60:	ee331ae6 	fsubs	s2, s7, s13
  3ddf64:	ee761a61 	fsubs	s3, s12, s3
  3ddf68:	ee746a66 	fsubs	s13, s8, s13
  3ddf6c:	ee117a21 	fmscs	s14, s2, s3
  3ddf70:	ee722ac5 	fsubs	s5, s5, s10
  3ddf74:	ee666aa2 	fmuls	s13, s13, s5
  3ddf78:	ee356a46 	fsubs	s12, s10, s12
  3ddf7c:	ee334ac4 	fsubs	s8, s7, s8
  3ddf80:	ee275a24 	fmuls	s10, s14, s9
  3ddf84:	ee546a06 	fmscs	s13, s8, s12
  3ddf88:	ee3a7a45 	fsubs	s14, s20, s10
  3ddf8c:	ee457a2e 	fmacs	s15, s10, s29
  3ddf90:	ee067ae4 	fnmacs	s14, s13, s9
  3ddf94:	ee477a43 	fnmacs	s15, s14, s6
  3ddf98:	ee756ae7 	fsubs	s13, s11, s15
  3ddf9c:	eef46aeb 	fcmpes	s13, s23
  3ddfa0:	eef1fa10 	fmstat
  3ddfa4:	ba000009 	blt	3ddfd0 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x15c0>
  3ddfa8:	ee357ac2 	fsubs	s14, s11, s4
  3ddfac:	eef46ac7 	fcmpes	s13, s14
  3ddfb0:	eef1fa10 	fmstat
  3ddfb4:	4a000002 	bmi	3ddfc4 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x15b4>
  3ddfb8:	eeb47acc 	fcmpes	s14, s24
  3ddfbc:	eef1fa10 	fmstat
  3ddfc0:	5a000002 	bpl	3ddfd0 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x15c0>
  3ddfc4:	e59d329c 	ldr	r3, [sp, #668]
  3ddfc8:	edcd7aae 	fsts	s15, [sp, #696]
  3ddfcc:	e58d32b0 	str	r3, [sp, #688]
  3ddfd0:	e28d0c02 	add	r0, sp, #512	; 0x200
  3ddfd4:	e7941005 	ldr	r1, [r4, r5]
  3ddfd8:	e5dd32b2 	ldrb	r3, [sp, #690]
  3ddfdc:	e2877001 	add	r7, r7, #1	; 0x1
  3ddfe0:	e1d0cbb2 	ldrh	ip, [r0, #178]
  3ddfe4:	e1d02bb0 	ldrh	r2, [r0, #176]
  3ddfe8:	e2033007 	and	r3, r3, #7	; 0x7
  3ddfec:	e591000c 	ldr	r0, [r1, #12]
  3ddff0:	e1a0c1ac 	lsr	ip, ip, #3
  3ddff4:	e1a01283 	lsl	r1, r3, #5
  3ddff8:	e1a020a2 	lsr	r2, r2, #1
  3ddffc:	e08cc18c 	add	ip, ip, ip, lsl #3
  3de000:	e0413103 	sub	r3, r1, r3, lsl #2
  3de004:	e080010c 	add	r0, r0, ip, lsl #2
  3de008:	e5901008 	ldr	r1, [r0, #8]
  3de00c:	e7913003 	ldr	r3, [r1, r3]
  3de010:	e0832282 	add	r2, r3, r2, lsl #5
  3de014:	e1d231bc 	ldrh	r3, [r2, #28]
  3de018:	e1530007 	cmp	r3, r7
  3de01c:	caffff4c 	bgt	3ddd54 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1344>
  3de020:	e1a0900b 	mov	r9, fp
  3de024:	e59d803c 	ldr	r8, [sp, #60]
  3de028:	e59d5050 	ldr	r5, [sp, #80]
  3de02c:	e59d6054 	ldr	r6, [sp, #84]
  3de030:	e59d4058 	ldr	r4, [sp, #88]
  3de034:	e59db034 	ldr	fp, [sp, #52]
  3de038:	eddd7a94 	flds	s15, [sp, #592]
  3de03c:	edc47a12 	fsts	s15, [r4, #72]
  3de040:	eddd7a95 	flds	s15, [sp, #596]
  3de044:	edc47a13 	fsts	s15, [r4, #76]
  3de048:	eddd7a96 	flds	s15, [sp, #600]
  3de04c:	edc47a14 	fsts	s15, [r4, #80]
  3de050:	eafffacc 	b	3dcb88 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x178>
  3de054:	00000000 	.word	0x00000000
  3de058:	0094fe8c 	.word	0x0094fe8c
  3de05c:	0094fccc 	.word	0x0094fccc
  3de060:	00004680 	.word	0x00004680
  3de064:	0094f7fc 	.word	0x0094f7fc
  3de068:	0094f96c 	.word	0x0094f96c
  3de06c:	0094f8d0 	.word	0x0094f8d0
  3de070:	0094f870 	.word	0x0094f870
  3de074:	0094f7fc 	.word	0x0094f7fc
  3de078:	0094f7a4 	.word	0x0094f7a4
  3de07c:	e51f002c 	ldr	r0, [pc, #-44]	; 3de058 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1648>
  3de080:	e3a0a001 	mov	sl, #1	; 0x1
  3de084:	e08f0000 	add	r0, pc, r0
  3de088:	eb149b9e 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3de08c:	eafffe31 	b	3dd958 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xf48>
  3de090:	e51f003c 	ldr	r0, [pc, #-60]	; 3de05c <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x164c>
  3de094:	e08f0000 	add	r0, pc, r0
  3de098:	eb149b9a 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3de09c:	eafffe2d 	b	3dd958 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xf48>
  3de0a0:	e3530000 	cmp	r3, #0	; 0x0
  3de0a4:	0a000120 	beq	3de52c <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1b1c>
  3de0a8:	e28dcf97 	add	ip, sp, #604	; 0x25c
  3de0ac:	e28d0faa 	add	r0, sp, #680	; 0x2a8
  3de0b0:	e1a0100c 	mov	r1, ip
  3de0b4:	e28d2fae 	add	r2, sp, #696	; 0x2b8
  3de0b8:	e58dc050 	str	ip, [sp, #80]
  3de0bc:	edd37a02 	flds	s15, [r3, #8]
  3de0c0:	edcd7a99 	fsts	s15, [sp, #612]
  3de0c4:	edd37a00 	flds	s15, [r3]
  3de0c8:	edcd7a97 	fsts	s15, [sp, #604]
  3de0cc:	edd37a01 	flds	s15, [r3, #4]
  3de0d0:	edcd7a98 	fsts	s15, [sp, #608]
  3de0d4:	ebffe875 	bl	3d82b0 <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf>
  3de0d8:	e59d32a8 	ldr	r3, [sp, #680]
  3de0dc:	e3730001 	cmn	r3, #1	; 0x1
  3de0e0:	e58d32b4 	str	r3, [sp, #692]
  3de0e4:	0a000114 	beq	3de53c <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1b2c>
  3de0e8:	e51f0090 	ldr	r0, [pc, #-144]	; 3de060 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1650>
  3de0ec:	e28d1c02 	add	r1, sp, #512	; 0x200
  3de0f0:	e59dc020 	ldr	ip, [sp, #32]
  3de0f4:	e5dd22b6 	ldrb	r2, [sp, #694]
  3de0f8:	e58d004c 	str	r0, [sp, #76]
  3de0fc:	e1d13bb6 	ldrh	r3, [r1, #182]
  3de100:	e2022007 	and	r2, r2, #7	; 0x7
  3de104:	e79c1000 	ldr	r1, [ip, r0]
  3de108:	ed8d8a72 	fsts	s16, [sp, #456]
  3de10c:	e1a00282 	lsl	r0, r2, #5
  3de110:	ed8d8a6a 	fsts	s16, [sp, #424]
  3de114:	e1a031a3 	lsr	r3, r3, #3
  3de118:	ed8d8a6b 	fsts	s16, [sp, #428]
  3de11c:	e591100c 	ldr	r1, [r1, #12]
  3de120:	e0402102 	sub	r2, r0, r2, lsl #2
  3de124:	e0833183 	add	r3, r3, r3, lsl #3
  3de128:	e28d0c02 	add	r0, sp, #512	; 0x200
  3de12c:	ed8d8a6c 	fsts	s16, [sp, #432]
  3de130:	ed8d8a6d 	fsts	s16, [sp, #436]
  3de134:	e0813103 	add	r3, r1, r3, lsl #2
  3de138:	ed8d8a6e 	fsts	s16, [sp, #440]
  3de13c:	ed8d8a6f 	fsts	s16, [sp, #444]
  3de140:	ed8d8a70 	fsts	s16, [sp, #448]
  3de144:	ed8d8a71 	fsts	s16, [sp, #452]
  3de148:	e5933008 	ldr	r3, [r3, #8]
  3de14c:	e1d01bb4 	ldrh	r1, [r0, #180]
  3de150:	e7932002 	ldr	r2, [r3, r2]
  3de154:	e1a030a1 	lsr	r3, r1, #1
  3de158:	e0823283 	add	r3, r2, r3, lsl #5
  3de15c:	e1d371bc 	ldrh	r7, [r3, #28]
  3de160:	e3570000 	cmp	r7, #0	; 0x0
  3de164:	0afffa68 	beq	3dcb0c <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xfc>
  3de168:	eeb7ba00 	fconsts	s22, #112
  3de16c:	e59dc324 	ldr	ip, [sp, #804]
  3de170:	e28def6a 	add	lr, sp, #424	; 0x1a8
  3de174:	e28d0f6d 	add	r0, sp, #436	; 0x1b4
  3de178:	e28d1d07 	add	r1, sp, #448	; 0x1c0
  3de17c:	e58d8074 	str	r8, [sp, #116]
  3de180:	e58d607c 	str	r6, [sp, #124]
  3de184:	e28d2f8b 	add	r2, sp, #556	; 0x22c
  3de188:	e59d6020 	ldr	r6, [sp, #32]
  3de18c:	e59d804c 	ldr	r8, [sp, #76]
  3de190:	e58db070 	str	fp, [sp, #112]
  3de194:	e1a0b00e 	mov	fp, lr
  3de198:	e58d5078 	str	r5, [sp, #120]
  3de19c:	e1a05007 	mov	r5, r7
  3de1a0:	e58d4080 	str	r4, [sp, #128]
  3de1a4:	e1a0700a 	mov	r7, sl
  3de1a8:	e58d9084 	str	r9, [sp, #132]
  3de1ac:	e1a0400c 	mov	r4, ip
  3de1b0:	eebbea0e 	fconsts	s28, #190
  3de1b4:	e1a09000 	mov	r9, r0
  3de1b8:	e1a0a001 	mov	sl, r1
  3de1bc:	e58d2038 	str	r2, [sp, #56]
  3de1c0:	e28d2e22 	add	r2, sp, #544	; 0x220
  3de1c4:	e58d2054 	str	r2, [sp, #84]
  3de1c8:	e28d2f85 	add	r2, sp, #532	; 0x214
  3de1cc:	e58d2058 	str	r2, [sp, #88]
  3de1d0:	e28d2f82 	add	r2, sp, #520	; 0x208
  3de1d4:	e58d205c 	str	r2, [sp, #92]
  3de1d8:	e28d2f7f 	add	r2, sp, #508	; 0x1fc
  3de1dc:	e58d2068 	str	r2, [sp, #104]
  3de1e0:	e28d2e1f 	add	r2, sp, #496	; 0x1f0
  3de1e4:	e58d206c 	str	r2, [sp, #108]
  3de1e8:	eeffea00 	fconsts	s29, #240
  3de1ec:	e3550000 	cmp	r5, #0	; 0x0
  3de1f0:	e1a0100b 	mov	r1, fp
  3de1f4:	17962008 	ldrne	r2, [r6, r8]
  3de1f8:	15933018 	ldrne	r3, [r3, #24]
  3de1fc:	15922020 	ldrne	r2, [r2, #32]
  3de200:	10825103 	addne	r5, r2, r3, lsl #2
  3de204:	e1a02009 	mov	r2, r9
  3de208:	e0855104 	add	r5, r5, r4, lsl #2
  3de20c:	e1a0300a 	mov	r3, sl
  3de210:	e1a00005 	mov	r0, r5
  3de214:	ebff0767 	bl	39ffb8 <_ZNK11TriangleUID21getHeightmapPositionsERN6glitch4core8vector3dIfEES4_S4_>
  3de218:	eddd4a70 	flds	s9, [sp, #448]
  3de21c:	eddd7a6d 	flds	s15, [sp, #436]
  3de220:	eef44ae7 	fcmpes	s9, s15
  3de224:	ed9d5a6a 	flds	s10, [sp, #424]
  3de228:	eddd5a71 	flds	s11, [sp, #452]
  3de22c:	ed9d7a6e 	flds	s14, [sp, #440]
  3de230:	eddd6a6b 	flds	s13, [sp, #428]
  3de234:	eddd3a97 	flds	s7, [sp, #604]
  3de238:	eef1fa10 	fmstat
  3de23c:	5eb06a67 	fcpyspl	s12, s15
  3de240:	4eb06a64 	fcpysmi	s12, s9
  3de244:	eeb46ac5 	fcmpes	s12, s10
  3de248:	eef1fa10 	fmstat
  3de24c:	eef45ac7 	fcmpes	s11, s14
  3de250:	5eb06a45 	fcpyspl	s12, s10
  3de254:	eef1fa10 	fmstat
  3de258:	5eb04a47 	fcpyspl	s8, s14
  3de25c:	4eb04a65 	fcpysmi	s8, s11
  3de260:	eeb44ae6 	fcmpes	s8, s13
  3de264:	eef1fa10 	fmstat
  3de268:	eef44a67 	fcmps	s9, s15
  3de26c:	5eb04a66 	fcpyspl	s8, s13
  3de270:	eef1fa10 	fmstat
  3de274:	cef07a64 	fcpysgt	s15, s9
  3de278:	eeb45ae7 	fcmpes	s10, s15
  3de27c:	eef1fa10 	fmstat
  3de280:	eef45a47 	fcmps	s11, s14
  3de284:	5ef07a45 	fcpyspl	s15, s10
  3de288:	eef1fa10 	fmstat
  3de28c:	ceb07a65 	fcpysgt	s14, s11
  3de290:	eef46ac7 	fcmpes	s13, s14
  3de294:	eef1fa10 	fmstat
  3de298:	eeb46ae3 	fcmpes	s12, s7
  3de29c:	5eb07a66 	fcpyspl	s14, s13
  3de2a0:	eef1fa10 	fmstat
  3de2a4:	ca00006b 	bgt	3de458 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1a48>
  3de2a8:	eef47ae3 	fcmpes	s15, s7
  3de2ac:	eef1fa10 	fmstat
  3de2b0:	4a000068 	bmi	3de458 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1a48>
  3de2b4:	eddd7a98 	flds	s15, [sp, #608]
  3de2b8:	eeb44ae7 	fcmpes	s8, s15
  3de2bc:	eef1fa10 	fmstat
  3de2c0:	ca000064 	bgt	3de458 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1a48>
  3de2c4:	eeb47ae7 	fcmpes	s14, s15
  3de2c8:	eef1fa10 	fmstat
  3de2cc:	4a000061 	bmi	3de458 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1a48>
  3de2d0:	e59d0038 	ldr	r0, [sp, #56]
  3de2d4:	e1a0200b 	mov	r2, fp
  3de2d8:	e59d1050 	ldr	r1, [sp, #80]
  3de2dc:	eb005963 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3de2e0:	e59d0054 	ldr	r0, [sp, #84]
  3de2e4:	e59d1050 	ldr	r1, [sp, #80]
  3de2e8:	e1a02009 	mov	r2, r9
  3de2ec:	edddba8b 	flds	s23, [sp, #556]
  3de2f0:	ed9dca8c 	flds	s24, [sp, #560]
  3de2f4:	eb00595d 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3de2f8:	e59d0058 	ldr	r0, [sp, #88]
  3de2fc:	e59d1050 	ldr	r1, [sp, #80]
  3de300:	e1a0200a 	mov	r2, sl
  3de304:	ed9d8a88 	flds	s16, [sp, #544]
  3de308:	eddd8a89 	flds	s17, [sp, #548]
  3de30c:	eb005957 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3de310:	e59d005c 	ldr	r0, [sp, #92]
  3de314:	e1a01009 	mov	r1, r9
  3de318:	e1a0200b 	mov	r2, fp
  3de31c:	edddca85 	flds	s25, [sp, #532]
  3de320:	ed9dda86 	flds	s26, [sp, #536]
  3de324:	eb005951 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3de328:	e59d0068 	ldr	r0, [sp, #104]
  3de32c:	e1a0100a 	mov	r1, sl
  3de330:	e1a02009 	mov	r2, r9
  3de334:	eddd9a83 	flds	s19, [sp, #524]
  3de338:	ed9d9a82 	flds	s18, [sp, #520]
  3de33c:	edddda84 	flds	s27, [sp, #528]
  3de340:	eb00594a 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3de344:	e59d006c 	ldr	r0, [sp, #108]
  3de348:	e1a0100b 	mov	r1, fp
  3de34c:	e1a0200a 	mov	r2, sl
  3de350:	ed9daa7f 	flds	s20, [sp, #508]
  3de354:	edddaa80 	flds	s21, [sp, #512]
  3de358:	eb005944 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3de35c:	ee6b7aa9 	fmuls	s15, s23, s19
  3de360:	ed9d7a7c 	flds	s14, [sp, #496]
  3de364:	eddd5a7d 	flds	s11, [sp, #500]
  3de368:	eddd2a7e 	flds	s5, [sp, #504]
  3de36c:	ee5c7a09 	fmscs	s15, s24, s18
  3de370:	eef57ac0 	fcmpezs	s15
  3de374:	eef1fa10 	fmstat
  3de378:	4a000036 	bmi	3de458 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1a48>
  3de37c:	ee687a2a 	fmuls	s15, s16, s21
  3de380:	ee587a8a 	fmscs	s15, s17, s20
  3de384:	eef57ac0 	fcmpezs	s15
  3de388:	eef1fa10 	fmstat
  3de38c:	4a000031 	bmi	3de458 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1a48>
  3de390:	ee6c7aa5 	fmuls	s15, s25, s11
  3de394:	ee5d7a07 	fmscs	s15, s26, s14
  3de398:	eef57ac0 	fcmpezs	s15
  3de39c:	eef1fa10 	fmstat
  3de3a0:	4a00002c 	bmi	3de458 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1a48>
  3de3a4:	ee297a87 	fmuls	s14, s19, s14
  3de3a8:	ed9d6a71 	flds	s12, [sp, #452]
  3de3ac:	eddd6a70 	flds	s13, [sp, #448]
  3de3b0:	ed9d2a98 	flds	s4, [sp, #608]
  3de3b4:	ed9d1a6a 	flds	s2, [sp, #424]
  3de3b8:	ed9d3a97 	flds	s6, [sp, #604]
  3de3bc:	eddd3a6d 	flds	s7, [sp, #436]
  3de3c0:	ed9d4a6e 	flds	s8, [sp, #440]
  3de3c4:	eddd7a6c 	flds	s15, [sp, #432]
  3de3c8:	ed9d5a99 	flds	s10, [sp, #612]
  3de3cc:	eddd1aae 	flds	s3, [sp, #696]
  3de3d0:	ee057ac9 	fnmacs	s14, s11, s18
  3de3d4:	ee361ac1 	fsubs	s2, s13, s2
  3de3d8:	ee725a46 	fsubs	s11, s4, s12
  3de3dc:	eecb4a07 	fdivs	s9, s22, s14
  3de3e0:	ee217a25 	fmuls	s14, s2, s11
  3de3e4:	eddd5a6b 	flds	s11, [sp, #428]
  3de3e8:	ee331a66 	fsubs	s2, s6, s13
  3de3ec:	ee765a65 	fsubs	s11, s12, s11
  3de3f0:	ee736ae6 	fsubs	s13, s7, s13
  3de3f4:	ee117a25 	fmscs	s14, s2, s11
  3de3f8:	ee322a44 	fsubs	s4, s4, s8
  3de3fc:	ee666a82 	fmuls	s13, s13, s4
  3de400:	ee733a63 	fsubs	s7, s6, s7
  3de404:	ee346a46 	fsubs	s12, s8, s12
  3de408:	ee675a24 	fmuls	s11, s14, s9
  3de40c:	ee536a86 	fmscs	s13, s7, s12
  3de410:	ee3b7a65 	fsubs	s14, s22, s11
  3de414:	ee457aad 	fmacs	s15, s11, s27
  3de418:	ee067ae4 	fnmacs	s14, s13, s9
  3de41c:	ee477a62 	fnmacs	s15, s14, s5
  3de420:	ee756a67 	fsubs	s13, s10, s15
  3de424:	eef46ace 	fcmpes	s13, s28
  3de428:	eef1fa10 	fmstat
  3de42c:	ba000009 	blt	3de458 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1a48>
  3de430:	ee357a61 	fsubs	s14, s10, s3
  3de434:	eef46ac7 	fcmpes	s13, s14
  3de438:	eef1fa10 	fmstat
  3de43c:	4a000002 	bmi	3de44c <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1a3c>
  3de440:	eeb47aee 	fcmpes	s14, s29
  3de444:	eef1fa10 	fmstat
  3de448:	5a000002 	bpl	3de458 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1a48>
  3de44c:	edcd7aae 	fsts	s15, [sp, #696]
  3de450:	e5953000 	ldr	r3, [r5]
  3de454:	e58d32b4 	str	r3, [sp, #692]
  3de458:	e28d3c02 	add	r3, sp, #512	; 0x200
  3de45c:	e7961008 	ldr	r1, [r6, r8]
  3de460:	e28d0c02 	add	r0, sp, #512	; 0x200
  3de464:	e2844001 	add	r4, r4, #1	; 0x1
  3de468:	e1d3cbb6 	ldrh	ip, [r3, #182]
  3de46c:	e5dd32b6 	ldrb	r3, [sp, #694]
  3de470:	e1d02bb4 	ldrh	r2, [r0, #180]
  3de474:	e1a0c1ac 	lsr	ip, ip, #3
  3de478:	e591000c 	ldr	r0, [r1, #12]
  3de47c:	e2033007 	and	r3, r3, #7	; 0x7
  3de480:	e08cc18c 	add	ip, ip, ip, lsl #3
  3de484:	e1a020a2 	lsr	r2, r2, #1
  3de488:	e1a01283 	lsl	r1, r3, #5
  3de48c:	e080010c 	add	r0, r0, ip, lsl #2
  3de490:	e0413103 	sub	r3, r1, r3, lsl #2
  3de494:	e5901008 	ldr	r1, [r0, #8]
  3de498:	e7913003 	ldr	r3, [r1, r3]
  3de49c:	e0833282 	add	r3, r3, r2, lsl #5
  3de4a0:	e1d351bc 	ldrh	r5, [r3, #28]
  3de4a4:	e1550004 	cmp	r5, r4
  3de4a8:	caffff4f 	bgt	3de1ec <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x17dc>
  3de4ac:	e59db070 	ldr	fp, [sp, #112]
  3de4b0:	e1a0a007 	mov	sl, r7
  3de4b4:	e59d8074 	ldr	r8, [sp, #116]
  3de4b8:	e59d5078 	ldr	r5, [sp, #120]
  3de4bc:	e59d607c 	ldr	r6, [sp, #124]
  3de4c0:	e59d4080 	ldr	r4, [sp, #128]
  3de4c4:	e59d9084 	ldr	r9, [sp, #132]
  3de4c8:	eafff98f 	b	3dcb0c <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xfc>
  3de4cc:	e51f0470 	ldr	r0, [pc, #-1136]	; 3de064 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1654>
  3de4d0:	e1a0a00c 	mov	sl, ip
  3de4d4:	e08f0000 	add	r0, pc, r0
  3de4d8:	eb149a8a 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3de4dc:	eafffd1d 	b	3dd958 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xf48>
  3de4e0:	e51f0480 	ldr	r0, [pc, #-1152]	; 3de068 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1658>
  3de4e4:	e08f0000 	add	r0, pc, r0
  3de4e8:	eb149a86 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3de4ec:	eafffa63 	b	3dce80 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x470>
  3de4f0:	e51f048c 	ldr	r0, [pc, #-1164]	; 3de06c <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x165c>
  3de4f4:	e08f0000 	add	r0, pc, r0
  3de4f8:	eb149a82 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3de4fc:	eafff9a1 	b	3dcb88 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x178>
  3de500:	eddd6a94 	flds	s13, [sp, #592]
  3de504:	eeb75ae6 	fcvtds	d5, s13
  3de508:	ed9d7a95 	flds	s14, [sp, #596]
  3de50c:	e51f04a4 	ldr	r0, [pc, #-1188]	; 3de070 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1660>
  3de510:	e59da330 	ldr	sl, [sp, #816]
  3de514:	e08f0000 	add	r0, pc, r0
  3de518:	eeb77ac7 	fcvtds	d7, s14
  3de51c:	ec532b15 	vmov	r2, r3, d5
  3de520:	ed8d7b00 	vstr	d7, [sp]
  3de524:	eb149a77 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3de528:	eafffd0a 	b	3dd958 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xf48>
  3de52c:	e51f04c0 	ldr	r0, [pc, #-1216]	; 3de074 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1664>
  3de530:	e08f0000 	add	r0, pc, r0
  3de534:	eb149a73 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3de538:	eafff973 	b	3dcb0c <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xfc>
  3de53c:	eddd6a97 	flds	s13, [sp, #604]
  3de540:	eeb75ae6 	fcvtds	d5, s13
  3de544:	ed9d7a98 	flds	s14, [sp, #608]
  3de548:	e51f04d8 	ldr	r0, [pc, #-1240]	; 3de078 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0x1668>
  3de54c:	e59da324 	ldr	sl, [sp, #804]
  3de550:	e08f0000 	add	r0, pc, r0
  3de554:	eeb77ac7 	fcvtds	d7, s14
  3de558:	ec532b15 	vmov	r2, r3, d5
  3de55c:	ed8d7b00 	vstr	d7, [sp]
  3de560:	eb149a68 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3de564:	eafffcfb 	b	3dd958 <_ZN16PhysicAttributes19ComputeShortestPathEiiPKN6glitch4core8vector3dIfEEP11LevelObjectP11TriangleUIDS5_S7_S9_bbi+0xf48>

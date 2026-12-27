/* _ZN7JetpackC2Eb
 * Jetpack::Jetpack(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14351
 * Address: 0x004eba10  Size: 0x2e4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 14351
 * Status: analysis listing
 */

004eba10 <_ZN7JetpackC2Eb>:
  4eba10:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  4eba14:	ed2d8b02 	vstmdb	sp!, {d8}
  4eba18:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  4eba1c:	ed9f8aae 	flds	s16, [pc, #696]
  4eba20:	e1a04000 	mov	r4, r0
  4eba24:	eb04b8e8 	bl	619dcc <_ZN7VehicleC2Eb>
  4eba28:	eef77a00 	fconsts	s15, #112
  4eba2c:	e59f62ac 	ldr	r6, [pc, #684]	; 4ebce0 <_ZN7JetpackC2Eb+0x2d0>
  4eba30:	e59f32ac 	ldr	r3, [pc, #684]	; 4ebce4 <_ZN7JetpackC2Eb+0x2d4>
  4eba34:	e2840e8e 	add	r0, r4, #2272	; 0x8e0
  4eba38:	e08f6006 	add	r6, pc, r6
  4eba3c:	e59f22a4 	ldr	r2, [pc, #676]	; 4ebce8 <_ZN7JetpackC2Eb+0x2d8>
  4eba40:	e59f72a4 	ldr	r7, [pc, #676]	; 4ebcec <_ZN7JetpackC2Eb+0x2dc>
  4eba44:	e3a05000 	mov	r5, #0	; 0x0
  4eba48:	e7963003 	ldr	r3, [r6, r3]
  4eba4c:	e2800008 	add	r0, r0, #8	; 0x8
  4eba50:	e7962002 	ldr	r2, [r6, r2]
  4eba54:	e3e08000 	mvn	r8, #0	; 0x0
  4eba58:	e7961007 	ldr	r1, [r6, r7]
  4eba5c:	e283cf7b 	add	ip, r3, #492	; 0x1ec
  4eba60:	e2833008 	add	r3, r3, #8	; 0x8
  4eba64:	e5843000 	str	r3, [r4]
  4eba68:	e3a03e85 	mov	r3, #2128	; 0x850
  4eba6c:	e584c004 	str	ip, [r4, #4]
  4eba70:	e282200c 	add	r2, r2, #12	; 0xc
  4eba74:	e3e09000 	mvn	r9, #0	; 0x0
  4eba78:	e5842844 	str	r2, [r4, #2116]
  4eba7c:	e2812008 	add	r2, r1, #8	; 0x8
  4eba80:	e5842848 	str	r2, [r4, #2120]
  4eba84:	ee172a90 	fmrs	r2, s15
  4eba88:	e584283c 	str	r2, [r4, #2108]
  4eba8c:	e3e02000 	mvn	r2, #0	; 0x0
  4eba90:	e584287c 	str	r2, [r4, #2172]
  4eba94:	e18480f3 	strd	r8, [r4, r3]
  4eba98:	ee183a10 	fmrs	r3, s16
  4eba9c:	e5842874 	str	r2, [r4, #2164]
  4ebaa0:	e584381c 	str	r3, [r4, #2076]
  4ebaa4:	e5843880 	str	r3, [r4, #2176]
  4ebaa8:	e5843884 	str	r3, [r4, #2180]
  4ebaac:	e5843888 	str	r3, [r4, #2184]
  4ebab0:	e584388c 	str	r3, [r4, #2188]
  4ebab4:	e5843890 	str	r3, [r4, #2192]
  4ebab8:	e5843894 	str	r3, [r4, #2196]
  4ebabc:	e5843898 	str	r3, [r4, #2200]
  4ebac0:	e5842878 	str	r2, [r4, #2168]
  4ebac4:	ee172a90 	fmrs	r2, s15
  4ebac8:	e5845820 	str	r5, [r4, #2080]
  4ebacc:	e5845824 	str	r5, [r4, #2084]
  4ebad0:	e5845828 	str	r5, [r4, #2088]
  4ebad4:	e584582c 	str	r5, [r4, #2092]
  4ebad8:	e5845830 	str	r5, [r4, #2096]
  4ebadc:	e5845834 	str	r5, [r4, #2100]
  4ebae0:	e5845838 	str	r5, [r4, #2104]
  4ebae4:	e5845858 	str	r5, [r4, #2136]
  4ebae8:	e584585c 	str	r5, [r4, #2140]
  4ebaec:	e5845860 	str	r5, [r4, #2144]
  4ebaf0:	e5845864 	str	r5, [r4, #2148]
  4ebaf4:	e5845868 	str	r5, [r4, #2152]
  4ebaf8:	e5c45870 	strb	r5, [r4, #2160]
  4ebafc:	e584389c 	str	r3, [r4, #2204]
  4ebb00:	e58428a0 	str	r2, [r4, #2208]
  4ebb04:	e58438a4 	str	r3, [r4, #2212]
  4ebb08:	e58438a8 	str	r3, [r4, #2216]
  4ebb0c:	e58438ac 	str	r3, [r4, #2220]
  4ebb10:	e58438b0 	str	r3, [r4, #2224]
  4ebb14:	e58458b4 	str	r5, [r4, #2228]
  4ebb18:	e58458b8 	str	r5, [r4, #2232]
  4ebb1c:	e58458bc 	str	r5, [r4, #2236]
  4ebb20:	e58458c0 	str	r5, [r4, #2240]
  4ebb24:	e58458c4 	str	r5, [r4, #2244]
  4ebb28:	e58458c8 	str	r5, [r4, #2248]
  4ebb2c:	e58458cc 	str	r5, [r4, #2252]
  4ebb30:	e58458d0 	str	r5, [r4, #2256]
  4ebb34:	e58458d4 	str	r5, [r4, #2260]
  4ebb38:	e58458d8 	str	r5, [r4, #2264]
  4ebb3c:	e58458dc 	str	r5, [r4, #2268]
  4ebb40:	e58458e0 	str	r5, [r4, #2272]
  4ebb44:	e5c458e4 	strb	r5, [r4, #2276]
  4ebb48:	e5c458e5 	strb	r5, [r4, #2277]
  4ebb4c:	eb04b726 	bl	6197ec <_ZN7Vehicle13LightNodeInfoC1Ev>
  4ebb50:	e59f1198 	ldr	r1, [pc, #408]	; 4ebcf0 <_ZN7JetpackC2Eb+0x2e0>
  4ebb54:	e3a03001 	mov	r3, #1	; 0x1
  4ebb58:	e5c45324 	strb	r5, [r4, #804]
  4ebb5c:	e58432dc 	str	r3, [r4, #732]
  4ebb60:	e08f1001 	add	r1, pc, r1
  4ebb64:	e3a03002 	mov	r3, #2	; 0x2
  4ebb68:	e3a00050 	mov	r0, #80	; 0x50
  4ebb6c:	e3a02084 	mov	r2, #132	; 0x84
  4ebb70:	ebfa81cd 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4ebb74:	ed808a03 	fsts	s16, [r0, #12]
  4ebb78:	ed808a04 	fsts	s16, [r0, #16]
  4ebb7c:	e5805000 	str	r5, [r0]
  4ebb80:	ed808a05 	fsts	s16, [r0, #20]
  4ebb84:	e5805004 	str	r5, [r0, #4]
  4ebb88:	ed808a06 	fsts	s16, [r0, #24]
  4ebb8c:	e5c05008 	strb	r5, [r0, #8]
  4ebb90:	ed808a07 	fsts	s16, [r0, #28]
  4ebb94:	ed808a08 	fsts	s16, [r0, #32]
  4ebb98:	ed808a09 	fsts	s16, [r0, #36]
  4ebb9c:	ed808a0a 	fsts	s16, [r0, #40]
  4ebba0:	ed808a0b 	fsts	s16, [r0, #44]
  4ebba4:	ed808a0c 	fsts	s16, [r0, #48]
  4ebba8:	e5c05034 	strb	r5, [r0, #52]
  4ebbac:	ed808a0e 	fsts	s16, [r0, #56]
  4ebbb0:	ed808a0f 	fsts	s16, [r0, #60]
  4ebbb4:	ed808a10 	fsts	s16, [r0, #64]
  4ebbb8:	e5805044 	str	r5, [r0, #68]
  4ebbbc:	e5c05048 	strb	r5, [r0, #72]
  4ebbc0:	ed808a13 	fsts	s16, [r0, #76]
  4ebbc4:	e59432dc 	ldr	r3, [r4, #732]
  4ebbc8:	e58402e0 	str	r0, [r4, #736]
  4ebbcc:	e1530005 	cmp	r3, r5
  4ebbd0:	da00001d 	ble	4ebc4c <_ZN7JetpackC2Eb+0x23c>
  4ebbd4:	e1a01005 	mov	r1, r5
  4ebbd8:	e1a02005 	mov	r2, r5
  4ebbdc:	ea000000 	b	4ebbe4 <_ZN7JetpackC2Eb+0x1d4>
  4ebbe0:	e59402e0 	ldr	r0, [r4, #736]
  4ebbe4:	e0803005 	add	r3, r0, r5
  4ebbe8:	e7802005 	str	r2, [r0, r5]
  4ebbec:	ed838a13 	fsts	s16, [r3, #76]
  4ebbf0:	ed838a03 	fsts	s16, [r3, #12]
  4ebbf4:	e5832004 	str	r2, [r3, #4]
  4ebbf8:	ed838a04 	fsts	s16, [r3, #16]
  4ebbfc:	e5c32008 	strb	r2, [r3, #8]
  4ebc00:	ed838a05 	fsts	s16, [r3, #20]
  4ebc04:	ed838a06 	fsts	s16, [r3, #24]
  4ebc08:	ed838a07 	fsts	s16, [r3, #28]
  4ebc0c:	ed838a08 	fsts	s16, [r3, #32]
  4ebc10:	ed838a09 	fsts	s16, [r3, #36]
  4ebc14:	ed838a0a 	fsts	s16, [r3, #40]
  4ebc18:	ed838a0b 	fsts	s16, [r3, #44]
  4ebc1c:	ed838a0c 	fsts	s16, [r3, #48]
  4ebc20:	e5c32034 	strb	r2, [r3, #52]
  4ebc24:	ed838a10 	fsts	s16, [r3, #64]
  4ebc28:	ed838a0f 	fsts	s16, [r3, #60]
  4ebc2c:	ed838a0e 	fsts	s16, [r3, #56]
  4ebc30:	e5832044 	str	r2, [r3, #68]
  4ebc34:	e5c32048 	strb	r2, [r3, #72]
  4ebc38:	e2811001 	add	r1, r1, #1	; 0x1
  4ebc3c:	e59432dc 	ldr	r3, [r4, #732]
  4ebc40:	e2855050 	add	r5, r5, #80	; 0x50
  4ebc44:	e1530001 	cmp	r3, r1
  4ebc48:	caffffe4 	bgt	4ebbe0 <_ZN7JetpackC2Eb+0x1d0>
  4ebc4c:	e7962007 	ldr	r2, [r6, r7]
  4ebc50:	e28d5028 	add	r5, sp, #40	; 0x28
  4ebc54:	e2840e82 	add	r0, r4, #2080	; 0x820
  4ebc58:	e1a0100d 	mov	r1, sp
  4ebc5c:	e2822008 	add	r2, r2, #8	; 0x8
  4ebc60:	e2800004 	add	r0, r0, #4	; 0x4
  4ebc64:	e5252028 	str	r2, [r5, #-40]!
  4ebc68:	e3a03000 	mov	r3, #0	; 0x0
  4ebc6c:	e3e06000 	mvn	r6, #0	; 0x0
  4ebc70:	e58d3020 	str	r3, [sp, #32]
  4ebc74:	e58d3010 	str	r3, [sp, #16]
  4ebc78:	e3e07000 	mvn	r7, #0	; 0x0
  4ebc7c:	e58d3014 	str	r3, [sp, #20]
  4ebc80:	e58d3018 	str	r3, [sp, #24]
  4ebc84:	e58d301c 	str	r3, [sp, #28]
  4ebc88:	e1cd60f8 	strd	r6, [sp, #8]
  4ebc8c:	eb00c7e3 	bl	51dc20 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2d64>
  4ebc90:	e1a0000d 	mov	r0, sp
  4ebc94:	e2846d23 	add	r6, r4, #2240	; 0x8c0
  4ebc98:	eb10b2d6 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4ebc9c:	e2840e83 	add	r0, r4, #2096	; 0x830
  4ebca0:	eb00c663 	bl	51d634 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2778>
  4ebca4:	e2840e8d 	add	r0, r4, #2256	; 0x8d0
  4ebca8:	e2800008 	add	r0, r0, #8	; 0x8
  4ebcac:	eb00c89e 	bl	51df2c <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x3070>
  4ebcb0:	e2840e8b 	add	r0, r4, #2224	; 0x8b0
  4ebcb4:	e2800004 	add	r0, r0, #4	; 0x4
  4ebcb8:	eb00c89b 	bl	51df2c <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x3070>
  4ebcbc:	e1a00006 	mov	r0, r6
  4ebcc0:	eb00c899 	bl	51df2c <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x3070>
  4ebcc4:	e286000c 	add	r0, r6, #12	; 0xc
  4ebcc8:	eb00c897 	bl	51df2c <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x3070>
  4ebccc:	e1a00004 	mov	r0, r4
  4ebcd0:	e28dd02c 	add	sp, sp, #44	; 0x2c
  4ebcd4:	ecbd8b02 	vldmia	sp!, {d8}
  4ebcd8:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  4ebcdc:	00000000 	.word	0x00000000
  4ebce0:	00999a6c 	.word	0x00999a6c
  4ebce4:	00004518 	.word	0x00004518
  4ebce8:	000041b8 	.word	0x000041b8
  4ebcec:	00002e28 	.word	0x00002e28
  4ebcf0:	00857f34 	.word	0x00857f34

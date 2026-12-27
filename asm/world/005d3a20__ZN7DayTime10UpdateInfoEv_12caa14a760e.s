/* _ZN7DayTime10UpdateInfoEv
 * DayTime::UpdateInfo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12900
 * Address: 0x005d3a20  Size: 0x340c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime; source candidate from embedded path
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Alias symbol indices: 12900
 * Status: analysis listing
 */

005d3a20 <_ZN7DayTime10UpdateInfoEv>:
  5d3a20:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5d3a24:	ed2d8b0a 	vstmdb	sp!, {d8-d12}
  5d3a28:	e24ddf8d 	sub	sp, sp, #564	; 0x234
  5d3a2c:	e1a04000 	mov	r4, r0
  5d3a30:	ebf6f6e4 	bl	3915c8 <_Z14GetVideoDriverv>
  5d3a34:	e3052c00 	movw	r2, #23552	; 0x5c00
  5d3a38:	e3a03000 	mov	r3, #0	; 0x0
  5d3a3c:	e3402526 	movt	r2, #1318	; 0x526
  5d3a40:	e28da0ec 	add	sl, sp, #236	; 0xec
  5d3a44:	e28d7d05 	add	r7, sp, #320	; 0x140
  5d3a48:	e59f57b8 	ldr	r5, [pc, #1976]	; 5d4208 <_ZN7DayTime10UpdateInfoEv+0x7e8>
  5d3a4c:	e08f5005 	add	r5, pc, r5
  5d3a50:	e1a06000 	mov	r6, r0
  5d3a54:	e1c401d0 	ldrd	r0, [r4, #16]
  5d3a58:	e58da044 	str	sl, [sp, #68]
  5d3a5c:	ebf6bcf3 	bl	382e30 <__aeabi_ldivmod>
  5d3a60:	e1a00004 	mov	r0, r4
  5d3a64:	e1a09003 	mov	r9, r3
  5d3a68:	e1a08002 	mov	r8, r2
  5d3a6c:	ebfffe47 	bl	5d3390 <_ZNK7DayTime5isDayEv>
  5d3a70:	e594b008 	ldr	fp, [r4, #8]
  5d3a74:	e59d0044 	ldr	r0, [sp, #68]
  5d3a78:	e58db02c 	str	fp, [sp, #44]
  5d3a7c:	ebfce4f2 	bl	50ce4c <_ZN12SkyBoxColorsC1Ev>
  5d3a80:	e1a00007 	mov	r0, r7
  5d3a84:	ebfce469 	bl	50cc30 <_ZN13CubeMapValuesC1Ev>
  5d3a88:	e59f377c 	ldr	r3, [pc, #1916]	; 5d420c <_ZN7DayTime10UpdateInfoEv+0x7ec>
  5d3a8c:	e59f277c 	ldr	r2, [pc, #1916]	; 5d4210 <_ZN7DayTime10UpdateInfoEv+0x7f0>
  5d3a90:	e7953003 	ldr	r3, [r5, r3]
  5d3a94:	e7952002 	ldr	r2, [r5, r2]
  5d3a98:	e5933000 	ldr	r3, [r3]
  5d3a9c:	e5922000 	ldr	r2, [r2]
  5d3aa0:	e1a00003 	mov	r0, r3
  5d3aa4:	e1a01fc0 	asr	r1, r0, #31
  5d3aa8:	e1510009 	cmp	r1, r9
  5d3aac:	ca000365 	bgt	5d4848 <_ZN7DayTime10UpdateInfoEv+0xe28>
  5d3ab0:	0a0007d1 	beq	5d59fc <_ZN7DayTime10UpdateInfoEv+0x1fdc>
  5d3ab4:	e0822003 	add	r2, r2, r3
  5d3ab8:	e1a03fc2 	asr	r3, r2, #31
  5d3abc:	e1530009 	cmp	r3, r9
  5d3ac0:	da00035f 	ble	5d4844 <_ZN7DayTime10UpdateInfoEv+0xe24>
  5d3ac4:	e5943008 	ldr	r3, [r4, #8]
  5d3ac8:	e3530000 	cmp	r3, #0	; 0x0
  5d3acc:	1a00086c 	bne	5d5c84 <_ZN7DayTime10UpdateInfoEv+0x2264>
  5d3ad0:	e1a00004 	mov	r0, r4
  5d3ad4:	eb000eee 	bl	5d7694 <_ZN7DayTime12getLightZoneEv>
  5d3ad8:	e2501000 	subs	r1, r0, #0	; 0x0
  5d3adc:	e58d1030 	str	r1, [sp, #48]
  5d3ae0:	0a00000f 	beq	5d3b24 <_ZN7DayTime10UpdateInfoEv+0x104>
  5d3ae4:	e594117c 	ldr	r1, [r4, #380]
  5d3ae8:	e1a02008 	mov	r2, r8
  5d3aec:	e59da044 	ldr	sl, [sp, #68]
  5d3af0:	e1a03009 	mov	r3, r9
  5d3af4:	e58d1004 	str	r1, [sp, #4]
  5d3af8:	e58da000 	str	sl, [sp]
  5d3afc:	ebfcf1cc 	bl	510234 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi>
  5d3b00:	e594117c 	ldr	r1, [r4, #380]
  5d3b04:	e1a02008 	mov	r2, r8
  5d3b08:	e59d0030 	ldr	r0, [sp, #48]
  5d3b0c:	e1a03009 	mov	r3, r9
  5d3b10:	e58d7000 	str	r7, [sp]
  5d3b14:	e58d1004 	str	r1, [sp, #4]
  5d3b18:	ebfcf10f 	bl	50ff5c <_ZN13LightZoneInfo16getCubeMapValuesExR13CubeMapValuesi>
  5d3b1c:	e1a00007 	mov	r0, r7
  5d3b20:	ebf79526 	bl	3b8fc0 <_ZN9GS3DStuff19UpdateCubeMapShaderER13CubeMapValues>
  5d3b24:	e1a00004 	mov	r0, r4
  5d3b28:	eb000eb8 	bl	5d7610 <_ZN7DayTime17UpdateNeonObjectsEv>
  5d3b2c:	e59db02c 	ldr	fp, [sp, #44]
  5d3b30:	e5941008 	ldr	r1, [r4, #8]
  5d3b34:	e051a00b 	subs	sl, r1, fp
  5d3b38:	13a0a001 	movne	sl, #1	; 0x1
  5d3b3c:	e5c4a035 	strb	sl, [r4, #53]
  5d3b40:	e35a0000 	cmp	sl, #0	; 0x0
  5d3b44:	1a00054d 	bne	5d5080 <_ZN7DayTime10UpdateInfoEv+0x1660>
  5d3b48:	e594c180 	ldr	ip, [r4, #384]
  5d3b4c:	e3510003 	cmp	r1, #3	; 0x3
  5d3b50:	13a01000 	movne	r1, #0	; 0x0
  5d3b54:	03a01001 	moveq	r1, #1	; 0x1
  5d3b58:	e59fe6b4 	ldr	lr, [pc, #1716]	; 5d4214 <_ZN7DayTime10UpdateInfoEv+0x7f4>
  5d3b5c:	e1a0000c 	mov	r0, ip
  5d3b60:	e58dc038 	str	ip, [sp, #56]
  5d3b64:	e58de050 	str	lr, [sp, #80]
  5d3b68:	ebfa7f9c 	bl	4739e0 <_ZN21CustomSkyBoxSceneNode13setNightStateEb>
  5d3b6c:	ebf75046 	bl	3a7c8c <_Z24GetHiResFarPlaneDistancev>
  5d3b70:	ebfa56e6 	bl	469710 <_Z17GetLowResFarPlanev>
  5d3b74:	e59d0044 	ldr	r0, [sp, #68]
  5d3b78:	eddd7a48 	flds	s15, [sp, #288]
  5d3b7c:	e3a02000 	mov	r2, #0	; 0x0
  5d3b80:	edcd7a81 	fsts	s15, [sp, #516]
  5d3b84:	e280302c 	add	r3, r0, #44	; 0x2c
  5d3b88:	eddd7a47 	flds	s15, [sp, #284]
  5d3b8c:	edcd7a80 	fsts	s15, [sp, #512]
  5d3b90:	e1d61ebe 	ldrh	r1, [r6, #238]
  5d3b94:	e59600d0 	ldr	r0, [r6, #208]
  5d3b98:	eb019f83 	bl	63b9ac <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterINS0_6SColorEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSC_>
  5d3b9c:	e1d61ebe 	ldrh	r1, [r6, #238]
  5d3ba0:	e59600d0 	ldr	r0, [r6, #208]
  5d3ba4:	e3a02000 	mov	r2, #0	; 0x0
  5d3ba8:	e2811002 	add	r1, r1, #2	; 0x2
  5d3bac:	e28d3c02 	add	r3, sp, #512	; 0x200
  5d3bb0:	e6ff1071 	uxth	r1, r1
  5d3bb4:	eb019f02 	bl	63b7c4 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterINS_4core8vector2dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  5d3bb8:	e59d1050 	ldr	r1, [sp, #80]
  5d3bbc:	e3073abc 	movw	r3, #31420	; 0x7abc
  5d3bc0:	e5946168 	ldr	r6, [r4, #360]
  5d3bc4:	e3403001 	movt	r3, #1	; 0x1
  5d3bc8:	e7952001 	ldr	r2, [r5, r1]
  5d3bcc:	e3560000 	cmp	r6, #0	; 0x0
  5d3bd0:	e5922000 	ldr	r2, [r2]
  5d3bd4:	e7923003 	ldr	r3, [r2, r3]
  5d3bd8:	e5933018 	ldr	r3, [r3, #24]
  5d3bdc:	e58d3048 	str	r3, [sp, #72]
  5d3be0:	0a000514 	beq	5d5038 <_ZN7DayTime10UpdateInfoEv+0x1618>
  5d3be4:	e59fa62c 	ldr	sl, [pc, #1580]	; 5d4218 <_ZN7DayTime10UpdateInfoEv+0x7f8>
  5d3be8:	e1a00006 	mov	r0, r6
  5d3bec:	e58da02c 	str	sl, [sp, #44]
  5d3bf0:	eb0312a5 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  5d3bf4:	e5903000 	ldr	r3, [r0]
  5d3bf8:	e593a008 	ldr	sl, [r3, #8]
  5d3bfc:	e1a0000a 	mov	r0, sl
  5d3c00:	e59a3000 	ldr	r3, [sl]
  5d3c04:	e1a0e00f 	mov	lr, pc
  5d3c08:	e593f044 	ldr	pc, [r3, #68]
  5d3c0c:	e59dc02c 	ldr	ip, [sp, #44]
  5d3c10:	e5942008 	ldr	r2, [r4, #8]
  5d3c14:	e59a3000 	ldr	r3, [sl]
  5d3c18:	e795b00c 	ldr	fp, [r5, ip]
  5d3c1c:	e0822082 	add	r2, r2, r2, lsl #1
  5d3c20:	e79b1102 	ldr	r1, [fp, r2, lsl #2]
  5d3c24:	e5907000 	ldr	r7, [r0]
  5d3c28:	e1a0000a 	mov	r0, sl
  5d3c2c:	e1a0e00f 	mov	lr, pc
  5d3c30:	e593f038 	ldr	pc, [r3, #56]
  5d3c34:	e1a00007 	mov	r0, r7
  5d3c38:	e5973000 	ldr	r3, [r7]
  5d3c3c:	e1a0e00f 	mov	lr, pc
  5d3c40:	e593f030 	ldr	pc, [r3, #48]
  5d3c44:	e5973000 	ldr	r3, [r7]
  5d3c48:	ee050a10 	fmsr	s10, r0
  5d3c4c:	e1a00007 	mov	r0, r7
  5d3c50:	eebd9ac5 	ftosizs	s18, s10
  5d3c54:	e1a0e00f 	mov	lr, pc
  5d3c58:	e593f038 	ldr	pc, [r3, #56]
  5d3c5c:	e594a008 	ldr	sl, [r4, #8]
  5d3c60:	e35a0003 	cmp	sl, #3	; 0x3
  5d3c64:	ee050a90 	fmsr	s11, r0
  5d3c68:	eebd8ae5 	ftosizs	s16, s11
  5d3c6c:	0a0008c5 	beq	5d5f88 <_ZN7DayTime10UpdateInfoEv+0x2568>
  5d3c70:	e35a0000 	cmp	sl, #0	; 0x0
  5d3c74:	1ef78a00 	fconstsne	s17, #112
  5d3c78:	1a000012 	bne	5d3cc8 <_ZN7DayTime10UpdateInfoEv+0x2a8>
  5d3c7c:	e59b3004 	ldr	r3, [fp, #4]
  5d3c80:	e5930000 	ldr	r0, [r3]
  5d3c84:	e0582000 	subs	r2, r8, r0
  5d3c88:	e0c93fc0 	sbc	r3, r9, r0, asr #31
  5d3c8c:	e1a01003 	mov	r1, r3
  5d3c90:	e1a00002 	mov	r0, r2
  5d3c94:	ebf6baf2 	bl	382864 <__aeabi_l2f>
  5d3c98:	eef77a08 	fconsts	s15, #120
  5d3c9c:	e59b3008 	ldr	r3, [fp, #8]
  5d3ca0:	ed937a00 	flds	s14, [r3]
  5d3ca4:	eeb87ac7 	fsitos	s14, s14
  5d3ca8:	eec77a27 	fdivs	s15, s14, s15
  5d3cac:	ee050a10 	fmsr	s10, r0
  5d3cb0:	eec58a27 	fdivs	s17, s10, s15
  5d3cb4:	eef77a00 	fconsts	s15, #112
  5d3cb8:	eef48ae7 	fcmpes	s17, s15
  5d3cbc:	eef1fa10 	fmstat
  5d3cc0:	cef08a67 	fcpysgt	s17, s15
  5d3cc4:	da00074f 	ble	5d5a08 <_ZN7DayTime10UpdateInfoEv+0x1fe8>
  5d3cc8:	e59d002c 	ldr	r0, [sp, #44]
  5d3ccc:	e08aa08a 	add	sl, sl, sl, lsl #1
  5d3cd0:	e7953000 	ldr	r3, [r5, r0]
  5d3cd4:	e083a10a 	add	sl, r3, sl, lsl #2
  5d3cd8:	e59a3004 	ldr	r3, [sl, #4]
  5d3cdc:	e5930000 	ldr	r0, [r3]
  5d3ce0:	e0582000 	subs	r2, r8, r0
  5d3ce4:	e0c93fc0 	sbc	r3, r9, r0, asr #31
  5d3ce8:	e1a01003 	mov	r1, r3
  5d3cec:	e1a00002 	mov	r0, r2
  5d3cf0:	ebf6badb 	bl	382864 <__aeabi_l2f>
  5d3cf4:	e59a3008 	ldr	r3, [sl, #8]
  5d3cf8:	edd37a00 	flds	s15, [r3]
  5d3cfc:	eef87ae7 	fsitos	s15, s15
  5d3d00:	ee050a10 	fmsr	s10, r0
  5d3d04:	eec57a27 	fdivs	s15, s10, s15
  5d3d08:	eeb88ac8 	fsitos	s16, s16
  5d3d0c:	e1a00007 	mov	r0, r7
  5d3d10:	e3a01000 	mov	r1, #0	; 0x0
  5d3d14:	e5973000 	ldr	r3, [r7]
  5d3d18:	ee288a27 	fmuls	s16, s16, s15
  5d3d1c:	e1a0e00f 	mov	lr, pc
  5d3d20:	e593f04c 	ldr	pc, [r3, #76]
  5d3d24:	ee192a10 	fmrs	r2, s18
  5d3d28:	e1a00007 	mov	r0, r7
  5d3d2c:	e5973000 	ldr	r3, [r7]
  5d3d30:	eebd8ac8 	ftosizs	s16, s16
  5d3d34:	ee181a10 	fmrs	r1, s16
  5d3d38:	e0811002 	add	r1, r1, r2
  5d3d3c:	ee081a10 	fmsr	s16, r1
  5d3d40:	eeb88ac8 	fsitos	s16, s16
  5d3d44:	ee181a10 	fmrs	r1, s16
  5d3d48:	e1a0e00f 	mov	lr, pc
  5d3d4c:	e593f010 	ldr	pc, [r3, #16]
  5d3d50:	e59d0038 	ldr	r0, [sp, #56]
  5d3d54:	e1a02008 	mov	r2, r8
  5d3d58:	e1a03009 	mov	r3, r9
  5d3d5c:	ebfa8308 	bl	474984 <_ZN21CustomSkyBoxSceneNode10updateAnimEx>
  5d3d60:	e594b04c 	ldr	fp, [r4, #76]
  5d3d64:	e35b0000 	cmp	fp, #0	; 0x0
  5d3d68:	0a000a4d 	beq	5d66a4 <_ZN7DayTime10UpdateInfoEv+0x2c84>
  5d3d6c:	e5943008 	ldr	r3, [r4, #8]
  5d3d70:	e3530003 	cmp	r3, #3	; 0x3
  5d3d74:	0a0008a0 	beq	5d5ffc <_ZN7DayTime10UpdateInfoEv+0x25dc>
  5d3d78:	e59f249c 	ldr	r2, [pc, #1180]	; 5d421c <_ZN7DayTime10UpdateInfoEv+0x7fc>
  5d3d7c:	e08f2002 	add	r2, pc, r2
  5d3d80:	e28d0f8a 	add	r0, sp, #552	; 0x228
  5d3d84:	e1a01006 	mov	r1, r6
  5d3d88:	eb03130c 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  5d3d8c:	e59d7228 	ldr	r7, [sp, #552]
  5d3d90:	e3570000 	cmp	r7, #0	; 0x0
  5d3d94:	0a000a4d 	beq	5d66d0 <_ZN7DayTime10UpdateInfoEv+0x2cb0>
  5d3d98:	e5973000 	ldr	r3, [r7]
  5d3d9c:	e3a01001 	mov	r1, #1	; 0x1
  5d3da0:	e513a00c 	ldr	sl, [r3, #-12]
  5d3da4:	e087300a 	add	r3, r7, sl
  5d3da8:	e58d3024 	str	r3, [sp, #36]
  5d3dac:	e2830004 	add	r0, r3, #4	; 0x4
  5d3db0:	ebf6cbb0 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d3db4:	e59d3024 	ldr	r3, [sp, #36]
  5d3db8:	e3500000 	cmp	r0, #0	; 0x0
  5d3dbc:	1a000008 	bne	5d3de4 <_ZN7DayTime10UpdateInfoEv+0x3c4>
  5d3dc0:	e1a00003 	mov	r0, r3
  5d3dc4:	e797200a 	ldr	r2, [r7, sl]
  5d3dc8:	e1a0e00f 	mov	lr, pc
  5d3dcc:	e592f008 	ldr	pc, [r2, #8]
  5d3dd0:	e59d3024 	ldr	r3, [sp, #36]
  5d3dd4:	e797200a 	ldr	r2, [r7, sl]
  5d3dd8:	e1a00003 	mov	r0, r3
  5d3ddc:	e1a0e00f 	mov	lr, pc
  5d3de0:	e592f004 	ldr	pc, [r2, #4]
  5d3de4:	e3570000 	cmp	r7, #0	; 0x0
  5d3de8:	0a000a38 	beq	5d66d0 <_ZN7DayTime10UpdateInfoEv+0x2cb0>
  5d3dec:	e5943100 	ldr	r3, [r4, #256]
  5d3df0:	e3530000 	cmp	r3, #0	; 0x0
  5d3df4:	0a000999 	beq	5d6460 <_ZN7DayTime10UpdateInfoEv+0x2a40>
  5d3df8:	e593610c 	ldr	r6, [r3, #268]
  5d3dfc:	e3560000 	cmp	r6, #0	; 0x0
  5d3e00:	0a000002 	beq	5d3e10 <_ZN7DayTime10UpdateInfoEv+0x3f0>
  5d3e04:	e1a00006 	mov	r0, r6
  5d3e08:	e3a01001 	mov	r1, #1	; 0x1
  5d3e0c:	ebf6cb8b 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d3e10:	e3570000 	cmp	r7, #0	; 0x0
  5d3e14:	0a0008e8 	beq	5d61bc <_ZN7DayTime10UpdateInfoEv+0x279c>
  5d3e18:	e3560000 	cmp	r6, #0	; 0x0
  5d3e1c:	0a0009a5 	beq	5d64b8 <_ZN7DayTime10UpdateInfoEv+0x2a98>
  5d3e20:	e3a03002 	mov	r3, #2	; 0x2
  5d3e24:	e1c636b4 	strh	r3, [r6, #100]
  5d3e28:	e59fc3f0 	ldr	ip, [pc, #1008]	; 5d4220 <_ZN7DayTime10UpdateInfoEv+0x800>
  5d3e2c:	e59de030 	ldr	lr, [sp, #48]
  5d3e30:	e795200c 	ldr	r2, [r5, ip]
  5d3e34:	e58dc02c 	str	ip, [sp, #44]
  5d3e38:	e5de3008 	ldrb	r3, [lr, #8]
  5d3e3c:	e5d22000 	ldrb	r2, [r2]
  5d3e40:	e2230001 	eor	r0, r3, #1	; 0x1
  5d3e44:	e58d0058 	str	r0, [sp, #88]
  5d3e48:	e3520000 	cmp	r2, #0	; 0x0
  5d3e4c:	1a000504 	bne	5d5264 <_ZN7DayTime10UpdateInfoEv+0x1844>
  5d3e50:	e59f23cc 	ldr	r2, [pc, #972]	; 5d4224 <_ZN7DayTime10UpdateInfoEv+0x804>
  5d3e54:	e7952002 	ldr	r2, [r5, r2]
  5d3e58:	e5d22000 	ldrb	r2, [r2]
  5d3e5c:	e3520000 	cmp	r2, #0	; 0x0
  5d3e60:	1a000868 	bne	5d6008 <_ZN7DayTime10UpdateInfoEv+0x25e8>
  5d3e64:	e3530000 	cmp	r3, #0	; 0x0
  5d3e68:	0a000629 	beq	5d5714 <_ZN7DayTime10UpdateInfoEv+0x1cf4>
  5d3e6c:	e3570000 	cmp	r7, #0	; 0x0
  5d3e70:	e2840c01 	add	r0, r4, #256	; 0x100
  5d3e74:	e58d005c 	str	r0, [sp, #92]
  5d3e78:	0a000009 	beq	5d3ea4 <_ZN7DayTime10UpdateInfoEv+0x484>
  5d3e7c:	e59d102c 	ldr	r1, [sp, #44]
  5d3e80:	e7953001 	ldr	r3, [r5, r1]
  5d3e84:	e5d33000 	ldrb	r3, [r3]
  5d3e88:	e3530000 	cmp	r3, #0	; 0x0
  5d3e8c:	1a000004 	bne	5d3ea4 <_ZN7DayTime10UpdateInfoEv+0x484>
  5d3e90:	e59f338c 	ldr	r3, [pc, #908]	; 5d4224 <_ZN7DayTime10UpdateInfoEv+0x804>
  5d3e94:	e7953003 	ldr	r3, [r5, r3]
  5d3e98:	e5d33000 	ldrb	r3, [r3]
  5d3e9c:	e3530000 	cmp	r3, #0	; 0x0
  5d3ea0:	0a000930 	beq	5d6368 <_ZN7DayTime10UpdateInfoEv+0x2948>
  5d3ea4:	e28daf49 	add	sl, sp, #292	; 0x124
  5d3ea8:	eddf7ae5 	flds	s15, [pc, #916]
  5d3eac:	e1a0000a 	mov	r0, sl
  5d3eb0:	e28d2f83 	add	r2, sp, #524	; 0x20c
  5d3eb4:	e28d30a8 	add	r3, sp, #168	; 0xa8
  5d3eb8:	edcd7a33 	fsts	s15, [sp, #204]
  5d3ebc:	edcd7a5d 	fsts	s15, [sp, #372]
  5d3ec0:	e58d204c 	str	r2, [sp, #76]
  5d3ec4:	edcd7a5e 	fsts	s15, [sp, #376]
  5d3ec8:	e58d3054 	str	r3, [sp, #84]
  5d3ecc:	edcd7a5f 	fsts	s15, [sp, #380]
  5d3ed0:	edcd7a60 	fsts	s15, [sp, #384]
  5d3ed4:	edcd7a2b 	fsts	s15, [sp, #172]
  5d3ed8:	edcd7a2c 	fsts	s15, [sp, #176]
  5d3edc:	edcd7a2d 	fsts	s15, [sp, #180]
  5d3ee0:	edcd7a2e 	fsts	s15, [sp, #184]
  5d3ee4:	edcd7a2f 	fsts	s15, [sp, #188]
  5d3ee8:	edcd7a30 	fsts	s15, [sp, #192]
  5d3eec:	edcd7a31 	fsts	s15, [sp, #196]
  5d3ef0:	edcd7a32 	fsts	s15, [sp, #200]
  5d3ef4:	ebfce2b5 	bl	50c9d0 <_ZN10SpecValuesC1Ev>
  5d3ef8:	e594117c 	ldr	r1, [r4, #380]
  5d3efc:	e59dc04c 	ldr	ip, [sp, #76]
  5d3f00:	e1a02008 	mov	r2, r8
  5d3f04:	e59de054 	ldr	lr, [sp, #84]
  5d3f08:	e1a03009 	mov	r3, r9
  5d3f0c:	e59d0030 	ldr	r0, [sp, #48]
  5d3f10:	e58dc000 	str	ip, [sp]
  5d3f14:	e58de008 	str	lr, [sp, #8]
  5d3f18:	edd47a2f 	flds	s15, [r4, #188]
  5d3f1c:	e58d1014 	str	r1, [sp, #20]
  5d3f20:	edcd7a04 	fsts	s15, [sp, #16]
  5d3f24:	e28d1f5d 	add	r1, sp, #372	; 0x174
  5d3f28:	e58da00c 	str	sl, [sp, #12]
  5d3f2c:	e58d1004 	str	r1, [sp, #4]
  5d3f30:	ebfcee05 	bl	50f74c <_ZN13LightZoneInfo14getTimedValuesExRN6glitch5video6SColorERNS0_4core8vector4dIfEER20ZonePostEffectsParamR10SpecValuesfi>
  5d3f34:	e59d002c 	ldr	r0, [sp, #44]
  5d3f38:	eddd7a5d 	flds	s15, [sp, #372]
  5d3f3c:	e59f12e4 	ldr	r1, [pc, #740]	; 5d4228 <_ZN7DayTime10UpdateInfoEv+0x808>
  5d3f40:	e7953000 	ldr	r3, [r5, r0]
  5d3f44:	e58d102c 	str	r1, [sp, #44]
  5d3f48:	e5d32000 	ldrb	r2, [r3]
  5d3f4c:	e7953001 	ldr	r3, [r5, r1]
  5d3f50:	edc37a00 	fsts	s15, [r3]
  5d3f54:	e3520000 	cmp	r2, #0	; 0x0
  5d3f58:	eddd7a5e 	flds	s15, [sp, #376]
  5d3f5c:	edc37a01 	fsts	s15, [r3, #4]
  5d3f60:	eddd7a5f 	flds	s15, [sp, #380]
  5d3f64:	edc37a02 	fsts	s15, [r3, #8]
  5d3f68:	eddd7a60 	flds	s15, [sp, #384]
  5d3f6c:	edc37a03 	fsts	s15, [r3, #12]
  5d3f70:	1a000004 	bne	5d3f88 <_ZN7DayTime10UpdateInfoEv+0x568>
  5d3f74:	e59f32a8 	ldr	r3, [pc, #680]	; 5d4224 <_ZN7DayTime10UpdateInfoEv+0x804>
  5d3f78:	e7953003 	ldr	r3, [r5, r3]
  5d3f7c:	e5d33000 	ldrb	r3, [r3]
  5d3f80:	e3530000 	cmp	r3, #0	; 0x0
  5d3f84:	0a0008c3 	beq	5d6298 <_ZN7DayTime10UpdateInfoEv+0x2878>
  5d3f88:	e59d0050 	ldr	r0, [sp, #80]
  5d3f8c:	e3073b18 	movw	r3, #31512	; 0x7b18
  5d3f90:	e3403001 	movt	r3, #1	; 0x1
  5d3f94:	e59d1054 	ldr	r1, [sp, #84]
  5d3f98:	e7952000 	ldr	r2, [r5, r0]
  5d3f9c:	e5922000 	ldr	r2, [r2]
  5d3fa0:	e7920003 	ldr	r0, [r2, r3]
  5d3fa4:	ebfce1eb 	bl	50c758 <_ZN11PostEffects21setZoneSpecificValuesERK20ZonePostEffectsParam>
  5d3fa8:	e1a0000a 	mov	r0, sl
  5d3fac:	ebfec0d5 	bl	584308 <_ZN9Character16updateSpecValuesER10SpecValues>
  5d3fb0:	e35b0000 	cmp	fp, #0	; 0x0
  5d3fb4:	0a000004 	beq	5d3fcc <_ZN7DayTime10UpdateInfoEv+0x5ac>
  5d3fb8:	e1a0000b 	mov	r0, fp
  5d3fbc:	e59b3000 	ldr	r3, [fp]
  5d3fc0:	e3a01000 	mov	r1, #0	; 0x0
  5d3fc4:	e1a0e00f 	mov	lr, pc
  5d3fc8:	e593f054 	ldr	pc, [r3, #84]
  5d3fcc:	e3570000 	cmp	r7, #0	; 0x0
  5d3fd0:	0a000004 	beq	5d3fe8 <_ZN7DayTime10UpdateInfoEv+0x5c8>
  5d3fd4:	e1a00007 	mov	r0, r7
  5d3fd8:	e5973000 	ldr	r3, [r7]
  5d3fdc:	e3a01000 	mov	r1, #0	; 0x0
  5d3fe0:	e1a0e00f 	mov	lr, pc
  5d3fe4:	e593f054 	ldr	pc, [r3, #84]
  5d3fe8:	e59d105c 	ldr	r1, [sp, #92]
  5d3fec:	e5913004 	ldr	r3, [r1, #4]
  5d3ff0:	e3530000 	cmp	r3, #0	; 0x0
  5d3ff4:	0a00090e 	beq	5d6434 <_ZN7DayTime10UpdateInfoEv+0x2a14>
  5d3ff8:	e593710c 	ldr	r7, [r3, #268]
  5d3ffc:	e3570000 	cmp	r7, #0	; 0x0
  5d4000:	0a000002 	beq	5d4010 <_ZN7DayTime10UpdateInfoEv+0x5f0>
  5d4004:	e1a00007 	mov	r0, r7
  5d4008:	e3a01001 	mov	r1, #1	; 0x1
  5d400c:	ebf6cb0b 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d4010:	e3560000 	cmp	r6, #0	; 0x0
  5d4014:	0a00002f 	beq	5d40d8 <_ZN7DayTime10UpdateInfoEv+0x6b8>
  5d4018:	e1a00006 	mov	r0, r6
  5d401c:	e3a01001 	mov	r1, #1	; 0x1
  5d4020:	ebf6cb14 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d4024:	e3500000 	cmp	r0, #0	; 0x0
  5d4028:	1a00002a 	bne	5d40d8 <_ZN7DayTime10UpdateInfoEv+0x6b8>
  5d402c:	e596a060 	ldr	sl, [r6, #96]
  5d4030:	e35a0000 	cmp	sl, #0	; 0x0
  5d4034:	0a000008 	beq	5d405c <_ZN7DayTime10UpdateInfoEv+0x63c>
  5d4038:	e28a0004 	add	r0, sl, #4	; 0x4
  5d403c:	e3a01001 	mov	r1, #1	; 0x1
  5d4040:	ebf6cb0c 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d4044:	e3500000 	cmp	r0, #0	; 0x0
  5d4048:	1a0006e3 	bne	5d5bdc <_ZN7DayTime10UpdateInfoEv+0x21bc>
  5d404c:	e1a0000a 	mov	r0, sl
  5d4050:	e59a3000 	ldr	r3, [sl]
  5d4054:	e1a0e00f 	mov	lr, pc
  5d4058:	e593f004 	ldr	pc, [r3, #4]
  5d405c:	e596a05c 	ldr	sl, [r6, #92]
  5d4060:	e35a0000 	cmp	sl, #0	; 0x0
  5d4064:	0a000008 	beq	5d408c <_ZN7DayTime10UpdateInfoEv+0x66c>
  5d4068:	e28a0004 	add	r0, sl, #4	; 0x4
  5d406c:	e3a01001 	mov	r1, #1	; 0x1
  5d4070:	ebf6cb00 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d4074:	e3500000 	cmp	r0, #0	; 0x0
  5d4078:	1a0006f3 	bne	5d5c4c <_ZN7DayTime10UpdateInfoEv+0x222c>
  5d407c:	e1a0000a 	mov	r0, sl
  5d4080:	e59a3000 	ldr	r3, [sl]
  5d4084:	e1a0e00f 	mov	lr, pc
  5d4088:	e593f004 	ldr	pc, [r3, #4]
  5d408c:	e5d63058 	ldrb	r3, [r6, #88]
  5d4090:	e3530000 	cmp	r3, #0	; 0x0
  5d4094:	1a00000b 	bne	5d40c8 <_ZN7DayTime10UpdateInfoEv+0x6a8>
  5d4098:	e59f318c 	ldr	r3, [pc, #396]	; 5d422c <_ZN7DayTime10UpdateInfoEv+0x80c>
  5d409c:	e596b054 	ldr	fp, [r6, #84]
  5d40a0:	e795a003 	ldr	sl, [r5, r3]
  5d40a4:	e1a0000a 	mov	r0, sl
  5d40a8:	eb0c9c7b 	bl	8fb29c <_ZN3glf8SpinLock4LockEv>
  5d40ac:	e59f317c 	ldr	r3, [pc, #380]	; 5d4230 <_ZN7DayTime10UpdateInfoEv+0x810>
  5d40b0:	e1a0000a 	mov	r0, sl
  5d40b4:	e7953003 	ldr	r3, [r5, r3]
  5d40b8:	e5932000 	ldr	r2, [r3]
  5d40bc:	e58b2000 	str	r2, [fp]
  5d40c0:	e583b000 	str	fp, [r3]
  5d40c4:	eb0c9c8e 	bl	8fb304 <_ZN3glf8SpinLock6UnlockEv>
  5d40c8:	e3a03000 	mov	r3, #0	; 0x0
  5d40cc:	e1a00006 	mov	r0, r6
  5d40d0:	e5863054 	str	r3, [r6, #84]
  5d40d4:	ebf6e162 	bl	38c664 <_ZdlPv>
  5d40d8:	e59da030 	ldr	sl, [sp, #48]
  5d40dc:	e5da3008 	ldrb	r3, [sl, #8]
  5d40e0:	e3530000 	cmp	r3, #0	; 0x0
  5d40e4:	0a0004ce 	beq	5d5424 <_ZN7DayTime10UpdateInfoEv+0x1a04>
  5d40e8:	e59f3144 	ldr	r3, [pc, #324]	; 5d4234 <_ZN7DayTime10UpdateInfoEv+0x814>
  5d40ec:	e7953003 	ldr	r3, [r5, r3]
  5d40f0:	e5933000 	ldr	r3, [r3]
  5d40f4:	e5d3310a 	ldrb	r3, [r3, #266]
  5d40f8:	e3530000 	cmp	r3, #0	; 0x0
  5d40fc:	1a00048b 	bne	5d5330 <_ZN7DayTime10UpdateInfoEv+0x1910>
  5d4100:	e3570000 	cmp	r7, #0	; 0x0
  5d4104:	0a00002f 	beq	5d41c8 <_ZN7DayTime10UpdateInfoEv+0x7a8>
  5d4108:	e1a00007 	mov	r0, r7
  5d410c:	e3a01001 	mov	r1, #1	; 0x1
  5d4110:	ebf6cad8 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d4114:	e3500000 	cmp	r0, #0	; 0x0
  5d4118:	1a00002a 	bne	5d41c8 <_ZN7DayTime10UpdateInfoEv+0x7a8>
  5d411c:	e5976060 	ldr	r6, [r7, #96]
  5d4120:	e3560000 	cmp	r6, #0	; 0x0
  5d4124:	0a000008 	beq	5d414c <_ZN7DayTime10UpdateInfoEv+0x72c>
  5d4128:	e2860004 	add	r0, r6, #4	; 0x4
  5d412c:	e3a01001 	mov	r1, #1	; 0x1
  5d4130:	ebf6cad0 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d4134:	e3500000 	cmp	r0, #0	; 0x0
  5d4138:	1a000699 	bne	5d5ba4 <_ZN7DayTime10UpdateInfoEv+0x2184>
  5d413c:	e1a00006 	mov	r0, r6
  5d4140:	e5963000 	ldr	r3, [r6]
  5d4144:	e1a0e00f 	mov	lr, pc
  5d4148:	e593f004 	ldr	pc, [r3, #4]
  5d414c:	e597605c 	ldr	r6, [r7, #92]
  5d4150:	e3560000 	cmp	r6, #0	; 0x0
  5d4154:	0a000008 	beq	5d417c <_ZN7DayTime10UpdateInfoEv+0x75c>
  5d4158:	e2860004 	add	r0, r6, #4	; 0x4
  5d415c:	e3a01001 	mov	r1, #1	; 0x1
  5d4160:	ebf6cac4 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d4164:	e3500000 	cmp	r0, #0	; 0x0
  5d4168:	1a0006a9 	bne	5d5c14 <_ZN7DayTime10UpdateInfoEv+0x21f4>
  5d416c:	e1a00006 	mov	r0, r6
  5d4170:	e5963000 	ldr	r3, [r6]
  5d4174:	e1a0e00f 	mov	lr, pc
  5d4178:	e593f004 	ldr	pc, [r3, #4]
  5d417c:	e5d73058 	ldrb	r3, [r7, #88]
  5d4180:	e3530000 	cmp	r3, #0	; 0x0
  5d4184:	1a00000b 	bne	5d41b8 <_ZN7DayTime10UpdateInfoEv+0x798>
  5d4188:	e59f309c 	ldr	r3, [pc, #156]	; 5d422c <_ZN7DayTime10UpdateInfoEv+0x80c>
  5d418c:	e5976054 	ldr	r6, [r7, #84]
  5d4190:	e795a003 	ldr	sl, [r5, r3]
  5d4194:	e1a0000a 	mov	r0, sl
  5d4198:	eb0c9c3f 	bl	8fb29c <_ZN3glf8SpinLock4LockEv>
  5d419c:	e59f308c 	ldr	r3, [pc, #140]	; 5d4230 <_ZN7DayTime10UpdateInfoEv+0x810>
  5d41a0:	e1a0000a 	mov	r0, sl
  5d41a4:	e7953003 	ldr	r3, [r5, r3]
  5d41a8:	e5932000 	ldr	r2, [r3]
  5d41ac:	e5862000 	str	r2, [r6]
  5d41b0:	e5836000 	str	r6, [r3]
  5d41b4:	eb0c9c52 	bl	8fb304 <_ZN3glf8SpinLock6UnlockEv>
  5d41b8:	e3a03000 	mov	r3, #0	; 0x0
  5d41bc:	e1a00007 	mov	r0, r7
  5d41c0:	e5873054 	str	r3, [r7, #84]
  5d41c4:	ebf6e126 	bl	38c664 <_ZdlPv>
  5d41c8:	e5943180 	ldr	r3, [r4, #384]
  5d41cc:	e3530000 	cmp	r3, #0	; 0x0
  5d41d0:	0a0003a0 	beq	5d5058 <_ZN7DayTime10UpdateInfoEv+0x1638>
  5d41d4:	e593210c 	ldr	r2, [r3, #268]
  5d41d8:	e1a00004 	mov	r0, r4
  5d41dc:	e59430fc 	ldr	r3, [r4, #252]
  5d41e0:	e284c0f0 	add	ip, r4, #240	; 0xf0
  5d41e4:	e59d1048 	ldr	r1, [sp, #72]
  5d41e8:	e58dc000 	str	ip, [sp]
  5d41ec:	e3a0c000 	mov	ip, #0	; 0x0
  5d41f0:	e58dc004 	str	ip, [sp, #4]
  5d41f4:	ebfff934 	bl	5d26cc <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_>
  5d41f8:	e5943180 	ldr	r3, [r4, #384]
  5d41fc:	e3530000 	cmp	r3, #0	; 0x0
  5d4200:	0a00081a 	beq	5d6270 <_ZN7DayTime10UpdateInfoEv+0x2850>
  5d4204:	ea00000f 	b	5d4248 <_ZN7DayTime10UpdateInfoEv+0x828>
  5d4208:	008b1a58 	.word	0x008b1a58
  5d420c:	000009c8 	.word	0x000009c8
  5d4210:	0000379c 	.word	0x0000379c
  5d4214:	000047e0 	.word	0x000047e0
  5d4218:	00004754 	.word	0x00004754
  5d421c:	0077ec10 	.word	0x0077ec10
  5d4220:	00001460 	.word	0x00001460
  5d4224:	000040f4 	.word	0x000040f4
  5d4228:	00001af0 	.word	0x00001af0
  5d422c:	000035ec 	.word	0x000035ec
  5d4230:	00003c6c 	.word	0x00003c6c
  5d4234:	000019f8 	.word	0x000019f8
  5d4238:	007586f0 	.word	0x007586f0
  5d423c:	00003748 	.word	0x00003748
  5d4240:	42a00000 	.word	0x42a00000
  5d4244:	00000000 	.word	0x00000000
  5d4248:	e594c0f4 	ldr	ip, [r4, #244]
  5d424c:	e1a00004 	mov	r0, r4
  5d4250:	e5932108 	ldr	r2, [r3, #264]
  5d4254:	e284e0ec 	add	lr, r4, #236	; 0xec
  5d4258:	e59430f8 	ldr	r3, [r4, #248]
  5d425c:	e59d1048 	ldr	r1, [sp, #72]
  5d4260:	e58de000 	str	lr, [sp]
  5d4264:	e58dc004 	str	ip, [sp, #4]
  5d4268:	ebfff917 	bl	5d26cc <_ZN7DayTime15UpdateSkyEntityEPN6glitch5scene13CSceneManagerEP11MyBillboardPNS1_10ISceneNodeERKN5boost13intrusive_ptrINS1_19CBillboardSceneNodeEEES7_>
  5d426c:	e59460ec 	ldr	r6, [r4, #236]
  5d4270:	e59470f0 	ldr	r7, [r4, #240]
  5d4274:	e3560000 	cmp	r6, #0	; 0x0
  5d4278:	0a000004 	beq	5d4290 <_ZN7DayTime10UpdateInfoEv+0x870>
  5d427c:	e5963004 	ldr	r3, [r6, #4]
  5d4280:	e2860004 	add	r0, r6, #4	; 0x4
  5d4284:	e3a01000 	mov	r1, #0	; 0x0
  5d4288:	e1a0e00f 	mov	lr, pc
  5d428c:	e593f054 	ldr	pc, [r3, #84]
  5d4290:	e3570000 	cmp	r7, #0	; 0x0
  5d4294:	0a000004 	beq	5d42ac <_ZN7DayTime10UpdateInfoEv+0x88c>
  5d4298:	e5973004 	ldr	r3, [r7, #4]
  5d429c:	e2870004 	add	r0, r7, #4	; 0x4
  5d42a0:	e3a01000 	mov	r1, #0	; 0x0
  5d42a4:	e1a0e00f 	mov	lr, pc
  5d42a8:	e593f054 	ldr	pc, [r3, #84]
  5d42ac:	e59430f4 	ldr	r3, [r4, #244]
  5d42b0:	e3530000 	cmp	r3, #0	; 0x0
  5d42b4:	0a000004 	beq	5d42cc <_ZN7DayTime10UpdateInfoEv+0x8ac>
  5d42b8:	e1a00003 	mov	r0, r3
  5d42bc:	e3a01000 	mov	r1, #0	; 0x0
  5d42c0:	e5933000 	ldr	r3, [r3]
  5d42c4:	e1a0e00f 	mov	lr, pc
  5d42c8:	e593f054 	ldr	pc, [r3, #84]
  5d42cc:	e5943180 	ldr	r3, [r4, #384]
  5d42d0:	ed5f7a25 	flds	s15, [pc, #-148]
  5d42d4:	edcd7a86 	fsts	s15, [sp, #536]
  5d42d8:	e3530000 	cmp	r3, #0	; 0x0
  5d42dc:	0a0007d9 	beq	5d6248 <_ZN7DayTime10UpdateInfoEv+0x2828>
  5d42e0:	e593310c 	ldr	r3, [r3, #268]
  5d42e4:	e3a02000 	mov	r2, #0	; 0x0
  5d42e8:	e59d004c 	ldr	r0, [sp, #76]
  5d42ec:	e1a01003 	mov	r1, r3
  5d42f0:	e5933000 	ldr	r3, [r3]
  5d42f4:	e1a0e00f 	mov	lr, pc
  5d42f8:	e593f02c 	ldr	pc, [r3, #44]
  5d42fc:	e59da20c 	ldr	sl, [sp, #524]
  5d4300:	e35a0000 	cmp	sl, #0	; 0x0
  5d4304:	0a0007c5 	beq	5d6220 <_ZN7DayTime10UpdateInfoEv+0x2800>
  5d4308:	e59a0004 	ldr	r0, [sl, #4]
  5d430c:	e3500000 	cmp	r0, #0	; 0x0
  5d4310:	0a0007b8 	beq	5d61f8 <_ZN7DayTime10UpdateInfoEv+0x27d8>
  5d4314:	e51f10e4 	ldr	r1, [pc, #-228]	; 5d4238 <_ZN7DayTime10UpdateInfoEv+0x818>
  5d4318:	e3a02000 	mov	r2, #0	; 0x0
  5d431c:	e08f1001 	add	r1, pc, r1
  5d4320:	eb05e8cb 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  5d4324:	e5942078 	ldr	r2, [r4, #120]
  5d4328:	e1a03fc2 	asr	r3, r2, #31
  5d432c:	e1530009 	cmp	r3, r9
  5d4330:	e1a0a000 	mov	sl, r0
  5d4334:	ca000310 	bgt	5d4f7c <_ZN7DayTime10UpdateInfoEv+0x155c>
  5d4338:	0a00030d 	beq	5d4f74 <_ZN7DayTime10UpdateInfoEv+0x1554>
  5d433c:	e5940080 	ldr	r0, [r4, #128]
  5d4340:	e1a01fc0 	asr	r1, r0, #31
  5d4344:	e1590001 	cmp	r9, r1
  5d4348:	ca0002e7 	bgt	5d4eec <_ZN7DayTime10UpdateInfoEv+0x14cc>
  5d434c:	0a0002e4 	beq	5d4ee4 <_ZN7DayTime10UpdateInfoEv+0x14c4>
  5d4350:	eddd7a86 	flds	s15, [sp, #536]
  5d4354:	eeb77a00 	fconsts	s14, #112
  5d4358:	eef47ac7 	fcmpes	s15, s14
  5d435c:	eef1fa10 	fmstat
  5d4360:	cef07a47 	fcpysgt	s15, s14
  5d4364:	ca000003 	bgt	5d4378 <_ZN7DayTime10UpdateInfoEv+0x958>
  5d4368:	eef57a40 	fcmpzs	s15
  5d436c:	ed1f7a4c 	flds	s14, [pc, #-304]
  5d4370:	eef1fa10 	fmstat
  5d4374:	4ef07a47 	fcpysmi	s15, s14
  5d4378:	e59d020c 	ldr	r0, [sp, #524]
  5d437c:	edcd7a86 	fsts	s15, [sp, #536]
  5d4380:	e3500000 	cmp	r0, #0	; 0x0
  5d4384:	0a000791 	beq	5d61d0 <_ZN7DayTime10UpdateInfoEv+0x27b0>
  5d4388:	e1a0100a 	mov	r1, sl
  5d438c:	e3a02000 	mov	r2, #0	; 0x0
  5d4390:	e28d3f86 	add	r3, sp, #536	; 0x218
  5d4394:	eb06b94d 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  5d4398:	e59d820c 	ldr	r8, [sp, #524]
  5d439c:	e3580000 	cmp	r8, #0	; 0x0
  5d43a0:	0a00000b 	beq	5d43d4 <_ZN7DayTime10UpdateInfoEv+0x9b4>
  5d43a4:	e5983000 	ldr	r3, [r8]
  5d43a8:	e3530002 	cmp	r3, #2	; 0x2
  5d43ac:	0a00077c 	beq	5d61a4 <_ZN7DayTime10UpdateInfoEv+0x2784>
  5d43b0:	e1a00008 	mov	r0, r8
  5d43b4:	e3a01001 	mov	r1, #1	; 0x1
  5d43b8:	ebf6ca2e 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d43bc:	e3500000 	cmp	r0, #0	; 0x0
  5d43c0:	1a000003 	bne	5d43d4 <_ZN7DayTime10UpdateInfoEv+0x9b4>
  5d43c4:	e1a00008 	mov	r0, r8
  5d43c8:	eb05dbfd 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  5d43cc:	e1a00008 	mov	r0, r8
  5d43d0:	ebf6e0a3 	bl	38c664 <_ZdlPv>
  5d43d4:	ebfcb472 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5d43d8:	ebfcbef6 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  5d43dc:	e5903000 	ldr	r3, [r0]
  5d43e0:	e1a0e00f 	mov	lr, pc
  5d43e4:	e593f104 	ldr	pc, [r3, #260]
  5d43e8:	e1a08000 	mov	r8, r0
  5d43ec:	ebfcb46c 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5d43f0:	ebfcbef0 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  5d43f4:	e1a01000 	mov	r1, r0
  5d43f8:	e28d0f7a 	add	r0, sp, #488	; 0x1e8
  5d43fc:	eb031137 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  5d4400:	eddd7a7b 	flds	s15, [sp, #492]
  5d4404:	ed988a01 	flds	s16, [r8, #4]
  5d4408:	ee388a67 	fsubs	s16, s16, s15
  5d440c:	ed9d7a7a 	flds	s14, [sp, #488]
  5d4410:	edd88a00 	flds	s17, [r8]
  5d4414:	ed989a02 	flds	s18, [r8, #8]
  5d4418:	ee687a08 	fmuls	s15, s16, s16
  5d441c:	ee788ac7 	fsubs	s17, s17, s14
  5d4420:	ed9d7a7c 	flds	s14, [sp, #496]
  5d4424:	ee487aa8 	fmacs	s15, s17, s17
  5d4428:	ee399a47 	fsubs	s18, s18, s14
  5d442c:	ee497a09 	fmacs	s15, s18, s18
  5d4430:	eef57a40 	fcmpzs	s15
  5d4434:	eef1fa10 	fmstat
  5d4438:	1a0002f4 	bne	5d5010 <_ZN7DayTime10UpdateInfoEv+0x15f0>
  5d443c:	eddd7a86 	flds	s15, [sp, #536]
  5d4440:	eef57ac0 	fcmpezs	s15
  5d4444:	eef1fa10 	fmstat
  5d4448:	da0002af 	ble	5d4f0c <_ZN7DayTime10UpdateInfoEv+0x14ec>
  5d444c:	e5948180 	ldr	r8, [r4, #384]
  5d4450:	e3580000 	cmp	r8, #0	; 0x0
  5d4454:	0a00082f 	beq	5d6518 <_ZN7DayTime10UpdateInfoEv+0x2af8>
  5d4458:	e598310c 	ldr	r3, [r8, #268]
  5d445c:	e3530000 	cmp	r3, #0	; 0x0
  5d4460:	0a0008ad 	beq	5d671c <_ZN7DayTime10UpdateInfoEv+0x2cfc>
  5d4464:	e2830004 	add	r0, r3, #4	; 0x4
  5d4468:	e5933004 	ldr	r3, [r3, #4]
  5d446c:	e1a0e00f 	mov	lr, pc
  5d4470:	e593f0a4 	ldr	pc, [r3, #164]
  5d4474:	e1a08000 	mov	r8, r0
  5d4478:	ebfcb449 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5d447c:	ebfcbecd 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  5d4480:	e1a01000 	mov	r1, r0
  5d4484:	e28d0f77 	add	r0, sp, #476	; 0x1dc
  5d4488:	eb031114 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  5d448c:	eddd7a77 	flds	s15, [sp, #476]
  5d4490:	edd8aa02 	flds	s21, [r8, #8]
  5d4494:	ed98aa00 	flds	s20, [r8]
  5d4498:	edd89a01 	flds	s19, [r8, #4]
  5d449c:	ee3aaa67 	fsubs	s20, s20, s15
  5d44a0:	eddd7a79 	flds	s15, [sp, #484]
  5d44a4:	ee7aaae7 	fsubs	s21, s21, s15
  5d44a8:	eddd7a78 	flds	s15, [sp, #480]
  5d44ac:	ee799ae7 	fsubs	s19, s19, s15
  5d44b0:	e5943068 	ldr	r3, [r4, #104]
  5d44b4:	e3530000 	cmp	r3, #0	; 0x0
  5d44b8:	c5942028 	ldrgt	r2, [r4, #40]
  5d44bc:	c0623003 	rsbgt	r3, r2, r3
  5d44c0:	c5843068 	strgt	r3, [r4, #104]
  5d44c4:	e51f3290 	ldr	r3, [pc, #-656]	; 5d423c <_ZN7DayTime10UpdateInfoEv+0x81c>
  5d44c8:	e7953003 	ldr	r3, [r5, r3]
  5d44cc:	e5938000 	ldr	r8, [r3]
  5d44d0:	e3580000 	cmp	r8, #0	; 0x0
  5d44d4:	0a000005 	beq	5d44f0 <_ZN7DayTime10UpdateInfoEv+0xad0>
  5d44d8:	e59431a0 	ldr	r3, [r4, #416]
  5d44dc:	e2833001 	add	r3, r3, #1	; 0x1
  5d44e0:	e58431a0 	str	r3, [r4, #416]
  5d44e4:	e2033003 	and	r3, r3, #3	; 0x3
  5d44e8:	e3530003 	cmp	r3, #3	; 0x3
  5d44ec:	0a000190 	beq	5d4b34 <_ZN7DayTime10UpdateInfoEv+0x1114>
  5d44f0:	e5d401a4 	ldrb	r0, [r4, #420]
  5d44f4:	e5d43064 	ldrb	r3, [r4, #100]
  5d44f8:	e1530000 	cmp	r3, r0
  5d44fc:	0a000004 	beq	5d4514 <_ZN7DayTime10UpdateInfoEv+0xaf4>
  5d4500:	e3500000 	cmp	r0, #0	; 0x0
  5d4504:	e5d431a4 	ldrb	r3, [r4, #420]
  5d4508:	15942070 	ldrne	r2, [r4, #112]
  5d450c:	0594206c 	ldreq	r2, [r4, #108]
  5d4510:	e5842068 	str	r2, [r4, #104]
  5d4514:	e59d0058 	ldr	r0, [sp, #88]
  5d4518:	e5c43064 	strb	r3, [r4, #100]
  5d451c:	e3500000 	cmp	r0, #0	; 0x0
  5d4520:	0a0002a8 	beq	5d4fc8 <_ZN7DayTime10UpdateInfoEv+0x15a8>
  5d4524:	e5d431a4 	ldrb	r3, [r4, #420]
  5d4528:	e3530000 	cmp	r3, #0	; 0x0
  5d452c:	0a0002a0 	beq	5d4fb4 <_ZN7DayTime10UpdateInfoEv+0x1594>
  5d4530:	edd47a1a 	flds	s15, [r4, #104]
  5d4534:	eef87ae7 	fsitos	s15, s15
  5d4538:	eef57ac0 	fcmpezs	s15
  5d453c:	eef1fa10 	fmstat
  5d4540:	d3a02000 	movle	r2, #0	; 0x0
  5d4544:	c3a02001 	movgt	r2, #1	; 0x1
  5d4548:	ed1f7ac4 	flds	s14, [pc, #-784]
  5d454c:	eef4aac7 	fcmpes	s21, s14
  5d4550:	eef1fa10 	fmstat
  5d4554:	5eb7ba00 	fconstspl	s22, #112
  5d4558:	5a000003 	bpl	5d456c <_ZN7DayTime10UpdateInfoEv+0xb4c>
  5d455c:	eef5aac0 	fcmpezs	s21
  5d4560:	eef1fa10 	fmstat
  5d4564:	8e8aba87 	fdivshi	s22, s21, s14
  5d4568:	9d1fbacb 	fldsls	s22, [pc, #-812]
  5d456c:	e3520000 	cmp	r2, #0	; 0x0
  5d4570:	0ef7ba00 	fconstseq	s23, #112
  5d4574:	0a000008 	beq	5d459c <_ZN7DayTime10UpdateInfoEv+0xb7c>
  5d4578:	e3530000 	cmp	r3, #0	; 0x0
  5d457c:	1d947a1c 	fldsne	s14, [r4, #112]
  5d4580:	0d947a1b 	fldseq	s14, [r4, #108]
  5d4584:	1eb87ac7 	fsitosne	s14, s14
  5d4588:	1ec77a87 	fdivsne	s15, s15, s14
  5d458c:	0eb87ac7 	fsitoseq	s14, s14
  5d4590:	0ec7ba87 	fdivseq	s23, s15, s14
  5d4594:	1ef7ba00 	fconstsne	s23, #112
  5d4598:	1e7bbae7 	fsubsne	s23, s23, s15
  5d459c:	ee697aa9 	fmuls	s15, s19, s19
  5d45a0:	ee4a7a0a 	fmacs	s15, s20, s20
  5d45a4:	ee4a7aaa 	fmacs	s15, s21, s21
  5d45a8:	eef57a40 	fcmpzs	s15
  5d45ac:	eef1fa10 	fmstat
  5d45b0:	1a000311 	bne	5d51fc <_ZN7DayTime10UpdateInfoEv+0x17dc>
  5d45b4:	ee687a29 	fmuls	s15, s16, s19
  5d45b8:	ee487a8a 	fmacs	s15, s17, s20
  5d45bc:	ee4a7a89 	fmacs	s15, s21, s18
  5d45c0:	eeb77a00 	fconsts	s14, #112
  5d45c4:	eef47ac7 	fcmpes	s15, s14
  5d45c8:	eef1fa10 	fmstat
  5d45cc:	cef07a47 	fcpysgt	s15, s14
  5d45d0:	ca000003 	bgt	5d45e4 <_ZN7DayTime10UpdateInfoEv+0xbc4>
  5d45d4:	eebf7a00 	fconsts	s14, #240
  5d45d8:	eef47a47 	fcmps	s15, s14
  5d45dc:	eef1fa10 	fmstat
  5d45e0:	4ef07a47 	fcpysmi	s15, s14
  5d45e4:	eeb75ae7 	fcvtds	d5, s15
  5d45e8:	ec510b15 	vmov	r0, r1, d5
  5d45ec:	ebf67258 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  5d45f0:	ed9f7bbc 	vldr	d7, [pc, #752]	; 5d48e8 <_ZN7DayTime10UpdateInfoEv+0xec8>
  5d45f4:	e3560000 	cmp	r6, #0	; 0x0
  5d45f8:	ec410b16 	vmov	d6, r0, r1
  5d45fc:	ee267b07 	fmuld	d7, d6, d7
  5d4600:	eeb79bc7 	fcvtsd	s18, d7
  5d4604:	0a00017a 	beq	5d4bf4 <_ZN7DayTime10UpdateInfoEv+0x11d4>
  5d4608:	eddd7a86 	flds	s15, [sp, #536]
  5d460c:	eef57a40 	fcmpzs	s15
  5d4610:	eef1fa10 	fmstat
  5d4614:	1a000176 	bne	5d4bf4 <_ZN7DayTime10UpdateInfoEv+0x11d4>
  5d4618:	edd47a27 	flds	s15, [r4, #156]
  5d461c:	eef47ac9 	fcmpes	s15, s18
  5d4620:	eef1fa10 	fmstat
  5d4624:	da000172 	ble	5d4bf4 <_ZN7DayTime10UpdateInfoEv+0x11d4>
  5d4628:	ed947a26 	flds	s14, [r4, #152]
  5d462c:	eeb47ac9 	fcmpes	s14, s18
  5d4630:	e59d004c 	ldr	r0, [sp, #76]
  5d4634:	e1a01006 	mov	r1, r6
  5d4638:	e3a02000 	mov	r2, #0	; 0x0
  5d463c:	eef1fa10 	fmstat
  5d4640:	4e777ac7 	fsubsmi	s15, s15, s14
  5d4644:	4e397a47 	fsubsmi	s14, s18, s14
  5d4648:	4ec77a27 	fdivsmi	s15, s14, s15
  5d464c:	4eb77a00 	fconstsmi	s14, #112
  5d4650:	5ef77a00 	fconstspl	s15, #112
  5d4654:	4e777a67 	fsubsmi	s15, s14, s15
  5d4658:	ee677aab 	fmuls	s15, s15, s23
  5d465c:	ee277a8b 	fmuls	s14, s15, s22
  5d4660:	edc47a2f 	fsts	s15, [r4, #188]
  5d4664:	ed8d7a85 	fsts	s14, [sp, #532]
  5d4668:	e5963000 	ldr	r3, [r6]
  5d466c:	e1a0e00f 	mov	lr, pc
  5d4670:	e593f02c 	ldr	pc, [r3, #44]
  5d4674:	e59d820c 	ldr	r8, [sp, #524]
  5d4678:	e3580000 	cmp	r8, #0	; 0x0
  5d467c:	0a0009ba 	beq	5d6d6c <_ZN7DayTime10UpdateInfoEv+0x334c>
  5d4680:	e5980004 	ldr	r0, [r8, #4]
  5d4684:	e3500000 	cmp	r0, #0	; 0x0
  5d4688:	0a0009a3 	beq	5d6d1c <_ZN7DayTime10UpdateInfoEv+0x32fc>
  5d468c:	e59f1260 	ldr	r1, [pc, #608]	; 5d48f4 <_ZN7DayTime10UpdateInfoEv+0xed4>
  5d4690:	e3a02000 	mov	r2, #0	; 0x0
  5d4694:	e08f1001 	add	r1, pc, r1
  5d4698:	eb05e7ed 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  5d469c:	e1a08000 	mov	r8, r0
  5d46a0:	e59d020c 	ldr	r0, [sp, #524]
  5d46a4:	e3500000 	cmp	r0, #0	; 0x0
  5d46a8:	0a000991 	beq	5d6cf4 <_ZN7DayTime10UpdateInfoEv+0x32d4>
  5d46ac:	e1a01008 	mov	r1, r8
  5d46b0:	e3a02000 	mov	r2, #0	; 0x0
  5d46b4:	e28d3f85 	add	r3, sp, #532	; 0x214
  5d46b8:	eb06b884 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  5d46bc:	e5963004 	ldr	r3, [r6, #4]
  5d46c0:	e2860004 	add	r0, r6, #4	; 0x4
  5d46c4:	e3a01000 	mov	r1, #0	; 0x0
  5d46c8:	e1a0e00f 	mov	lr, pc
  5d46cc:	e593f054 	ldr	pc, [r3, #84]
  5d46d0:	edd47a29 	flds	s15, [r4, #164]
  5d46d4:	eef47ac9 	fcmpes	s15, s18
  5d46d8:	eef1fa10 	fmstat
  5d46dc:	8a00077e 	bhi	5d64dc <_ZN7DayTime10UpdateInfoEv+0x2abc>
  5d46e0:	ed9f7a82 	flds	s14, [pc, #520]
  5d46e4:	eef77a00 	fconsts	s15, #112
  5d46e8:	eeb4bae7 	fcmpes	s22, s15
  5d46ec:	eef1fa10 	fmstat
  5d46f0:	5a00073c 	bpl	5d63e8 <_ZN7DayTime10UpdateInfoEv+0x29c8>
  5d46f4:	eef67a00 	fconsts	s15, #96
  5d46f8:	eeb4bae7 	fcmpes	s22, s15
  5d46fc:	eef1fa10 	fmstat
  5d4700:	b3a02000 	movlt	r2, #0	; 0x0
  5d4704:	aa000734 	bge	5d63dc <_ZN7DayTime10UpdateInfoEv+0x29bc>
  5d4708:	e3a03000 	mov	r3, #0	; 0x0
  5d470c:	e28d1e23 	add	r1, sp, #560	; 0x230
  5d4710:	e7c73012 	bfi	r3, r2, #0, #8
  5d4714:	e59400f4 	ldr	r0, [r4, #244]
  5d4718:	e7cf3412 	bfi	r3, r2, #8, #8
  5d471c:	e7d73812 	bfi	r3, r2, #16, #8
  5d4720:	e38334ff 	orr	r3, r3, #-16777216	; 0xff000000
  5d4724:	e5213020 	str	r3, [r1, #-32]!
  5d4728:	ebfffc06 	bl	5d3748 <_Z19OverrideVertexColorPN6glitch5scene10ISceneNodeERKNS_5video6SColorE>
  5d472c:	e59430f4 	ldr	r3, [r4, #244]
  5d4730:	e3530000 	cmp	r3, #0	; 0x0
  5d4734:	0a000982 	beq	5d6d44 <_ZN7DayTime10UpdateInfoEv+0x3324>
  5d4738:	e1a00003 	mov	r0, r3
  5d473c:	e3a01000 	mov	r1, #0	; 0x0
  5d4740:	e5933000 	ldr	r3, [r3]
  5d4744:	e1a0e00f 	mov	lr, pc
  5d4748:	e593f054 	ldr	pc, [r3, #84]
  5d474c:	e5d48040 	ldrb	r8, [r4, #64]
  5d4750:	e3580000 	cmp	r8, #0	; 0x0
  5d4754:	0a00087d 	beq	5d6950 <_ZN7DayTime10UpdateInfoEv+0x2f30>
  5d4758:	ebfcb391 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5d475c:	e3a01006 	mov	r1, #6	; 0x6
  5d4760:	ebfcb692 	bl	5021b0 <_ZNK13CameraManager14isActiveCameraEi>
  5d4764:	e2508000 	subs	r8, r0, #0	; 0x0
  5d4768:	1a000025 	bne	5d4804 <_ZN7DayTime10UpdateInfoEv+0xde4>
  5d476c:	e5c48040 	strb	r8, [r4, #64]
  5d4770:	e28d9064 	add	r9, sp, #100	; 0x64
  5d4774:	e59d0048 	ldr	r0, [sp, #72]
  5d4778:	e3061164 	movw	r1, #24932	; 0x6164
  5d477c:	e58d8064 	str	r8, [sp, #100]
  5d4780:	e1a02009 	mov	r2, r9
  5d4784:	e58d8068 	str	r8, [sp, #104]
  5d4788:	e28430f4 	add	r3, r4, #244	; 0xf4
  5d478c:	e58d806c 	str	r8, [sp, #108]
  5d4790:	e3461265 	movt	r1, #25189	; 0x6265
  5d4794:	e590c000 	ldr	ip, [r0]
  5d4798:	e1a0a000 	mov	sl, r0
  5d479c:	e1a0e00f 	mov	lr, pc
  5d47a0:	e59cf024 	ldr	pc, [ip, #36]
  5d47a4:	e59d3064 	ldr	r3, [sp, #100]
  5d47a8:	e59d2068 	ldr	r2, [sp, #104]
  5d47ac:	e0632002 	rsb	r2, r3, r2
  5d47b0:	e1b02122 	lsrs	r2, r2, #2
  5d47b4:	0a000010 	beq	5d47fc <_ZN7DayTime10UpdateInfoEv+0xddc>
  5d47b8:	eef7aa00 	fconsts	s21, #112
  5d47bc:	e28dae1a 	add	sl, sp, #416	; 0x1a0
  5d47c0:	e7933108 	ldr	r3, [r3, r8, lsl #2]
  5d47c4:	e1a0100a 	mov	r1, sl
  5d47c8:	e2888001 	add	r8, r8, #1	; 0x1
  5d47cc:	e1a00003 	mov	r0, r3
  5d47d0:	e5933000 	ldr	r3, [r3]
  5d47d4:	e5933098 	ldr	r3, [r3, #152]
  5d47d8:	edcdaa68 	fsts	s21, [sp, #416]
  5d47dc:	edcdaa69 	fsts	s21, [sp, #420]
  5d47e0:	edcdaa6a 	fsts	s21, [sp, #424]
  5d47e4:	e12fff33 	blx	r3
  5d47e8:	e59d3064 	ldr	r3, [sp, #100]
  5d47ec:	e59d2068 	ldr	r2, [sp, #104]
  5d47f0:	e0632002 	rsb	r2, r3, r2
  5d47f4:	e1580142 	cmp	r8, r2, asr #2
  5d47f8:	3afffff0 	bcc	5d47c0 <_ZN7DayTime10UpdateInfoEv+0xda0>
  5d47fc:	e1a00009 	mov	r0, r9
  5d4800:	ebf88788 	bl	3f6628 <_ZNSt6vectorIN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEENS2_4core10SAllocatorIS5_LNS2_6memory13E_MEMORY_HINTE0EEEED1Ev>
  5d4804:	e59d820c 	ldr	r8, [sp, #524]
  5d4808:	e3580000 	cmp	r8, #0	; 0x0
  5d480c:	0a0000fa 	beq	5d4bfc <_ZN7DayTime10UpdateInfoEv+0x11dc>
  5d4810:	e5983000 	ldr	r3, [r8]
  5d4814:	e3530002 	cmp	r3, #2	; 0x2
  5d4818:	0a000925 	beq	5d6cb4 <_ZN7DayTime10UpdateInfoEv+0x3294>
  5d481c:	e1a00008 	mov	r0, r8
  5d4820:	e3a01001 	mov	r1, #1	; 0x1
  5d4824:	ebf6c913 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d4828:	e3500000 	cmp	r0, #0	; 0x0
  5d482c:	1a0000f2 	bne	5d4bfc <_ZN7DayTime10UpdateInfoEv+0x11dc>
  5d4830:	e1a00008 	mov	r0, r8
  5d4834:	eb05dae2 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  5d4838:	e1a00008 	mov	r0, r8
  5d483c:	ebf6df88 	bl	38c664 <_ZdlPv>
  5d4840:	ea0000ed 	b	5d4bfc <_ZN7DayTime10UpdateInfoEv+0x11dc>
  5d4844:	0a0005a2 	beq	5d5ed4 <_ZN7DayTime10UpdateInfoEv+0x24b4>
  5d4848:	e59f30a8 	ldr	r3, [pc, #168]	; 5d48f8 <_ZN7DayTime10UpdateInfoEv+0xed8>
  5d484c:	e59f20a8 	ldr	r2, [pc, #168]	; 5d48fc <_ZN7DayTime10UpdateInfoEv+0xedc>
  5d4850:	e7953003 	ldr	r3, [r5, r3]
  5d4854:	e7952002 	ldr	r2, [r5, r2]
  5d4858:	e5933000 	ldr	r3, [r3]
  5d485c:	e5922000 	ldr	r2, [r2]
  5d4860:	e1a00003 	mov	r0, r3
  5d4864:	e1a01fc0 	asr	r1, r0, #31
  5d4868:	e1510009 	cmp	r1, r9
  5d486c:	ca00002a 	bgt	5d491c <_ZN7DayTime10UpdateInfoEv+0xefc>
  5d4870:	0a00064e 	beq	5d61b0 <_ZN7DayTime10UpdateInfoEv+0x2790>
  5d4874:	e0822003 	add	r2, r2, r3
  5d4878:	e1a03fc2 	asr	r3, r2, #31
  5d487c:	e1530009 	cmp	r3, r9
  5d4880:	da000024 	ble	5d4918 <_ZN7DayTime10UpdateInfoEv+0xef8>
  5d4884:	e5943008 	ldr	r3, [r4, #8]
  5d4888:	e3530001 	cmp	r3, #1	; 0x1
  5d488c:	0afffc8f 	beq	5d3ad0 <_ZN7DayTime10UpdateInfoEv+0xb0>
  5d4890:	e59f3068 	ldr	r3, [pc, #104]	; 5d4900 <_ZN7DayTime10UpdateInfoEv+0xee0>
  5d4894:	eddf7a15 	flds	s15, [pc, #84]
  5d4898:	e795b003 	ldr	fp, [r5, r3]
  5d489c:	edcb7a00 	fsts	s15, [fp]
  5d48a0:	ebf6f348 	bl	3915c8 <_Z14GetVideoDriverv>
  5d48a4:	e59030d0 	ldr	r3, [r0, #208]
  5d48a8:	e58d3024 	str	r3, [sp, #36]
  5d48ac:	ebf6f345 	bl	3915c8 <_Z14GetVideoDriverv>
  5d48b0:	e59f104c 	ldr	r1, [pc, #76]	; 5d4904 <_ZN7DayTime10UpdateInfoEv+0xee4>
  5d48b4:	e08f1001 	add	r1, pc, r1
  5d48b8:	e59000d0 	ldr	r0, [r0, #208]
  5d48bc:	eb018a34 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  5d48c0:	e59d3024 	ldr	r3, [sp, #36]
  5d48c4:	e3a02000 	mov	r2, #0	; 0x0
  5d48c8:	e1a01000 	mov	r1, r0
  5d48cc:	e1a00003 	mov	r0, r3
  5d48d0:	e1a0300b 	mov	r3, fp
  5d48d4:	eb019ba3 	bl	63b768 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  5d48d8:	e3a03001 	mov	r3, #1	; 0x1
  5d48dc:	e5843008 	str	r3, [r4, #8]
  5d48e0:	eafffc7a 	b	5d3ad0 <_ZN7DayTime10UpdateInfoEv+0xb0>
  5d48e4:	e320f000 	nop	{0}
  5d48e8:	00000000 	.word	0x00000000
  5d48ec:	404ca5dc 	.word	0x404ca5dc
  5d48f0:	00000000 	.word	0x00000000
  5d48f4:	00758378 	.word	0x00758378
  5d48f8:	00001974 	.word	0x00001974
  5d48fc:	00002f48 	.word	0x00002f48
  5d4900:	0000101c 	.word	0x0000101c
  5d4904:	0077e0b8 	.word	0x0077e0b8
  5d4908:	00002f64 	.word	0x00002f64
  5d490c:	00000eec 	.word	0x00000eec
  5d4910:	00004a64 	.word	0x00004a64
  5d4914:	00002998 	.word	0x00002998
  5d4918:	0a000712 	beq	5d6568 <_ZN7DayTime10UpdateInfoEv+0x2b48>
  5d491c:	e51f301c 	ldr	r3, [pc, #-28]	; 5d4908 <_ZN7DayTime10UpdateInfoEv+0xee8>
  5d4920:	e51f201c 	ldr	r2, [pc, #-28]	; 5d490c <_ZN7DayTime10UpdateInfoEv+0xeec>
  5d4924:	e7953003 	ldr	r3, [r5, r3]
  5d4928:	e7952002 	ldr	r2, [r5, r2]
  5d492c:	e5933000 	ldr	r3, [r3]
  5d4930:	e5922000 	ldr	r2, [r2]
  5d4934:	e1a00003 	mov	r0, r3
  5d4938:	e1a01fc0 	asr	r1, r0, #31
  5d493c:	e1510009 	cmp	r1, r9
  5d4940:	da000346 	ble	5d5660 <_ZN7DayTime10UpdateInfoEv+0x1c40>
  5d4944:	e51f303c 	ldr	r3, [pc, #-60]	; 5d4910 <_ZN7DayTime10UpdateInfoEv+0xef0>
  5d4948:	e7953003 	ldr	r3, [r5, r3]
  5d494c:	e5933000 	ldr	r3, [r3]
  5d4950:	e1a0a003 	mov	sl, r3
  5d4954:	e1a0bfca 	asr	fp, sl, #31
  5d4958:	e1cda3f0 	strd	sl, [sp, #48]
  5d495c:	e15b0009 	cmp	fp, r9
  5d4960:	da000677 	ble	5d6344 <_ZN7DayTime10UpdateInfoEv+0x2924>
  5d4964:	e51f3058 	ldr	r3, [pc, #-88]	; 5d4914 <_ZN7DayTime10UpdateInfoEv+0xef4>
  5d4968:	e7953003 	ldr	r3, [r5, r3]
  5d496c:	e593c000 	ldr	ip, [r3]
  5d4970:	e1a0200c 	mov	r2, ip
  5d4974:	e1a03fc2 	asr	r3, r2, #31
  5d4978:	e098a002 	adds	sl, r8, r2
  5d497c:	e0a9b003 	adc	fp, r9, r3
  5d4980:	e1cda3f8 	strd	sl, [sp, #56]
  5d4984:	e1cd03d8 	ldrd	r0, [sp, #56]
  5d4988:	e305ac00 	movw	sl, #23552	; 0x5c00
  5d498c:	e340a526 	movt	sl, #1318	; 0x526
  5d4990:	e3a0b000 	mov	fp, #0	; 0x0
  5d4994:	e090000a 	adds	r0, r0, sl
  5d4998:	e0a1100b 	adc	r1, r1, fp
  5d499c:	e1cd03f8 	strd	r0, [sp, #56]
  5d49a0:	e1cda3d0 	ldrd	sl, [sp, #48]
  5d49a4:	e58dc028 	str	ip, [sp, #40]
  5d49a8:	e050000a 	subs	r0, r0, sl
  5d49ac:	e0c1100b 	sbc	r1, r1, fp
  5d49b0:	ebf6b91e 	bl	382e30 <__aeabi_ldivmod>
  5d49b4:	e1a01003 	mov	r1, r3
  5d49b8:	e1a00002 	mov	r0, r2
  5d49bc:	ebf6b7a8 	bl	382864 <__aeabi_l2f>
  5d49c0:	e59dc028 	ldr	ip, [sp, #40]
  5d49c4:	ee05ca10 	fmsr	s10, ip
  5d49c8:	eef87ac5 	fsitos	s15, s10
  5d49cc:	e5943008 	ldr	r3, [r4, #8]
  5d49d0:	e3530003 	cmp	r3, #3	; 0x3
  5d49d4:	ee050a90 	fmsr	s11, r0
  5d49d8:	ee858aa7 	fdivs	s16, s11, s15
  5d49dc:	0a000036 	beq	5d4abc <_ZN7DayTime10UpdateInfoEv+0x109c>
  5d49e0:	e284bc01 	add	fp, r4, #256	; 0x100
  5d49e4:	e28d00a8 	add	r0, sp, #168	; 0xa8
  5d49e8:	e58d0038 	str	r0, [sp, #56]
  5d49ec:	e1a0000b 	mov	r0, fp
  5d49f0:	eb000efa 	bl	5d85e0 <_ZNK5boost13intrusive_ptrIN6glitch5scene15CLightSceneNodeEEptEv>
  5d49f4:	e284af41 	add	sl, r4, #260	; 0x104
  5d49f8:	e2800f43 	add	r0, r0, #268	; 0x10c
  5d49fc:	eb000f09 	bl	5d8628 <_ZNK5boost13intrusive_ptrIN6glitch5video6CLightEEptEv>
  5d4a00:	e2800014 	add	r0, r0, #20	; 0x14
  5d4a04:	ebffeacd 	bl	5cf540 <_ZNK6glitch5video7SColorf8toSColorEv>
  5d4a08:	e5840108 	str	r0, [r4, #264]
  5d4a0c:	e1a0000b 	mov	r0, fp
  5d4a10:	eb000ef2 	bl	5d85e0 <_ZNK5boost13intrusive_ptrIN6glitch5scene15CLightSceneNodeEEptEv>
  5d4a14:	e2800f43 	add	r0, r0, #268	; 0x10c
  5d4a18:	eb000f02 	bl	5d8628 <_ZNK5boost13intrusive_ptrIN6glitch5video6CLightEEptEv>
  5d4a1c:	e2800004 	add	r0, r0, #4	; 0x4
  5d4a20:	ebffeac6 	bl	5cf540 <_ZNK6glitch5video7SColorf8toSColorEv>
  5d4a24:	e584010c 	str	r0, [r4, #268]
  5d4a28:	e1a0000b 	mov	r0, fp
  5d4a2c:	eb000eeb 	bl	5d85e0 <_ZNK5boost13intrusive_ptrIN6glitch5scene15CLightSceneNodeEEptEv>
  5d4a30:	e2800f43 	add	r0, r0, #268	; 0x10c
  5d4a34:	eb000efb 	bl	5d8628 <_ZNK5boost13intrusive_ptrIN6glitch5video6CLightEEptEv>
  5d4a38:	e2800028 	add	r0, r0, #40	; 0x28
  5d4a3c:	ebffeabf 	bl	5cf540 <_ZNK6glitch5video7SColorf8toSColorEv>
  5d4a40:	e5840110 	str	r0, [r4, #272]
  5d4a44:	e1a0000b 	mov	r0, fp
  5d4a48:	eb000ee4 	bl	5d85e0 <_ZNK5boost13intrusive_ptrIN6glitch5scene15CLightSceneNodeEEptEv>
  5d4a4c:	e5903000 	ldr	r3, [r0]
  5d4a50:	e1a0e00f 	mov	lr, pc
  5d4a54:	e593f050 	ldr	pc, [r3, #80]
  5d4a58:	e3a02041 	mov	r2, #65	; 0x41
  5d4a5c:	e3a03000 	mov	r3, #0	; 0x0
  5d4a60:	e5cd30e8 	strb	r3, [sp, #232]
  5d4a64:	e1a01000 	mov	r1, r0
  5d4a68:	e59d0038 	ldr	r0, [sp, #56]
  5d4a6c:	ebf67150 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5d4a70:	e1a0000a 	mov	r0, sl
  5d4a74:	eb000ed9 	bl	5d85e0 <_ZNK5boost13intrusive_ptrIN6glitch5scene15CLightSceneNodeEEptEv>
  5d4a78:	e59d1038 	ldr	r1, [sp, #56]
  5d4a7c:	eb030c00 	bl	697a84 <_ZN6glitch5scene10ISceneNode25setAbsoluteTransformationERKNS_4core8CMatrix4IfEE>
  5d4a80:	e1a0000a 	mov	r0, sl
  5d4a84:	eb000ed5 	bl	5d85e0 <_ZNK5boost13intrusive_ptrIN6glitch5scene15CLightSceneNodeEEptEv>
  5d4a88:	e2800f43 	add	r0, r0, #268	; 0x10c
  5d4a8c:	eb000ee5 	bl	5d8628 <_ZNK5boost13intrusive_ptrIN6glitch5video6CLightEEptEv>
  5d4a90:	e1a03000 	mov	r3, r0
  5d4a94:	e1a0000b 	mov	r0, fp
  5d4a98:	e58d3024 	str	r3, [sp, #36]
  5d4a9c:	eb000ecf 	bl	5d85e0 <_ZNK5boost13intrusive_ptrIN6glitch5scene15CLightSceneNodeEEptEv>
  5d4aa0:	e2800f43 	add	r0, r0, #268	; 0x10c
  5d4aa4:	eb000edf 	bl	5d8628 <_ZNK5boost13intrusive_ptrIN6glitch5video6CLightEEptEv>
  5d4aa8:	e59d3024 	ldr	r3, [sp, #36]
  5d4aac:	e1d006b4 	ldrh	r0, [r0, #100]
  5d4ab0:	e1c306b4 	strh	r0, [r3, #100]
  5d4ab4:	e3a03003 	mov	r3, #3	; 0x3
  5d4ab8:	e5843008 	str	r3, [r4, #8]
  5d4abc:	eeb76ac8 	fcvtds	d6, s16
  5d4ac0:	ed9f5b3e 	vldr	d5, [pc, #248]	; 5d4bc0 <_ZN7DayTime10UpdateInfoEv+0x11a0>
  5d4ac4:	e59fb0fc 	ldr	fp, [pc, #252]	; 5d4bc8 <_ZN7DayTime10UpdateInfoEv+0x11a8>
  5d4ac8:	e59f20fc 	ldr	r2, [pc, #252]	; 5d4bcc <_ZN7DayTime10UpdateInfoEv+0x11ac>
  5d4acc:	e795300b 	ldr	r3, [r5, fp]
  5d4ad0:	e7952002 	ldr	r2, [r5, r2]
  5d4ad4:	edd27a00 	flds	s15, [r2]
  5d4ad8:	edc37a00 	fsts	s15, [r3]
  5d4adc:	eeb46bc5 	fcmped	d6, d5
  5d4ae0:	eef1fa10 	fmstat
  5d4ae4:	5a000667 	bpl	5d6488 <_ZN7DayTime10UpdateInfoEv+0x2a68>
  5d4ae8:	eeb27a04 	fconsts	s14, #36
  5d4aec:	ee287a07 	fmuls	s14, s16, s14
  5d4af0:	ee677a27 	fmuls	s15, s14, s15
  5d4af4:	edc37a00 	fsts	s15, [r3]
  5d4af8:	ebf6f2b2 	bl	3915c8 <_Z14GetVideoDriverv>
  5d4afc:	e59030d0 	ldr	r3, [r0, #208]
  5d4b00:	e58d3024 	str	r3, [sp, #36]
  5d4b04:	ebf6f2af 	bl	3915c8 <_Z14GetVideoDriverv>
  5d4b08:	e59f10c0 	ldr	r1, [pc, #192]	; 5d4bd0 <_ZN7DayTime10UpdateInfoEv+0x11b0>
  5d4b0c:	e08f1001 	add	r1, pc, r1
  5d4b10:	e59000d0 	ldr	r0, [r0, #208]
  5d4b14:	eb01899e 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  5d4b18:	e59d3024 	ldr	r3, [sp, #36]
  5d4b1c:	e3a02000 	mov	r2, #0	; 0x0
  5d4b20:	e1a01000 	mov	r1, r0
  5d4b24:	e1a00003 	mov	r0, r3
  5d4b28:	e795300b 	ldr	r3, [r5, fp]
  5d4b2c:	eb019b0d 	bl	63b768 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  5d4b30:	eafffbe6 	b	5d3ad0 <_ZN7DayTime10UpdateInfoEv+0xb0>
  5d4b34:	eefa7a04 	fconsts	s15, #164
  5d4b38:	eef4aae7 	fcmpes	s21, s15
  5d4b3c:	eef1fa10 	fmstat
  5d4b40:	43a00000 	movmi	r0, #0	; 0x0
  5d4b44:	45c401a4 	strbmi	r0, [r4, #420]
  5d4b48:	4afffe69 	bmi	5d44f4 <_ZN7DayTime10UpdateInfoEv+0xad4>
  5d4b4c:	ebfcb294 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5d4b50:	e28daf71 	add	sl, sp, #452	; 0x1c4
  5d4b54:	ebfcbd17 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  5d4b58:	e1a01000 	mov	r1, r0
  5d4b5c:	e1a0000a 	mov	r0, sl
  5d4b60:	eb030f5e 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  5d4b64:	eef37a04 	fconsts	s15, #52
  5d4b68:	e3a0c000 	mov	ip, #0	; 0x0
  5d4b6c:	e1a00008 	mov	r0, r8
  5d4b70:	e1a0100a 	mov	r1, sl
  5d4b74:	e1a0300c 	mov	r3, ip
  5d4b78:	e28d2f6e 	add	r2, sp, #440	; 0x1b8
  5d4b7c:	e3a0e001 	mov	lr, #1	; 0x1
  5d4b80:	e58dc00c 	str	ip, [sp, #12]
  5d4b84:	e58dc010 	str	ip, [sp, #16]
  5d4b88:	e58de008 	str	lr, [sp, #8]
  5d4b8c:	e58de000 	str	lr, [sp]
  5d4b90:	e58de004 	str	lr, [sp, #4]
  5d4b94:	e58dc014 	str	ip, [sp, #20]
  5d4b98:	ee6a6aa7 	fmuls	s13, s21, s15
  5d4b9c:	e58dc018 	str	ip, [sp, #24]
  5d4ba0:	ee2a7a27 	fmuls	s14, s20, s15
  5d4ba4:	edcd6a70 	fsts	s13, [sp, #448]
  5d4ba8:	ee697aa7 	fmuls	s15, s19, s15
  5d4bac:	ed8d7a6e 	fsts	s14, [sp, #440]
  5d4bb0:	edcd7a6f 	fsts	s15, [sp, #444]
  5d4bb4:	ebf7df86 	bl	3cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>
  5d4bb8:	e5c401a4 	strb	r0, [r4, #420]
  5d4bbc:	eafffe4c 	b	5d44f4 <_ZN7DayTime10UpdateInfoEv+0xad4>
  5d4bc0:	9999999a 	.word	0x9999999a
  5d4bc4:	3fb99999 	.word	0x3fb99999
  5d4bc8:	0000101c 	.word	0x0000101c
  5d4bcc:	00003c10 	.word	0x00003c10
  5d4bd0:	0077de60 	.word	0x0077de60
  5d4bd4:	0077dd7c 	.word	0x0077dd7c
  5d4bd8:	00003dec 	.word	0x00003dec
  5d4bdc:	00003928 	.word	0x00003928
  5d4be0:	0077d604 	.word	0x0077d604
  5d4be4:	0077d5c8 	.word	0x0077d5c8
  5d4be8:	0077dc30 	.word	0x0077dc30
  5d4bec:	00000e64 	.word	0x00000e64
  5d4bf0:	00000000 	.word	0x00000000
  5d4bf4:	ed5f7a03 	flds	s15, [pc, #-12]
  5d4bf8:	edc47a2f 	fsts	s15, [r4, #188]
  5d4bfc:	e3570000 	cmp	r7, #0	; 0x0
  5d4c00:	0a000007 	beq	5d4c24 <_ZN7DayTime10UpdateInfoEv+0x1204>
  5d4c04:	eddd7a86 	flds	s15, [sp, #536]
  5d4c08:	eef57ac0 	fcmpezs	s15
  5d4c0c:	eef1fa10 	fmstat
  5d4c10:	da000003 	ble	5d4c24 <_ZN7DayTime10UpdateInfoEv+0x1204>
  5d4c14:	edd47a27 	flds	s15, [r4, #156]
  5d4c18:	eef47ac9 	fcmpes	s15, s18
  5d4c1c:	eef1fa10 	fmstat
  5d4c20:	ca00037d 	bgt	5d5a1c <_ZN7DayTime10UpdateInfoEv+0x1ffc>
  5d4c24:	e3560000 	cmp	r6, #0	; 0x0
  5d4c28:	0a000003 	beq	5d4c3c <_ZN7DayTime10UpdateInfoEv+0x121c>
  5d4c2c:	e59630fc 	ldr	r3, [r6, #252]
  5d4c30:	e2033018 	and	r3, r3, #24	; 0x18
  5d4c34:	e3530018 	cmp	r3, #24	; 0x18
  5d4c38:	0a00052c 	beq	5d60f0 <_ZN7DayTime10UpdateInfoEv+0x26d0>
  5d4c3c:	ebf6f261 	bl	3915c8 <_Z14GetVideoDriverv>
  5d4c40:	e59060d0 	ldr	r6, [r0, #208]
  5d4c44:	ebf6f25f 	bl	3915c8 <_Z14GetVideoDriverv>
  5d4c48:	e51f107c 	ldr	r1, [pc, #-124]	; 5d4bd4 <_ZN7DayTime10UpdateInfoEv+0x11b4>
  5d4c4c:	e08f1001 	add	r1, pc, r1
  5d4c50:	e59000d0 	ldr	r0, [r0, #208]
  5d4c54:	eb01894e 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  5d4c58:	e3a02000 	mov	r2, #0	; 0x0
  5d4c5c:	e28d3f59 	add	r3, sp, #356	; 0x164
  5d4c60:	ed5f7a1e 	flds	s15, [pc, #-120]
  5d4c64:	edcd7a5c 	fsts	s15, [sp, #368]
  5d4c68:	edcd7a59 	fsts	s15, [sp, #356]
  5d4c6c:	edcd7a5a 	fsts	s15, [sp, #360]
  5d4c70:	edcd7a5b 	fsts	s15, [sp, #364]
  5d4c74:	e1a01000 	mov	r1, r0
  5d4c78:	e1a00006 	mov	r0, r6
  5d4c7c:	eb019b07 	bl	63b8a0 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterINS_4core8vector4dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  5d4c80:	e51f30b0 	ldr	r3, [pc, #-176]	; 5d4bd8 <_ZN7DayTime10UpdateInfoEv+0x11b8>
  5d4c84:	e7953003 	ldr	r3, [r5, r3]
  5d4c88:	e5d33000 	ldrb	r3, [r3]
  5d4c8c:	e3530000 	cmp	r3, #0	; 0x0
  5d4c90:	0a00003f 	beq	5d4d94 <_ZN7DayTime10UpdateInfoEv+0x1374>
  5d4c94:	e59dc030 	ldr	ip, [sp, #48]
  5d4c98:	e35c0000 	cmp	ip, #0	; 0x0
  5d4c9c:	0a00003c 	beq	5d4d94 <_ZN7DayTime10UpdateInfoEv+0x1374>
  5d4ca0:	e5dc6008 	ldrb	r6, [ip, #8]
  5d4ca4:	e1c401d0 	ldrd	r0, [r4, #16]
  5d4ca8:	e3560000 	cmp	r6, #0	; 0x0
  5d4cac:	0a00010d 	beq	5d50e8 <_ZN7DayTime10UpdateInfoEv+0x16c8>
  5d4cb0:	eef77a00 	fconsts	s15, #112
  5d4cb4:	e51f60e0 	ldr	r6, [pc, #-224]	; 5d4bdc <_ZN7DayTime10UpdateInfoEv+0x11bc>
  5d4cb8:	e7953006 	ldr	r3, [r5, r6]
  5d4cbc:	edc37a00 	fsts	s15, [r3]
  5d4cc0:	e5947008 	ldr	r7, [r4, #8]
  5d4cc4:	e3570003 	cmp	r7, #3	; 0x3
  5d4cc8:	13a07000 	movne	r7, #0	; 0x0
  5d4ccc:	03a07001 	moveq	r7, #1	; 0x1
  5d4cd0:	ebfa8f17 	bl	478934 <_ZN21CStreamTextureManager3GetEv>
  5d4cd4:	e7956006 	ldr	r6, [r5, r6]
  5d4cd8:	e1a01007 	mov	r1, r7
  5d4cdc:	e28d7f65 	add	r7, sp, #404	; 0x194
  5d4ce0:	e5962004 	ldr	r2, [r6, #4]
  5d4ce4:	ebfa9556 	bl	47a244 <_ZN21CStreamTextureManager13SetLightmapIdEif>
  5d4ce8:	e59d002c 	ldr	r0, [sp, #44]
  5d4cec:	e7953000 	ldr	r3, [r5, r0]
  5d4cf0:	ed939a02 	flds	s18, [r3, #8]
  5d4cf4:	edd3aa00 	flds	s21, [r3]
  5d4cf8:	ed93ba01 	flds	s22, [r3, #4]
  5d4cfc:	ebf6f231 	bl	3915c8 <_Z14GetVideoDriverv>
  5d4d00:	e59080d0 	ldr	r8, [r0, #208]
  5d4d04:	ebf6f22f 	bl	3915c8 <_Z14GetVideoDriverv>
  5d4d08:	e51f1130 	ldr	r1, [pc, #-304]	; 5d4be0 <_ZN7DayTime10UpdateInfoEv+0x11c0>
  5d4d0c:	e08f1001 	add	r1, pc, r1
  5d4d10:	e59000d0 	ldr	r0, [r0, #208]
  5d4d14:	eb01891e 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  5d4d18:	edd67a00 	flds	s15, [r6]
  5d4d1c:	ee696a27 	fmuls	s13, s18, s15
  5d4d20:	e3a02000 	mov	r2, #0	; 0x0
  5d4d24:	e1a03007 	mov	r3, r7
  5d4d28:	ee2a7aa7 	fmuls	s14, s21, s15
  5d4d2c:	edcd6a67 	fsts	s13, [sp, #412]
  5d4d30:	ee6b7a27 	fmuls	s15, s22, s15
  5d4d34:	ed8d7a65 	fsts	s14, [sp, #404]
  5d4d38:	e1a01000 	mov	r1, r0
  5d4d3c:	e1a00008 	mov	r0, r8
  5d4d40:	edcd7a66 	fsts	s15, [sp, #408]
  5d4d44:	eb019ab8 	bl	63b82c <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterINS_4core8vector3dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  5d4d48:	ebf6f21e 	bl	3915c8 <_Z14GetVideoDriverv>
  5d4d4c:	e59080d0 	ldr	r8, [r0, #208]
  5d4d50:	ebf6f21c 	bl	3915c8 <_Z14GetVideoDriverv>
  5d4d54:	e51f1178 	ldr	r1, [pc, #-376]	; 5d4be4 <_ZN7DayTime10UpdateInfoEv+0x11c4>
  5d4d58:	e08f1001 	add	r1, pc, r1
  5d4d5c:	e59000d0 	ldr	r0, [r0, #208]
  5d4d60:	eb01890b 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  5d4d64:	edd67a01 	flds	s15, [r6, #4]
  5d4d68:	ee696a27 	fmuls	s13, s18, s15
  5d4d6c:	e1a03007 	mov	r3, r7
  5d4d70:	e3a02000 	mov	r2, #0	; 0x0
  5d4d74:	ee2a7aa7 	fmuls	s14, s21, s15
  5d4d78:	edcd6a67 	fsts	s13, [sp, #412]
  5d4d7c:	ee6b7a27 	fmuls	s15, s22, s15
  5d4d80:	ed8d7a65 	fsts	s14, [sp, #404]
  5d4d84:	e1a01000 	mov	r1, r0
  5d4d88:	e1a00008 	mov	r0, r8
  5d4d8c:	edcd7a66 	fsts	s15, [sp, #408]
  5d4d90:	eb019aa5 	bl	63b82c <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterINS_4core8vector3dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  5d4d94:	ebf6f20b 	bl	3915c8 <_Z14GetVideoDriverv>
  5d4d98:	e59060d0 	ldr	r6, [r0, #208]
  5d4d9c:	ebf6f209 	bl	3915c8 <_Z14GetVideoDriverv>
  5d4da0:	e51f11c0 	ldr	r1, [pc, #-448]	; 5d4be8 <_ZN7DayTime10UpdateInfoEv+0x11c8>
  5d4da4:	e08f1001 	add	r1, pc, r1
  5d4da8:	e59000d0 	ldr	r0, [r0, #208]
  5d4dac:	eb0188f8 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  5d4db0:	e59d202c 	ldr	r2, [sp, #44]
  5d4db4:	e7953002 	ldr	r3, [r5, r2]
  5d4db8:	e3a02000 	mov	r2, #0	; 0x0
  5d4dbc:	e283300c 	add	r3, r3, #12	; 0xc
  5d4dc0:	e1a01000 	mov	r1, r0
  5d4dc4:	e1a00006 	mov	r0, r6
  5d4dc8:	eb019a66 	bl	63b768 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  5d4dcc:	e51f31e8 	ldr	r3, [pc, #-488]	; 5d4bec <_ZN7DayTime10UpdateInfoEv+0x11cc>
  5d4dd0:	e7953003 	ldr	r3, [r5, r3]
  5d4dd4:	e5d33000 	ldrb	r3, [r3]
  5d4dd8:	e3530000 	cmp	r3, #0	; 0x0
  5d4ddc:	0a00003d 	beq	5d4ed8 <_ZN7DayTime10UpdateInfoEv+0x14b8>
  5d4de0:	e59d3038 	ldr	r3, [sp, #56]
  5d4de4:	e3530000 	cmp	r3, #0	; 0x0
  5d4de8:	0a00003a 	beq	5d4ed8 <_ZN7DayTime10UpdateInfoEv+0x14b8>
  5d4dec:	ee687a08 	fmuls	s15, s16, s16
  5d4df0:	ed1f9a82 	flds	s18, [pc, #-520]
  5d4df4:	ee487aa8 	fmacs	s15, s17, s17
  5d4df8:	ee777a89 	fadds	s15, s15, s18
  5d4dfc:	eef47a49 	fcmps	s15, s18
  5d4e00:	eef1fa10 	fmstat
  5d4e04:	1a0000ac 	bne	5d50bc <_ZN7DayTime10UpdateInfoEv+0x169c>
  5d4e08:	ee697aa9 	fmuls	s15, s19, s19
  5d4e0c:	ed1f7a89 	flds	s14, [pc, #-548]
  5d4e10:	ee4a7a0a 	fmacs	s15, s20, s20
  5d4e14:	ee777a87 	fadds	s15, s15, s14
  5d4e18:	eef47a47 	fcmps	s15, s14
  5d4e1c:	eef1fa10 	fmstat
  5d4e20:	1a00009a 	bne	5d5090 <_ZN7DayTime10UpdateInfoEv+0x1670>
  5d4e24:	ee687a29 	fmuls	s15, s16, s19
  5d4e28:	ee487a8a 	fmacs	s15, s17, s20
  5d4e2c:	ee477a09 	fmacs	s15, s14, s18
  5d4e30:	eeb77a00 	fconsts	s14, #112
  5d4e34:	eef47ac7 	fcmpes	s15, s14
  5d4e38:	eef1fa10 	fmstat
  5d4e3c:	cef07a47 	fcpysgt	s15, s14
  5d4e40:	ca000003 	bgt	5d4e54 <_ZN7DayTime10UpdateInfoEv+0x1434>
  5d4e44:	eebf7a00 	fconsts	s14, #240
  5d4e48:	eef47a47 	fcmps	s15, s14
  5d4e4c:	eef1fa10 	fmstat
  5d4e50:	4ef07a47 	fcpysmi	s15, s14
  5d4e54:	eeb75ae7 	fcvtds	d5, s15
  5d4e58:	ec510b15 	vmov	r0, r1, d5
  5d4e5c:	ebf6703c 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  5d4e60:	ed9f6bf0 	vldr	d6, [pc, #960]	; 5d5228 <_ZN7DayTime10UpdateInfoEv+0x1808>
  5d4e64:	edd47a22 	flds	s15, [r4, #136]
  5d4e68:	eeb77a00 	fconsts	s14, #112
  5d4e6c:	ec410b15 	vmov	d5, r0, r1
  5d4e70:	ee256b06 	fmuld	d6, d5, d6
  5d4e74:	eeb76bc6 	fcvtsd	s12, d6
  5d4e78:	eddf6aec 	flds	s13, [pc, #944]
  5d4e7c:	eec66a26 	fdivs	s13, s12, s13
  5d4e80:	ee667aa7 	fmuls	s15, s13, s15
  5d4e84:	eef47ac7 	fcmpes	s15, s14
  5d4e88:	eef1fa10 	fmstat
  5d4e8c:	cef07a47 	fcpysgt	s15, s14
  5d4e90:	ca000003 	bgt	5d4ea4 <_ZN7DayTime10UpdateInfoEv+0x1484>
  5d4e94:	eef57a40 	fcmpzs	s15
  5d4e98:	ed9f7ae5 	flds	s14, [pc, #916]
  5d4e9c:	eef1fa10 	fmstat
  5d4ea0:	4ef07a47 	fcpysmi	s15, s14
  5d4ea4:	ee172a90 	fmrs	r2, s15
  5d4ea8:	e594308c 	ldr	r3, [r4, #140]
  5d4eac:	e59d1044 	ldr	r1, [sp, #68]
  5d4eb0:	edd47a25 	flds	s15, [r4, #148]
  5d4eb4:	e59d0038 	ldr	r0, [sp, #56]
  5d4eb8:	edcd7a01 	fsts	s15, [sp, #4]
  5d4ebc:	edd47a24 	flds	s15, [r4, #144]
  5d4ec0:	edcd7a00 	fsts	s15, [sp]
  5d4ec4:	ebfa7d91 	bl	474510 <_ZN21CustomSkyBoxSceneNode11setSkyColorER12SkyBoxColorsffff>
  5d4ec8:	e59d2044 	ldr	r2, [sp, #68]
  5d4ecc:	e59d0038 	ldr	r0, [sp, #56]
  5d4ed0:	e2821024 	add	r1, r2, #36	; 0x24
  5d4ed4:	ebfa7b9d 	bl	473d50 <_ZN21CustomSkyBoxSceneNode12setCityColorEPN6glitch5video6SColorE>
  5d4ed8:	e28ddf8d 	add	sp, sp, #564	; 0x234
  5d4edc:	ecbd8b0a 	vldmia	sp!, {d8-d12}
  5d4ee0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5d4ee4:	e1580000 	cmp	r8, r0
  5d4ee8:	9afffd18 	bls	5d4350 <_ZN7DayTime10UpdateInfoEv+0x930>
  5d4eec:	e0580000 	subs	r0, r8, r0
  5d4ef0:	e0c91001 	sbc	r1, r9, r1
  5d4ef4:	ebf6b65a 	bl	382864 <__aeabi_l2f>
  5d4ef8:	edd47a21 	flds	s15, [r4, #132]
  5d4efc:	eef87ae7 	fsitos	s15, s15
  5d4f00:	ee050a90 	fmsr	s11, r0
  5d4f04:	eec57aa7 	fdivs	s15, s11, s15
  5d4f08:	eafffd11 	b	5d4354 <_ZN7DayTime10UpdateInfoEv+0x934>
  5d4f0c:	e5948180 	ldr	r8, [r4, #384]
  5d4f10:	e3580000 	cmp	r8, #0	; 0x0
  5d4f14:	0a000589 	beq	5d6540 <_ZN7DayTime10UpdateInfoEv+0x2b20>
  5d4f18:	e5983108 	ldr	r3, [r8, #264]
  5d4f1c:	e3530000 	cmp	r3, #0	; 0x0
  5d4f20:	0a000607 	beq	5d6744 <_ZN7DayTime10UpdateInfoEv+0x2d24>
  5d4f24:	e2830004 	add	r0, r3, #4	; 0x4
  5d4f28:	e5933004 	ldr	r3, [r3, #4]
  5d4f2c:	e1a0e00f 	mov	lr, pc
  5d4f30:	e593f0a4 	ldr	pc, [r3, #164]
  5d4f34:	e1a08000 	mov	r8, r0
  5d4f38:	ebfcb199 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5d4f3c:	ebfcbc1d 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  5d4f40:	e1a01000 	mov	r1, r0
  5d4f44:	e28d0e1d 	add	r0, sp, #464	; 0x1d0
  5d4f48:	eb030e64 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  5d4f4c:	eddd7a74 	flds	s15, [sp, #464]
  5d4f50:	edd8aa02 	flds	s21, [r8, #8]
  5d4f54:	ed98aa00 	flds	s20, [r8]
  5d4f58:	edd89a01 	flds	s19, [r8, #4]
  5d4f5c:	ee3aaa67 	fsubs	s20, s20, s15
  5d4f60:	eddd7a76 	flds	s15, [sp, #472]
  5d4f64:	ee7aaae7 	fsubs	s21, s21, s15
  5d4f68:	eddd7a75 	flds	s15, [sp, #468]
  5d4f6c:	ee799ae7 	fsubs	s19, s19, s15
  5d4f70:	eafffd4e 	b	5d44b0 <_ZN7DayTime10UpdateInfoEv+0xa90>
  5d4f74:	e1520008 	cmp	r2, r8
  5d4f78:	9afffcef 	bls	5d433c <_ZN7DayTime10UpdateInfoEv+0x91c>
  5d4f7c:	e5940074 	ldr	r0, [r4, #116]
  5d4f80:	e0582000 	subs	r2, r8, r0
  5d4f84:	e0c93fc0 	sbc	r3, r9, r0, asr #31
  5d4f88:	e1a00002 	mov	r0, r2
  5d4f8c:	e1a01003 	mov	r1, r3
  5d4f90:	ebf6b633 	bl	382864 <__aeabi_l2f>
  5d4f94:	edd47a1f 	flds	s15, [r4, #124]
  5d4f98:	eef87ae7 	fsitos	s15, s15
  5d4f9c:	eeb77a00 	fconsts	s14, #112
  5d4fa0:	ee050a10 	fmsr	s10, r0
  5d4fa4:	eec57a27 	fdivs	s15, s10, s15
  5d4fa8:	ee777a67 	fsubs	s15, s14, s15
  5d4fac:	edcd7a86 	fsts	s15, [sp, #536]
  5d4fb0:	eafffce1 	b	5d433c <_ZN7DayTime10UpdateInfoEv+0x91c>
  5d4fb4:	edd47a1a 	flds	s15, [r4, #104]
  5d4fb8:	eef87ae7 	fsitos	s15, s15
  5d4fbc:	eef57ac0 	fcmpezs	s15
  5d4fc0:	eef1fa10 	fmstat
  5d4fc4:	ca0001c5 	bgt	5d56e0 <_ZN7DayTime10UpdateInfoEv+0x1cc0>
  5d4fc8:	ebf6f17e 	bl	3915c8 <_Z14GetVideoDriverv>
  5d4fcc:	e59060d0 	ldr	r6, [r0, #208]
  5d4fd0:	ebf6f17c 	bl	3915c8 <_Z14GetVideoDriverv>
  5d4fd4:	e59f126c 	ldr	r1, [pc, #620]	; 5d5248 <_ZN7DayTime10UpdateInfoEv+0x1828>
  5d4fd8:	e08f1001 	add	r1, pc, r1
  5d4fdc:	e59000d0 	ldr	r0, [r0, #208]
  5d4fe0:	eb01886b 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  5d4fe4:	e3a02000 	mov	r2, #0	; 0x0
  5d4fe8:	e28d3f55 	add	r3, sp, #340	; 0x154
  5d4fec:	eddf7a90 	flds	s15, [pc, #576]
  5d4ff0:	edcd7a58 	fsts	s15, [sp, #352]
  5d4ff4:	edcd7a55 	fsts	s15, [sp, #340]
  5d4ff8:	edcd7a56 	fsts	s15, [sp, #344]
  5d4ffc:	edcd7a57 	fsts	s15, [sp, #348]
  5d5000:	e1a01000 	mov	r1, r0
  5d5004:	e1a00006 	mov	r0, r6
  5d5008:	eb019a24 	bl	63b8a0 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterINS_4core8vector4dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  5d500c:	eaffff1b 	b	5d4c80 <_ZN7DayTime10UpdateInfoEv+0x1260>
  5d5010:	eeb17ae7 	fsqrts	s14, s15
  5d5014:	eeb47a47 	fcmps	s14, s14
  5d5018:	eef1fa10 	fmstat
  5d501c:	1a000186 	bne	5d563c <_ZN7DayTime10UpdateInfoEv+0x1c1c>
  5d5020:	eef77a00 	fconsts	s15, #112
  5d5024:	eec77a87 	fdivs	s15, s15, s14
  5d5028:	ee299a27 	fmuls	s18, s18, s15
  5d502c:	ee688aa7 	fmuls	s17, s17, s15
  5d5030:	ee288a27 	fmuls	s16, s16, s15
  5d5034:	eafffd00 	b	5d443c <_ZN7DayTime10UpdateInfoEv+0xa1c>
  5d5038:	e59f320c 	ldr	r3, [pc, #524]	; 5d524c <_ZN7DayTime10UpdateInfoEv+0x182c>
  5d503c:	e28d2f83 	add	r2, sp, #524	; 0x20c
  5d5040:	e58d6058 	str	r6, [sp, #88]
  5d5044:	e58d204c 	str	r2, [sp, #76]
  5d5048:	e58d302c 	str	r3, [sp, #44]
  5d504c:	e5943180 	ldr	r3, [r4, #384]
  5d5050:	e3530000 	cmp	r3, #0	; 0x0
  5d5054:	1afffc5e 	bne	5d41d4 <_ZN7DayTime10UpdateInfoEv+0x7b4>
  5d5058:	e59f01f0 	ldr	r0, [pc, #496]	; 5d5250 <_ZN7DayTime10UpdateInfoEv+0x1830>
  5d505c:	e3a010a6 	mov	r1, #166	; 0xa6
  5d5060:	e59f21ec 	ldr	r2, [pc, #492]	; 5d5254 <_ZN7DayTime10UpdateInfoEv+0x1834>
  5d5064:	e59f31ec 	ldr	r3, [pc, #492]	; 5d5258 <_ZN7DayTime10UpdateInfoEv+0x1838>
  5d5068:	e08f0000 	add	r0, pc, r0
  5d506c:	e08f2002 	add	r2, pc, r2
  5d5070:	e08f3003 	add	r3, pc, r3
  5d5074:	ebf670c1 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d5078:	e5943180 	ldr	r3, [r4, #384]
  5d507c:	eafffc54 	b	5d41d4 <_ZN7DayTime10UpdateInfoEv+0x7b4>
  5d5080:	e1a00004 	mov	r0, r4
  5d5084:	eb00096a 	bl	5d7634 <_ZN7DayTime11stateChangeEv>
  5d5088:	e5941008 	ldr	r1, [r4, #8]
  5d508c:	eafffaad 	b	5d3b48 <_ZN7DayTime10UpdateInfoEv+0x128>
  5d5090:	eeb17ae7 	fsqrts	s14, s15
  5d5094:	eeb47a47 	fcmps	s14, s14
  5d5098:	eef1fa10 	fmstat
  5d509c:	1a0002a3 	bne	5d5b30 <_ZN7DayTime10UpdateInfoEv+0x2110>
  5d50a0:	eef77a00 	fconsts	s15, #112
  5d50a4:	eec77a87 	fdivs	s15, s15, s14
  5d50a8:	ed9f7a61 	flds	s14, [pc, #388]
  5d50ac:	ee2aaa27 	fmuls	s20, s20, s15
  5d50b0:	ee277a87 	fmuls	s14, s15, s14
  5d50b4:	ee679aa9 	fmuls	s19, s15, s19
  5d50b8:	eaffff59 	b	5d4e24 <_ZN7DayTime10UpdateInfoEv+0x1404>
  5d50bc:	eeb17ae7 	fsqrts	s14, s15
  5d50c0:	eeb47a47 	fcmps	s14, s14
  5d50c4:	eef1fa10 	fmstat
  5d50c8:	1a00028e 	bne	5d5b08 <_ZN7DayTime10UpdateInfoEv+0x20e8>
  5d50cc:	eef77a00 	fconsts	s15, #112
  5d50d0:	eec77a87 	fdivs	s15, s15, s14
  5d50d4:	ed9f7a56 	flds	s14, [pc, #344]
  5d50d8:	ee688aa7 	fmuls	s17, s17, s15
  5d50dc:	ee279a87 	fmuls	s18, s15, s14
  5d50e0:	ee288a27 	fmuls	s16, s16, s15
  5d50e4:	eaffff47 	b	5d4e08 <_ZN7DayTime10UpdateInfoEv+0x13e8>
  5d50e8:	e3052c00 	movw	r2, #23552	; 0x5c00
  5d50ec:	e3a03000 	mov	r3, #0	; 0x0
  5d50f0:	e3402526 	movt	r2, #1318	; 0x526
  5d50f4:	ebf6b74d 	bl	382e30 <__aeabi_ldivmod>
  5d50f8:	edd47a15 	flds	s15, [r4, #84]
  5d50fc:	ed9f7a4d 	flds	s14, [pc, #308]
  5d5100:	ee676a87 	fmuls	s13, s15, s14
  5d5104:	ee052a10 	fmsr	s10, r2
  5d5108:	eeb89ac5 	fsitos	s18, s10
  5d510c:	eeb49ae6 	fcmpes	s18, s13
  5d5110:	eef1fa10 	fmstat
  5d5114:	d1a00006 	movle	r0, r6
  5d5118:	ca00028e 	bgt	5d5b58 <_ZN7DayTime10UpdateInfoEv+0x2138>
  5d511c:	e5d430c0 	ldrb	r3, [r4, #192]
  5d5120:	e1530000 	cmp	r3, r0
  5d5124:	0a000002 	beq	5d5134 <_ZN7DayTime10UpdateInfoEv+0x1714>
  5d5128:	e5c400c0 	strb	r0, [r4, #192]
  5d512c:	eb015703 	bl	62ad40 <_ZN7Vehicle15changeEnvMapTexEb>
  5d5130:	edd47a15 	flds	s15, [r4, #84]
  5d5134:	ed9f7a3f 	flds	s14, [pc, #252]
  5d5138:	ee676a87 	fmuls	s13, s15, s14
  5d513c:	eeb49ae6 	fcmpes	s18, s13
  5d5140:	eef1fa10 	fmstat
  5d5144:	4a000383 	bmi	5d5f58 <_ZN7DayTime10UpdateInfoEv+0x2538>
  5d5148:	ed946a18 	flds	s12, [r4, #96]
  5d514c:	ee665a07 	fmuls	s11, s12, s14
  5d5150:	edd44a14 	flds	s9, [r4, #80]
  5d5154:	ed9f5a38 	flds	s10, [pc, #224]
  5d5158:	ee64aa85 	fmuls	s21, s9, s10
  5d515c:	eeb49ae5 	fcmpes	s18, s11
  5d5160:	eefdaaea 	ftosizs	s21, s21
  5d5164:	eef1fa10 	fmstat
  5d5168:	aa000562 	bge	5d66f8 <_ZN7DayTime10UpdateInfoEv+0x2cd8>
  5d516c:	ed946a17 	flds	s12, [r4, #92]
  5d5170:	ee665a07 	fmuls	s11, s12, s14
  5d5174:	eeb49ae5 	fcmpes	s18, s11
  5d5178:	eef1fa10 	fmstat
  5d517c:	aa00061e 	bge	5d69fc <_ZN7DayTime10UpdateInfoEv+0x2fdc>
  5d5180:	ed946a16 	flds	s12, [r4, #88]
  5d5184:	ee267a07 	fmuls	s14, s12, s14
  5d5188:	eeb49ac7 	fcmpes	s18, s14
  5d518c:	eef1fa10 	fmstat
  5d5190:	aa000627 	bge	5d6a34 <_ZN7DayTime10UpdateInfoEv+0x3014>
  5d5194:	eeb49ae6 	fcmpes	s18, s13
  5d5198:	eef1fa10 	fmstat
  5d519c:	aa000538 	bge	5d6684 <_ZN7DayTime10UpdateInfoEv+0x2c64>
  5d51a0:	e3a07000 	mov	r7, #0	; 0x0
  5d51a4:	eef8aaea 	fsitos	s21, s21
  5d51a8:	e59f60ac 	ldr	r6, [pc, #172]	; 5d525c <_ZN7DayTime10UpdateInfoEv+0x183c>
  5d51ac:	ed9f7a21 	flds	s14, [pc, #132]
  5d51b0:	e7953006 	ldr	r3, [r5, r6]
  5d51b4:	eef4aacc 	fcmpes	s21, s24
  5d51b8:	eef1fa10 	fmstat
  5d51bc:	5ecc7a2a 	fdivspl	s15, s24, s21
  5d51c0:	4ef77a00 	fconstsmi	s15, #112
  5d51c4:	eef76a00 	fconsts	s13, #112
  5d51c8:	edc37a00 	fsts	s15, [r3]
  5d51cc:	ee366ae7 	fsubs	s12, s13, s15
  5d51d0:	ed836a01 	fsts	s12, [r3, #4]
  5d51d4:	ed946a18 	flds	s12, [r4, #96]
  5d51d8:	ee266a07 	fmuls	s12, s12, s14
  5d51dc:	eeb49ac6 	fcmpes	s18, s12
  5d51e0:	eef1fa10 	fmstat
  5d51e4:	ba000485 	blt	5d6400 <_ZN7DayTime10UpdateInfoEv+0x29e0>
  5d51e8:	ed9f7a14 	flds	s14, [pc, #80]
  5d51ec:	eddf6a14 	flds	s13, [pc, #80]
  5d51f0:	ee077aa6 	fmacs	s14, s15, s13
  5d51f4:	ed847a01 	fsts	s14, [r4, #4]
  5d51f8:	eafffeb4 	b	5d4cd0 <_ZN7DayTime10UpdateInfoEv+0x12b0>
  5d51fc:	eeb17ae7 	fsqrts	s14, s15
  5d5200:	eeb47a47 	fcmps	s14, s14
  5d5204:	eef1fa10 	fmstat
  5d5208:	1a00025c 	bne	5d5b80 <_ZN7DayTime10UpdateInfoEv+0x2160>
  5d520c:	eef77a00 	fconsts	s15, #112
  5d5210:	eec77a87 	fdivs	s15, s15, s14
  5d5214:	ee6aaaa7 	fmuls	s21, s21, s15
  5d5218:	ee2aaa27 	fmuls	s20, s20, s15
  5d521c:	ee699aa7 	fmuls	s19, s19, s15
  5d5220:	eafffce3 	b	5d45b4 <_ZN7DayTime10UpdateInfoEv+0xb94>
  5d5224:	e320f000 	nop	{0}
  5d5228:	00000000 	.word	0x00000000
  5d522c:	404ca5dc 	.word	0x404ca5dc
  5d5230:	43340000 	.word	0x43340000
  5d5234:	00000000 	.word	0x00000000
  5d5238:	4a5bba00 	.word	0x4a5bba00
  5d523c:	476a6000 	.word	0x476a6000
  5d5240:	3e4ccccd 	.word	0x3e4ccccd
  5d5244:	3f4ccccd 	.word	0x3f4ccccd
  5d5248:	0077d9f0 	.word	0x0077d9f0
  5d524c:	00001af0 	.word	0x00001af0
  5d5250:	00754d2c 	.word	0x00754d2c
  5d5254:	0077d424 	.word	0x0077d424
  5d5258:	00754d60 	.word	0x00754d60
  5d525c:	00003928 	.word	0x00003928
  5d5260:	3b808081 	.word	0x3b808081
  5d5264:	e3560000 	cmp	r6, #0	; 0x0
  5d5268:	0a0004e9 	beq	5d6614 <_ZN7DayTime10UpdateInfoEv+0x2bf4>
  5d526c:	e5943114 	ldr	r3, [r4, #276]
  5d5270:	ed5f7a06 	flds	s15, [pc, #-24]
  5d5274:	e7e71453 	ubfx	r1, r3, #8, #8
  5d5278:	e7e72853 	ubfx	r2, r3, #16, #8
  5d527c:	e1a0ac23 	lsr	sl, r3, #24
  5d5280:	ee061a10 	fmsr	s12, r1
  5d5284:	e6ef3073 	uxtb	r3, r3
  5d5288:	ee062a90 	fmsr	s13, r2
  5d528c:	ee053a90 	fmsr	s11, r3
  5d5290:	ee07aa10 	fmsr	s14, sl
  5d5294:	eeb86ac6 	fsitos	s12, s12
  5d5298:	eef85ae5 	fsitos	s11, s11
  5d529c:	eef86ae6 	fsitos	s13, s13
  5d52a0:	eeb87ac7 	fsitos	s14, s14
  5d52a4:	ee655aa7 	fmuls	s11, s11, s15
  5d52a8:	ee266a27 	fmuls	s12, s12, s15
  5d52ac:	edc65a05 	fsts	s11, [r6, #20]
  5d52b0:	ee666aa7 	fmuls	s13, s13, s15
  5d52b4:	ed866a06 	fsts	s12, [r6, #24]
  5d52b8:	ee277a27 	fmuls	s14, s14, s15
  5d52bc:	edc66a07 	fsts	s13, [r6, #28]
  5d52c0:	ed867a08 	fsts	s14, [r6, #32]
  5d52c4:	e5943118 	ldr	r3, [r4, #280]
  5d52c8:	e7e7c453 	ubfx	ip, r3, #8, #8
  5d52cc:	e7e7e853 	ubfx	lr, r3, #16, #8
  5d52d0:	e1a00c23 	lsr	r0, r3, #24
  5d52d4:	ee07ca10 	fmsr	s14, ip
  5d52d8:	ee050a90 	fmsr	s11, r0
  5d52dc:	ee06ea90 	fmsr	s13, lr
  5d52e0:	e6ef3073 	uxtb	r3, r3
  5d52e4:	eeb87ac7 	fsitos	s14, s14
  5d52e8:	ee063a10 	fmsr	s12, r3
  5d52ec:	eef86ae6 	fsitos	s13, s13
  5d52f0:	eeb86ac6 	fsitos	s12, s12
  5d52f4:	eef85ae5 	fsitos	s11, s11
  5d52f8:	ee266a27 	fmuls	s12, s12, s15
  5d52fc:	ee655aa7 	fmuls	s11, s11, s15
  5d5300:	ed866a01 	fsts	s12, [r6, #4]
  5d5304:	ee277a27 	fmuls	s14, s14, s15
  5d5308:	edc65a04 	fsts	s11, [r6, #16]
  5d530c:	ee667aa7 	fmuls	s15, s13, s15
  5d5310:	ed867a02 	fsts	s14, [r6, #8]
  5d5314:	edc67a03 	fsts	s15, [r6, #12]
  5d5318:	e5940100 	ldr	r0, [r4, #256]
  5d531c:	e3500000 	cmp	r0, #0	; 0x0
  5d5320:	0a0004c4 	beq	5d6638 <_ZN7DayTime10UpdateInfoEv+0x2c18>
  5d5324:	e2841f49 	add	r1, r4, #292	; 0x124
  5d5328:	eb0309d5 	bl	697a84 <_ZN6glitch5scene10ISceneNode25setAbsoluteTransformationERKNS_4core8CMatrix4IfEE>
  5d532c:	eaffface 	b	5d3e6c <_ZN7DayTime10UpdateInfoEv+0x44c>
  5d5330:	e5946100 	ldr	r6, [r4, #256]
  5d5334:	e3560000 	cmp	r6, #0	; 0x0
  5d5338:	0a00048d 	beq	5d6574 <_ZN7DayTime10UpdateInfoEv+0x2b54>
  5d533c:	e596310c 	ldr	r3, [r6, #268]
  5d5340:	e3530000 	cmp	r3, #0	; 0x0
  5d5344:	0a000494 	beq	5d659c <_ZN7DayTime10UpdateInfoEv+0x2b7c>
  5d5348:	edd37a01 	flds	s15, [r3, #4]
  5d534c:	ed936a02 	flds	s12, [r3, #8]
  5d5350:	ee366a27 	fadds	s12, s12, s15
  5d5354:	edd37a03 	flds	s15, [r3, #12]
  5d5358:	ee366a27 	fadds	s12, s12, s15
  5d535c:	ed9f7be1 	vldr	d7, [pc, #900]	; 5d56e8 <_ZN7DayTime10UpdateInfoEv+0x1cc8>
  5d5360:	eeb76ac6 	fcvtds	d6, s12
  5d5364:	ee267b07 	fmuld	d7, d6, d7
  5d5368:	eef77bc7 	fcvtsd	s15, d7
  5d536c:	edcd7a7f 	fsts	s15, [sp, #508]
  5d5370:	edcd7a7d 	fsts	s15, [sp, #500]
  5d5374:	edcd7a7e 	fsts	s15, [sp, #504]
  5d5378:	ebf6f092 	bl	3915c8 <_Z14GetVideoDriverv>
  5d537c:	e59060d0 	ldr	r6, [r0, #208]
  5d5380:	ebf6f090 	bl	3915c8 <_Z14GetVideoDriverv>
  5d5384:	e59f1364 	ldr	r1, [pc, #868]	; 5d56f0 <_ZN7DayTime10UpdateInfoEv+0x1cd0>
  5d5388:	e08f1001 	add	r1, pc, r1
  5d538c:	e59000d0 	ldr	r0, [r0, #208]
  5d5390:	eb01877f 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  5d5394:	e3a02000 	mov	r2, #0	; 0x0
  5d5398:	e28d3f7d 	add	r3, sp, #500	; 0x1f4
  5d539c:	e1a01000 	mov	r1, r0
  5d53a0:	e1a00006 	mov	r0, r6
  5d53a4:	eb019920 	bl	63b82c <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterINS_4core8vector3dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  5d53a8:	e5946100 	ldr	r6, [r4, #256]
  5d53ac:	e3560000 	cmp	r6, #0	; 0x0
  5d53b0:	0a000483 	beq	5d65c4 <_ZN7DayTime10UpdateInfoEv+0x2ba4>
  5d53b4:	e596310c 	ldr	r3, [r6, #268]
  5d53b8:	e3530000 	cmp	r3, #0	; 0x0
  5d53bc:	0a00048a 	beq	5d65ec <_ZN7DayTime10UpdateInfoEv+0x2bcc>
  5d53c0:	edd36a0c 	flds	s13, [r3, #48]
  5d53c4:	ed936a0a 	flds	s12, [r3, #40]
  5d53c8:	ed937a0b 	flds	s14, [r3, #44]
  5d53cc:	e59f3320 	ldr	r3, [pc, #800]	; 5d56f4 <_ZN7DayTime10UpdateInfoEv+0x1cd4>
  5d53d0:	e7953003 	ldr	r3, [r5, r3]
  5d53d4:	edd37a00 	flds	s15, [r3]
  5d53d8:	ee276a86 	fmuls	s12, s15, s12
  5d53dc:	ee277a87 	fmuls	s14, s15, s14
  5d53e0:	ed8d6a19 	fsts	s12, [sp, #100]
  5d53e4:	ee677aa6 	fmuls	s15, s15, s13
  5d53e8:	ed8d7a1a 	fsts	s14, [sp, #104]
  5d53ec:	edcd7a1b 	fsts	s15, [sp, #108]
  5d53f0:	ebf6f074 	bl	3915c8 <_Z14GetVideoDriverv>
  5d53f4:	e59060d0 	ldr	r6, [r0, #208]
  5d53f8:	ebf6f072 	bl	3915c8 <_Z14GetVideoDriverv>
  5d53fc:	e59f12f4 	ldr	r1, [pc, #756]	; 5d56f8 <_ZN7DayTime10UpdateInfoEv+0x1cd8>
  5d5400:	e08f1001 	add	r1, pc, r1
  5d5404:	e59000d0 	ldr	r0, [r0, #208]
  5d5408:	eb018761 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  5d540c:	e3a02000 	mov	r2, #0	; 0x0
  5d5410:	e28d3064 	add	r3, sp, #100	; 0x64
  5d5414:	e1a01000 	mov	r1, r0
  5d5418:	e1a00006 	mov	r0, r6
  5d541c:	eb019902 	bl	63b82c <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterINS_4core8vector3dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  5d5420:	eafffb36 	b	5d4100 <_ZN7DayTime10UpdateInfoEv+0x6e0>
  5d5424:	eef77a00 	fconsts	s15, #112
  5d5428:	e3570000 	cmp	r7, #0	; 0x0
  5d542c:	ee778ae8 	fsubs	s17, s15, s17
  5d5430:	0a00048a 	beq	5d6660 <_ZN7DayTime10UpdateInfoEv+0x2c40>
  5d5434:	e5d4b10b 	ldrb	fp, [r4, #267]
  5d5438:	ee07ba90 	fmsr	s15, fp
  5d543c:	eef87a67 	fuitos	s15, s15
  5d5440:	e5d4c108 	ldrb	ip, [r4, #264]
  5d5444:	e5d4e109 	ldrb	lr, [r4, #265]
  5d5448:	e3a03000 	mov	r3, #0	; 0x0
  5d544c:	e5d4110a 	ldrb	r1, [r4, #266]
  5d5450:	ee687aa7 	fmuls	s15, s17, s15
  5d5454:	eefc7ae7 	ftouizs	s15, s15
  5d5458:	ee172a90 	fmrs	r2, s15
  5d545c:	ee07ca90 	fmsr	s15, ip
  5d5460:	eef87a67 	fuitos	s15, s15
  5d5464:	e35200fe 	cmp	r2, #254	; 0xfe
  5d5468:	83a020ff 	movhi	r2, #255	; 0xff
  5d546c:	96ef2072 	uxtbls	r2, r2
  5d5470:	ee687aa7 	fmuls	s15, s17, s15
  5d5474:	eefc7ae7 	ftouizs	s15, s15
  5d5478:	ee17ca90 	fmrs	ip, s15
  5d547c:	ee07ea90 	fmsr	s15, lr
  5d5480:	eef87a67 	fuitos	s15, s15
  5d5484:	e35c00fe 	cmp	ip, #254	; 0xfe
  5d5488:	83a0c0ff 	movhi	ip, #255	; 0xff
  5d548c:	96efc07c 	uxtbls	ip, ip
  5d5490:	e7c7301c 	bfi	r3, ip, #0, #8
  5d5494:	ee687aa7 	fmuls	s15, s17, s15
  5d5498:	eefc7ae7 	ftouizs	s15, s15
  5d549c:	ee170a90 	fmrs	r0, s15
  5d54a0:	ee071a90 	fmsr	s15, r1
  5d54a4:	eef87a67 	fuitos	s15, s15
  5d54a8:	e35000fe 	cmp	r0, #254	; 0xfe
  5d54ac:	83a000ff 	movhi	r0, #255	; 0xff
  5d54b0:	96ef0070 	uxtbls	r0, r0
  5d54b4:	e7cf3410 	bfi	r3, r0, #8, #8
  5d54b8:	ee687aa7 	fmuls	s15, s17, s15
  5d54bc:	eefc7ae7 	ftouizs	s15, s15
  5d54c0:	ee171a90 	fmrs	r1, s15
  5d54c4:	e35100fe 	cmp	r1, #254	; 0xfe
  5d54c8:	83a010ff 	movhi	r1, #255	; 0xff
  5d54cc:	96ef1071 	uxtbls	r1, r1
  5d54d0:	e7d73811 	bfi	r3, r1, #16, #8
  5d54d4:	eddf7a8c 	flds	s15, [pc, #560]
  5d54d8:	e7df3c12 	bfi	r3, r2, #24, #8
  5d54dc:	e7e72453 	ubfx	r2, r3, #8, #8
  5d54e0:	e7e7a853 	ubfx	sl, r3, #16, #8
  5d54e4:	e1a0bc23 	lsr	fp, r3, #24
  5d54e8:	ee072a10 	fmsr	s14, r2
  5d54ec:	ee06aa90 	fmsr	s13, sl
  5d54f0:	ee05ba90 	fmsr	s11, fp
  5d54f4:	e6ef3073 	uxtb	r3, r3
  5d54f8:	eef86ae6 	fsitos	s13, s13
  5d54fc:	ee063a10 	fmsr	s12, r3
  5d5500:	e3a03000 	mov	r3, #0	; 0x0
  5d5504:	eeb87ac7 	fsitos	s14, s14
  5d5508:	eeb86ac6 	fsitos	s12, s12
  5d550c:	eef85ae5 	fsitos	s11, s11
  5d5510:	ee266a27 	fmuls	s12, s12, s15
  5d5514:	ee655aa7 	fmuls	s11, s11, s15
  5d5518:	ed876a05 	fsts	s12, [r7, #20]
  5d551c:	ee277a27 	fmuls	s14, s14, s15
  5d5520:	edc75a08 	fsts	s11, [r7, #32]
  5d5524:	ee667aa7 	fmuls	s15, s13, s15
  5d5528:	ed877a06 	fsts	s14, [r7, #24]
  5d552c:	ed9f7a77 	flds	s14, [pc, #476]
  5d5530:	edc77a07 	fsts	s15, [r7, #28]
  5d5534:	e5d4c113 	ldrb	ip, [r4, #275]
  5d5538:	ee07ca90 	fmsr	s15, ip
  5d553c:	eef87a67 	fuitos	s15, s15
  5d5540:	e5d4e110 	ldrb	lr, [r4, #272]
  5d5544:	e5d40111 	ldrb	r0, [r4, #273]
  5d5548:	e5d41112 	ldrb	r1, [r4, #274]
  5d554c:	ed877a01 	fsts	s14, [r7, #4]
  5d5550:	ed877a04 	fsts	s14, [r7, #16]
  5d5554:	ed877a03 	fsts	s14, [r7, #12]
  5d5558:	ed877a02 	fsts	s14, [r7, #8]
  5d555c:	ee687aa7 	fmuls	s15, s17, s15
  5d5560:	eefc7ae7 	ftouizs	s15, s15
  5d5564:	ee172a90 	fmrs	r2, s15
  5d5568:	ee07ea90 	fmsr	s15, lr
  5d556c:	eef87a67 	fuitos	s15, s15
  5d5570:	e35200fe 	cmp	r2, #254	; 0xfe
  5d5574:	83a020ff 	movhi	r2, #255	; 0xff
  5d5578:	96ef2072 	uxtbls	r2, r2
  5d557c:	ee687aa7 	fmuls	s15, s17, s15
  5d5580:	eefc7ae7 	ftouizs	s15, s15
  5d5584:	ee17ca90 	fmrs	ip, s15
  5d5588:	ee070a90 	fmsr	s15, r0
  5d558c:	eef87a67 	fuitos	s15, s15
  5d5590:	e35c00fe 	cmp	ip, #254	; 0xfe
  5d5594:	83a0c0ff 	movhi	ip, #255	; 0xff
  5d5598:	96efc07c 	uxtbls	ip, ip
  5d559c:	e7c7301c 	bfi	r3, ip, #0, #8
  5d55a0:	ee687aa7 	fmuls	s15, s17, s15
  5d55a4:	eefc7ae7 	ftouizs	s15, s15
  5d55a8:	ee170a90 	fmrs	r0, s15
  5d55ac:	ee071a90 	fmsr	s15, r1
  5d55b0:	eef87a67 	fuitos	s15, s15
  5d55b4:	e35000fe 	cmp	r0, #254	; 0xfe
  5d55b8:	83a000ff 	movhi	r0, #255	; 0xff
  5d55bc:	96ef0070 	uxtbls	r0, r0
  5d55c0:	e7cf3410 	bfi	r3, r0, #8, #8
  5d55c4:	ee687aa7 	fmuls	s15, s17, s15
  5d55c8:	eefc7ae7 	ftouizs	s15, s15
  5d55cc:	ee171a90 	fmrs	r1, s15
  5d55d0:	e35100fe 	cmp	r1, #254	; 0xfe
  5d55d4:	83a010ff 	movhi	r1, #255	; 0xff
  5d55d8:	96ef1071 	uxtbls	r1, r1
  5d55dc:	e7d73811 	bfi	r3, r1, #16, #8
  5d55e0:	eddf7a49 	flds	s15, [pc, #292]
  5d55e4:	e7df3c12 	bfi	r3, r2, #24, #8
  5d55e8:	e7e72453 	ubfx	r2, r3, #8, #8
  5d55ec:	e7e7a853 	ubfx	sl, r3, #16, #8
  5d55f0:	e1a0bc23 	lsr	fp, r3, #24
  5d55f4:	ee05ba10 	fmsr	s10, fp
  5d55f8:	eeb87ac5 	fsitos	s14, s10
  5d55fc:	ee052a90 	fmsr	s11, r2
  5d5600:	ee06aa90 	fmsr	s13, sl
  5d5604:	e6ef3073 	uxtb	r3, r3
  5d5608:	ee063a10 	fmsr	s12, r3
  5d560c:	ee277a27 	fmuls	s14, s14, s15
  5d5610:	eef85ae5 	fsitos	s11, s11
  5d5614:	ed877a0d 	fsts	s14, [r7, #52]
  5d5618:	eeb86ac6 	fsitos	s12, s12
  5d561c:	eef86ae6 	fsitos	s13, s13
  5d5620:	ee266a27 	fmuls	s12, s12, s15
  5d5624:	ee257aa7 	fmuls	s14, s11, s15
  5d5628:	ed876a0a 	fsts	s12, [r7, #40]
  5d562c:	ee667aa7 	fmuls	s15, s13, s15
  5d5630:	ed877a0b 	fsts	s14, [r7, #44]
  5d5634:	edc77a0c 	fsts	s15, [r7, #48]
  5d5638:	eafffaaa 	b	5d40e8 <_ZN7DayTime10UpdateInfoEv+0x6c8>
  5d563c:	ee170a90 	fmrs	r0, s15
  5d5640:	ebf66c78 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  5d5644:	eef77a00 	fconsts	s15, #112
  5d5648:	ee070a10 	fmsr	s14, r0
  5d564c:	eec77a87 	fdivs	s15, s15, s14
  5d5650:	ee299a27 	fmuls	s18, s18, s15
  5d5654:	ee688aa7 	fmuls	s17, s17, s15
  5d5658:	ee288a27 	fmuls	s16, s16, s15
  5d565c:	eafffb76 	b	5d443c <_ZN7DayTime10UpdateInfoEv+0xa1c>
  5d5660:	0a0003a9 	beq	5d650c <_ZN7DayTime10UpdateInfoEv+0x2aec>
  5d5664:	e0822003 	add	r2, r2, r3
  5d5668:	e1a03fc2 	asr	r3, r2, #31
  5d566c:	e1530009 	cmp	r3, r9
  5d5670:	ca000002 	bgt	5d5680 <_ZN7DayTime10UpdateInfoEv+0x1c60>
  5d5674:	1afffcb2 	bne	5d4944 <_ZN7DayTime10UpdateInfoEv+0xf24>
  5d5678:	e1520008 	cmp	r2, r8
  5d567c:	9afffcb0 	bls	5d4944 <_ZN7DayTime10UpdateInfoEv+0xf24>
  5d5680:	e5943008 	ldr	r3, [r4, #8]
  5d5684:	e3530002 	cmp	r3, #2	; 0x2
  5d5688:	0afff910 	beq	5d3ad0 <_ZN7DayTime10UpdateInfoEv+0xb0>
  5d568c:	e59f3068 	ldr	r3, [pc, #104]	; 5d56fc <_ZN7DayTime10UpdateInfoEv+0x1cdc>
  5d5690:	eddf7a1e 	flds	s15, [pc, #120]
  5d5694:	e795b003 	ldr	fp, [r5, r3]
  5d5698:	edcb7a00 	fsts	s15, [fp]
  5d569c:	ebf6efc9 	bl	3915c8 <_Z14GetVideoDriverv>
  5d56a0:	e59030d0 	ldr	r3, [r0, #208]
  5d56a4:	e58d3024 	str	r3, [sp, #36]
  5d56a8:	ebf6efc6 	bl	3915c8 <_Z14GetVideoDriverv>
  5d56ac:	e59f104c 	ldr	r1, [pc, #76]	; 5d5700 <_ZN7DayTime10UpdateInfoEv+0x1ce0>
  5d56b0:	e08f1001 	add	r1, pc, r1
  5d56b4:	e59000d0 	ldr	r0, [r0, #208]
  5d56b8:	eb0186b5 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  5d56bc:	e59d3024 	ldr	r3, [sp, #36]
  5d56c0:	e3a02000 	mov	r2, #0	; 0x0
  5d56c4:	e1a01000 	mov	r1, r0
  5d56c8:	e1a00003 	mov	r0, r3
  5d56cc:	e1a0300b 	mov	r3, fp
  5d56d0:	eb019824 	bl	63b768 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  5d56d4:	e3a03002 	mov	r3, #2	; 0x2
  5d56d8:	e5843008 	str	r3, [r4, #8]
  5d56dc:	eafff8fb 	b	5d3ad0 <_ZN7DayTime10UpdateInfoEv+0xb0>
  5d56e0:	e3a02001 	mov	r2, #1	; 0x1
  5d56e4:	eafffb97 	b	5d4548 <_ZN7DayTime10UpdateInfoEv+0xb28>
  5d56e8:	85f06f69 	.word	0x85f06f69
  5d56ec:	3fd554c9 	.word	0x3fd554c9
  5d56f0:	0077d61c 	.word	0x0077d61c
  5d56f4:	00001900 	.word	0x00001900
  5d56f8:	0077d5b8 	.word	0x0077d5b8
  5d56fc:	0000101c 	.word	0x0000101c
  5d5700:	0077d2bc 	.word	0x0077d2bc
  5d5704:	0077d0cc 	.word	0x0077d0cc
  5d5708:	00756f90 	.word	0x00756f90
  5d570c:	3b808081 	.word	0x3b808081
  5d5710:	00000000 	.word	0x00000000
  5d5714:	e5941008 	ldr	r1, [r4, #8]
  5d5718:	e1a02008 	mov	r2, r8
  5d571c:	e594c17c 	ldr	ip, [r4, #380]
  5d5720:	e1a03009 	mov	r3, r9
  5d5724:	e3510003 	cmp	r1, #3	; 0x3
  5d5728:	13a01000 	movne	r1, #0	; 0x0
  5d572c:	03a01001 	moveq	r1, #1	; 0x1
  5d5730:	e59d0030 	ldr	r0, [sp, #48]
  5d5734:	ed5f7a0b 	flds	s15, [pc, #-44]
  5d5738:	edcd7a7f 	fsts	s15, [sp, #508]
  5d573c:	e58dc010 	str	ip, [sp, #16]
  5d5740:	edcd7a7d 	fsts	s15, [sp, #500]
  5d5744:	e28dce22 	add	ip, sp, #544	; 0x220
  5d5748:	edcd7a7e 	fsts	s15, [sp, #504]
  5d574c:	e58dc000 	str	ip, [sp]
  5d5750:	e28dcf87 	add	ip, sp, #540	; 0x21c
  5d5754:	e58dc004 	str	ip, [sp, #4]
  5d5758:	e28dc064 	add	ip, sp, #100	; 0x64
  5d575c:	e58dc008 	str	ip, [sp, #8]
  5d5760:	e28dcf7d 	add	ip, sp, #500	; 0x1f4
  5d5764:	e58dc00c 	str	ip, [sp, #12]
  5d5768:	ebfcebf1 	bl	510734 <_ZN13LightZoneInfo14getLightValuesEixRN6glitch5video6SColorES3_S3_RNS0_4core8vector3dIfEEi>
  5d576c:	e5dd1223 	ldrb	r1, [sp, #547]
  5d5770:	ee071a90 	fmsr	s15, r1
  5d5774:	eef87a67 	fuitos	s15, s15
  5d5778:	e5dd2220 	ldrb	r2, [sp, #544]
  5d577c:	e5dd3221 	ldrb	r3, [sp, #545]
  5d5780:	e5dda222 	ldrb	sl, [sp, #546]
  5d5784:	e5dde21f 	ldrb	lr, [sp, #543]
  5d5788:	ee687aa7 	fmuls	s15, s17, s15
  5d578c:	eefc7ae7 	ftouizs	s15, s15
  5d5790:	ee17ca90 	fmrs	ip, s15
  5d5794:	ee072a90 	fmsr	s15, r2
  5d5798:	eef87a67 	fuitos	s15, s15
  5d579c:	e35c00fe 	cmp	ip, #254	; 0xfe
  5d57a0:	83a0c0ff 	movhi	ip, #255	; 0xff
  5d57a4:	96efc07c 	uxtbls	ip, ip
  5d57a8:	ee687aa7 	fmuls	s15, s17, s15
  5d57ac:	eefc7ae7 	ftouizs	s15, s15
  5d57b0:	ee171a90 	fmrs	r1, s15
  5d57b4:	ee073a90 	fmsr	s15, r3
  5d57b8:	eef87a67 	fuitos	s15, s15
  5d57bc:	e35100fe 	cmp	r1, #254	; 0xfe
  5d57c0:	83a010ff 	movhi	r1, #255	; 0xff
  5d57c4:	96ef1071 	uxtbls	r1, r1
  5d57c8:	e3a03000 	mov	r3, #0	; 0x0
  5d57cc:	e7c73011 	bfi	r3, r1, #0, #8
  5d57d0:	ee687aa7 	fmuls	s15, s17, s15
  5d57d4:	eefc7ae7 	ftouizs	s15, s15
  5d57d8:	ee172a90 	fmrs	r2, s15
  5d57dc:	ee07aa90 	fmsr	s15, sl
  5d57e0:	eef87a67 	fuitos	s15, s15
  5d57e4:	e35200fe 	cmp	r2, #254	; 0xfe
  5d57e8:	83a020ff 	movhi	r2, #255	; 0xff
  5d57ec:	96ef2072 	uxtbls	r2, r2
  5d57f0:	e7cf3412 	bfi	r3, r2, #8, #8
  5d57f4:	e5dd221d 	ldrb	r2, [sp, #541]
  5d57f8:	ee687aa7 	fmuls	s15, s17, s15
  5d57fc:	eefc7ae7 	ftouizs	s15, s15
  5d5800:	ee170a90 	fmrs	r0, s15
  5d5804:	ee07ea90 	fmsr	s15, lr
  5d5808:	eef87a67 	fuitos	s15, s15
  5d580c:	e35000fe 	cmp	r0, #254	; 0xfe
  5d5810:	83a000ff 	movhi	r0, #255	; 0xff
  5d5814:	96ef0070 	uxtbls	r0, r0
  5d5818:	e7d73810 	bfi	r3, r0, #16, #8
  5d581c:	e5dd021c 	ldrb	r0, [sp, #540]
  5d5820:	e7df3c1c 	bfi	r3, ip, #24, #8
  5d5824:	e58d3220 	str	r3, [sp, #544]
  5d5828:	e5dd321e 	ldrb	r3, [sp, #542]
  5d582c:	ee687aa7 	fmuls	s15, s17, s15
  5d5830:	eefc7ae7 	ftouizs	s15, s15
  5d5834:	ee17ca90 	fmrs	ip, s15
  5d5838:	ee070a90 	fmsr	s15, r0
  5d583c:	eef87a67 	fuitos	s15, s15
  5d5840:	e35c00fe 	cmp	ip, #254	; 0xfe
  5d5844:	83a0c0ff 	movhi	ip, #255	; 0xff
  5d5848:	96efc07c 	uxtbls	ip, ip
  5d584c:	ee687aa7 	fmuls	s15, s17, s15
  5d5850:	eefc7ae7 	ftouizs	s15, s15
  5d5854:	ee171a90 	fmrs	r1, s15
  5d5858:	ee072a90 	fmsr	s15, r2
  5d585c:	eef87a67 	fuitos	s15, s15
  5d5860:	e35100fe 	cmp	r1, #254	; 0xfe
  5d5864:	83a010ff 	movhi	r1, #255	; 0xff
  5d5868:	96ef1071 	uxtbls	r1, r1
  5d586c:	ee687aa7 	fmuls	s15, s17, s15
  5d5870:	eefc7ae7 	ftouizs	s15, s15
  5d5874:	ee172a90 	fmrs	r2, s15
  5d5878:	ee073a90 	fmsr	s15, r3
  5d587c:	eef87a67 	fuitos	s15, s15
  5d5880:	e35200fe 	cmp	r2, #254	; 0xfe
  5d5884:	e3a03000 	mov	r3, #0	; 0x0
  5d5888:	83a020ff 	movhi	r2, #255	; 0xff
  5d588c:	96ef2072 	uxtbls	r2, r2
  5d5890:	e7c73011 	bfi	r3, r1, #0, #8
  5d5894:	e7cf3412 	bfi	r3, r2, #8, #8
  5d5898:	ee687aa7 	fmuls	s15, s17, s15
  5d589c:	eefc7ae7 	ftouizs	s15, s15
  5d58a0:	ee170a90 	fmrs	r0, s15
  5d58a4:	e35000fe 	cmp	r0, #254	; 0xfe
  5d58a8:	83a000ff 	movhi	r0, #255	; 0xff
  5d58ac:	96ef0070 	uxtbls	r0, r0
  5d58b0:	e7d73810 	bfi	r3, r0, #16, #8
  5d58b4:	e7df3c1c 	bfi	r3, ip, #24, #8
  5d58b8:	e58d321c 	str	r3, [sp, #540]
  5d58bc:	ebf6ef41 	bl	3915c8 <_Z14GetVideoDriverv>
  5d58c0:	e590a0d0 	ldr	sl, [r0, #208]
  5d58c4:	ebf6ef3f 	bl	3915c8 <_Z14GetVideoDriverv>
  5d58c8:	e51f11cc 	ldr	r1, [pc, #-460]	; 5d5704 <_ZN7DayTime10UpdateInfoEv+0x1ce4>
  5d58cc:	e08f1001 	add	r1, pc, r1
  5d58d0:	e59000d0 	ldr	r0, [r0, #208]
  5d58d4:	eb01862e 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  5d58d8:	e59d3064 	ldr	r3, [sp, #100]
  5d58dc:	ed5f7a76 	flds	s15, [pc, #-472]
  5d58e0:	e3a02000 	mov	r2, #0	; 0x0
  5d58e4:	e7e7c853 	ubfx	ip, r3, #16, #8
  5d58e8:	ee06ca90 	fmsr	s13, ip
  5d58ec:	e1a0ec23 	lsr	lr, r3, #24
  5d58f0:	eef86ae6 	fsitos	s13, s13
  5d58f4:	ee05ea90 	fmsr	s11, lr
  5d58f8:	eef85ae5 	fsitos	s11, s11
  5d58fc:	ee655aa7 	fmuls	s11, s11, s15
  5d5900:	edcd5a64 	fsts	s11, [sp, #400]
  5d5904:	e1a01000 	mov	r1, r0
  5d5908:	e1a0000a 	mov	r0, sl
  5d590c:	e7e7a453 	ubfx	sl, r3, #8, #8
  5d5910:	e6ef3073 	uxtb	r3, r3
  5d5914:	ee07aa10 	fmsr	s14, sl
  5d5918:	ee063a10 	fmsr	s12, r3
  5d591c:	eeb87ac7 	fsitos	s14, s14
  5d5920:	e28d3f61 	add	r3, sp, #388	; 0x184
  5d5924:	eeb86ac6 	fsitos	s12, s12
  5d5928:	ee277a27 	fmuls	s14, s14, s15
  5d592c:	ee266a27 	fmuls	s12, s12, s15
  5d5930:	ed8d7a62 	fsts	s14, [sp, #392]
  5d5934:	ee667aa7 	fmuls	s15, s13, s15
  5d5938:	ed8d6a61 	fsts	s12, [sp, #388]
  5d593c:	edcd7a63 	fsts	s15, [sp, #396]
  5d5940:	eb0199e1 	bl	63c0cc <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE15setParameterCvtINS0_7SColorfEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSC_>
  5d5944:	e3560000 	cmp	r6, #0	; 0x0
  5d5948:	0a000444 	beq	5d6a60 <_ZN7DayTime10UpdateInfoEv+0x3040>
  5d594c:	e59d3220 	ldr	r3, [sp, #544]
  5d5950:	ed5f7a93 	flds	s15, [pc, #-588]
  5d5954:	e7e70453 	ubfx	r0, r3, #8, #8
  5d5958:	e7e71853 	ubfx	r1, r3, #16, #8
  5d595c:	e1a02c23 	lsr	r2, r3, #24
  5d5960:	ee060a10 	fmsr	s12, r0
  5d5964:	e6ef3073 	uxtb	r3, r3
  5d5968:	ee061a90 	fmsr	s13, r1
  5d596c:	ee053a90 	fmsr	s11, r3
  5d5970:	ee072a10 	fmsr	s14, r2
  5d5974:	eeb86ac6 	fsitos	s12, s12
  5d5978:	eef85ae5 	fsitos	s11, s11
  5d597c:	eef86ae6 	fsitos	s13, s13
  5d5980:	eeb87ac7 	fsitos	s14, s14
  5d5984:	ee655aa7 	fmuls	s11, s11, s15
  5d5988:	ee266a27 	fmuls	s12, s12, s15
  5d598c:	edc65a05 	fsts	s11, [r6, #20]
  5d5990:	ee666aa7 	fmuls	s13, s13, s15
  5d5994:	ed866a06 	fsts	s12, [r6, #24]
  5d5998:	ee277a27 	fmuls	s14, s14, s15
  5d599c:	edc66a07 	fsts	s13, [r6, #28]
  5d59a0:	ed867a08 	fsts	s14, [r6, #32]
  5d59a4:	e59d321c 	ldr	r3, [sp, #540]
  5d59a8:	e7e7a453 	ubfx	sl, r3, #8, #8
  5d59ac:	e7e7c853 	ubfx	ip, r3, #16, #8
  5d59b0:	e1a0ec23 	lsr	lr, r3, #24
  5d59b4:	ee07aa10 	fmsr	s14, sl
  5d59b8:	ee06ca90 	fmsr	s13, ip
  5d59bc:	ee05ea90 	fmsr	s11, lr
  5d59c0:	e6ef3073 	uxtb	r3, r3
  5d59c4:	eeb87ac7 	fsitos	s14, s14
  5d59c8:	ee063a10 	fmsr	s12, r3
  5d59cc:	eef86ae6 	fsitos	s13, s13
  5d59d0:	eeb86ac6 	fsitos	s12, s12
  5d59d4:	eef85ae5 	fsitos	s11, s11
  5d59d8:	ee266a27 	fmuls	s12, s12, s15
  5d59dc:	ee655aa7 	fmuls	s11, s11, s15
  5d59e0:	ed866a0a 	fsts	s12, [r6, #40]
  5d59e4:	ee277a27 	fmuls	s14, s14, s15
  5d59e8:	edc65a0d 	fsts	s11, [r6, #52]
  5d59ec:	ee667aa7 	fmuls	s15, s13, s15
  5d59f0:	ed867a0b 	fsts	s14, [r6, #44]
  5d59f4:	edc67a0c 	fsts	s15, [r6, #48]
  5d59f8:	eafff91b 	b	5d3e6c <_ZN7DayTime10UpdateInfoEv+0x44c>
  5d59fc:	e1500008 	cmp	r0, r8
  5d5a00:	8afffb90 	bhi	5d4848 <_ZN7DayTime10UpdateInfoEv+0xe28>
  5d5a04:	eafff82a 	b	5d3ab4 <_ZN7DayTime10UpdateInfoEv+0x94>
  5d5a08:	eef58a40 	fcmpzs	s17
  5d5a0c:	ed5f7ac1 	flds	s15, [pc, #-772]
  5d5a10:	eef1fa10 	fmstat
  5d5a14:	4ef08a67 	fcpysmi	s17, s15
  5d5a18:	eafff8aa 	b	5d3cc8 <_ZN7DayTime10UpdateInfoEv+0x2a8>
  5d5a1c:	ed947a26 	flds	s14, [r4, #152]
  5d5a20:	eeb47ac9 	fcmpes	s14, s18
  5d5a24:	e59d004c 	ldr	r0, [sp, #76]
  5d5a28:	e1a01007 	mov	r1, r7
  5d5a2c:	e5973000 	ldr	r3, [r7]
  5d5a30:	e3a02000 	mov	r2, #0	; 0x0
  5d5a34:	eef1fa10 	fmstat
  5d5a38:	4e777ac7 	fsubsmi	s15, s15, s14
  5d5a3c:	4e397a47 	fsubsmi	s14, s18, s14
  5d5a40:	4ec77a27 	fdivsmi	s15, s14, s15
  5d5a44:	4eb77a00 	fconstsmi	s14, #112
  5d5a48:	5ef77a00 	fconstspl	s15, #112
  5d5a4c:	4e777a67 	fsubsmi	s15, s14, s15
  5d5a50:	ee67aaab 	fmuls	s21, s15, s23
  5d5a54:	e1a0e00f 	mov	lr, pc
  5d5a58:	e593f02c 	ldr	pc, [r3, #44]
  5d5a5c:	e59d820c 	ldr	r8, [sp, #524]
  5d5a60:	e3580000 	cmp	r8, #0	; 0x0
  5d5a64:	0a0004d4 	beq	5d6dbc <_ZN7DayTime10UpdateInfoEv+0x339c>
  5d5a68:	e5980004 	ldr	r0, [r8, #4]
  5d5a6c:	e3500000 	cmp	r0, #0	; 0x0
  5d5a70:	0a0004c7 	beq	5d6d94 <_ZN7DayTime10UpdateInfoEv+0x3374>
  5d5a74:	e51f1374 	ldr	r1, [pc, #-884]	; 5d5708 <_ZN7DayTime10UpdateInfoEv+0x1ce8>
  5d5a78:	e3a02000 	mov	r2, #0	; 0x0
  5d5a7c:	e08f1001 	add	r1, pc, r1
  5d5a80:	eb05e2f3 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  5d5a84:	e1a08000 	mov	r8, r0
  5d5a88:	e59d020c 	ldr	r0, [sp, #524]
  5d5a8c:	e3500000 	cmp	r0, #0	; 0x0
  5d5a90:	0a00048d 	beq	5d6ccc <_ZN7DayTime10UpdateInfoEv+0x32ac>
  5d5a94:	eddd7a86 	flds	s15, [sp, #536]
  5d5a98:	ee6a7aa7 	fmuls	s15, s21, s15
  5d5a9c:	e28d3e23 	add	r3, sp, #560	; 0x230
  5d5aa0:	e1a01008 	mov	r1, r8
  5d5aa4:	e3a02000 	mov	r2, #0	; 0x0
  5d5aa8:	ee17ba90 	fmrs	fp, s15
  5d5aac:	e523b028 	str	fp, [r3, #-40]!
  5d5ab0:	eb06b386 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  5d5ab4:	e2870004 	add	r0, r7, #4	; 0x4
  5d5ab8:	e5973004 	ldr	r3, [r7, #4]
  5d5abc:	e3a01000 	mov	r1, #0	; 0x0
  5d5ac0:	e1a0e00f 	mov	lr, pc
  5d5ac4:	e593f054 	ldr	pc, [r3, #84]
  5d5ac8:	e59d720c 	ldr	r7, [sp, #524]
  5d5acc:	e3570000 	cmp	r7, #0	; 0x0
  5d5ad0:	0afffc53 	beq	5d4c24 <_ZN7DayTime10UpdateInfoEv+0x1204>
  5d5ad4:	e5973000 	ldr	r3, [r7]
  5d5ad8:	e3530002 	cmp	r3, #2	; 0x2
  5d5adc:	0a000477 	beq	5d6cc0 <_ZN7DayTime10UpdateInfoEv+0x32a0>
  5d5ae0:	e1a00007 	mov	r0, r7
  5d5ae4:	e3a01001 	mov	r1, #1	; 0x1
  5d5ae8:	ebf6c462 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d5aec:	e3500000 	cmp	r0, #0	; 0x0
  5d5af0:	1afffc4b 	bne	5d4c24 <_ZN7DayTime10UpdateInfoEv+0x1204>
  5d5af4:	e1a00007 	mov	r0, r7
  5d5af8:	eb05d631 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  5d5afc:	e1a00007 	mov	r0, r7
  5d5b00:	ebf6dad7 	bl	38c664 <_ZdlPv>
  5d5b04:	eafffc46 	b	5d4c24 <_ZN7DayTime10UpdateInfoEv+0x1204>
  5d5b08:	ee170a90 	fmrs	r0, s15
  5d5b0c:	ebf66b45 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  5d5b10:	eef77a00 	fconsts	s15, #112
  5d5b14:	ee070a10 	fmsr	s14, r0
  5d5b18:	eec77a87 	fdivs	s15, s15, s14
  5d5b1c:	ed9f7afa 	flds	s14, [pc, #1000]
  5d5b20:	ee688aa7 	fmuls	s17, s17, s15
  5d5b24:	ee279a87 	fmuls	s18, s15, s14
  5d5b28:	ee288a27 	fmuls	s16, s16, s15
  5d5b2c:	eafffcb5 	b	5d4e08 <_ZN7DayTime10UpdateInfoEv+0x13e8>
  5d5b30:	ee170a90 	fmrs	r0, s15
  5d5b34:	ebf66b3b 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  5d5b38:	eef77a00 	fconsts	s15, #112
  5d5b3c:	ee070a10 	fmsr	s14, r0
  5d5b40:	eec77a87 	fdivs	s15, s15, s14
  5d5b44:	ed9f7af0 	flds	s14, [pc, #960]
  5d5b48:	ee2aaa27 	fmuls	s20, s20, s15
  5d5b4c:	ee277a87 	fmuls	s14, s15, s14
  5d5b50:	ee679aa9 	fmuls	s19, s15, s19
  5d5b54:	eafffcb2 	b	5d4e24 <_ZN7DayTime10UpdateInfoEv+0x1404>
  5d5b58:	edd46a18 	flds	s13, [r4, #96]
  5d5b5c:	ee267a87 	fmuls	s14, s13, s14
  5d5b60:	e5d430c0 	ldrb	r3, [r4, #192]
  5d5b64:	eeb49ac7 	fcmpes	s18, s14
  5d5b68:	eef1fa10 	fmstat
  5d5b6c:	53a00000 	movpl	r0, #0	; 0x0
  5d5b70:	43a00001 	movmi	r0, #1	; 0x1
  5d5b74:	e1530000 	cmp	r3, r0
  5d5b78:	1afffd6a 	bne	5d5128 <_ZN7DayTime10UpdateInfoEv+0x1708>
  5d5b7c:	eafffd6c 	b	5d5134 <_ZN7DayTime10UpdateInfoEv+0x1714>
  5d5b80:	ee170a90 	fmrs	r0, s15
  5d5b84:	ebf66b27 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  5d5b88:	eef77a00 	fconsts	s15, #112
  5d5b8c:	ee070a10 	fmsr	s14, r0
  5d5b90:	eec77a87 	fdivs	s15, s15, s14
  5d5b94:	ee6aaaa7 	fmuls	s21, s21, s15
  5d5b98:	ee2aaa27 	fmuls	s20, s20, s15
  5d5b9c:	ee699aa7 	fmuls	s19, s19, s15
  5d5ba0:	eafffa83 	b	5d45b4 <_ZN7DayTime10UpdateInfoEv+0xb94>
  5d5ba4:	e5961004 	ldr	r1, [r6, #4]
  5d5ba8:	e3510001 	cmp	r1, #1	; 0x1
  5d5bac:	1afff966 	bne	5d414c <_ZN7DayTime10UpdateInfoEv+0x72c>
  5d5bb0:	e5960050 	ldr	r0, [r6, #80]
  5d5bb4:	e3500000 	cmp	r0, #0	; 0x0
  5d5bb8:	e58d01f4 	str	r0, [sp, #500]
  5d5bbc:	0a000001 	beq	5d5bc8 <_ZN7DayTime10UpdateInfoEv+0x21a8>
  5d5bc0:	e2800004 	add	r0, r0, #4	; 0x4
  5d5bc4:	ebf6c41d 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d5bc8:	e1a00006 	mov	r0, r6
  5d5bcc:	eb06275b 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  5d5bd0:	e28d0f7d 	add	r0, sp, #500	; 0x1f4
  5d5bd4:	ebf87b74 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5d5bd8:	eafff95b 	b	5d414c <_ZN7DayTime10UpdateInfoEv+0x72c>
  5d5bdc:	e59a1004 	ldr	r1, [sl, #4]
  5d5be0:	e3510001 	cmp	r1, #1	; 0x1
  5d5be4:	1afff91c 	bne	5d405c <_ZN7DayTime10UpdateInfoEv+0x63c>
  5d5be8:	e59a0050 	ldr	r0, [sl, #80]
  5d5bec:	e3500000 	cmp	r0, #0	; 0x0
  5d5bf0:	e58d01f4 	str	r0, [sp, #500]
  5d5bf4:	0a000001 	beq	5d5c00 <_ZN7DayTime10UpdateInfoEv+0x21e0>
  5d5bf8:	e2800004 	add	r0, r0, #4	; 0x4
  5d5bfc:	ebf6c40f 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d5c00:	e1a0000a 	mov	r0, sl
  5d5c04:	eb06274d 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  5d5c08:	e28d0f7d 	add	r0, sp, #500	; 0x1f4
  5d5c0c:	ebf87b66 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5d5c10:	eafff911 	b	5d405c <_ZN7DayTime10UpdateInfoEv+0x63c>
  5d5c14:	e5961004 	ldr	r1, [r6, #4]
  5d5c18:	e3510001 	cmp	r1, #1	; 0x1
  5d5c1c:	1afff956 	bne	5d417c <_ZN7DayTime10UpdateInfoEv+0x75c>
  5d5c20:	e5960050 	ldr	r0, [r6, #80]
  5d5c24:	e3500000 	cmp	r0, #0	; 0x0
  5d5c28:	e58d01f4 	str	r0, [sp, #500]
  5d5c2c:	0a000001 	beq	5d5c38 <_ZN7DayTime10UpdateInfoEv+0x2218>
  5d5c30:	e2800004 	add	r0, r0, #4	; 0x4
  5d5c34:	ebf6c401 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d5c38:	e1a00006 	mov	r0, r6
  5d5c3c:	eb06273f 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  5d5c40:	e28d0f7d 	add	r0, sp, #500	; 0x1f4
  5d5c44:	ebf87b58 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5d5c48:	eafff94b 	b	5d417c <_ZN7DayTime10UpdateInfoEv+0x75c>
  5d5c4c:	e59a1004 	ldr	r1, [sl, #4]
  5d5c50:	e3510001 	cmp	r1, #1	; 0x1
  5d5c54:	1afff90c 	bne	5d408c <_ZN7DayTime10UpdateInfoEv+0x66c>
  5d5c58:	e59a0050 	ldr	r0, [sl, #80]
  5d5c5c:	e3500000 	cmp	r0, #0	; 0x0
  5d5c60:	e58d01f4 	str	r0, [sp, #500]
  5d5c64:	0a000001 	beq	5d5c70 <_ZN7DayTime10UpdateInfoEv+0x2250>
  5d5c68:	e2800004 	add	r0, r0, #4	; 0x4
  5d5c6c:	ebf6c3f3 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d5c70:	e1a0000a 	mov	r0, sl
  5d5c74:	eb062731 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  5d5c78:	e28d0f7d 	add	r0, sp, #500	; 0x1f4
  5d5c7c:	ebf87b4a 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5d5c80:	eafff901 	b	5d408c <_ZN7DayTime10UpdateInfoEv+0x66c>
  5d5c84:	e594b100 	ldr	fp, [r4, #256]
  5d5c88:	e35b0000 	cmp	fp, #0	; 0x0
  5d5c8c:	0a0003dc 	beq	5d6c04 <_ZN7DayTime10UpdateInfoEv+0x31e4>
  5d5c90:	e59b310c 	ldr	r3, [fp, #268]
  5d5c94:	e3530000 	cmp	r3, #0	; 0x0
  5d5c98:	0a0003c5 	beq	5d6bb4 <_ZN7DayTime10UpdateInfoEv+0x3194>
  5d5c9c:	eddf7a8f 	flds	s15, [pc, #572]
  5d5ca0:	ed937a05 	flds	s14, [r3, #20]
  5d5ca4:	ed936a06 	flds	s12, [r3, #24]
  5d5ca8:	ee277a27 	fmuls	s14, s14, s15
  5d5cac:	edd36a07 	flds	s13, [r3, #28]
  5d5cb0:	edd35a08 	flds	s11, [r3, #32]
  5d5cb4:	e3a03000 	mov	r3, #0	; 0x0
  5d5cb8:	e15b0003 	cmp	fp, r3
  5d5cbc:	ee266a27 	fmuls	s12, s12, s15
  5d5cc0:	ee666aa7 	fmuls	s13, s13, s15
  5d5cc4:	ee657aa7 	fmuls	s15, s11, s15
  5d5cc8:	eebc6ac6 	ftouizs	s12, s12
  5d5ccc:	eebc7ac7 	ftouizs	s14, s14
  5d5cd0:	ee162a10 	fmrs	r2, s12
  5d5cd4:	e6ef2072 	uxtb	r2, r2
  5d5cd8:	eefc6ae6 	ftouizs	s13, s13
  5d5cdc:	ee17ca10 	fmrs	ip, s14
  5d5ce0:	e7c7301c 	bfi	r3, ip, #0, #8
  5d5ce4:	e7cf3412 	bfi	r3, r2, #8, #8
  5d5ce8:	eefc7ae7 	ftouizs	s15, s15
  5d5cec:	ee161a90 	fmrs	r1, s13
  5d5cf0:	e6ef1071 	uxtb	r1, r1
  5d5cf4:	e7d73811 	bfi	r3, r1, #16, #8
  5d5cf8:	ee172a90 	fmrs	r2, s15
  5d5cfc:	e6ef2072 	uxtb	r2, r2
  5d5d00:	e7df3c12 	bfi	r3, r2, #24, #8
  5d5d04:	e5843108 	str	r3, [r4, #264]
  5d5d08:	0a00039f 	beq	5d6b8c <_ZN7DayTime10UpdateInfoEv+0x316c>
  5d5d0c:	e59b310c 	ldr	r3, [fp, #268]
  5d5d10:	e3530000 	cmp	r3, #0	; 0x0
  5d5d14:	0a000391 	beq	5d6b60 <_ZN7DayTime10UpdateInfoEv+0x3140>
  5d5d18:	eddf7a70 	flds	s15, [pc, #448]
  5d5d1c:	ed937a01 	flds	s14, [r3, #4]
  5d5d20:	ed936a02 	flds	s12, [r3, #8]
  5d5d24:	ee277a27 	fmuls	s14, s14, s15
  5d5d28:	edd36a03 	flds	s13, [r3, #12]
  5d5d2c:	edd35a04 	flds	s11, [r3, #16]
  5d5d30:	e3a03000 	mov	r3, #0	; 0x0
  5d5d34:	e15b0003 	cmp	fp, r3
  5d5d38:	ee266a27 	fmuls	s12, s12, s15
  5d5d3c:	ee666aa7 	fmuls	s13, s13, s15
  5d5d40:	ee657aa7 	fmuls	s15, s11, s15
  5d5d44:	eebc6ac6 	ftouizs	s12, s12
  5d5d48:	eebc7ac7 	ftouizs	s14, s14
  5d5d4c:	ee162a10 	fmrs	r2, s12
  5d5d50:	e6ef2072 	uxtb	r2, r2
  5d5d54:	eefc6ae6 	ftouizs	s13, s13
  5d5d58:	ee17ea10 	fmrs	lr, s14
  5d5d5c:	e7c7301e 	bfi	r3, lr, #0, #8
  5d5d60:	e7cf3412 	bfi	r3, r2, #8, #8
  5d5d64:	eefc7ae7 	ftouizs	s15, s15
  5d5d68:	ee161a90 	fmrs	r1, s13
  5d5d6c:	e6ef1071 	uxtb	r1, r1
  5d5d70:	e7d73811 	bfi	r3, r1, #16, #8
  5d5d74:	ee172a90 	fmrs	r2, s15
  5d5d78:	e6ef2072 	uxtb	r2, r2
  5d5d7c:	e7df3c12 	bfi	r3, r2, #24, #8
  5d5d80:	e584310c 	str	r3, [r4, #268]
  5d5d84:	0a00036b 	beq	5d6b38 <_ZN7DayTime10UpdateInfoEv+0x3118>
  5d5d88:	e59b310c 	ldr	r3, [fp, #268]
  5d5d8c:	e3530000 	cmp	r3, #0	; 0x0
  5d5d90:	0a00035d 	beq	5d6b0c <_ZN7DayTime10UpdateInfoEv+0x30ec>
  5d5d94:	eddf7a51 	flds	s15, [pc, #324]
  5d5d98:	ed937a0a 	flds	s14, [r3, #40]
  5d5d9c:	ed936a0b 	flds	s12, [r3, #44]
  5d5da0:	ee277a27 	fmuls	s14, s14, s15
  5d5da4:	edd36a0c 	flds	s13, [r3, #48]
  5d5da8:	edd35a0d 	flds	s11, [r3, #52]
  5d5dac:	e3a03000 	mov	r3, #0	; 0x0
  5d5db0:	e35b0000 	cmp	fp, #0	; 0x0
  5d5db4:	ee266a27 	fmuls	s12, s12, s15
  5d5db8:	ee666aa7 	fmuls	s13, s13, s15
  5d5dbc:	ee657aa7 	fmuls	s15, s11, s15
  5d5dc0:	eebc6ac6 	ftouizs	s12, s12
  5d5dc4:	eebc7ac7 	ftouizs	s14, s14
  5d5dc8:	ee162a10 	fmrs	r2, s12
  5d5dcc:	e6ef2072 	uxtb	r2, r2
  5d5dd0:	eefc6ae6 	ftouizs	s13, s13
  5d5dd4:	ee170a10 	fmrs	r0, s14
  5d5dd8:	e7c73010 	bfi	r3, r0, #0, #8
  5d5ddc:	e7cf3412 	bfi	r3, r2, #8, #8
  5d5de0:	eefc7ae7 	ftouizs	s15, s15
  5d5de4:	ee161a90 	fmrs	r1, s13
  5d5de8:	e6ef1071 	uxtb	r1, r1
  5d5dec:	e7d73811 	bfi	r3, r1, #16, #8
  5d5df0:	ee172a90 	fmrs	r2, s15
  5d5df4:	e6ef2072 	uxtb	r2, r2
  5d5df8:	e7df3c12 	bfi	r3, r2, #24, #8
  5d5dfc:	e5843110 	str	r3, [r4, #272]
  5d5e00:	0a000337 	beq	5d6ae4 <_ZN7DayTime10UpdateInfoEv+0x30c4>
  5d5e04:	e59b3000 	ldr	r3, [fp]
  5d5e08:	e1a0000b 	mov	r0, fp
  5d5e0c:	e1a0e00f 	mov	lr, pc
  5d5e10:	e593f050 	ldr	pc, [r3, #80]
  5d5e14:	e28d20a8 	add	r2, sp, #168	; 0xa8
  5d5e18:	e58d2054 	str	r2, [sp, #84]
  5d5e1c:	e3a03000 	mov	r3, #0	; 0x0
  5d5e20:	e5cd30e8 	strb	r3, [sp, #232]
  5d5e24:	e1a01000 	mov	r1, r0
  5d5e28:	e1a00002 	mov	r0, r2
  5d5e2c:	e3a02041 	mov	r2, #65	; 0x41
  5d5e30:	ebf66c5f 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5d5e34:	e5940104 	ldr	r0, [r4, #260]
  5d5e38:	e3500000 	cmp	r0, #0	; 0x0
  5d5e3c:	0a00031e 	beq	5d6abc <_ZN7DayTime10UpdateInfoEv+0x309c>
  5d5e40:	e59d1054 	ldr	r1, [sp, #84]
  5d5e44:	eb03070e 	bl	697a84 <_ZN6glitch5scene10ISceneNode25setAbsoluteTransformationERKNS_4core8CMatrix4IfEE>
  5d5e48:	e594b104 	ldr	fp, [r4, #260]
  5d5e4c:	e35b0000 	cmp	fp, #0	; 0x0
  5d5e50:	0a00030f 	beq	5d6a94 <_ZN7DayTime10UpdateInfoEv+0x3074>
  5d5e54:	e59bc10c 	ldr	ip, [fp, #268]
  5d5e58:	e35c0000 	cmp	ip, #0	; 0x0
  5d5e5c:	0a00038a 	beq	5d6c8c <_ZN7DayTime10UpdateInfoEv+0x326c>
  5d5e60:	e594b100 	ldr	fp, [r4, #256]
  5d5e64:	e35b0000 	cmp	fp, #0	; 0x0
  5d5e68:	0a00037b 	beq	5d6c5c <_ZN7DayTime10UpdateInfoEv+0x323c>
  5d5e6c:	e59b310c 	ldr	r3, [fp, #268]
  5d5e70:	e3530000 	cmp	r3, #0	; 0x0
  5d5e74:	0a00036c 	beq	5d6c2c <_ZN7DayTime10UpdateInfoEv+0x320c>
  5d5e78:	e1d336b4 	ldrh	r3, [r3, #100]
  5d5e7c:	eddf7a22 	flds	s15, [pc, #136]
  5d5e80:	e1cc36b4 	strh	r3, [ip, #100]
  5d5e84:	e59f3058 	ldr	r3, [pc, #88]	; 5d5ee4 <_ZN7DayTime10UpdateInfoEv+0x24c4>
  5d5e88:	e795b003 	ldr	fp, [r5, r3]
  5d5e8c:	edcb7a00 	fsts	s15, [fp]
  5d5e90:	ebf6edcc 	bl	3915c8 <_Z14GetVideoDriverv>
  5d5e94:	e59030d0 	ldr	r3, [r0, #208]
  5d5e98:	e58d3024 	str	r3, [sp, #36]
  5d5e9c:	ebf6edc9 	bl	3915c8 <_Z14GetVideoDriverv>
  5d5ea0:	e59f1040 	ldr	r1, [pc, #64]	; 5d5ee8 <_ZN7DayTime10UpdateInfoEv+0x24c8>
  5d5ea4:	e08f1001 	add	r1, pc, r1
  5d5ea8:	e59000d0 	ldr	r0, [r0, #208]
  5d5eac:	eb0184b8 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  5d5eb0:	e59d3024 	ldr	r3, [sp, #36]
  5d5eb4:	e3a02000 	mov	r2, #0	; 0x0
  5d5eb8:	e1a01000 	mov	r1, r0
  5d5ebc:	e1a00003 	mov	r0, r3
  5d5ec0:	e1a0300b 	mov	r3, fp
  5d5ec4:	eb019627 	bl	63b768 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  5d5ec8:	e3a03000 	mov	r3, #0	; 0x0
  5d5ecc:	e5843008 	str	r3, [r4, #8]
  5d5ed0:	eafff6fe 	b	5d3ad0 <_ZN7DayTime10UpdateInfoEv+0xb0>
  5d5ed4:	e1520008 	cmp	r2, r8
  5d5ed8:	9afffa5a 	bls	5d4848 <_ZN7DayTime10UpdateInfoEv+0xe28>
  5d5edc:	eafff6f8 	b	5d3ac4 <_ZN7DayTime10UpdateInfoEv+0xa4>
  5d5ee0:	437f0000 	.word	0x437f0000
  5d5ee4:	0000101c 	.word	0x0000101c
  5d5ee8:	0077cac8 	.word	0x0077cac8
  5d5eec:	00003928 	.word	0x00003928
  5d5ef0:	00004a64 	.word	0x00004a64
  5d5ef4:	0077c980 	.word	0x0077c980
  5d5ef8:	00753cbc 	.word	0x00753cbc
  5d5efc:	0077c404 	.word	0x0077c404
  5d5f00:	00753cf0 	.word	0x00753cf0
  5d5f04:	0077c870 	.word	0x0077c870
  5d5f08:	42c80000 	.word	0x42c80000
  5d5f0c:	00000000 	.word	0x00000000
  5d5f10:	00002998 	.word	0x00002998
  5d5f14:	00753b48 	.word	0x00753b48
  5d5f18:	0077c20c 	.word	0x0077c20c
  5d5f1c:	00753b14 	.word	0x00753b14
  5d5f20:	00753b70 	.word	0x00753b70
  5d5f24:	0077c234 	.word	0x0077c234
  5d5f28:	00753b3c 	.word	0x00753b3c
  5d5f2c:	00753b98 	.word	0x00753b98
  5d5f30:	0077c3ac 	.word	0x0077c3ac
  5d5f34:	00753b64 	.word	0x00753b64
  5d5f38:	00753bc0 	.word	0x00753bc0
  5d5f3c:	0077c378 	.word	0x0077c378
  5d5f40:	00753b8c 	.word	0x00753b8c
  5d5f44:	00753be8 	.word	0x00753be8
  5d5f48:	0077c3fc 	.word	0x0077c3fc
  5d5f4c:	00753bb4 	.word	0x00753bb4
  5d5f50:	00000000 	.word	0x00000000
  5d5f54:	3b808081 	.word	0x3b808081
  5d5f58:	eef77a00 	fconsts	s15, #112
  5d5f5c:	e51f6078 	ldr	r6, [pc, #-120]	; 5d5eec <_ZN7DayTime10UpdateInfoEv+0x24cc>
  5d5f60:	ed1f7a17 	flds	s14, [pc, #-92]
  5d5f64:	e3a07003 	mov	r7, #3	; 0x3
  5d5f68:	e7953006 	ldr	r3, [r5, r6]
  5d5f6c:	ed837a01 	fsts	s14, [r3, #4]
  5d5f70:	edc37a00 	fsts	s15, [r3]
  5d5f74:	edc47a01 	fsts	s15, [r4, #4]
  5d5f78:	ebfcf20d 	bl	5127b4 <_ZN19SunOcclusionManager11GetInstanceEv>
  5d5f7c:	e3a01002 	mov	r1, #2	; 0x2
  5d5f80:	ebfcf2fa 	bl	512b70 <_ZN19SunOcclusionManager13setCurrentSetEi>
  5d5f84:	eafffb51 	b	5d4cd0 <_ZN7DayTime10UpdateInfoEv+0x12b0>
  5d5f88:	e51f30a0 	ldr	r3, [pc, #-160]	; 5d5ef0 <_ZN7DayTime10UpdateInfoEv+0x24d0>
  5d5f8c:	e7953003 	ldr	r3, [r5, r3]
  5d5f90:	e5930000 	ldr	r0, [r3]
  5d5f94:	e1a01fc0 	asr	r1, r0, #31
  5d5f98:	e1510009 	cmp	r1, r9
  5d5f9c:	ca0000d8 	bgt	5d6304 <_ZN7DayTime10UpdateInfoEv+0x28e4>
  5d5fa0:	0a0000d5 	beq	5d62fc <_ZN7DayTime10UpdateInfoEv+0x28dc>
  5d5fa4:	e0580000 	subs	r0, r8, r0
  5d5fa8:	e0c91001 	sbc	r1, r9, r1
  5d5fac:	ebf6b22c 	bl	382864 <__aeabi_l2f>
  5d5fb0:	e51f30a8 	ldr	r3, [pc, #-168]	; 5d5f10 <_ZN7DayTime10UpdateInfoEv+0x24f0>
  5d5fb4:	ed1f6a2d 	flds	s12, [pc, #-180]
  5d5fb8:	eef76a00 	fconsts	s13, #112
  5d5fbc:	e7953003 	ldr	r3, [r5, r3]
  5d5fc0:	edd37a00 	flds	s15, [r3]
  5d5fc4:	eef87ae7 	fsitos	s15, s15
  5d5fc8:	ee876a86 	fdivs	s12, s15, s12
  5d5fcc:	ee070a10 	fmsr	s14, r0
  5d5fd0:	eec78a06 	fdivs	s17, s14, s12
  5d5fd4:	eef48ae6 	fcmpes	s17, s13
  5d5fd8:	eec77a27 	fdivs	s15, s14, s15
  5d5fdc:	eef1fa10 	fmstat
  5d5fe0:	cef08a66 	fcpysgt	s17, s13
  5d5fe4:	cafff747 	bgt	5d3d08 <_ZN7DayTime10UpdateInfoEv+0x2e8>
  5d5fe8:	eef58a40 	fcmpzs	s17
  5d5fec:	ed1f7a3a 	flds	s14, [pc, #-232]
  5d5ff0:	eef1fa10 	fmstat
  5d5ff4:	4ef08a47 	fcpysmi	s17, s14
  5d5ff8:	eafff742 	b	5d3d08 <_ZN7DayTime10UpdateInfoEv+0x2e8>
  5d5ffc:	e51f2110 	ldr	r2, [pc, #-272]	; 5d5ef4 <_ZN7DayTime10UpdateInfoEv+0x24d4>
  5d6000:	e08f2002 	add	r2, pc, r2
  5d6004:	eafff75d 	b	5d3d80 <_ZN7DayTime10UpdateInfoEv+0x360>
  5d6008:	e3560000 	cmp	r6, #0	; 0x0
  5d600c:	0a0002f3 	beq	5d6be0 <_ZN7DayTime10UpdateInfoEv+0x31c0>
  5d6010:	e594311c 	ldr	r3, [r4, #284]
  5d6014:	ed5f7a32 	flds	s15, [pc, #-200]
  5d6018:	e7e71453 	ubfx	r1, r3, #8, #8
  5d601c:	e7e72853 	ubfx	r2, r3, #16, #8
  5d6020:	e1a0ac23 	lsr	sl, r3, #24
  5d6024:	ee061a10 	fmsr	s12, r1
  5d6028:	e6ef3073 	uxtb	r3, r3
  5d602c:	ee062a90 	fmsr	s13, r2
  5d6030:	ee053a90 	fmsr	s11, r3
  5d6034:	ee07aa10 	fmsr	s14, sl
  5d6038:	eeb86ac6 	fsitos	s12, s12
  5d603c:	eef85ae5 	fsitos	s11, s11
  5d6040:	eef86ae6 	fsitos	s13, s13
  5d6044:	eeb87ac7 	fsitos	s14, s14
  5d6048:	ee655aa7 	fmuls	s11, s11, s15
  5d604c:	ee266a27 	fmuls	s12, s12, s15
  5d6050:	edc65a05 	fsts	s11, [r6, #20]
  5d6054:	ee666aa7 	fmuls	s13, s13, s15
  5d6058:	ed866a06 	fsts	s12, [r6, #24]
  5d605c:	ee277a27 	fmuls	s14, s14, s15
  5d6060:	edc66a07 	fsts	s13, [r6, #28]
  5d6064:	ed867a08 	fsts	s14, [r6, #32]
  5d6068:	e5943120 	ldr	r3, [r4, #288]
  5d606c:	e7e7c453 	ubfx	ip, r3, #8, #8
  5d6070:	e7e7e853 	ubfx	lr, r3, #16, #8
  5d6074:	e1a00c23 	lsr	r0, r3, #24
  5d6078:	ee07ca10 	fmsr	s14, ip
  5d607c:	ee050a90 	fmsr	s11, r0
  5d6080:	ee06ea90 	fmsr	s13, lr
  5d6084:	e6ef3073 	uxtb	r3, r3
  5d6088:	eeb87ac7 	fsitos	s14, s14
  5d608c:	ee063a10 	fmsr	s12, r3
  5d6090:	eef86ae6 	fsitos	s13, s13
  5d6094:	eeb86ac6 	fsitos	s12, s12
  5d6098:	eef85ae5 	fsitos	s11, s11
  5d609c:	ee266a27 	fmuls	s12, s12, s15
  5d60a0:	ee655aa7 	fmuls	s11, s11, s15
  5d60a4:	ed866a01 	fsts	s12, [r6, #4]
  5d60a8:	ee277a27 	fmuls	s14, s14, s15
  5d60ac:	edc65a04 	fsts	s11, [r6, #16]
  5d60b0:	ee667aa7 	fmuls	s15, s13, s15
  5d60b4:	ed867a02 	fsts	s14, [r6, #8]
  5d60b8:	edc67a03 	fsts	s15, [r6, #12]
  5d60bc:	e5940100 	ldr	r0, [r4, #256]
  5d60c0:	e3500000 	cmp	r0, #0	; 0x0
  5d60c4:	1afffc96 	bne	5d5324 <_ZN7DayTime10UpdateInfoEv+0x1904>
  5d60c8:	e51f01d8 	ldr	r0, [pc, #-472]	; 5d5ef8 <_ZN7DayTime10UpdateInfoEv+0x24d8>
  5d60cc:	e3a010a6 	mov	r1, #166	; 0xa6
  5d60d0:	e51f21dc 	ldr	r2, [pc, #-476]	; 5d5efc <_ZN7DayTime10UpdateInfoEv+0x24dc>
  5d60d4:	e51f31dc 	ldr	r3, [pc, #-476]	; 5d5f00 <_ZN7DayTime10UpdateInfoEv+0x24e0>
  5d60d8:	e08f0000 	add	r0, pc, r0
  5d60dc:	e08f2002 	add	r2, pc, r2
  5d60e0:	e08f3003 	add	r3, pc, r3
  5d60e4:	ebf66ca5 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d60e8:	e5940100 	ldr	r0, [r4, #256]
  5d60ec:	eafffc8c 	b	5d5324 <_ZN7DayTime10UpdateInfoEv+0x1904>
  5d60f0:	ed947a32 	flds	s14, [r4, #200]
  5d60f4:	eeb47ac9 	fcmpes	s14, s18
  5d60f8:	eef1fa10 	fmstat
  5d60fc:	5a00001e 	bpl	5d617c <_ZN7DayTime10UpdateInfoEv+0x275c>
  5d6100:	ed5f7a6e 	flds	s15, [pc, #-440]
  5d6104:	ed945a35 	flds	s10, [r4, #212]
  5d6108:	edd45a33 	flds	s11, [r4, #204]
  5d610c:	edd46a34 	flds	s13, [r4, #208]
  5d6110:	ed947a38 	flds	s14, [r4, #224]
  5d6114:	ed946a37 	flds	s12, [r4, #220]
  5d6118:	ee367ac7 	fsubs	s14, s13, s14
  5d611c:	edd46a39 	flds	s13, [r4, #228]
  5d6120:	ee356ac6 	fsubs	s12, s11, s12
  5d6124:	ee756a66 	fsubs	s13, s10, s13
  5d6128:	ee266a27 	fmuls	s12, s12, s15
  5d612c:	ee277a27 	fmuls	s14, s14, s15
  5d6130:	ed8d6a5d 	fsts	s12, [sp, #372]
  5d6134:	ee667aa7 	fmuls	s15, s13, s15
  5d6138:	ed8d7a5e 	fsts	s14, [sp, #376]
  5d613c:	edcd7a5f 	fsts	s15, [sp, #380]
  5d6140:	eef77a00 	fconsts	s15, #112
  5d6144:	edcd7a60 	fsts	s15, [sp, #384]
  5d6148:	ebf6ed1e 	bl	3915c8 <_Z14GetVideoDriverv>
  5d614c:	e59060d0 	ldr	r6, [r0, #208]
  5d6150:	ebf6ed1c 	bl	3915c8 <_Z14GetVideoDriverv>
  5d6154:	e51f1258 	ldr	r1, [pc, #-600]	; 5d5f04 <_ZN7DayTime10UpdateInfoEv+0x24e4>
  5d6158:	e08f1001 	add	r1, pc, r1
  5d615c:	e59000d0 	ldr	r0, [r0, #208]
  5d6160:	eb01840b 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  5d6164:	e3a02000 	mov	r2, #0	; 0x0
  5d6168:	e28d3f5d 	add	r3, sp, #372	; 0x174
  5d616c:	e1a01000 	mov	r1, r0
  5d6170:	e1a00006 	mov	r0, r6
  5d6174:	eb0195c9 	bl	63b8a0 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterINS_4core8vector4dIfEEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  5d6178:	eafffac0 	b	5d4c80 <_ZN7DayTime10UpdateInfoEv+0x1260>
  5d617c:	edd47a31 	flds	s15, [r4, #196]
  5d6180:	eef47ac9 	fcmpes	s15, s18
  5d6184:	eef1fa10 	fmstat
  5d6188:	4e377a67 	fsubsmi	s14, s14, s15
  5d618c:	4e797a67 	fsubsmi	s15, s18, s15
  5d6190:	4ec77a87 	fdivsmi	s15, s15, s14
  5d6194:	4eb77a00 	fconstsmi	s14, #112
  5d6198:	5ef77a00 	fconstspl	s15, #112
  5d619c:	4e777a67 	fsubsmi	s15, s14, s15
  5d61a0:	eaffffd7 	b	5d6104 <_ZN7DayTime10UpdateInfoEv+0x26e4>
  5d61a4:	e1a00008 	mov	r0, r8
  5d61a8:	eb05db10 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  5d61ac:	eafff87f 	b	5d43b0 <_ZN7DayTime10UpdateInfoEv+0x990>
  5d61b0:	e1500008 	cmp	r0, r8
  5d61b4:	9afff9ae 	bls	5d4874 <_ZN7DayTime10UpdateInfoEv+0xe54>
  5d61b8:	eafff9d7 	b	5d491c <_ZN7DayTime10UpdateInfoEv+0xefc>
  5d61bc:	e3560000 	cmp	r6, #0	; 0x0
  5d61c0:	0a000307 	beq	5d6de4 <_ZN7DayTime10UpdateInfoEv+0x33c4>
  5d61c4:	e3a0a003 	mov	sl, #3	; 0x3
  5d61c8:	e1c6a6b4 	strh	sl, [r6, #100]
  5d61cc:	eafff715 	b	5d3e28 <_ZN7DayTime10UpdateInfoEv+0x408>
  5d61d0:	e51f028c 	ldr	r0, [pc, #-652]	; 5d5f4c <_ZN7DayTime10UpdateInfoEv+0x252c>
  5d61d4:	e3a010a6 	mov	r1, #166	; 0xa6
  5d61d8:	e51f2298 	ldr	r2, [pc, #-664]	; 5d5f48 <_ZN7DayTime10UpdateInfoEv+0x2528>
  5d61dc:	e51f32a0 	ldr	r3, [pc, #-672]	; 5d5f44 <_ZN7DayTime10UpdateInfoEv+0x2524>
  5d61e0:	e08f0000 	add	r0, pc, r0
  5d61e4:	e08f2002 	add	r2, pc, r2
  5d61e8:	e08f3003 	add	r3, pc, r3
  5d61ec:	ebf66c63 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d61f0:	e59d020c 	ldr	r0, [sp, #524]
  5d61f4:	eafff863 	b	5d4388 <_ZN7DayTime10UpdateInfoEv+0x968>
  5d61f8:	e51f02c0 	ldr	r0, [pc, #-704]	; 5d5f40 <_ZN7DayTime10UpdateInfoEv+0x2520>
  5d61fc:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6200:	e51f22cc 	ldr	r2, [pc, #-716]	; 5d5f3c <_ZN7DayTime10UpdateInfoEv+0x251c>
  5d6204:	e51f32d4 	ldr	r3, [pc, #-724]	; 5d5f38 <_ZN7DayTime10UpdateInfoEv+0x2518>
  5d6208:	e08f0000 	add	r0, pc, r0
  5d620c:	e08f2002 	add	r2, pc, r2
  5d6210:	e08f3003 	add	r3, pc, r3
  5d6214:	ebf66c59 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6218:	e59a0004 	ldr	r0, [sl, #4]
  5d621c:	eafff83c 	b	5d4314 <_ZN7DayTime10UpdateInfoEv+0x8f4>
  5d6220:	e51f02f4 	ldr	r0, [pc, #-756]	; 5d5f34 <_ZN7DayTime10UpdateInfoEv+0x2514>
  5d6224:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6228:	e51f2300 	ldr	r2, [pc, #-768]	; 5d5f30 <_ZN7DayTime10UpdateInfoEv+0x2510>
  5d622c:	e51f3308 	ldr	r3, [pc, #-776]	; 5d5f2c <_ZN7DayTime10UpdateInfoEv+0x250c>
  5d6230:	e08f0000 	add	r0, pc, r0
  5d6234:	e08f2002 	add	r2, pc, r2
  5d6238:	e08f3003 	add	r3, pc, r3
  5d623c:	ebf66c4f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6240:	e59da20c 	ldr	sl, [sp, #524]
  5d6244:	eafff82f 	b	5d4308 <_ZN7DayTime10UpdateInfoEv+0x8e8>
  5d6248:	e51f0328 	ldr	r0, [pc, #-808]	; 5d5f28 <_ZN7DayTime10UpdateInfoEv+0x2508>
  5d624c:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6250:	e51f2334 	ldr	r2, [pc, #-820]	; 5d5f24 <_ZN7DayTime10UpdateInfoEv+0x2504>
  5d6254:	e51f333c 	ldr	r3, [pc, #-828]	; 5d5f20 <_ZN7DayTime10UpdateInfoEv+0x2500>
  5d6258:	e08f0000 	add	r0, pc, r0
  5d625c:	e08f2002 	add	r2, pc, r2
  5d6260:	e08f3003 	add	r3, pc, r3
  5d6264:	ebf66c45 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6268:	e5943180 	ldr	r3, [r4, #384]
  5d626c:	eafff81b 	b	5d42e0 <_ZN7DayTime10UpdateInfoEv+0x8c0>
  5d6270:	e51f035c 	ldr	r0, [pc, #-860]	; 5d5f1c <_ZN7DayTime10UpdateInfoEv+0x24fc>
  5d6274:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6278:	e51f2368 	ldr	r2, [pc, #-872]	; 5d5f18 <_ZN7DayTime10UpdateInfoEv+0x24f8>
  5d627c:	e51f3370 	ldr	r3, [pc, #-880]	; 5d5f14 <_ZN7DayTime10UpdateInfoEv+0x24f4>
  5d6280:	e08f0000 	add	r0, pc, r0
  5d6284:	e08f2002 	add	r2, pc, r2
  5d6288:	e08f3003 	add	r3, pc, r3
  5d628c:	ebf66c3b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6290:	e5943180 	ldr	r3, [r4, #384]
  5d6294:	eafff7eb 	b	5d4248 <_ZN7DayTime10UpdateInfoEv+0x828>
  5d6298:	e3560000 	cmp	r6, #0	; 0x0
  5d629c:	0a0002d9 	beq	5d6e08 <_ZN7DayTime10UpdateInfoEv+0x33e8>
  5d62a0:	e59d320c 	ldr	r3, [sp, #524]
  5d62a4:	ed5f7ad6 	flds	s15, [pc, #-856]
  5d62a8:	e7e72453 	ubfx	r2, r3, #8, #8
  5d62ac:	e7e7c853 	ubfx	ip, r3, #16, #8
  5d62b0:	e1a0ec23 	lsr	lr, r3, #24
  5d62b4:	ee072a10 	fmsr	s14, r2
  5d62b8:	ee06ca90 	fmsr	s13, ip
  5d62bc:	ee05ea90 	fmsr	s11, lr
  5d62c0:	e6ef3073 	uxtb	r3, r3
  5d62c4:	eeb87ac7 	fsitos	s14, s14
  5d62c8:	ee063a10 	fmsr	s12, r3
  5d62cc:	eef86ae6 	fsitos	s13, s13
  5d62d0:	eeb86ac6 	fsitos	s12, s12
  5d62d4:	eef85ae5 	fsitos	s11, s11
  5d62d8:	ee266a27 	fmuls	s12, s12, s15
  5d62dc:	ee655aa7 	fmuls	s11, s11, s15
  5d62e0:	ed866a01 	fsts	s12, [r6, #4]
  5d62e4:	ee277a27 	fmuls	s14, s14, s15
  5d62e8:	edc65a04 	fsts	s11, [r6, #16]
  5d62ec:	ee667aa7 	fmuls	s15, s13, s15
  5d62f0:	ed867a02 	fsts	s14, [r6, #8]
  5d62f4:	edc67a03 	fsts	s15, [r6, #12]
  5d62f8:	eafff722 	b	5d3f88 <_ZN7DayTime10UpdateInfoEv+0x568>
  5d62fc:	e1500008 	cmp	r0, r8
  5d6300:	9affff27 	bls	5d5fa4 <_ZN7DayTime10UpdateInfoEv+0x2584>
  5d6304:	e3052c00 	movw	r2, #23552	; 0x5c00
  5d6308:	e3a03000 	mov	r3, #0	; 0x0
  5d630c:	e3402526 	movt	r2, #1318	; 0x526
  5d6310:	eef78a00 	fconsts	s17, #112
  5d6314:	e0922008 	adds	r2, r2, r8
  5d6318:	e0a33009 	adc	r3, r3, r9
  5d631c:	e0520000 	subs	r0, r2, r0
  5d6320:	e0c31001 	sbc	r1, r3, r1
  5d6324:	ebf6b14e 	bl	382864 <__aeabi_l2f>
  5d6328:	e51f3420 	ldr	r3, [pc, #-1056]	; 5d5f10 <_ZN7DayTime10UpdateInfoEv+0x24f0>
  5d632c:	e7953003 	ldr	r3, [r5, r3]
  5d6330:	edd37a00 	flds	s15, [r3]
  5d6334:	eef87ae7 	fsitos	s15, s15
  5d6338:	ee060a10 	fmsr	s12, r0
  5d633c:	eec67a27 	fdivs	s15, s12, s15
  5d6340:	eafff670 	b	5d3d08 <_ZN7DayTime10UpdateInfoEv+0x2e8>
  5d6344:	0a0001b7 	beq	5d6a28 <_ZN7DayTime10UpdateInfoEv+0x3008>
  5d6348:	e51f3440 	ldr	r3, [pc, #-1088]	; 5d5f10 <_ZN7DayTime10UpdateInfoEv+0x24f0>
  5d634c:	e7953003 	ldr	r3, [r5, r3]
  5d6350:	e593c000 	ldr	ip, [r3]
  5d6354:	e1a0200c 	mov	r2, ip
  5d6358:	e1a03fc2 	asr	r3, r2, #31
  5d635c:	e0920008 	adds	r0, r2, r8
  5d6360:	e0a31009 	adc	r1, r3, r9
  5d6364:	eafff98d 	b	5d49a0 <_ZN7DayTime10UpdateInfoEv+0xf80>
  5d6368:	e28d2f7d 	add	r2, sp, #500	; 0x1f4
  5d636c:	e59710d8 	ldr	r1, [r7, #216]
  5d6370:	e1a00002 	mov	r0, r2
  5d6374:	e58d3024 	str	r3, [sp, #36]
  5d6378:	e58d2028 	str	r2, [sp, #40]
  5d637c:	eb030957 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  5d6380:	e59d2028 	ldr	r2, [sp, #40]
  5d6384:	e28da064 	add	sl, sp, #100	; 0x64
  5d6388:	e1a00002 	mov	r0, r2
  5d638c:	ebf87911 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  5d6390:	e59d3024 	ldr	r3, [sp, #36]
  5d6394:	e1a0000a 	mov	r0, sl
  5d6398:	e5cd30a4 	strb	r3, [sp, #164]
  5d639c:	ebf87a7b 	bl	3f4d90 <_ZN6glitch4core8CMatrix4IfE12makeIdentityEv>
  5d63a0:	e1a0000a 	mov	r0, sl
  5d63a4:	ebf87a79 	bl	3f4d90 <_ZN6glitch4core8CMatrix4IfE12makeIdentityEv>
  5d63a8:	e59d3024 	ldr	r3, [sp, #36]
  5d63ac:	e59d005c 	ldr	r0, [sp, #92]
  5d63b0:	eddd7a7d 	flds	s15, [sp, #500]
  5d63b4:	edcd7a21 	fsts	s15, [sp, #132]
  5d63b8:	eddd7a7e 	flds	s15, [sp, #504]
  5d63bc:	e5cd30a4 	strb	r3, [sp, #164]
  5d63c0:	edcd7a22 	fsts	s15, [sp, #136]
  5d63c4:	eddd7a7f 	flds	s15, [sp, #508]
  5d63c8:	edcd7a23 	fsts	s15, [sp, #140]
  5d63cc:	eb000883 	bl	5d85e0 <_ZNK5boost13intrusive_ptrIN6glitch5scene15CLightSceneNodeEEptEv>
  5d63d0:	e1a0100a 	mov	r1, sl
  5d63d4:	eb0305aa 	bl	697a84 <_ZN6glitch5scene10ISceneNode25setAbsoluteTransformationERKNS_4core8CMatrix4IfEE>
  5d63d8:	eafff6b1 	b	5d3ea4 <_ZN7DayTime10UpdateInfoEv+0x484>
  5d63dc:	ee7b7a67 	fsubs	s15, s22, s15
  5d63e0:	ee777aa7 	fadds	s15, s15, s15
  5d63e4:	ee277a87 	fmuls	s14, s15, s14
  5d63e8:	eddf7ae2 	flds	s15, [pc, #904]
  5d63ec:	ee677a27 	fmuls	s15, s14, s15
  5d63f0:	eefc7ae7 	ftouizs	s15, s15
  5d63f4:	ee172a90 	fmrs	r2, s15
  5d63f8:	e6ef2072 	uxtb	r2, r2
  5d63fc:	eafff8c1 	b	5d4708 <_ZN7DayTime10UpdateInfoEv+0xce8>
  5d6400:	ed946a15 	flds	s12, [r4, #84]
  5d6404:	ee266a07 	fmuls	s12, s12, s14
  5d6408:	eeb49ac6 	fcmpes	s18, s12
  5d640c:	eef1fa10 	fmstat
  5d6410:	bafffa2e 	blt	5d4cd0 <_ZN7DayTime10UpdateInfoEv+0x12b0>
  5d6414:	ed946a16 	flds	s12, [r4, #88]
  5d6418:	ee267a07 	fmuls	s14, s12, s14
  5d641c:	eeb49ac7 	fcmpes	s18, s14
  5d6420:	eef1fa10 	fmstat
  5d6424:	4d9f7ad4 	fldsmi	s14, [pc, #848]
  5d6428:	4e476a87 	fmacsmi	s13, s15, s14
  5d642c:	4dc46a01 	fstsmi	s13, [r4, #4]
  5d6430:	eafffa26 	b	5d4cd0 <_ZN7DayTime10UpdateInfoEv+0x12b0>
  5d6434:	e59f0348 	ldr	r0, [pc, #840]	; 5d6784 <_ZN7DayTime10UpdateInfoEv+0x2d64>
  5d6438:	e3a010a6 	mov	r1, #166	; 0xa6
  5d643c:	e59f2344 	ldr	r2, [pc, #836]	; 5d6788 <_ZN7DayTime10UpdateInfoEv+0x2d68>
  5d6440:	e59f3344 	ldr	r3, [pc, #836]	; 5d678c <_ZN7DayTime10UpdateInfoEv+0x2d6c>
  5d6444:	e08f0000 	add	r0, pc, r0
  5d6448:	e08f2002 	add	r2, pc, r2
  5d644c:	e08f3003 	add	r3, pc, r3
  5d6450:	ebf66bca 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6454:	e59d205c 	ldr	r2, [sp, #92]
  5d6458:	e5923004 	ldr	r3, [r2, #4]
  5d645c:	eafff6e5 	b	5d3ff8 <_ZN7DayTime10UpdateInfoEv+0x5d8>
  5d6460:	e59f0328 	ldr	r0, [pc, #808]	; 5d6790 <_ZN7DayTime10UpdateInfoEv+0x2d70>
  5d6464:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6468:	e59f2324 	ldr	r2, [pc, #804]	; 5d6794 <_ZN7DayTime10UpdateInfoEv+0x2d74>
  5d646c:	e59f3324 	ldr	r3, [pc, #804]	; 5d6798 <_ZN7DayTime10UpdateInfoEv+0x2d78>
  5d6470:	e08f0000 	add	r0, pc, r0
  5d6474:	e08f2002 	add	r2, pc, r2
  5d6478:	e08f3003 	add	r3, pc, r3
  5d647c:	ebf66bbf 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6480:	e5943100 	ldr	r3, [r4, #256]
  5d6484:	eafff65b 	b	5d3df8 <_ZN7DayTime10UpdateInfoEv+0x3d8>
  5d6488:	ed9f5bb8 	vldr	d5, [pc, #736]	; 5d6770 <_ZN7DayTime10UpdateInfoEv+0x2d50>
  5d648c:	eeb46bc5 	fcmped	d6, d5
  5d6490:	eef1fa10 	fmstat
  5d6494:	dafff997 	ble	5d4af8 <_ZN7DayTime10UpdateInfoEv+0x10d8>
  5d6498:	ed9f7ab8 	flds	s14, [pc, #736]
  5d649c:	eefa6a04 	fconsts	s13, #164
  5d64a0:	ee388a47 	fsubs	s16, s16, s14
  5d64a4:	eeb77a00 	fconsts	s14, #112
  5d64a8:	ee087a26 	fmacs	s14, s16, s13
  5d64ac:	ee677a27 	fmuls	s15, s14, s15
  5d64b0:	edc37a00 	fsts	s15, [r3]
  5d64b4:	eafff98f 	b	5d4af8 <_ZN7DayTime10UpdateInfoEv+0x10d8>
  5d64b8:	e59f02dc 	ldr	r0, [pc, #732]	; 5d679c <_ZN7DayTime10UpdateInfoEv+0x2d7c>
  5d64bc:	e3a010a6 	mov	r1, #166	; 0xa6
  5d64c0:	e59f22d8 	ldr	r2, [pc, #728]	; 5d67a0 <_ZN7DayTime10UpdateInfoEv+0x2d80>
  5d64c4:	e59f32d8 	ldr	r3, [pc, #728]	; 5d67a4 <_ZN7DayTime10UpdateInfoEv+0x2d84>
  5d64c8:	e08f0000 	add	r0, pc, r0
  5d64cc:	e08f2002 	add	r2, pc, r2
  5d64d0:	e08f3003 	add	r3, pc, r3
  5d64d4:	ebf66ba9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d64d8:	eafff650 	b	5d3e20 <_ZN7DayTime10UpdateInfoEv+0x400>
  5d64dc:	ed947a28 	flds	s14, [r4, #160]
  5d64e0:	eeb47ac9 	fcmpes	s14, s18
  5d64e4:	eef1fa10 	fmstat
  5d64e8:	4e777ac7 	fsubsmi	s15, s15, s14
  5d64ec:	4dd46a2a 	fldsmi	s13, [r4, #168]
  5d64f0:	4e397a47 	fsubsmi	s14, s18, s14
  5d64f4:	4ec77a27 	fdivsmi	s15, s14, s15
  5d64f8:	4eb77a00 	fconstsmi	s14, #112
  5d64fc:	4e777a67 	fsubsmi	s15, s14, s15
  5d6500:	5eb77a00 	fconstspl	s14, #112
  5d6504:	4e277aa6 	fmulsmi	s14, s15, s13
  5d6508:	eafff875 	b	5d46e4 <_ZN7DayTime10UpdateInfoEv+0xcc4>
  5d650c:	e1500008 	cmp	r0, r8
  5d6510:	9afffc53 	bls	5d5664 <_ZN7DayTime10UpdateInfoEv+0x1c44>
  5d6514:	eafff90a 	b	5d4944 <_ZN7DayTime10UpdateInfoEv+0xf24>
  5d6518:	e59f0288 	ldr	r0, [pc, #648]	; 5d67a8 <_ZN7DayTime10UpdateInfoEv+0x2d88>
  5d651c:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6520:	e59f2284 	ldr	r2, [pc, #644]	; 5d67ac <_ZN7DayTime10UpdateInfoEv+0x2d8c>
  5d6524:	e59f3284 	ldr	r3, [pc, #644]	; 5d67b0 <_ZN7DayTime10UpdateInfoEv+0x2d90>
  5d6528:	e08f0000 	add	r0, pc, r0
  5d652c:	e08f2002 	add	r2, pc, r2
  5d6530:	e08f3003 	add	r3, pc, r3
  5d6534:	ebf66b91 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6538:	e5948180 	ldr	r8, [r4, #384]
  5d653c:	eafff7c5 	b	5d4458 <_ZN7DayTime10UpdateInfoEv+0xa38>
  5d6540:	e59f026c 	ldr	r0, [pc, #620]	; 5d67b4 <_ZN7DayTime10UpdateInfoEv+0x2d94>
  5d6544:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6548:	e59f2268 	ldr	r2, [pc, #616]	; 5d67b8 <_ZN7DayTime10UpdateInfoEv+0x2d98>
  5d654c:	e59f3268 	ldr	r3, [pc, #616]	; 5d67bc <_ZN7DayTime10UpdateInfoEv+0x2d9c>
  5d6550:	e08f0000 	add	r0, pc, r0
  5d6554:	e08f2002 	add	r2, pc, r2
  5d6558:	e08f3003 	add	r3, pc, r3
  5d655c:	ebf66b87 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6560:	e5948180 	ldr	r8, [r4, #384]
  5d6564:	eafffa6b 	b	5d4f18 <_ZN7DayTime10UpdateInfoEv+0x14f8>
  5d6568:	e1520008 	cmp	r2, r8
  5d656c:	9afff8ea 	bls	5d491c <_ZN7DayTime10UpdateInfoEv+0xefc>
  5d6570:	eafff8c3 	b	5d4884 <_ZN7DayTime10UpdateInfoEv+0xe64>
  5d6574:	e59f0244 	ldr	r0, [pc, #580]	; 5d67c0 <_ZN7DayTime10UpdateInfoEv+0x2da0>
  5d6578:	e3a010a6 	mov	r1, #166	; 0xa6
  5d657c:	e59f2240 	ldr	r2, [pc, #576]	; 5d67c4 <_ZN7DayTime10UpdateInfoEv+0x2da4>
  5d6580:	e59f3240 	ldr	r3, [pc, #576]	; 5d67c8 <_ZN7DayTime10UpdateInfoEv+0x2da8>
  5d6584:	e08f0000 	add	r0, pc, r0
  5d6588:	e08f2002 	add	r2, pc, r2
  5d658c:	e08f3003 	add	r3, pc, r3
  5d6590:	ebf66b7a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6594:	e5946100 	ldr	r6, [r4, #256]
  5d6598:	eafffb67 	b	5d533c <_ZN7DayTime10UpdateInfoEv+0x191c>
  5d659c:	e59f0228 	ldr	r0, [pc, #552]	; 5d67cc <_ZN7DayTime10UpdateInfoEv+0x2dac>
  5d65a0:	e3a010a6 	mov	r1, #166	; 0xa6
  5d65a4:	e59f2224 	ldr	r2, [pc, #548]	; 5d67d0 <_ZN7DayTime10UpdateInfoEv+0x2db0>
  5d65a8:	e59f3224 	ldr	r3, [pc, #548]	; 5d67d4 <_ZN7DayTime10UpdateInfoEv+0x2db4>
  5d65ac:	e08f0000 	add	r0, pc, r0
  5d65b0:	e08f2002 	add	r2, pc, r2
  5d65b4:	e08f3003 	add	r3, pc, r3
  5d65b8:	ebf66b70 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d65bc:	e596310c 	ldr	r3, [r6, #268]
  5d65c0:	eafffb60 	b	5d5348 <_ZN7DayTime10UpdateInfoEv+0x1928>
  5d65c4:	e59f020c 	ldr	r0, [pc, #524]	; 5d67d8 <_ZN7DayTime10UpdateInfoEv+0x2db8>
  5d65c8:	e3a010a6 	mov	r1, #166	; 0xa6
  5d65cc:	e59f2208 	ldr	r2, [pc, #520]	; 5d67dc <_ZN7DayTime10UpdateInfoEv+0x2dbc>
  5d65d0:	e59f3208 	ldr	r3, [pc, #520]	; 5d67e0 <_ZN7DayTime10UpdateInfoEv+0x2dc0>
  5d65d4:	e08f0000 	add	r0, pc, r0
  5d65d8:	e08f2002 	add	r2, pc, r2
  5d65dc:	e08f3003 	add	r3, pc, r3
  5d65e0:	ebf66b66 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d65e4:	e5946100 	ldr	r6, [r4, #256]
  5d65e8:	eafffb71 	b	5d53b4 <_ZN7DayTime10UpdateInfoEv+0x1994>
  5d65ec:	e59f01f0 	ldr	r0, [pc, #496]	; 5d67e4 <_ZN7DayTime10UpdateInfoEv+0x2dc4>
  5d65f0:	e3a010a6 	mov	r1, #166	; 0xa6
  5d65f4:	e59f21ec 	ldr	r2, [pc, #492]	; 5d67e8 <_ZN7DayTime10UpdateInfoEv+0x2dc8>
  5d65f8:	e59f31ec 	ldr	r3, [pc, #492]	; 5d67ec <_ZN7DayTime10UpdateInfoEv+0x2dcc>
  5d65fc:	e08f0000 	add	r0, pc, r0
  5d6600:	e08f2002 	add	r2, pc, r2
  5d6604:	e08f3003 	add	r3, pc, r3
  5d6608:	ebf66b5c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d660c:	e596310c 	ldr	r3, [r6, #268]
  5d6610:	eafffb6a 	b	5d53c0 <_ZN7DayTime10UpdateInfoEv+0x19a0>
  5d6614:	e59f01d4 	ldr	r0, [pc, #468]	; 5d67f0 <_ZN7DayTime10UpdateInfoEv+0x2dd0>
  5d6618:	e3a010a6 	mov	r1, #166	; 0xa6
  5d661c:	e59f21d0 	ldr	r2, [pc, #464]	; 5d67f4 <_ZN7DayTime10UpdateInfoEv+0x2dd4>
  5d6620:	e59f31d0 	ldr	r3, [pc, #464]	; 5d67f8 <_ZN7DayTime10UpdateInfoEv+0x2dd8>
  5d6624:	e08f0000 	add	r0, pc, r0
  5d6628:	e08f2002 	add	r2, pc, r2
  5d662c:	e08f3003 	add	r3, pc, r3
  5d6630:	ebf66b52 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6634:	eafffb0c 	b	5d526c <_ZN7DayTime10UpdateInfoEv+0x184c>
  5d6638:	e59f01bc 	ldr	r0, [pc, #444]	; 5d67fc <_ZN7DayTime10UpdateInfoEv+0x2ddc>
  5d663c:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6640:	e59f21b8 	ldr	r2, [pc, #440]	; 5d6800 <_ZN7DayTime10UpdateInfoEv+0x2de0>
  5d6644:	e59f31b8 	ldr	r3, [pc, #440]	; 5d6804 <_ZN7DayTime10UpdateInfoEv+0x2de4>
  5d6648:	e08f0000 	add	r0, pc, r0
  5d664c:	e08f2002 	add	r2, pc, r2
  5d6650:	e08f3003 	add	r3, pc, r3
  5d6654:	ebf66b49 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6658:	e5940100 	ldr	r0, [r4, #256]
  5d665c:	eafffb30 	b	5d5324 <_ZN7DayTime10UpdateInfoEv+0x1904>
  5d6660:	e59f01a0 	ldr	r0, [pc, #416]	; 5d6808 <_ZN7DayTime10UpdateInfoEv+0x2de8>
  5d6664:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6668:	e59f219c 	ldr	r2, [pc, #412]	; 5d680c <_ZN7DayTime10UpdateInfoEv+0x2dec>
  5d666c:	e59f319c 	ldr	r3, [pc, #412]	; 5d6810 <_ZN7DayTime10UpdateInfoEv+0x2df0>
  5d6670:	e08f0000 	add	r0, pc, r0
  5d6674:	e08f2002 	add	r2, pc, r2
  5d6678:	e08f3003 	add	r3, pc, r3
  5d667c:	ebf66b3f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6680:	eafffb6b 	b	5d5434 <_ZN7DayTime10UpdateInfoEv+0x1a14>
  5d6684:	eeb05a49 	fcpys	s10, s18
  5d6688:	ed9fcaae 	flds	s24, [pc, #696]
  5d668c:	ee075a8c 	fmacs	s10, s15, s24
  5d6690:	eeb0ca45 	fcpys	s24, s10
  5d6694:	ebfcf046 	bl	5127b4 <_ZN19SunOcclusionManager11GetInstanceEv>
  5d6698:	e3a01000 	mov	r1, #0	; 0x0
  5d669c:	ebfcf133 	bl	512b70 <_ZN19SunOcclusionManager13setCurrentSetEi>
  5d66a0:	eafffabe 	b	5d51a0 <_ZN7DayTime10UpdateInfoEv+0x1780>
  5d66a4:	e59f3168 	ldr	r3, [pc, #360]	; 5d6814 <_ZN7DayTime10UpdateInfoEv+0x2df4>
  5d66a8:	e28d7f8b 	add	r7, sp, #556	; 0x22c
  5d66ac:	e1a00007 	mov	r0, r7
  5d66b0:	e1a01006 	mov	r1, r6
  5d66b4:	e7953003 	ldr	r3, [r5, r3]
  5d66b8:	e5932000 	ldr	r2, [r3]
  5d66bc:	eb0308bf 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  5d66c0:	e1a00007 	mov	r0, r7
  5d66c4:	e59db22c 	ldr	fp, [sp, #556]
  5d66c8:	ebf8797c 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  5d66cc:	eafff5a6 	b	5d3d6c <_ZN7DayTime10UpdateInfoEv+0x34c>
  5d66d0:	e59f2140 	ldr	r2, [pc, #320]	; 5d6818 <_ZN7DayTime10UpdateInfoEv+0x2df8>
  5d66d4:	e28d7f89 	add	r7, sp, #548	; 0x224
  5d66d8:	e1a00007 	mov	r0, r7
  5d66dc:	e1a01006 	mov	r1, r6
  5d66e0:	e08f2002 	add	r2, pc, r2
  5d66e4:	eb0308b5 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  5d66e8:	e1a00007 	mov	r0, r7
  5d66ec:	e59d7224 	ldr	r7, [sp, #548]
  5d66f0:	ebf87972 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  5d66f4:	eafff5bc 	b	5d3dec <_ZN7DayTime10UpdateInfoEv+0x3cc>
  5d66f8:	eef05a49 	fcpys	s11, s18
  5d66fc:	ed9fca91 	flds	s24, [pc, #580]
  5d6700:	e3a07003 	mov	r7, #3	; 0x3
  5d6704:	ee465a0c 	fmacs	s11, s12, s24
  5d6708:	eeb0ca65 	fcpys	s24, s11
  5d670c:	ebfcf028 	bl	5127b4 <_ZN19SunOcclusionManager11GetInstanceEv>
  5d6710:	e3a01002 	mov	r1, #2	; 0x2
  5d6714:	ebfcf115 	bl	512b70 <_ZN19SunOcclusionManager13setCurrentSetEi>
  5d6718:	eafffaa1 	b	5d51a4 <_ZN7DayTime10UpdateInfoEv+0x1784>
  5d671c:	e59f00f8 	ldr	r0, [pc, #248]	; 5d681c <_ZN7DayTime10UpdateInfoEv+0x2dfc>
  5d6720:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6724:	e59f20f4 	ldr	r2, [pc, #244]	; 5d6820 <_ZN7DayTime10UpdateInfoEv+0x2e00>
  5d6728:	e59f30f4 	ldr	r3, [pc, #244]	; 5d6824 <_ZN7DayTime10UpdateInfoEv+0x2e04>
  5d672c:	e08f0000 	add	r0, pc, r0
  5d6730:	e08f2002 	add	r2, pc, r2
  5d6734:	e08f3003 	add	r3, pc, r3
  5d6738:	ebf66b10 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d673c:	e598310c 	ldr	r3, [r8, #268]
  5d6740:	eafff747 	b	5d4464 <_ZN7DayTime10UpdateInfoEv+0xa44>
  5d6744:	e59f00dc 	ldr	r0, [pc, #220]	; 5d6828 <_ZN7DayTime10UpdateInfoEv+0x2e08>
  5d6748:	e3a010a6 	mov	r1, #166	; 0xa6
  5d674c:	e59f20d8 	ldr	r2, [pc, #216]	; 5d682c <_ZN7DayTime10UpdateInfoEv+0x2e0c>
  5d6750:	e59f30d8 	ldr	r3, [pc, #216]	; 5d6830 <_ZN7DayTime10UpdateInfoEv+0x2e10>
  5d6754:	e08f0000 	add	r0, pc, r0
  5d6758:	e08f2002 	add	r2, pc, r2
  5d675c:	e08f3003 	add	r3, pc, r3
  5d6760:	ebf66b06 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6764:	e5983108 	ldr	r3, [r8, #264]
  5d6768:	eafff9ed 	b	5d4f24 <_ZN7DayTime10UpdateInfoEv+0x1504>
  5d676c:	e320f000 	nop	{0}
  5d6770:	cccccccd 	.word	0xcccccccd
  5d6774:	3feccccc 	.word	0x3feccccc
  5d6778:	437f0000 	.word	0x437f0000
  5d677c:	bf4ccccd 	.word	0xbf4ccccd
  5d6780:	3f666666 	.word	0x3f666666
  5d6784:	00753950 	.word	0x00753950
  5d6788:	0077c098 	.word	0x0077c098
  5d678c:	00753984 	.word	0x00753984
  5d6790:	00753924 	.word	0x00753924
  5d6794:	0077c06c 	.word	0x0077c06c
  5d6798:	00753958 	.word	0x00753958
  5d679c:	007538cc 	.word	0x007538cc
  5d67a0:	0077bf20 	.word	0x0077bf20
  5d67a4:	00753900 	.word	0x00753900
  5d67a8:	0075386c 	.word	0x0075386c
  5d67ac:	0077bf64 	.word	0x0077bf64
  5d67b0:	007538a0 	.word	0x007538a0
  5d67b4:	00753844 	.word	0x00753844
  5d67b8:	0077bf3c 	.word	0x0077bf3c
  5d67bc:	00753878 	.word	0x00753878
  5d67c0:	00753810 	.word	0x00753810
  5d67c4:	0077bf58 	.word	0x0077bf58
  5d67c8:	00753844 	.word	0x00753844
  5d67cc:	007537e8 	.word	0x007537e8
  5d67d0:	0077be3c 	.word	0x0077be3c
  5d67d4:	0075381c 	.word	0x0075381c
  5d67d8:	007537c0 	.word	0x007537c0
  5d67dc:	0077bf08 	.word	0x0077bf08
  5d67e0:	007537f4 	.word	0x007537f4
  5d67e4:	00753798 	.word	0x00753798
  5d67e8:	0077bdec 	.word	0x0077bdec
  5d67ec:	007537cc 	.word	0x007537cc
  5d67f0:	00753770 	.word	0x00753770
  5d67f4:	0077bdc4 	.word	0x0077bdc4
  5d67f8:	007537a4 	.word	0x007537a4
  5d67fc:	0075374c 	.word	0x0075374c
  5d6800:	0077be94 	.word	0x0077be94
  5d6804:	00753780 	.word	0x00753780
  5d6808:	00753724 	.word	0x00753724
  5d680c:	0077bd78 	.word	0x0077bd78
  5d6810:	00753758 	.word	0x00753758
  5d6814:	00002850 	.word	0x00002850
  5d6818:	0077c2ac 	.word	0x0077c2ac
  5d681c:	00753668 	.word	0x00753668
  5d6820:	0077be0c 	.word	0x0077be0c
  5d6824:	0075369c 	.word	0x0075369c
  5d6828:	00753640 	.word	0x00753640
  5d682c:	0077bde4 	.word	0x0077bde4
  5d6830:	00753674 	.word	0x00753674
  5d6834:	00753324 	.word	0x00753324
  5d6838:	0077b978 	.word	0x0077b978
  5d683c:	00753358 	.word	0x00753358
  5d6840:	007532f0 	.word	0x007532f0
  5d6844:	0077ba38 	.word	0x0077ba38
  5d6848:	00753324 	.word	0x00753324
  5d684c:	007532c8 	.word	0x007532c8
  5d6850:	0077ba10 	.word	0x0077ba10
  5d6854:	007532fc 	.word	0x007532fc
  5d6858:	007532a0 	.word	0x007532a0
  5d685c:	0077b9e8 	.word	0x0077b9e8
  5d6860:	007532d4 	.word	0x007532d4
  5d6864:	00753278 	.word	0x00753278
  5d6868:	0077b8cc 	.word	0x0077b8cc
  5d686c:	007532ac 	.word	0x007532ac
  5d6870:	0075324c 	.word	0x0075324c
  5d6874:	0077b994 	.word	0x0077b994
  5d6878:	00753280 	.word	0x00753280
  5d687c:	00753224 	.word	0x00753224
  5d6880:	0077b878 	.word	0x0077b878
  5d6884:	00753258 	.word	0x00753258
  5d6888:	007531f8 	.word	0x007531f8
  5d688c:	0077b940 	.word	0x0077b940
  5d6890:	0075322c 	.word	0x0075322c
  5d6894:	007531d0 	.word	0x007531d0
  5d6898:	0077b824 	.word	0x0077b824
  5d689c:	00753204 	.word	0x00753204
  5d68a0:	007531a4 	.word	0x007531a4
  5d68a4:	0077b7f8 	.word	0x0077b7f8
  5d68a8:	007531d8 	.word	0x007531d8
  5d68ac:	00753180 	.word	0x00753180
  5d68b0:	0077b8c8 	.word	0x0077b8c8
  5d68b4:	007531b4 	.word	0x007531b4
  5d68b8:	00753158 	.word	0x00753158
  5d68bc:	0077b7ac 	.word	0x0077b7ac
  5d68c0:	00753188 	.word	0x00753188
  5d68c4:	00753128 	.word	0x00753128
  5d68c8:	0077b870 	.word	0x0077b870
  5d68cc:	00753158 	.word	0x00753158
  5d68d0:	007530f8 	.word	0x007530f8
  5d68d4:	0077b74c 	.word	0x0077b74c
  5d68d8:	0075312c 	.word	0x0075312c
  5d68dc:	007530b8 	.word	0x007530b8
  5d68e0:	0077b900 	.word	0x0077b900
  5d68e4:	007530ec 	.word	0x007530ec
  5d68e8:	00753090 	.word	0x00753090
  5d68ec:	0077b8d8 	.word	0x0077b8d8
  5d68f0:	007530c4 	.word	0x007530c4
  5d68f4:	00753068 	.word	0x00753068
  5d68f8:	0077b854 	.word	0x0077b854
  5d68fc:	0075309c 	.word	0x0075309c
  5d6900:	00753040 	.word	0x00753040
  5d6904:	0077b6e4 	.word	0x0077b6e4
  5d6908:	00753074 	.word	0x00753074
  5d690c:	00753018 	.word	0x00753018
  5d6910:	0077b860 	.word	0x0077b860
  5d6914:	0075304c 	.word	0x0075304c
  5d6918:	00752ff0 	.word	0x00752ff0
  5d691c:	0077b7dc 	.word	0x0077b7dc
  5d6920:	00753024 	.word	0x00753024
  5d6924:	00752fc8 	.word	0x00752fc8
  5d6928:	0077b810 	.word	0x0077b810
  5d692c:	00752ffc 	.word	0x00752ffc
  5d6930:	00752fa0 	.word	0x00752fa0
  5d6934:	0077b5f4 	.word	0x0077b5f4
  5d6938:	00752fd4 	.word	0x00752fd4
  5d693c:	00752f7c 	.word	0x00752f7c
  5d6940:	0077b5d0 	.word	0x0077b5d0
  5d6944:	00752fb0 	.word	0x00752fb0
  5d6948:	ca5bba00 	.word	0xca5bba00
  5d694c:	3e4ccccd 	.word	0x3e4ccccd
  5d6950:	ebfcab13 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5d6954:	e3a01006 	mov	r1, #6	; 0x6
  5d6958:	ebfcae14 	bl	5021b0 <_ZNK13CameraManager14isActiveCameraEi>
  5d695c:	e3500000 	cmp	r0, #0	; 0x0
  5d6960:	0a000047 	beq	5d6a84 <_ZN7DayTime10UpdateInfoEv+0x3064>
  5d6964:	e58d8064 	str	r8, [sp, #100]
  5d6968:	e3a03001 	mov	r3, #1	; 0x1
  5d696c:	e58d8068 	str	r8, [sp, #104]
  5d6970:	e28d9064 	add	r9, sp, #100	; 0x64
  5d6974:	e58d806c 	str	r8, [sp, #108]
  5d6978:	e3061164 	movw	r1, #24932	; 0x6164
  5d697c:	e59d0048 	ldr	r0, [sp, #72]
  5d6980:	e1a02009 	mov	r2, r9
  5d6984:	e5c43040 	strb	r3, [r4, #64]
  5d6988:	e3461265 	movt	r1, #25189	; 0x6265
  5d698c:	e59d3048 	ldr	r3, [sp, #72]
  5d6990:	e593c000 	ldr	ip, [r3]
  5d6994:	e28430f4 	add	r3, r4, #244	; 0xf4
  5d6998:	e1a0e00f 	mov	lr, pc
  5d699c:	e59cf024 	ldr	pc, [ip, #36]
  5d69a0:	e59d3064 	ldr	r3, [sp, #100]
  5d69a4:	e59d2068 	ldr	r2, [sp, #104]
  5d69a8:	e0632002 	rsb	r2, r3, r2
  5d69ac:	e1b02122 	lsrs	r2, r2, #2
  5d69b0:	0afff791 	beq	5d47fc <_ZN7DayTime10UpdateInfoEv+0xddc>
  5d69b4:	eef6aa00 	fconsts	s21, #96
  5d69b8:	e28daf6b 	add	sl, sp, #428	; 0x1ac
  5d69bc:	e7933108 	ldr	r3, [r3, r8, lsl #2]
  5d69c0:	e1a0100a 	mov	r1, sl
  5d69c4:	e2888001 	add	r8, r8, #1	; 0x1
  5d69c8:	e1a00003 	mov	r0, r3
  5d69cc:	e5933000 	ldr	r3, [r3]
  5d69d0:	e5933098 	ldr	r3, [r3, #152]
  5d69d4:	edcdaa6b 	fsts	s21, [sp, #428]
  5d69d8:	edcdaa6c 	fsts	s21, [sp, #432]
  5d69dc:	edcdaa6d 	fsts	s21, [sp, #436]
  5d69e0:	e12fff33 	blx	r3
  5d69e4:	e59d3064 	ldr	r3, [sp, #100]
  5d69e8:	e59d2068 	ldr	r2, [sp, #104]
  5d69ec:	e0632002 	rsb	r2, r3, r2
  5d69f0:	e1580142 	cmp	r8, r2, asr #2
  5d69f4:	3afffff0 	bcc	5d69bc <_ZN7DayTime10UpdateInfoEv+0x2f9c>
  5d69f8:	eafff77f 	b	5d47fc <_ZN7DayTime10UpdateInfoEv+0xddc>
  5d69fc:	eef06a49 	fcpys	s13, s18
  5d6a00:	ed1fca30 	flds	s24, [pc, #-192]
  5d6a04:	ed5f7a30 	flds	s15, [pc, #-192]
  5d6a08:	edc47a01 	fsts	s15, [r4, #4]
  5d6a0c:	e3a07002 	mov	r7, #2	; 0x2
  5d6a10:	ee466a0c 	fmacs	s13, s12, s24
  5d6a14:	eeb0ca66 	fcpys	s24, s13
  5d6a18:	ebfcef65 	bl	5127b4 <_ZN19SunOcclusionManager11GetInstanceEv>
  5d6a1c:	e3a01002 	mov	r1, #2	; 0x2
  5d6a20:	ebfcf052 	bl	512b70 <_ZN19SunOcclusionManager13setCurrentSetEi>
  5d6a24:	eafff9de 	b	5d51a4 <_ZN7DayTime10UpdateInfoEv+0x1784>
  5d6a28:	e15a0008 	cmp	sl, r8
  5d6a2c:	8afff7cc 	bhi	5d4964 <_ZN7DayTime10UpdateInfoEv+0xf44>
  5d6a30:	eafffe44 	b	5d6348 <_ZN7DayTime10UpdateInfoEv+0x2928>
  5d6a34:	eeb07a49 	fcpys	s14, s18
  5d6a38:	ed1fca3e 	flds	s24, [pc, #-248]
  5d6a3c:	ed5f7a3e 	flds	s15, [pc, #-248]
  5d6a40:	edc47a01 	fsts	s15, [r4, #4]
  5d6a44:	e3a07001 	mov	r7, #1	; 0x1
  5d6a48:	ee067a0c 	fmacs	s14, s12, s24
  5d6a4c:	eeb0ca47 	fcpys	s24, s14
  5d6a50:	ebfcef57 	bl	5127b4 <_ZN19SunOcclusionManager11GetInstanceEv>
  5d6a54:	e3a01001 	mov	r1, #1	; 0x1
  5d6a58:	ebfcf044 	bl	512b70 <_ZN19SunOcclusionManager13setCurrentSetEi>
  5d6a5c:	eafff9d0 	b	5d51a4 <_ZN7DayTime10UpdateInfoEv+0x1784>
  5d6a60:	e51f0234 	ldr	r0, [pc, #-564]	; 5d6834 <_ZN7DayTime10UpdateInfoEv+0x2e14>
  5d6a64:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6a68:	e51f2238 	ldr	r2, [pc, #-568]	; 5d6838 <_ZN7DayTime10UpdateInfoEv+0x2e18>
  5d6a6c:	e51f3238 	ldr	r3, [pc, #-568]	; 5d683c <_ZN7DayTime10UpdateInfoEv+0x2e1c>
  5d6a70:	e08f0000 	add	r0, pc, r0
  5d6a74:	e08f2002 	add	r2, pc, r2
  5d6a78:	e08f3003 	add	r3, pc, r3
  5d6a7c:	ebf66a3f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6a80:	eafffbb1 	b	5d594c <_ZN7DayTime10UpdateInfoEv+0x1f2c>
  5d6a84:	e5d43040 	ldrb	r3, [r4, #64]
  5d6a88:	e3530000 	cmp	r3, #0	; 0x0
  5d6a8c:	0afff75c 	beq	5d4804 <_ZN7DayTime10UpdateInfoEv+0xde4>
  5d6a90:	eafff730 	b	5d4758 <_ZN7DayTime10UpdateInfoEv+0xd38>
  5d6a94:	e51f025c 	ldr	r0, [pc, #-604]	; 5d6840 <_ZN7DayTime10UpdateInfoEv+0x2e20>
  5d6a98:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6a9c:	e51f2260 	ldr	r2, [pc, #-608]	; 5d6844 <_ZN7DayTime10UpdateInfoEv+0x2e24>
  5d6aa0:	e51f3260 	ldr	r3, [pc, #-608]	; 5d6848 <_ZN7DayTime10UpdateInfoEv+0x2e28>
  5d6aa4:	e08f0000 	add	r0, pc, r0
  5d6aa8:	e08f2002 	add	r2, pc, r2
  5d6aac:	e08f3003 	add	r3, pc, r3
  5d6ab0:	ebf66a32 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6ab4:	e594b104 	ldr	fp, [r4, #260]
  5d6ab8:	eafffce5 	b	5d5e54 <_ZN7DayTime10UpdateInfoEv+0x2434>
  5d6abc:	e51f0278 	ldr	r0, [pc, #-632]	; 5d684c <_ZN7DayTime10UpdateInfoEv+0x2e2c>
  5d6ac0:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6ac4:	e51f227c 	ldr	r2, [pc, #-636]	; 5d6850 <_ZN7DayTime10UpdateInfoEv+0x2e30>
  5d6ac8:	e51f327c 	ldr	r3, [pc, #-636]	; 5d6854 <_ZN7DayTime10UpdateInfoEv+0x2e34>
  5d6acc:	e08f0000 	add	r0, pc, r0
  5d6ad0:	e08f2002 	add	r2, pc, r2
  5d6ad4:	e08f3003 	add	r3, pc, r3
  5d6ad8:	ebf66a28 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6adc:	e5940104 	ldr	r0, [r4, #260]
  5d6ae0:	eafffcd6 	b	5d5e40 <_ZN7DayTime10UpdateInfoEv+0x2420>
  5d6ae4:	e51f0294 	ldr	r0, [pc, #-660]	; 5d6858 <_ZN7DayTime10UpdateInfoEv+0x2e38>
  5d6ae8:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6aec:	e51f2298 	ldr	r2, [pc, #-664]	; 5d685c <_ZN7DayTime10UpdateInfoEv+0x2e3c>
  5d6af0:	e51f3298 	ldr	r3, [pc, #-664]	; 5d6860 <_ZN7DayTime10UpdateInfoEv+0x2e40>
  5d6af4:	e08f0000 	add	r0, pc, r0
  5d6af8:	e08f2002 	add	r2, pc, r2
  5d6afc:	e08f3003 	add	r3, pc, r3
  5d6b00:	ebf66a1e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6b04:	e594b100 	ldr	fp, [r4, #256]
  5d6b08:	eafffcbd 	b	5d5e04 <_ZN7DayTime10UpdateInfoEv+0x23e4>
  5d6b0c:	e51f02b0 	ldr	r0, [pc, #-688]	; 5d6864 <_ZN7DayTime10UpdateInfoEv+0x2e44>
  5d6b10:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6b14:	e51f22b4 	ldr	r2, [pc, #-692]	; 5d6868 <_ZN7DayTime10UpdateInfoEv+0x2e48>
  5d6b18:	e51f32b4 	ldr	r3, [pc, #-692]	; 5d686c <_ZN7DayTime10UpdateInfoEv+0x2e4c>
  5d6b1c:	e08f0000 	add	r0, pc, r0
  5d6b20:	e08f2002 	add	r2, pc, r2
  5d6b24:	e08f3003 	add	r3, pc, r3
  5d6b28:	ebf66a14 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6b2c:	e59b310c 	ldr	r3, [fp, #268]
  5d6b30:	e594b100 	ldr	fp, [r4, #256]
  5d6b34:	eafffc96 	b	5d5d94 <_ZN7DayTime10UpdateInfoEv+0x2374>
  5d6b38:	e51f02d0 	ldr	r0, [pc, #-720]	; 5d6870 <_ZN7DayTime10UpdateInfoEv+0x2e50>
  5d6b3c:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6b40:	e51f22d4 	ldr	r2, [pc, #-724]	; 5d6874 <_ZN7DayTime10UpdateInfoEv+0x2e54>
  5d6b44:	e51f32d4 	ldr	r3, [pc, #-724]	; 5d6878 <_ZN7DayTime10UpdateInfoEv+0x2e58>
  5d6b48:	e08f0000 	add	r0, pc, r0
  5d6b4c:	e08f2002 	add	r2, pc, r2
  5d6b50:	e08f3003 	add	r3, pc, r3
  5d6b54:	ebf66a09 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6b58:	e594b100 	ldr	fp, [r4, #256]
  5d6b5c:	eafffc89 	b	5d5d88 <_ZN7DayTime10UpdateInfoEv+0x2368>
  5d6b60:	e51f02ec 	ldr	r0, [pc, #-748]	; 5d687c <_ZN7DayTime10UpdateInfoEv+0x2e5c>
  5d6b64:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6b68:	e51f22f0 	ldr	r2, [pc, #-752]	; 5d6880 <_ZN7DayTime10UpdateInfoEv+0x2e60>
  5d6b6c:	e51f32f0 	ldr	r3, [pc, #-752]	; 5d6884 <_ZN7DayTime10UpdateInfoEv+0x2e64>
  5d6b70:	e08f0000 	add	r0, pc, r0
  5d6b74:	e08f2002 	add	r2, pc, r2
  5d6b78:	e08f3003 	add	r3, pc, r3
  5d6b7c:	ebf669ff 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6b80:	e59b310c 	ldr	r3, [fp, #268]
  5d6b84:	e594b100 	ldr	fp, [r4, #256]
  5d6b88:	eafffc62 	b	5d5d18 <_ZN7DayTime10UpdateInfoEv+0x22f8>
  5d6b8c:	e51f030c 	ldr	r0, [pc, #-780]	; 5d6888 <_ZN7DayTime10UpdateInfoEv+0x2e68>
  5d6b90:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6b94:	e51f2310 	ldr	r2, [pc, #-784]	; 5d688c <_ZN7DayTime10UpdateInfoEv+0x2e6c>
  5d6b98:	e51f3310 	ldr	r3, [pc, #-784]	; 5d6890 <_ZN7DayTime10UpdateInfoEv+0x2e70>
  5d6b9c:	e08f0000 	add	r0, pc, r0
  5d6ba0:	e08f2002 	add	r2, pc, r2
  5d6ba4:	e08f3003 	add	r3, pc, r3
  5d6ba8:	ebf669f4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6bac:	e594b100 	ldr	fp, [r4, #256]
  5d6bb0:	eafffc55 	b	5d5d0c <_ZN7DayTime10UpdateInfoEv+0x22ec>
  5d6bb4:	e51f0328 	ldr	r0, [pc, #-808]	; 5d6894 <_ZN7DayTime10UpdateInfoEv+0x2e74>
  5d6bb8:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6bbc:	e51f232c 	ldr	r2, [pc, #-812]	; 5d6898 <_ZN7DayTime10UpdateInfoEv+0x2e78>
  5d6bc0:	e51f332c 	ldr	r3, [pc, #-812]	; 5d689c <_ZN7DayTime10UpdateInfoEv+0x2e7c>
  5d6bc4:	e08f0000 	add	r0, pc, r0
  5d6bc8:	e08f2002 	add	r2, pc, r2
  5d6bcc:	e08f3003 	add	r3, pc, r3
  5d6bd0:	ebf669ea 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6bd4:	e59b310c 	ldr	r3, [fp, #268]
  5d6bd8:	e594b100 	ldr	fp, [r4, #256]
  5d6bdc:	eafffc2e 	b	5d5c9c <_ZN7DayTime10UpdateInfoEv+0x227c>
  5d6be0:	e51f0348 	ldr	r0, [pc, #-840]	; 5d68a0 <_ZN7DayTime10UpdateInfoEv+0x2e80>
  5d6be4:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6be8:	e51f234c 	ldr	r2, [pc, #-844]	; 5d68a4 <_ZN7DayTime10UpdateInfoEv+0x2e84>
  5d6bec:	e51f334c 	ldr	r3, [pc, #-844]	; 5d68a8 <_ZN7DayTime10UpdateInfoEv+0x2e88>
  5d6bf0:	e08f0000 	add	r0, pc, r0
  5d6bf4:	e08f2002 	add	r2, pc, r2
  5d6bf8:	e08f3003 	add	r3, pc, r3
  5d6bfc:	ebf669df 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6c00:	eafffd02 	b	5d6010 <_ZN7DayTime10UpdateInfoEv+0x25f0>
  5d6c04:	e51f0360 	ldr	r0, [pc, #-864]	; 5d68ac <_ZN7DayTime10UpdateInfoEv+0x2e8c>
  5d6c08:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6c0c:	e51f2364 	ldr	r2, [pc, #-868]	; 5d68b0 <_ZN7DayTime10UpdateInfoEv+0x2e90>
  5d6c10:	e51f3364 	ldr	r3, [pc, #-868]	; 5d68b4 <_ZN7DayTime10UpdateInfoEv+0x2e94>
  5d6c14:	e08f0000 	add	r0, pc, r0
  5d6c18:	e08f2002 	add	r2, pc, r2
  5d6c1c:	e08f3003 	add	r3, pc, r3
  5d6c20:	ebf669d6 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6c24:	e594b100 	ldr	fp, [r4, #256]
  5d6c28:	eafffc18 	b	5d5c90 <_ZN7DayTime10UpdateInfoEv+0x2270>
  5d6c2c:	e51f037c 	ldr	r0, [pc, #-892]	; 5d68b8 <_ZN7DayTime10UpdateInfoEv+0x2e98>
  5d6c30:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6c34:	e51f2380 	ldr	r2, [pc, #-896]	; 5d68bc <_ZN7DayTime10UpdateInfoEv+0x2e9c>
  5d6c38:	e51f3380 	ldr	r3, [pc, #-896]	; 5d68c0 <_ZN7DayTime10UpdateInfoEv+0x2ea0>
  5d6c3c:	e08f0000 	add	r0, pc, r0
  5d6c40:	e08f2002 	add	r2, pc, r2
  5d6c44:	e58dc028 	str	ip, [sp, #40]
  5d6c48:	e08f3003 	add	r3, pc, r3
  5d6c4c:	ebf669cb 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6c50:	e59b310c 	ldr	r3, [fp, #268]
  5d6c54:	e59dc028 	ldr	ip, [sp, #40]
  5d6c58:	eafffc86 	b	5d5e78 <_ZN7DayTime10UpdateInfoEv+0x2458>
  5d6c5c:	e51f03a0 	ldr	r0, [pc, #-928]	; 5d68c4 <_ZN7DayTime10UpdateInfoEv+0x2ea4>
  5d6c60:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6c64:	e51f23a4 	ldr	r2, [pc, #-932]	; 5d68c8 <_ZN7DayTime10UpdateInfoEv+0x2ea8>
  5d6c68:	e51f33a4 	ldr	r3, [pc, #-932]	; 5d68cc <_ZN7DayTime10UpdateInfoEv+0x2eac>
  5d6c6c:	e08f0000 	add	r0, pc, r0
  5d6c70:	e08f2002 	add	r2, pc, r2
  5d6c74:	e58dc028 	str	ip, [sp, #40]
  5d6c78:	e08f3003 	add	r3, pc, r3
  5d6c7c:	ebf669bf 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6c80:	e594b100 	ldr	fp, [r4, #256]
  5d6c84:	e59dc028 	ldr	ip, [sp, #40]
  5d6c88:	eafffc77 	b	5d5e6c <_ZN7DayTime10UpdateInfoEv+0x244c>
  5d6c8c:	e51f03c4 	ldr	r0, [pc, #-964]	; 5d68d0 <_ZN7DayTime10UpdateInfoEv+0x2eb0>
  5d6c90:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6c94:	e51f23c8 	ldr	r2, [pc, #-968]	; 5d68d4 <_ZN7DayTime10UpdateInfoEv+0x2eb4>
  5d6c98:	e51f33c8 	ldr	r3, [pc, #-968]	; 5d68d8 <_ZN7DayTime10UpdateInfoEv+0x2eb8>
  5d6c9c:	e08f0000 	add	r0, pc, r0
  5d6ca0:	e08f2002 	add	r2, pc, r2
  5d6ca4:	e08f3003 	add	r3, pc, r3
  5d6ca8:	ebf669b4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6cac:	e59bc10c 	ldr	ip, [fp, #268]
  5d6cb0:	eafffc6a 	b	5d5e60 <_ZN7DayTime10UpdateInfoEv+0x2440>
  5d6cb4:	e1a00008 	mov	r0, r8
  5d6cb8:	eb05d84c 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  5d6cbc:	eafff6d6 	b	5d481c <_ZN7DayTime10UpdateInfoEv+0xdfc>
  5d6cc0:	e1a00007 	mov	r0, r7
  5d6cc4:	eb05d849 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  5d6cc8:	eafffb84 	b	5d5ae0 <_ZN7DayTime10UpdateInfoEv+0x20c0>
  5d6ccc:	e51f03f8 	ldr	r0, [pc, #-1016]	; 5d68dc <_ZN7DayTime10UpdateInfoEv+0x2ebc>
  5d6cd0:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6cd4:	e51f23fc 	ldr	r2, [pc, #-1020]	; 5d68e0 <_ZN7DayTime10UpdateInfoEv+0x2ec0>
  5d6cd8:	e51f33fc 	ldr	r3, [pc, #-1020]	; 5d68e4 <_ZN7DayTime10UpdateInfoEv+0x2ec4>
  5d6cdc:	e08f0000 	add	r0, pc, r0
  5d6ce0:	e08f2002 	add	r2, pc, r2
  5d6ce4:	e08f3003 	add	r3, pc, r3
  5d6ce8:	ebf669a4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6cec:	e59d020c 	ldr	r0, [sp, #524]
  5d6cf0:	eafffb67 	b	5d5a94 <_ZN7DayTime10UpdateInfoEv+0x2074>
  5d6cf4:	e51f0414 	ldr	r0, [pc, #-1044]	; 5d68e8 <_ZN7DayTime10UpdateInfoEv+0x2ec8>
  5d6cf8:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6cfc:	e51f2418 	ldr	r2, [pc, #-1048]	; 5d68ec <_ZN7DayTime10UpdateInfoEv+0x2ecc>
  5d6d00:	e51f3418 	ldr	r3, [pc, #-1048]	; 5d68f0 <_ZN7DayTime10UpdateInfoEv+0x2ed0>
  5d6d04:	e08f0000 	add	r0, pc, r0
  5d6d08:	e08f2002 	add	r2, pc, r2
  5d6d0c:	e08f3003 	add	r3, pc, r3
  5d6d10:	ebf6699a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6d14:	e59d020c 	ldr	r0, [sp, #524]
  5d6d18:	eafff663 	b	5d46ac <_ZN7DayTime10UpdateInfoEv+0xc8c>
  5d6d1c:	e51f0430 	ldr	r0, [pc, #-1072]	; 5d68f4 <_ZN7DayTime10UpdateInfoEv+0x2ed4>
  5d6d20:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6d24:	e51f2434 	ldr	r2, [pc, #-1076]	; 5d68f8 <_ZN7DayTime10UpdateInfoEv+0x2ed8>
  5d6d28:	e51f3434 	ldr	r3, [pc, #-1076]	; 5d68fc <_ZN7DayTime10UpdateInfoEv+0x2edc>
  5d6d2c:	e08f0000 	add	r0, pc, r0
  5d6d30:	e08f2002 	add	r2, pc, r2
  5d6d34:	e08f3003 	add	r3, pc, r3
  5d6d38:	ebf66990 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6d3c:	e5980004 	ldr	r0, [r8, #4]
  5d6d40:	eafff651 	b	5d468c <_ZN7DayTime10UpdateInfoEv+0xc6c>
  5d6d44:	e51f044c 	ldr	r0, [pc, #-1100]	; 5d6900 <_ZN7DayTime10UpdateInfoEv+0x2ee0>
  5d6d48:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6d4c:	e51f2450 	ldr	r2, [pc, #-1104]	; 5d6904 <_ZN7DayTime10UpdateInfoEv+0x2ee4>
  5d6d50:	e51f3450 	ldr	r3, [pc, #-1104]	; 5d6908 <_ZN7DayTime10UpdateInfoEv+0x2ee8>
  5d6d54:	e08f0000 	add	r0, pc, r0
  5d6d58:	e08f2002 	add	r2, pc, r2
  5d6d5c:	e08f3003 	add	r3, pc, r3
  5d6d60:	ebf66986 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6d64:	e59430f4 	ldr	r3, [r4, #244]
  5d6d68:	eafff672 	b	5d4738 <_ZN7DayTime10UpdateInfoEv+0xd18>
  5d6d6c:	e51f0468 	ldr	r0, [pc, #-1128]	; 5d690c <_ZN7DayTime10UpdateInfoEv+0x2eec>
  5d6d70:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6d74:	e51f246c 	ldr	r2, [pc, #-1132]	; 5d6910 <_ZN7DayTime10UpdateInfoEv+0x2ef0>
  5d6d78:	e51f346c 	ldr	r3, [pc, #-1132]	; 5d6914 <_ZN7DayTime10UpdateInfoEv+0x2ef4>
  5d6d7c:	e08f0000 	add	r0, pc, r0
  5d6d80:	e08f2002 	add	r2, pc, r2
  5d6d84:	e08f3003 	add	r3, pc, r3
  5d6d88:	ebf6697c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6d8c:	e59d820c 	ldr	r8, [sp, #524]
  5d6d90:	eafff63a 	b	5d4680 <_ZN7DayTime10UpdateInfoEv+0xc60>
  5d6d94:	e51f0484 	ldr	r0, [pc, #-1156]	; 5d6918 <_ZN7DayTime10UpdateInfoEv+0x2ef8>
  5d6d98:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6d9c:	e51f2488 	ldr	r2, [pc, #-1160]	; 5d691c <_ZN7DayTime10UpdateInfoEv+0x2efc>
  5d6da0:	e51f3488 	ldr	r3, [pc, #-1160]	; 5d6920 <_ZN7DayTime10UpdateInfoEv+0x2f00>
  5d6da4:	e08f0000 	add	r0, pc, r0
  5d6da8:	e08f2002 	add	r2, pc, r2
  5d6dac:	e08f3003 	add	r3, pc, r3
  5d6db0:	ebf66972 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6db4:	e5980004 	ldr	r0, [r8, #4]
  5d6db8:	eafffb2d 	b	5d5a74 <_ZN7DayTime10UpdateInfoEv+0x2054>
  5d6dbc:	e51f04a0 	ldr	r0, [pc, #-1184]	; 5d6924 <_ZN7DayTime10UpdateInfoEv+0x2f04>
  5d6dc0:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6dc4:	e51f24a4 	ldr	r2, [pc, #-1188]	; 5d6928 <_ZN7DayTime10UpdateInfoEv+0x2f08>
  5d6dc8:	e51f34a4 	ldr	r3, [pc, #-1188]	; 5d692c <_ZN7DayTime10UpdateInfoEv+0x2f0c>
  5d6dcc:	e08f0000 	add	r0, pc, r0
  5d6dd0:	e08f2002 	add	r2, pc, r2
  5d6dd4:	e08f3003 	add	r3, pc, r3
  5d6dd8:	ebf66968 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6ddc:	e59d820c 	ldr	r8, [sp, #524]
  5d6de0:	eafffb20 	b	5d5a68 <_ZN7DayTime10UpdateInfoEv+0x2048>
  5d6de4:	e51f04bc 	ldr	r0, [pc, #-1212]	; 5d6930 <_ZN7DayTime10UpdateInfoEv+0x2f10>
  5d6de8:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6dec:	e51f24c0 	ldr	r2, [pc, #-1216]	; 5d6934 <_ZN7DayTime10UpdateInfoEv+0x2f14>
  5d6df0:	e51f34c0 	ldr	r3, [pc, #-1216]	; 5d6938 <_ZN7DayTime10UpdateInfoEv+0x2f18>
  5d6df4:	e08f0000 	add	r0, pc, r0
  5d6df8:	e08f2002 	add	r2, pc, r2
  5d6dfc:	e08f3003 	add	r3, pc, r3
  5d6e00:	ebf6695e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6e04:	eafffcee 	b	5d61c4 <_ZN7DayTime10UpdateInfoEv+0x27a4>
  5d6e08:	e51f04d4 	ldr	r0, [pc, #-1236]	; 5d693c <_ZN7DayTime10UpdateInfoEv+0x2f1c>
  5d6e0c:	e3a010a6 	mov	r1, #166	; 0xa6
  5d6e10:	e51f24d8 	ldr	r2, [pc, #-1240]	; 5d6940 <_ZN7DayTime10UpdateInfoEv+0x2f20>
  5d6e14:	e51f34d8 	ldr	r3, [pc, #-1240]	; 5d6944 <_ZN7DayTime10UpdateInfoEv+0x2f24>
  5d6e18:	e08f0000 	add	r0, pc, r0
  5d6e1c:	e08f2002 	add	r2, pc, r2
  5d6e20:	e08f3003 	add	r3, pc, r3
  5d6e24:	ebf66955 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d6e28:	eafffd1c 	b	5d62a0 <_ZN7DayTime10UpdateInfoEv+0x2880>

/* _ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb
 * SpawnMgr::GetValidPosition(glitch::core::vector3d<float>&, glitch::core::quaternion&, glitch::core::vector3d<float> const&, SpawnType::Enum, LevelObject const*, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12753
 * Address: 0x004c494c  Size: 0x53c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12753
 * Status: analysis listing
 */

004c494c <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb>:
  4c494c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4c4950:	e24dd064 	sub	sp, sp, #100	; 0x64
  4c4954:	e1a04003 	mov	r4, r3
  4c4958:	e3a03000 	mov	r3, #0	; 0x0
  4c495c:	e58d2024 	str	r2, [sp, #36]
  4c4960:	e5dd2094 	ldrb	r2, [sp, #148]
  4c4964:	e58d1020 	str	r1, [sp, #32]
  4c4968:	e28d1048 	add	r1, sp, #72	; 0x48
  4c496c:	e58d3050 	str	r3, [sp, #80]
  4c4970:	e58d3048 	str	r3, [sp, #72]
  4c4974:	e58d304c 	str	r3, [sp, #76]
  4c4978:	e59d5088 	ldr	r5, [sp, #136]
  4c497c:	e58d2034 	str	r2, [sp, #52]
  4c4980:	ebffe516 	bl	4bdde0 <_ZN8SpawnMgr20GetVisibleSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE>
  4c4984:	e59d308c 	ldr	r3, [sp, #140]
  4c4988:	e59fb4e0 	ldr	fp, [pc, #1248]	; 4c4e70 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x524>
  4c498c:	e3530000 	cmp	r3, #0	; 0x0
  4c4990:	e08fb00b 	add	fp, pc, fp
  4c4994:	0a000022 	beq	4c4a24 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0xd8>
  4c4998:	e1a00003 	mov	r0, r3
  4c499c:	e5933000 	ldr	r3, [r3]
  4c49a0:	e1a0e00f 	mov	lr, pc
  4c49a4:	e593f000 	ldr	pc, [r3]
  4c49a8:	e3500000 	cmp	r0, #0	; 0x0
  4c49ac:	0a00000a 	beq	4c49dc <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x90>
  4c49b0:	e59f24bc 	ldr	r2, [pc, #1212]	; 4c4e74 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x528>
  4c49b4:	e79b3002 	ldr	r3, [fp, r2]
  4c49b8:	e1500003 	cmp	r0, r3
  4c49bc:	1a000003 	bne	4c49d0 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x84>
  4c49c0:	ea000097 	b	4c4c24 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x2d8>
  4c49c4:	e79b3002 	ldr	r3, [fp, r2]
  4c49c8:	e1500003 	cmp	r0, r3
  4c49cc:	0a000094 	beq	4c4c24 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x2d8>
  4c49d0:	e5900004 	ldr	r0, [r0, #4]
  4c49d4:	e3500000 	cmp	r0, #0	; 0x0
  4c49d8:	1afffff9 	bne	4c49c4 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x78>
  4c49dc:	e59d208c 	ldr	r2, [sp, #140]
  4c49e0:	e1a00002 	mov	r0, r2
  4c49e4:	e5923000 	ldr	r3, [r2]
  4c49e8:	e1a0e00f 	mov	lr, pc
  4c49ec:	e593f000 	ldr	pc, [r3]
  4c49f0:	e3500000 	cmp	r0, #0	; 0x0
  4c49f4:	0a00000a 	beq	4c4a24 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0xd8>
  4c49f8:	e59f2478 	ldr	r2, [pc, #1144]	; 4c4e78 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x52c>
  4c49fc:	e79b3002 	ldr	r3, [fp, r2]
  4c4a00:	e1500003 	cmp	r0, r3
  4c4a04:	1a000003 	bne	4c4a18 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0xcc>
  4c4a08:	ea000082 	b	4c4c18 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x2cc>
  4c4a0c:	e79b3002 	ldr	r3, [fp, r2]
  4c4a10:	e1500003 	cmp	r0, r3
  4c4a14:	0a00007f 	beq	4c4c18 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x2cc>
  4c4a18:	e5900004 	ldr	r0, [r0, #4]
  4c4a1c:	e3500000 	cmp	r0, #0	; 0x0
  4c4a20:	1afffff9 	bne	4c4a0c <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0xc0>
  4c4a24:	e3a01001 	mov	r1, #1	; 0x1
  4c4a28:	e58d1028 	str	r1, [sp, #40]
  4c4a2c:	e59d2020 	ldr	r2, [sp, #32]
  4c4a30:	edd46a01 	flds	s13, [r4, #4]
  4c4a34:	edd47a02 	flds	s15, [r4, #8]
  4c4a38:	ed947a00 	flds	s14, [r4]
  4c4a3c:	e3a01000 	mov	r1, #0	; 0x0
  4c4a40:	edc26a01 	fsts	s13, [r2, #4]
  4c4a44:	ed827a00 	fsts	s14, [r2]
  4c4a48:	edc27a02 	fsts	s15, [r2, #8]
  4c4a4c:	e1a03001 	mov	r3, r1
  4c4a50:	e59d0024 	ldr	r0, [sp, #36]
  4c4a54:	e1a02001 	mov	r2, r1
  4c4a58:	ebff789c 	bl	4a2cd0 <_ZN6glitch4core10quaternion3setEfff>
  4c4a5c:	e59d3048 	ldr	r3, [sp, #72]
  4c4a60:	e58d3014 	str	r3, [sp, #20]
  4c4a64:	e58d302c 	str	r3, [sp, #44]
  4c4a68:	e59dc014 	ldr	ip, [sp, #20]
  4c4a6c:	e59d304c 	ldr	r3, [sp, #76]
  4c4a70:	e06c3003 	rsb	r3, ip, r3
  4c4a74:	e1b03143 	asrs	r3, r3, #2
  4c4a78:	e58d3018 	str	r3, [sp, #24]
  4c4a7c:	0a0000a4 	beq	4c4d14 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x3c8>
  4c4a80:	e3a0a000 	mov	sl, #0	; 0x0
  4c4a84:	e3081ba3 	movw	r1, #35747	; 0x8ba3
  4c4a88:	e34b1a2e 	movt	r1, #47662	; 0xba2e
  4c4a8c:	e58db030 	str	fp, [sp, #48]
  4c4a90:	eef14a04 	fconsts	s9, #20
  4c4a94:	e1a0900a 	mov	r9, sl
  4c4a98:	e58d101c 	str	r1, [sp, #28]
  4c4a9c:	e30061b5 	movw	r6, #437	; 0x1b5
  4c4aa0:	e30071a7 	movw	r7, #423	; 0x1a7
  4c4aa4:	ed9f5aee 	flds	s10, [pc, #952]
  4c4aa8:	e1a0b005 	mov	fp, r5
  4c4aac:	ea000003 	b	4c4ac0 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x174>
  4c4ab0:	e59d2018 	ldr	r2, [sp, #24]
  4c4ab4:	e28aa001 	add	sl, sl, #1	; 0x1
  4c4ab8:	e152000a 	cmp	r2, sl
  4c4abc:	0a000036 	beq	4c4b9c <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x250>
  4c4ac0:	e59d3014 	ldr	r3, [sp, #20]
  4c4ac4:	e793210a 	ldr	r2, [r3, sl, lsl #2]
  4c4ac8:	e5923088 	ldr	r3, [r2, #136]
  4c4acc:	e15b0003 	cmp	fp, r3
  4c4ad0:	1afffff6 	bne	4c4ab0 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x164>
  4c4ad4:	e592308c 	ldr	r3, [r2, #140]
  4c4ad8:	e59dc028 	ldr	ip, [sp, #40]
  4c4adc:	e15c0003 	cmp	ip, r3
  4c4ae0:	1afffff2 	bne	4c4ab0 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x164>
  4c4ae4:	e59230c4 	ldr	r3, [r2, #196]
  4c4ae8:	e592c0c0 	ldr	ip, [r2, #192]
  4c4aec:	e59d101c 	ldr	r1, [sp, #28]
  4c4af0:	e06c5003 	rsb	r5, ip, r3
  4c4af4:	e1a05145 	asr	r5, r5, #2
  4c4af8:	e0050591 	mul	r5, r1, r5
  4c4afc:	e3550000 	cmp	r5, #0	; 0x0
  4c4b00:	0affffea 	beq	4c4ab0 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x164>
  4c4b04:	e3a02000 	mov	r2, #0	; 0x0
  4c4b08:	e30081a9 	movw	r8, #425	; 0x1a9
  4c4b0c:	e1a01002 	mov	r1, r2
  4c4b10:	ea000003 	b	4c4b24 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x1d8>
  4c4b14:	e2811001 	add	r1, r1, #1	; 0x1
  4c4b18:	e282202c 	add	r2, r2, #44	; 0x2c
  4c4b1c:	e1510005 	cmp	r1, r5
  4c4b20:	0affffe2 	beq	4c4ab0 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x164>
  4c4b24:	e08c3002 	add	r3, ip, r2
  4c4b28:	e5930020 	ldr	r0, [r3, #32]
  4c4b2c:	e3500000 	cmp	r0, #0	; 0x0
  4c4b30:	0a000006 	beq	4c4b50 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x204>
  4c4b34:	e5900050 	ldr	r0, [r0, #80]
  4c4b38:	e1500006 	cmp	r0, r6
  4c4b3c:	0afffff4 	beq	4c4b14 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x1c8>
  4c4b40:	e1500007 	cmp	r0, r7
  4c4b44:	0afffff2 	beq	4c4b14 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x1c8>
  4c4b48:	e1500008 	cmp	r0, r8
  4c4b4c:	0afffff0 	beq	4c4b14 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x1c8>
  4c4b50:	ed937a02 	flds	s14, [r3, #8]
  4c4b54:	edd47a01 	flds	s15, [r4, #4]
  4c4b58:	ee777a67 	fsubs	s15, s14, s15
  4c4b5c:	edd35a01 	flds	s11, [r3, #4]
  4c4b60:	edd46a00 	flds	s13, [r4]
  4c4b64:	ed936a03 	flds	s12, [r3, #12]
  4c4b68:	ed947a02 	flds	s14, [r4, #8]
  4c4b6c:	ee677aa7 	fmuls	s15, s15, s15
  4c4b70:	ee756ae6 	fsubs	s13, s11, s13
  4c4b74:	ee467aa6 	fmacs	s15, s13, s13
  4c4b78:	ee367a47 	fsubs	s14, s12, s14
  4c4b7c:	ee477a07 	fmacs	s15, s14, s14
  4c4b80:	eeb45ae7 	fcmpes	s10, s15
  4c4b84:	eef1fa10 	fmstat
  4c4b88:	eef47ae4 	fcmpes	s15, s9
  4c4b8c:	c1a09003 	movgt	r9, r3
  4c4b90:	ceb05a67 	fcpysgt	s10, s15
  4c4b94:	eef1fa10 	fmstat
  4c4b98:	5affffdd 	bpl	4c4b14 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x1c8>
  4c4b9c:	e3590000 	cmp	r9, #0	; 0x0
  4c4ba0:	e59db030 	ldr	fp, [sp, #48]
  4c4ba4:	0a00005a 	beq	4c4d14 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x3c8>
  4c4ba8:	e59d3014 	ldr	r3, [sp, #20]
  4c4bac:	e3a04001 	mov	r4, #1	; 0x1
  4c4bb0:	e59dc020 	ldr	ip, [sp, #32]
  4c4bb4:	e58d302c 	str	r3, [sp, #44]
  4c4bb8:	edd97a01 	flds	s15, [r9, #4]
  4c4bbc:	edcc7a00 	fsts	s15, [ip]
  4c4bc0:	edd97a02 	flds	s15, [r9, #8]
  4c4bc4:	edcc7a01 	fsts	s15, [ip, #4]
  4c4bc8:	edd97a03 	flds	s15, [r9, #12]
  4c4bcc:	edcc7a02 	fsts	s15, [ip, #8]
  4c4bd0:	edd97a04 	flds	s15, [r9, #16]
  4c4bd4:	e59d1024 	ldr	r1, [sp, #36]
  4c4bd8:	edc17a00 	fsts	s15, [r1]
  4c4bdc:	edd97a05 	flds	s15, [r9, #20]
  4c4be0:	edc17a01 	fsts	s15, [r1, #4]
  4c4be4:	edd97a06 	flds	s15, [r9, #24]
  4c4be8:	edc17a02 	fsts	s15, [r1, #8]
  4c4bec:	edd97a07 	flds	s15, [r9, #28]
  4c4bf0:	edc17a03 	fsts	s15, [r1, #12]
  4c4bf4:	e59d302c 	ldr	r3, [sp, #44]
  4c4bf8:	e3530000 	cmp	r3, #0	; 0x0
  4c4bfc:	0a000002 	beq	4c4c0c <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x2c0>
  4c4c00:	e1a00003 	mov	r0, r3
  4c4c04:	e3a01000 	mov	r1, #0	; 0x0
  4c4c08:	ebfb1ddc 	bl	38c380 <_Z10CustomFreePvi>
  4c4c0c:	e1a00004 	mov	r0, r4
  4c4c10:	e28dd064 	add	sp, sp, #100	; 0x64
  4c4c14:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4c4c18:	e3a03000 	mov	r3, #0	; 0x0
  4c4c1c:	e58d3028 	str	r3, [sp, #40]
  4c4c20:	eaffff81 	b	4c4a2c <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0xe0>
  4c4c24:	e59dc08c 	ldr	ip, [sp, #140]
  4c4c28:	e1a0000c 	mov	r0, ip
  4c4c2c:	e59c3000 	ldr	r3, [ip]
  4c4c30:	e1a0e00f 	mov	lr, pc
  4c4c34:	e593f000 	ldr	pc, [r3]
  4c4c38:	e3500000 	cmp	r0, #0	; 0x0
  4c4c3c:	0a00000a 	beq	4c4c6c <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x320>
  4c4c40:	e59f2234 	ldr	r2, [pc, #564]	; 4c4e7c <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x530>
  4c4c44:	e79b3002 	ldr	r3, [fp, r2]
  4c4c48:	e1500003 	cmp	r0, r3
  4c4c4c:	1a000003 	bne	4c4c60 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x314>
  4c4c50:	ea000035 	b	4c4d2c <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x3e0>
  4c4c54:	e79b3002 	ldr	r3, [fp, r2]
  4c4c58:	e1500003 	cmp	r0, r3
  4c4c5c:	0a000032 	beq	4c4d2c <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x3e0>
  4c4c60:	e5900004 	ldr	r0, [r0, #4]
  4c4c64:	e3500000 	cmp	r0, #0	; 0x0
  4c4c68:	1afffff9 	bne	4c4c54 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x308>
  4c4c6c:	e59dc08c 	ldr	ip, [sp, #140]
  4c4c70:	e1a0000c 	mov	r0, ip
  4c4c74:	e59c3000 	ldr	r3, [ip]
  4c4c78:	e1a0e00f 	mov	lr, pc
  4c4c7c:	e593f000 	ldr	pc, [r3]
  4c4c80:	e3500000 	cmp	r0, #0	; 0x0
  4c4c84:	0a00000a 	beq	4c4cb4 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x368>
  4c4c88:	e59f21f0 	ldr	r2, [pc, #496]	; 4c4e80 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x534>
  4c4c8c:	e79b3002 	ldr	r3, [fp, r2]
  4c4c90:	e1500003 	cmp	r0, r3
  4c4c94:	1a000003 	bne	4c4ca8 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x35c>
  4c4c98:	ea00001a 	b	4c4d08 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x3bc>
  4c4c9c:	e79b3002 	ldr	r3, [fp, r2]
  4c4ca0:	e1500003 	cmp	r0, r3
  4c4ca4:	0a000017 	beq	4c4d08 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x3bc>
  4c4ca8:	e5900004 	ldr	r0, [r0, #4]
  4c4cac:	e3500000 	cmp	r0, #0	; 0x0
  4c4cb0:	1afffff9 	bne	4c4c9c <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x350>
  4c4cb4:	e59d108c 	ldr	r1, [sp, #140]
  4c4cb8:	e1a00001 	mov	r0, r1
  4c4cbc:	e5913000 	ldr	r3, [r1]
  4c4cc0:	e1a0e00f 	mov	lr, pc
  4c4cc4:	e593f000 	ldr	pc, [r3]
  4c4cc8:	e3500000 	cmp	r0, #0	; 0x0
  4c4ccc:	0affff54 	beq	4c4a24 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0xd8>
  4c4cd0:	e59f31ac 	ldr	r3, [pc, #428]	; 4c4e84 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x538>
  4c4cd4:	e79b2003 	ldr	r2, [fp, r3]
  4c4cd8:	e1500002 	cmp	r0, r2
  4c4cdc:	1a000005 	bne	4c4cf8 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x3ac>
  4c4ce0:	e3a02004 	mov	r2, #4	; 0x4
  4c4ce4:	e58d2028 	str	r2, [sp, #40]
  4c4ce8:	eaffff4f 	b	4c4a2c <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0xe0>
  4c4cec:	e79b2003 	ldr	r2, [fp, r3]
  4c4cf0:	e1500002 	cmp	r0, r2
  4c4cf4:	0afffff9 	beq	4c4ce0 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x394>
  4c4cf8:	e5900004 	ldr	r0, [r0, #4]
  4c4cfc:	e3500000 	cmp	r0, #0	; 0x0
  4c4d00:	1afffff9 	bne	4c4cec <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x3a0>
  4c4d04:	eaffff46 	b	4c4a24 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0xd8>
  4c4d08:	e3a01003 	mov	r1, #3	; 0x3
  4c4d0c:	e58d1028 	str	r1, [sp, #40]
  4c4d10:	eaffff45 	b	4c4a2c <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0xe0>
  4c4d14:	e59d2034 	ldr	r2, [sp, #52]
  4c4d18:	e3520000 	cmp	r2, #0	; 0x0
  4c4d1c:	1a000005 	bne	4c4d38 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x3ec>
  4c4d20:	e1a04002 	mov	r4, r2
  4c4d24:	e59d302c 	ldr	r3, [sp, #44]
  4c4d28:	eaffffb2 	b	4c4bf8 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x2ac>
  4c4d2c:	e3a0c002 	mov	ip, #2	; 0x2
  4c4d30:	e58dc028 	str	ip, [sp, #40]
  4c4d34:	eaffff3c 	b	4c4a2c <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0xe0>
  4c4d38:	e1a01004 	mov	r1, r4
  4c4d3c:	e28d0058 	add	r0, sp, #88	; 0x58
  4c4d40:	e28d205c 	add	r2, sp, #92	; 0x5c
  4c4d44:	ebfc4d59 	bl	3d82b0 <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf>
  4c4d48:	e59d3058 	ldr	r3, [sp, #88]
  4c4d4c:	e3730001 	cmn	r3, #1	; 0x1
  4c4d50:	03a04000 	moveq	r4, #0	; 0x0
  4c4d54:	059d3048 	ldreq	r3, [sp, #72]
  4c4d58:	058d302c 	streq	r3, [sp, #44]
  4c4d5c:	0affffa5 	beq	4c4bf8 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x2ac>
  4c4d60:	e59dc08c 	ldr	ip, [sp, #140]
  4c4d64:	e3e03000 	mvn	r3, #0	; 0x0
  4c4d68:	e58d3054 	str	r3, [sp, #84]
  4c4d6c:	e35c0000 	cmp	ip, #0	; 0x0
  4c4d70:	0a000021 	beq	4c4dfc <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x4b0>
  4c4d74:	e59c3000 	ldr	r3, [ip]
  4c4d78:	e1a0000c 	mov	r0, ip
  4c4d7c:	e1a0e00f 	mov	lr, pc
  4c4d80:	e593f000 	ldr	pc, [r3]
  4c4d84:	e3500000 	cmp	r0, #0	; 0x0
  4c4d88:	0a00000a 	beq	4c4db8 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x46c>
  4c4d8c:	e59f20e8 	ldr	r2, [pc, #232]	; 4c4e7c <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x530>
  4c4d90:	e79b3002 	ldr	r3, [fp, r2]
  4c4d94:	e1500003 	cmp	r0, r3
  4c4d98:	1a000003 	bne	4c4dac <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x460>
  4c4d9c:	ea00002c 	b	4c4e54 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x508>
  4c4da0:	e79b3002 	ldr	r3, [fp, r2]
  4c4da4:	e1500003 	cmp	r0, r3
  4c4da8:	0a000029 	beq	4c4e54 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x508>
  4c4dac:	e5900004 	ldr	r0, [r0, #4]
  4c4db0:	e3500000 	cmp	r0, #0	; 0x0
  4c4db4:	1afffff9 	bne	4c4da0 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x454>
  4c4db8:	e59d008c 	ldr	r0, [sp, #140]
  4c4dbc:	e5903000 	ldr	r3, [r0]
  4c4dc0:	e1a0e00f 	mov	lr, pc
  4c4dc4:	e593f000 	ldr	pc, [r3]
  4c4dc8:	e3500000 	cmp	r0, #0	; 0x0
  4c4dcc:	0a00000a 	beq	4c4dfc <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x4b0>
  4c4dd0:	e59f209c 	ldr	r2, [pc, #156]	; 4c4e74 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x528>
  4c4dd4:	e79b3002 	ldr	r3, [fp, r2]
  4c4dd8:	e1500003 	cmp	r0, r3
  4c4ddc:	1a000003 	bne	4c4df0 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x4a4>
  4c4de0:	ea00001d 	b	4c4e5c <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x510>
  4c4de4:	e79b3002 	ldr	r3, [fp, r2]
  4c4de8:	e1500003 	cmp	r0, r3
  4c4dec:	0a00001a 	beq	4c4e5c <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x510>
  4c4df0:	e5900004 	ldr	r0, [r0, #4]
  4c4df4:	e3500000 	cmp	r0, #0	; 0x0
  4c4df8:	1afffff9 	bne	4c4de4 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x498>
  4c4dfc:	e3a01001 	mov	r1, #1	; 0x1
  4c4e00:	e1a03004 	mov	r3, r4
  4c4e04:	e28d2054 	add	r2, sp, #84	; 0x54
  4c4e08:	e28d003c 	add	r0, sp, #60	; 0x3c
  4c4e0c:	eddf7a15 	flds	s15, [pc, #84]
  4c4e10:	e3a04001 	mov	r4, #1	; 0x1
  4c4e14:	edcd7a00 	fsts	s15, [sp]
  4c4e18:	e58d4008 	str	r4, [sp, #8]
  4c4e1c:	eddf7a12 	flds	s15, [pc, #72]
  4c4e20:	edcd7a01 	fsts	s15, [sp, #4]
  4c4e24:	ebfc67cd 	bl	3ded60 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb>
  4c4e28:	e59d1048 	ldr	r1, [sp, #72]
  4c4e2c:	eddd7a0f 	flds	s15, [sp, #60]
  4c4e30:	e59d2020 	ldr	r2, [sp, #32]
  4c4e34:	e58d102c 	str	r1, [sp, #44]
  4c4e38:	edc27a00 	fsts	s15, [r2]
  4c4e3c:	eddd7a10 	flds	s15, [sp, #64]
  4c4e40:	edc27a01 	fsts	s15, [r2, #4]
  4c4e44:	eddd7a11 	flds	s15, [sp, #68]
  4c4e48:	edc27a02 	fsts	s15, [r2, #8]
  4c4e4c:	e59d302c 	ldr	r3, [sp, #44]
  4c4e50:	eaffff68 	b	4c4bf8 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x2ac>
  4c4e54:	e3a01006 	mov	r1, #6	; 0x6
  4c4e58:	eaffffe8 	b	4c4e00 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x4b4>
  4c4e5c:	e3a01000 	mov	r1, #0	; 0x0
  4c4e60:	eaffffe6 	b	4c4e00 <_ZN8SpawnMgr16GetValidPositionERN6glitch4core8vector3dIfEERNS1_10quaternionERKS3_N9SpawnType4EnumEPK11LevelObjectbb+0x4b4>
  4c4e64:	4c189680 	.word	0x4c189680
  4c4e68:	43fa0000 	.word	0x43fa0000
  4c4e6c:	44bb8000 	.word	0x44bb8000
  4c4e70:	009c0b14 	.word	0x009c0b14
  4c4e74:	000020dc 	.word	0x000020dc
  4c4e78:	0000123c 	.word	0x0000123c
  4c4e7c:	0000291c 	.word	0x0000291c
  4c4e80:	00003674 	.word	0x00003674
  4c4e84:	000014e8 	.word	0x000014e8

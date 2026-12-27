/* _ZN8Airplane17_updateWaterSoundEv
 * Airplane::_updateWaterSound()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30228
 * Address: 0x004d5940  Size: 0x260
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 30228
 * Status: analysis listing
 */

004d5940 <_ZN8Airplane17_updateWaterSoundEv>:
  4d5940:	e59f3248 	ldr	r3, [pc, #584]	; 4d5b90 <_ZN8Airplane17_updateWaterSoundEv+0x250>
  4d5944:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4d5948:	ed2d8b02 	vstmdb	sp!, {d8}
  4d594c:	e79f6003 	ldr	r6, [pc, r3]
  4d5950:	e24dd044 	sub	sp, sp, #68	; 0x44
  4d5954:	e1a04000 	mov	r4, r0
  4d5958:	e5965000 	ldr	r5, [r6]
  4d595c:	e3550000 	cmp	r5, #0	; 0x0
  4d5960:	0a000044 	beq	4d5a78 <_ZN8Airplane17_updateWaterSoundEv+0x138>
  4d5964:	e594302c 	ldr	r3, [r4, #44]
  4d5968:	e3a01006 	mov	r1, #6	; 0x6
  4d596c:	e5930094 	ldr	r0, [r3, #148]
  4d5970:	ebfbe8c8 	bl	3cfc98 <_ZN10PhysicInfo19IsCurrentMaterialIDEi>
  4d5974:	e5943000 	ldr	r3, [r4]
  4d5978:	e1a01004 	mov	r1, r4
  4d597c:	e1a06000 	mov	r6, r0
  4d5980:	e28d0034 	add	r0, sp, #52	; 0x34
  4d5984:	e1a0e00f 	mov	lr, pc
  4d5988:	e593f06c 	ldr	pc, [r3, #108]
  4d598c:	e5d43961 	ldrb	r3, [r4, #2401]
  4d5990:	eddd7a0f 	flds	s15, [sp, #60]
  4d5994:	e3530000 	cmp	r3, #0	; 0x0
  4d5998:	0a000004 	beq	4d59b0 <_ZN8Airplane17_updateWaterSoundEv+0x70>
  4d599c:	eeb07a00 	fconsts	s14, #0
  4d59a0:	edd46a26 	flds	s13, [r4, #152]
  4d59a4:	eef46ac7 	fcmpes	s13, s14
  4d59a8:	eef1fa10 	fmstat
  4d59ac:	ca000006 	bgt	4d59cc <_ZN8Airplane17_updateWaterSoundEv+0x8c>
  4d59b0:	e1a00005 	mov	r0, r5
  4d59b4:	e2841e93 	add	r1, r4, #2352	; 0x930
  4d59b8:	e3a02000 	mov	r2, #0	; 0x0
  4d59bc:	eb01aec0 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  4d59c0:	e28dd044 	add	sp, sp, #68	; 0x44
  4d59c4:	ecbd8b02 	vldmia	sp!, {d8}
  4d59c8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4d59cc:	e59437d0 	ldr	r3, [r4, #2000]
  4d59d0:	e3530000 	cmp	r3, #0	; 0x0
  4d59d4:	dafffff5 	ble	4d59b0 <_ZN8Airplane17_updateWaterSoundEv+0x70>
  4d59d8:	e59437dc 	ldr	r3, [r4, #2012]
  4d59dc:	e5932000 	ldr	r2, [r3]
  4d59e0:	e59f31ac 	ldr	r3, [pc, #428]	; 4d5b94 <_ZN8Airplane17_updateWaterSoundEv+0x254>
  4d59e4:	e79f3003 	ldr	r3, [pc, r3]
  4d59e8:	e5933000 	ldr	r3, [r3]
  4d59ec:	e1520003 	cmp	r2, r3
  4d59f0:	1affffee 	bne	4d59b0 <_ZN8Airplane17_updateWaterSoundEv+0x70>
  4d59f4:	e3560000 	cmp	r6, #0	; 0x0
  4d59f8:	0affffec 	beq	4d59b0 <_ZN8Airplane17_updateWaterSoundEv+0x70>
  4d59fc:	eef57ac0 	fcmpezs	s15
  4d5a00:	eef1fa10 	fmstat
  4d5a04:	5affffe9 	bpl	4d59b0 <_ZN8Airplane17_updateWaterSoundEv+0x70>
  4d5a08:	ee367ac7 	fsubs	s14, s13, s14
  4d5a0c:	eddf7a59 	flds	s15, [pc, #356]
  4d5a10:	ee678a27 	fmuls	s17, s14, s15
  4d5a14:	eef77a00 	fconsts	s15, #112
  4d5a18:	eef48ae7 	fcmpes	s17, s15
  4d5a1c:	eef1fa10 	fmstat
  4d5a20:	da000021 	ble	4d5aac <_ZN8Airplane17_updateWaterSoundEv+0x16c>
  4d5a24:	eef08a67 	fcpys	s17, s15
  4d5a28:	ed9f8a53 	flds	s16, [pc, #332]
  4d5a2c:	e2844e93 	add	r4, r4, #2352	; 0x930
  4d5a30:	e1a00005 	mov	r0, r5
  4d5a34:	e1a01004 	mov	r1, r4
  4d5a38:	eb01b268 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4d5a3c:	e3500000 	cmp	r0, #0	; 0x0
  4d5a40:	0a000028 	beq	4d5ae8 <_ZN8Airplane17_updateWaterSoundEv+0x1a8>
  4d5a44:	e1a00005 	mov	r0, r5
  4d5a48:	eb01b2aa 	bl	5424f8 <_ZNK12SoundManager12getSfxVolumeEv>
  4d5a4c:	e1a01004 	mov	r1, r4
  4d5a50:	ee070a10 	fmsr	s14, r0
  4d5a54:	ee677a28 	fmuls	s15, s14, s17
  4d5a58:	e1a00005 	mov	r0, r5
  4d5a5c:	ee172a90 	fmrs	r2, s15
  4d5a60:	eb01b26d 	bl	54241c <_ZN12SoundManager9setVolumeERN3vox13EmitterHandleEf>
  4d5a64:	e1a00005 	mov	r0, r5
  4d5a68:	e1a01004 	mov	r1, r4
  4d5a6c:	ee182a10 	fmrs	r2, s16
  4d5a70:	eb01b346 	bl	542790 <_ZN12SoundManager8setPitchERN3vox13EmitterHandleEf>
  4d5a74:	eaffffd1 	b	4d59c0 <_ZN8Airplane17_updateWaterSoundEv+0x80>
  4d5a78:	eb10eb16 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  4d5a7c:	e59f1114 	ldr	r1, [pc, #276]	; 4d5b98 <_ZN8Airplane17_updateWaterSoundEv+0x258>
  4d5a80:	e30021df 	movw	r2, #479	; 0x1df
  4d5a84:	e3a03001 	mov	r3, #1	; 0x1
  4d5a88:	e08f1001 	add	r1, pc, r1
  4d5a8c:	e1a07000 	mov	r7, r0
  4d5a90:	e3a00f56 	mov	r0, #344	; 0x158
  4d5a94:	ebfada04 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4d5a98:	e1a01007 	mov	r1, r7
  4d5a9c:	e1a05000 	mov	r5, r0
  4d5aa0:	eb01aada 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  4d5aa4:	e5865000 	str	r5, [r6]
  4d5aa8:	eaffffad 	b	4d5964 <_ZN8Airplane17_updateWaterSoundEv+0x24>
  4d5aac:	eef58ac0 	fcmpezs	s17
  4d5ab0:	eef1fa10 	fmstat
  4d5ab4:	5a00001f 	bpl	4d5b38 <_ZN8Airplane17_updateWaterSoundEv+0x1f8>
  4d5ab8:	eddf8a30 	flds	s17, [pc, #192]
  4d5abc:	eddf7a30 	flds	s15, [pc, #192]
  4d5ac0:	ee277a27 	fmuls	s14, s14, s15
  4d5ac4:	e2844e93 	add	r4, r4, #2352	; 0x930
  4d5ac8:	e1a00005 	mov	r0, r5
  4d5acc:	e1a01004 	mov	r1, r4
  4d5ad0:	ed9f8a2c 	flds	s16, [pc, #176]
  4d5ad4:	eef47a00 	fconsts	s15, #64
  4d5ad8:	ee078a27 	fmacs	s16, s14, s15
  4d5adc:	eb01b23f 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4d5ae0:	e3500000 	cmp	r0, #0	; 0x0
  4d5ae4:	1affffd6 	bne	4d5a44 <_ZN8Airplane17_updateWaterSoundEv+0x104>
  4d5ae8:	e1a00005 	mov	r0, r5
  4d5aec:	e1a01004 	mov	r1, r4
  4d5af0:	eb01b787 	bl	543914 <_ZN12SoundManager13IsSoundPausedERN3vox13EmitterHandleE>
  4d5af4:	e3500000 	cmp	r0, #0	; 0x0
  4d5af8:	1affffd1 	bne	4d5a44 <_ZN8Airplane17_updateWaterSoundEv+0x104>
  4d5afc:	e59f2098 	ldr	r2, [pc, #152]	; 4d5b9c <_ZN8Airplane17_updateWaterSoundEv+0x25c>
  4d5b00:	e28d6008 	add	r6, sp, #8	; 0x8
  4d5b04:	e3a03001 	mov	r3, #1	; 0x1
  4d5b08:	e1a00006 	mov	r0, r6
  4d5b0c:	e08f2002 	add	r2, pc, r2
  4d5b10:	e1a01005 	mov	r1, r5
  4d5b14:	eddf7a19 	flds	s15, [pc, #100]
  4d5b18:	edcd7a00 	fsts	s15, [sp]
  4d5b1c:	eb011da3 	bl	51d1b0 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x22f4>
  4d5b20:	e1a00004 	mov	r0, r4
  4d5b24:	e1a01006 	mov	r1, r6
  4d5b28:	eb110b95 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4d5b2c:	e1a00006 	mov	r0, r6
  4d5b30:	eb110b30 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4d5b34:	eaffffc2 	b	4d5a44 <_ZN8Airplane17_updateWaterSoundEv+0x104>
  4d5b38:	eef48a67 	fcmps	s17, s15
  4d5b3c:	eef1fa10 	fmstat
  4d5b40:	0d9f8a0d 	fldseq	s16, [pc, #52]
  4d5b44:	0affffb8 	beq	4d5a2c <_ZN8Airplane17_updateWaterSoundEv+0xec>
  4d5b48:	eef67a00 	fconsts	s15, #96
  4d5b4c:	eef48ae7 	fcmpes	s17, s15
  4d5b50:	eef1fa10 	fmstat
  4d5b54:	4affffd8 	bmi	4d5abc <_ZN8Airplane17_updateWaterSoundEv+0x17c>
  4d5b58:	eef26a00 	fconsts	s13, #32
  4d5b5c:	eddf7a0a 	flds	s15, [pc, #40]
  4d5b60:	ee377a66 	fsubs	s14, s14, s13
  4d5b64:	ee277a27 	fmuls	s14, s14, s15
  4d5b68:	eeb78a00 	fconsts	s16, #112
  4d5b6c:	eef47a00 	fconsts	s15, #64
  4d5b70:	ee078a27 	fmacs	s16, s14, s15
  4d5b74:	eaffffac 	b	4d5a2c <_ZN8Airplane17_updateWaterSoundEv+0xec>
  4d5b78:	3d800000 	.word	0x3d800000
  4d5b7c:	3f8ccccd 	.word	0x3f8ccccd
  4d5b80:	00000000 	.word	0x00000000
  4d5b84:	3e99999a 	.word	0x3e99999a
  4d5b88:	3f333333 	.word	0x3f333333
  4d5b8c:	3dccccd0 	.word	0x3dccccd0
  4d5b90:	009b162c 	.word	0x009b162c
  4d5b94:	009b3208 	.word	0x009b3208
  4d5b98:	008544b0 	.word	0x008544b0
  4d5b9c:	0086daa0 	.word	0x0086daa0

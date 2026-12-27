/* _ZN9GS3DStuff15checkForDespawnEP11LevelObject
 * GS3DStuff::checkForDespawn(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28267
 * Address: 0x003b3944  Size: 0x680
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 28267
 * Status: analysis listing
 */

003b3944 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject>:
  3b3944:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3b3948:	ed2d8b02 	vstmdb	sp!, {d8}
  3b394c:	e5913008 	ldr	r3, [r1, #8]
  3b3950:	e59f5430 	ldr	r5, [pc, #1072]	; 3b3d88 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x444>
  3b3954:	e24dd0b4 	sub	sp, sp, #180	; 0xb4
  3b3958:	e3130080 	tst	r3, #128	; 0x80
  3b395c:	e1a04001 	mov	r4, r1
  3b3960:	e08f5005 	add	r5, pc, r5
  3b3964:	1a00010d 	bne	3b3da0 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x45c>
  3b3968:	e3130e81 	tst	r3, #2064	; 0x810
  3b396c:	0a00003f 	beq	3b3a70 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x12c>
  3b3970:	e59fa414 	ldr	sl, [pc, #1044]	; 3b3d8c <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x448>
  3b3974:	e5942050 	ldr	r2, [r4, #80]
  3b3978:	e59f8410 	ldr	r8, [pc, #1040]	; 3b3d90 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x44c>
  3b397c:	e795300a 	ldr	r3, [r5, sl]
  3b3980:	e1a00302 	lsl	r0, r2, #6
  3b3984:	e7951008 	ldr	r1, [r5, r8]
  3b3988:	e5933010 	ldr	r3, [r3, #16]
  3b398c:	e0402182 	sub	r2, r0, r2, lsl #3
  3b3990:	e0833002 	add	r3, r3, r2
  3b3994:	e5917000 	ldr	r7, [r1]
  3b3998:	e5932028 	ldr	r2, [r3, #40]
  3b399c:	e5933024 	ldr	r3, [r3, #36]
  3b39a0:	e1530002 	cmp	r3, r2
  3b39a4:	03a06000 	moveq	r6, #0	; 0x0
  3b39a8:	0a000002 	beq	3b39b8 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x74>
  3b39ac:	e5936000 	ldr	r6, [r3]
  3b39b0:	e1e06006 	mvn	r6, r6
  3b39b4:	e1a06fa6 	lsr	r6, r6, #31
  3b39b8:	e594304c 	ldr	r3, [r4, #76]
  3b39bc:	e5932010 	ldr	r2, [r3, #16]
  3b39c0:	e352000a 	cmp	r2, #10	; 0xa
  3b39c4:	0a0000ce 	beq	3b3d04 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x3c0>
  3b39c8:	e5d33020 	ldrb	r3, [r3, #32]
  3b39cc:	e3530000 	cmp	r3, #0	; 0x0
  3b39d0:	1a00002a 	bne	3b3a80 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x13c>
  3b39d4:	e59f33b8 	ldr	r3, [pc, #952]	; 3b3d94 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x450>
  3b39d8:	e7950003 	ldr	r0, [r5, r3]
  3b39dc:	eb0433a5 	bl	4c0878 <_ZN8SpawnMgr22GetOuterSpawnCenterCivEv>
  3b39e0:	e1a07000 	mov	r7, r0
  3b39e4:	e59f33ac 	ldr	r3, [pc, #940]	; 3b3d98 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x454>
  3b39e8:	eddf7ae2 	flds	s15, [pc, #904]
  3b39ec:	e594204c 	ldr	r2, [r4, #76]
  3b39f0:	ed9f8ae1 	flds	s16, [pc, #900]
  3b39f4:	e7953003 	ldr	r3, [r5, r3]
  3b39f8:	e5d22020 	ldrb	r2, [r2, #32]
  3b39fc:	e5930004 	ldr	r0, [r3, #4]
  3b3a00:	e3520000 	cmp	r2, #0	; 0x0
  3b3a04:	e5931000 	ldr	r1, [r3]
  3b3a08:	0eb08a67 	fcpyseq	s16, s15
  3b3a0c:	e0610000 	rsb	r0, r1, r0
  3b3a10:	e1b00140 	asrs	r0, r0, #2
  3b3a14:	03a06001 	moveq	r6, #1	; 0x1
  3b3a18:	0a00000a 	beq	3b3a48 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x104>
  3b3a1c:	e3a02000 	mov	r2, #0	; 0x0
  3b3a20:	e3a06001 	mov	r6, #1	; 0x1
  3b3a24:	e1a03002 	mov	r3, r2
  3b3a28:	e7912102 	ldr	r2, [r1, r2, lsl #2]
  3b3a2c:	e2833001 	add	r3, r3, #1	; 0x1
  3b3a30:	e1540002 	cmp	r4, r2
  3b3a34:	e1a02003 	mov	r2, r3
  3b3a38:	03a06000 	moveq	r6, #0	; 0x0
  3b3a3c:	e1530000 	cmp	r3, r0
  3b3a40:	e6ef6076 	uxtb	r6, r6
  3b3a44:	1afffff7 	bne	3b3a28 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0xe4>
  3b3a48:	e5943008 	ldr	r3, [r4, #8]
  3b3a4c:	e3130a01 	tst	r3, #4096	; 0x1000
  3b3a50:	0a0000d8 	beq	3b3db8 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x474>
  3b3a54:	e59f3340 	ldr	r3, [pc, #832]	; 3b3d9c <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x458>
  3b3a58:	e1a01004 	mov	r1, r4
  3b3a5c:	e3a02000 	mov	r2, #0	; 0x0
  3b3a60:	e7953003 	ldr	r3, [r5, r3]
  3b3a64:	e5930000 	ldr	r0, [r3]
  3b3a68:	eb08ad71 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  3b3a6c:	e1a04000 	mov	r4, r0
  3b3a70:	e1a00004 	mov	r0, r4
  3b3a74:	e28dd0b4 	add	sp, sp, #180	; 0xb4
  3b3a78:	ecbd8b02 	vldmia	sp!, {d8}
  3b3a7c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3b3a80:	e5d4356d 	ldrb	r3, [r4, #1389]
  3b3a84:	e3530000 	cmp	r3, #0	; 0x0
  3b3a88:	1a0000b5 	bne	3b3d64 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x420>
  3b3a8c:	e7953008 	ldr	r3, [r5, r8]
  3b3a90:	e5937000 	ldr	r7, [r3]
  3b3a94:	e5973cfc 	ldr	r3, [r7, #3324]
  3b3a98:	e1540003 	cmp	r4, r3
  3b3a9c:	0a0000ff 	beq	3b3ea0 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x55c>
  3b3aa0:	e5973d00 	ldr	r3, [r7, #3328]
  3b3aa4:	e1540003 	cmp	r4, r3
  3b3aa8:	0a0000fc 	beq	3b3ea0 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x55c>
  3b3aac:	e5973d04 	ldr	r3, [r7, #3332]
  3b3ab0:	e1540003 	cmp	r4, r3
  3b3ab4:	0a0000f9 	beq	3b3ea0 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x55c>
  3b3ab8:	e59437d0 	ldr	r3, [r4, #2000]
  3b3abc:	e3530000 	cmp	r3, #0	; 0x0
  3b3ac0:	da000029 	ble	3b3b6c <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x228>
  3b3ac4:	e59437dc 	ldr	r3, [r4, #2012]
  3b3ac8:	e5930000 	ldr	r0, [r3]
  3b3acc:	e3500000 	cmp	r0, #0	; 0x0
  3b3ad0:	0a000025 	beq	3b3b6c <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x228>
  3b3ad4:	eb005fd0 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  3b3ad8:	e3500000 	cmp	r0, #0	; 0x0
  3b3adc:	059437d0 	ldreq	r3, [r4, #2000]
  3b3ae0:	1a0000e5 	bne	3b3e7c <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x538>
  3b3ae4:	e3530000 	cmp	r3, #0	; 0x0
  3b3ae8:	d3a02000 	movle	r2, #0	; 0x0
  3b3aec:	c59427dc 	ldrgt	r2, [r4, #2012]
  3b3af0:	c5922000 	ldrgt	r2, [r2]
  3b3af4:	e30018b8 	movw	r1, #2232	; 0x8b8
  3b3af8:	e3a00102 	mov	r0, #-2147483648	; 0x80000000
  3b3afc:	e182a0d1 	ldrd	sl, [r2, r1]
  3b3b00:	e3a01000 	mov	r1, #0	; 0x0
  3b3b04:	e1cda0f0 	strd	sl, [sp]
  3b3b08:	e00aa000 	and	sl, sl, r0
  3b3b0c:	e35a0102 	cmp	sl, #-2147483648	; 0x80000000
  3b3b10:	e00bb001 	and	fp, fp, r1
  3b3b14:	e1cda0f8 	strd	sl, [sp, #8]
  3b3b18:	0a00011d 	beq	3b3f94 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x650>
  3b3b1c:	e1cda0d0 	ldrd	sl, [sp]
  3b3b20:	e3a00000 	mov	r0, #0	; 0x0
  3b3b24:	e3a01001 	mov	r1, #1	; 0x1
  3b3b28:	e00aa000 	and	sl, sl, r0
  3b3b2c:	e00bb001 	and	fp, fp, r1
  3b3b30:	e35a0000 	cmp	sl, #0	; 0x0
  3b3b34:	e1cda0f8 	strd	sl, [sp, #8]
  3b3b38:	1a00000b 	bne	3b3b6c <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x228>
  3b3b3c:	e35b0001 	cmp	fp, #1	; 0x1
  3b3b40:	1a000009 	bne	3b3b6c <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x228>
  3b3b44:	e3530000 	cmp	r3, #0	; 0x0
  3b3b48:	d3a03000 	movle	r3, #0	; 0x0
  3b3b4c:	c59437dc 	ldrgt	r3, [r4, #2012]
  3b3b50:	c5933000 	ldrgt	r3, [r3]
  3b3b54:	e1a00003 	mov	r0, r3
  3b3b58:	e5933000 	ldr	r3, [r3]
  3b3b5c:	e1a0e00f 	mov	lr, pc
  3b3b60:	e593f068 	ldr	pc, [r3, #104]
  3b3b64:	e3500000 	cmp	r0, #0	; 0x0
  3b3b68:	1affffc0 	bne	3b3a70 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x12c>
  3b3b6c:	e7953008 	ldr	r3, [r5, r8]
  3b3b70:	e28d8074 	add	r8, sp, #116	; 0x74
  3b3b74:	e1a00008 	mov	r0, r8
  3b3b78:	e28da068 	add	sl, sp, #104	; 0x68
  3b3b7c:	e5933000 	ldr	r3, [r3]
  3b3b80:	e1a01003 	mov	r1, r3
  3b3b84:	e5933000 	ldr	r3, [r3]
  3b3b88:	e1a0e00f 	mov	lr, pc
  3b3b8c:	e593f06c 	ldr	pc, [r3, #108]
  3b3b90:	e5943000 	ldr	r3, [r4]
  3b3b94:	e1a0000a 	mov	r0, sl
  3b3b98:	e1a01004 	mov	r1, r4
  3b3b9c:	e1a0e00f 	mov	lr, pc
  3b3ba0:	e593f06c 	ldr	pc, [r3, #108]
  3b3ba4:	e1a0000a 	mov	r0, sl
  3b3ba8:	e1a01008 	mov	r1, r8
  3b3bac:	eb010487 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  3b3bb0:	e5d430e8 	ldrb	r3, [r4, #232]
  3b3bb4:	e3530000 	cmp	r3, #0	; 0x0
  3b3bb8:	ee070a90 	fmsr	s15, r0
  3b3bbc:	0a000006 	beq	3b3bdc <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x298>
  3b3bc0:	eef57ac0 	fcmpezs	s15
  3b3bc4:	eef1fa10 	fmstat
  3b3bc8:	da000003 	ble	3b3bdc <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x298>
  3b3bcc:	ed9f7a6b 	flds	s14, [pc, #428]
  3b3bd0:	eef47ac7 	fcmpes	s15, s14
  3b3bd4:	eef1fa10 	fmstat
  3b3bd8:	4affffa4 	bmi	3b3a70 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x12c>
  3b3bdc:	e28d9050 	add	r9, sp, #80	; 0x50
  3b3be0:	e1a01007 	mov	r1, r7
  3b3be4:	e1a00009 	mov	r0, r9
  3b3be8:	e28da044 	add	sl, sp, #68	; 0x44
  3b3bec:	e5973000 	ldr	r3, [r7]
  3b3bf0:	e28d805c 	add	r8, sp, #92	; 0x5c
  3b3bf4:	e1a0e00f 	mov	lr, pc
  3b3bf8:	e593f06c 	ldr	pc, [r3, #108]
  3b3bfc:	e1a0000a 	mov	r0, sl
  3b3c00:	e1a01004 	mov	r1, r4
  3b3c04:	e5943000 	ldr	r3, [r4]
  3b3c08:	e1a0e00f 	mov	lr, pc
  3b3c0c:	e593f06c 	ldr	pc, [r3, #108]
  3b3c10:	e1a01009 	mov	r1, r9
  3b3c14:	e1a0200a 	mov	r2, sl
  3b3c18:	e1a00008 	mov	r0, r8
  3b3c1c:	eb010313 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3b3c20:	e3560000 	cmp	r6, #0	; 0x0
  3b3c24:	0a00000d 	beq	3b3c60 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x31c>
  3b3c28:	e59437d0 	ldr	r3, [r4, #2000]
  3b3c2c:	e3530000 	cmp	r3, #0	; 0x0
  3b3c30:	da00000a 	ble	3b3c60 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x31c>
  3b3c34:	e59437dc 	ldr	r3, [r4, #2012]
  3b3c38:	e5933000 	ldr	r3, [r3]
  3b3c3c:	e3530000 	cmp	r3, #0	; 0x0
  3b3c40:	0a000006 	beq	3b3c60 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x31c>
  3b3c44:	e1a00008 	mov	r0, r8
  3b3c48:	eb010b65 	bl	3f69e4 <_ZNK6glitch4core8vector3dIfE9getLengthEv>
  3b3c4c:	eddf7a4c 	flds	s15, [pc, #304]
  3b3c50:	ee070a10 	fmsr	s14, r0
  3b3c54:	eeb47ae7 	fcmpes	s14, s15
  3b3c58:	eef1fa10 	fmstat
  3b3c5c:	4affff83 	bmi	3b3a70 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x12c>
  3b3c60:	e597383c 	ldr	r3, [r7, #2108]
  3b3c64:	e1540003 	cmp	r4, r3
  3b3c68:	0affff80 	beq	3b3a70 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x12c>
  3b3c6c:	e5973770 	ldr	r3, [r7, #1904]
  3b3c70:	e1530004 	cmp	r3, r4
  3b3c74:	0affff7d 	beq	3b3a70 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x12c>
  3b3c78:	e5973b8c 	ldr	r3, [r7, #2956]
  3b3c7c:	e1530004 	cmp	r3, r4
  3b3c80:	0affff7a 	beq	3b3a70 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x12c>
  3b3c84:	e59404e4 	ldr	r0, [r4, #1252]
  3b3c88:	e3500000 	cmp	r0, #0	; 0x0
  3b3c8c:	0a000030 	beq	3b3d54 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x410>
  3b3c90:	eb006157 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  3b3c94:	e3500000 	cmp	r0, #0	; 0x0
  3b3c98:	0a00002d 	beq	3b3d54 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x410>
  3b3c9c:	e59434e4 	ldr	r3, [r4, #1252]
  3b3ca0:	e28d802c 	add	r8, sp, #44	; 0x2c
  3b3ca4:	e1a00008 	mov	r0, r8
  3b3ca8:	e28d7020 	add	r7, sp, #32	; 0x20
  3b3cac:	e1a01003 	mov	r1, r3
  3b3cb0:	e28d6038 	add	r6, sp, #56	; 0x38
  3b3cb4:	e5933000 	ldr	r3, [r3]
  3b3cb8:	e1a0e00f 	mov	lr, pc
  3b3cbc:	e593f06c 	ldr	pc, [r3, #108]
  3b3cc0:	e1a01004 	mov	r1, r4
  3b3cc4:	e1a00007 	mov	r0, r7
  3b3cc8:	e5943000 	ldr	r3, [r4]
  3b3ccc:	e1a0e00f 	mov	lr, pc
  3b3cd0:	e593f06c 	ldr	pc, [r3, #108]
  3b3cd4:	e1a01008 	mov	r1, r8
  3b3cd8:	e1a02007 	mov	r2, r7
  3b3cdc:	e1a00006 	mov	r0, r6
  3b3ce0:	eb0102e2 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3b3ce4:	e1a00006 	mov	r0, r6
  3b3ce8:	eb010b3d 	bl	3f69e4 <_ZNK6glitch4core8vector3dIfE9getLengthEv>
  3b3cec:	eddf7a24 	flds	s15, [pc, #144]
  3b3cf0:	ee070a10 	fmsr	s14, r0
  3b3cf4:	eeb47ae7 	fcmpes	s14, s15
  3b3cf8:	eef1fa10 	fmstat
  3b3cfc:	5a000014 	bpl	3b3d54 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x410>
  3b3d00:	eaffff5a 	b	3b3a70 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x12c>
  3b3d04:	e5943000 	ldr	r3, [r4]
  3b3d08:	e1a00004 	mov	r0, r4
  3b3d0c:	e1a0e00f 	mov	lr, pc
  3b3d10:	e593f098 	ldr	pc, [r3, #152]
  3b3d14:	e3500000 	cmp	r0, #0	; 0x0
  3b3d18:	1594304c 	ldrne	r3, [r4, #76]
  3b3d1c:	1affff29 	bne	3b39c8 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x84>
  3b3d20:	e5943884 	ldr	r3, [r4, #2180]
  3b3d24:	e3530000 	cmp	r3, #0	; 0x0
  3b3d28:	0a000007 	beq	3b3d4c <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x408>
  3b3d2c:	e30038b8 	movw	r3, #2232	; 0x8b8
  3b3d30:	e3a00c01 	mov	r0, #256	; 0x100
  3b3d34:	e3a01000 	mov	r1, #0	; 0x0
  3b3d38:	e18480d3 	ldrd	r8, [r4, r3]
  3b3d3c:	e0082000 	and	r2, r8, r0
  3b3d40:	e0093001 	and	r3, r9, r1
  3b3d44:	e3520c01 	cmp	r2, #256	; 0x100
  3b3d48:	0a00002e 	beq	3b3e08 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x4c4>
  3b3d4c:	e3560000 	cmp	r6, #0	; 0x0
  3b3d50:	1a00002f 	bne	3b3e14 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x4d0>
  3b3d54:	e594304c 	ldr	r3, [r4, #76]
  3b3d58:	e5d33020 	ldrb	r3, [r3, #32]
  3b3d5c:	e3530000 	cmp	r3, #0	; 0x0
  3b3d60:	0affff1b 	beq	3b39d4 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x90>
  3b3d64:	e59f3028 	ldr	r3, [pc, #40]	; 3b3d94 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x450>
  3b3d68:	e7950003 	ldr	r0, [r5, r3]
  3b3d6c:	eb0432d5 	bl	4c08c8 <_ZN8SpawnMgr22GetOuterSpawnCenterCarEv>
  3b3d70:	e1a07000 	mov	r7, r0
  3b3d74:	eaffff1a 	b	3b39e4 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0xa0>
  3b3d78:	4b095440 	.word	0x4b095440
  3b3d7c:	4c095440 	.word	0x4c095440
  3b3d80:	4cbebc20 	.word	0x4cbebc20
  3b3d84:	466a6000 	.word	0x466a6000
  3b3d88:	00ad1b44 	.word	0x00ad1b44
  3b3d8c:	00003600 	.word	0x00003600
  3b3d90:	00003748 	.word	0x00003748
  3b3d94:	000029f4 	.word	0x000029f4
  3b3d98:	00003ca8 	.word	0x00003ca8
  3b3d9c:	00002574 	.word	0x00002574
  3b3da0:	e1a00001 	mov	r0, r1
  3b3da4:	eb005f1c 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  3b3da8:	e3500000 	cmp	r0, #0	; 0x0
  3b3dac:	15943008 	ldrne	r3, [r4, #8]
  3b3db0:	1afffeec 	bne	3b3968 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x24>
  3b3db4:	eafffeed 	b	3b3970 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x2c>
  3b3db8:	e28d8014 	add	r8, sp, #20	; 0x14
  3b3dbc:	e5943000 	ldr	r3, [r4]
  3b3dc0:	e1a00008 	mov	r0, r8
  3b3dc4:	e1a01004 	mov	r1, r4
  3b3dc8:	e1a0e00f 	mov	lr, pc
  3b3dcc:	e593f06c 	ldr	pc, [r3, #108]
  3b3dd0:	e1a00008 	mov	r0, r8
  3b3dd4:	e1a01007 	mov	r1, r7
  3b3dd8:	eb0103fc 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  3b3ddc:	ee070a90 	fmsr	s15, r0
  3b3de0:	eef47a48 	fcmps	s15, s16
  3b3de4:	eef1fa10 	fmstat
  3b3de8:	ba000001 	blt	3b3df4 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x4b0>
  3b3dec:	e3560000 	cmp	r6, #0	; 0x0
  3b3df0:	1affff17 	bne	3b3a54 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x110>
  3b3df4:	e594304c 	ldr	r3, [r4, #76]
  3b3df8:	e5933010 	ldr	r3, [r3, #16]
  3b3dfc:	e3530014 	cmp	r3, #20	; 0x14
  3b3e00:	1affff1a 	bne	3b3a70 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x12c>
  3b3e04:	eaffff12 	b	3b3a54 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x110>
  3b3e08:	e3530000 	cmp	r3, #0	; 0x0
  3b3e0c:	1affffce 	bne	3b3d4c <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x408>
  3b3e10:	eaffff16 	b	3b3a70 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x12c>
  3b3e14:	ebff7452 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  3b3e18:	e5903004 	ldr	r3, [r0, #4]
  3b3e1c:	e3530000 	cmp	r3, #0	; 0x0
  3b3e20:	daffffcb 	ble	3b3d54 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x410>
  3b3e24:	e5d436dd 	ldrb	r3, [r4, #1757]
  3b3e28:	e3530000 	cmp	r3, #0	; 0x0
  3b3e2c:	1a000002 	bne	3b3e3c <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x4f8>
  3b3e30:	e5943670 	ldr	r3, [r4, #1648]
  3b3e34:	e3130010 	tst	r3, #16	; 0x10
  3b3e38:	0affffc5 	beq	3b3d54 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x410>
  3b3e3c:	e28da0a4 	add	sl, sp, #164	; 0xa4
  3b3e40:	e1a01007 	mov	r1, r7
  3b3e44:	e1a0000a 	mov	r0, sl
  3b3e48:	e28d8098 	add	r8, sp, #152	; 0x98
  3b3e4c:	e5973000 	ldr	r3, [r7]
  3b3e50:	e28d6074 	add	r6, sp, #116	; 0x74
  3b3e54:	e1a0e00f 	mov	lr, pc
  3b3e58:	e593f06c 	ldr	pc, [r3, #108]
  3b3e5c:	e1a01004 	mov	r1, r4
  3b3e60:	e1a00008 	mov	r0, r8
  3b3e64:	e5943000 	ldr	r3, [r4]
  3b3e68:	e1a0e00f 	mov	lr, pc
  3b3e6c:	e593f06c 	ldr	pc, [r3, #108]
  3b3e70:	e1a0100a 	mov	r1, sl
  3b3e74:	e1a02008 	mov	r2, r8
  3b3e78:	eaffff97 	b	3b3cdc <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x398>
  3b3e7c:	e59437d0 	ldr	r3, [r4, #2000]
  3b3e80:	e3530000 	cmp	r3, #0	; 0x0
  3b3e84:	d3a02000 	movle	r2, #0	; 0x0
  3b3e88:	c59427dc 	ldrgt	r2, [r4, #2012]
  3b3e8c:	c5922000 	ldrgt	r2, [r2]
  3b3e90:	e5922008 	ldr	r2, [r2, #8]
  3b3e94:	e3120b02 	tst	r2, #2048	; 0x800
  3b3e98:	0afffef4 	beq	3b3a70 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x12c>
  3b3e9c:	eaffff10 	b	3b3ae4 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x1a0>
  3b3ea0:	e28d908c 	add	r9, sp, #140	; 0x8c
  3b3ea4:	e1a01007 	mov	r1, r7
  3b3ea8:	e1a00009 	mov	r0, r9
  3b3eac:	e28db080 	add	fp, sp, #128	; 0x80
  3b3eb0:	e5973000 	ldr	r3, [r7]
  3b3eb4:	e1a0e00f 	mov	lr, pc
  3b3eb8:	e593f06c 	ldr	pc, [r3, #108]
  3b3ebc:	e5943000 	ldr	r3, [r4]
  3b3ec0:	e1a0000b 	mov	r0, fp
  3b3ec4:	e1a01004 	mov	r1, r4
  3b3ec8:	e1a0e00f 	mov	lr, pc
  3b3ecc:	e593f06c 	ldr	pc, [r3, #108]
  3b3ed0:	e1a00009 	mov	r0, r9
  3b3ed4:	e1a0100b 	mov	r1, fp
  3b3ed8:	eb0103bc 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  3b3edc:	e5943050 	ldr	r3, [r4, #80]
  3b3ee0:	e795100a 	ldr	r1, [r5, sl]
  3b3ee4:	e1a02303 	lsl	r2, r3, #6
  3b3ee8:	e5911010 	ldr	r1, [r1, #16]
  3b3eec:	e0422183 	sub	r2, r2, r3, lsl #3
  3b3ef0:	e0812002 	add	r2, r1, r2
  3b3ef4:	e5922010 	ldr	r2, [r2, #16]
  3b3ef8:	e3520004 	cmp	r2, #4	; 0x4
  3b3efc:	ee070a90 	fmsr	s15, r0
  3b3f00:	eefd7ae7 	ftosizs	s15, s15
  3b3f04:	ee179a90 	fmrs	r9, s15
  3b3f08:	0a00001d 	beq	3b3f84 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x640>
  3b3f0c:	e3520005 	cmp	r2, #5	; 0x5
  3b3f10:	0a00001b 	beq	3b3f84 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x640>
  3b3f14:	e3530005 	cmp	r3, #5	; 0x5
  3b3f18:	0a000019 	beq	3b3f84 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x640>
  3b3f1c:	e3520006 	cmp	r2, #6	; 0x6
  3b3f20:	0a00001e 	beq	3b3fa0 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x65c>
  3b3f24:	e1a00003 	mov	r0, r3
  3b3f28:	eb089aa9 	bl	5da9d4 <_ZN17GameObjectManager10isAirplaneEi>
  3b3f2c:	e3500000 	cmp	r0, #0	; 0x0
  3b3f30:	1a00000b 	bne	3b3f64 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x620>
  3b3f34:	e795200a 	ldr	r2, [r5, sl]
  3b3f38:	e3a01038 	mov	r1, #56	; 0x38
  3b3f3c:	e5943050 	ldr	r3, [r4, #80]
  3b3f40:	e5922010 	ldr	r2, [r2, #16]
  3b3f44:	e0232391 	mla	r3, r1, r3, r2
  3b3f48:	e5933010 	ldr	r3, [r3, #16]
  3b3f4c:	e3530007 	cmp	r3, #7	; 0x7
  3b3f50:	0a000003 	beq	3b3f64 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x620>
  3b3f54:	e3a00000 	mov	r0, #0	; 0x0
  3b3f58:	e1500009 	cmp	r0, r9
  3b3f5c:	dafffed5 	ble	3b3ab8 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x174>
  3b3f60:	eafffec2 	b	3b3a70 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x12c>
  3b3f64:	e5970cf4 	ldr	r0, [r7, #3316]
  3b3f68:	e3500000 	cmp	r0, #0	; 0x0
  3b3f6c:	0afffff8 	beq	3b3f54 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x610>
  3b3f70:	eb0438ea 	bl	4c2320 <_ZNK10SpawnPoint21GetOuterRadiusSQSpawnEv>
  3b3f74:	ee070a10 	fmsr	s14, r0
  3b3f78:	eebd7ac7 	ftosizs	s14, s14
  3b3f7c:	ee170a10 	fmrs	r0, s14
  3b3f80:	eafffff4 	b	3b3f58 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x614>
  3b3f84:	e5970cec 	ldr	r0, [r7, #3308]
  3b3f88:	e3500000 	cmp	r0, #0	; 0x0
  3b3f8c:	1afffff7 	bne	3b3f70 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x62c>
  3b3f90:	eaffffe1 	b	3b3f1c <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x5d8>
  3b3f94:	e35b0000 	cmp	fp, #0	; 0x0
  3b3f98:	0afffee9 	beq	3b3b44 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x200>
  3b3f9c:	eafffede 	b	3b3b1c <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x1d8>
  3b3fa0:	e5972cec 	ldr	r2, [r7, #3308]
  3b3fa4:	e3520000 	cmp	r2, #0	; 0x0
  3b3fa8:	0affffdd 	beq	3b3f24 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x5e0>
  3b3fac:	e5970cf0 	ldr	r0, [r7, #3312]
  3b3fb0:	eb0438da 	bl	4c2320 <_ZNK10SpawnPoint21GetOuterRadiusSQSpawnEv>
  3b3fb4:	ee070a90 	fmsr	s15, r0
  3b3fb8:	eefd7ae7 	ftosizs	s15, s15
  3b3fbc:	ee170a90 	fmrs	r0, s15
  3b3fc0:	eaffffe4 	b	3b3f58 <_ZN9GS3DStuff15checkForDespawnEP11LevelObject+0x614>

/* _ZN9GS3DStuff25checkInteractionProximityEv
 * GS3DStuff::checkInteractionProximity()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16977
 * Address: 0x003b1bb0  Size: 0x288
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 16977
 * Status: analysis listing
 */

003b1bb0 <_ZN9GS3DStuff25checkInteractionProximityEv>:
  3b1bb0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3b1bb4:	ed2d8b02 	vstmdb	sp!, {d8}
  3b1bb8:	e59f425c 	ldr	r4, [pc, #604]	; 3b1e1c <_ZN9GS3DStuff25checkInteractionProximityEv+0x26c>
  3b1bbc:	e59f825c 	ldr	r8, [pc, #604]	; 3b1e20 <_ZN9GS3DStuff25checkInteractionProximityEv+0x270>
  3b1bc0:	e24dd018 	sub	sp, sp, #24	; 0x18
  3b1bc4:	e08f4004 	add	r4, pc, r4
  3b1bc8:	e08f8008 	add	r8, pc, r8
  3b1bcc:	e5943000 	ldr	r3, [r4]
  3b1bd0:	e3130001 	tst	r3, #1	; 0x1
  3b1bd4:	0a000084 	beq	3b1dec <_ZN9GS3DStuff25checkInteractionProximityEv+0x23c>
  3b1bd8:	e59f3244 	ldr	r3, [pc, #580]	; 3b1e24 <_ZN9GS3DStuff25checkInteractionProximityEv+0x274>
  3b1bdc:	e3075abc 	movw	r5, #31420	; 0x7abc
  3b1be0:	e3405001 	movt	r5, #1	; 0x1
  3b1be4:	e59f423c 	ldr	r4, [pc, #572]	; 3b1e28 <_ZN9GS3DStuff25checkInteractionProximityEv+0x278>
  3b1be8:	e7986003 	ldr	r6, [r8, r3]
  3b1bec:	e08f4004 	add	r4, pc, r4
  3b1bf0:	e5963000 	ldr	r3, [r6]
  3b1bf4:	e7933005 	ldr	r3, [r3, r5]
  3b1bf8:	e593301c 	ldr	r3, [r3, #28]
  3b1bfc:	e1a00003 	mov	r0, r3
  3b1c00:	e5933000 	ldr	r3, [r3]
  3b1c04:	e1a0e00f 	mov	lr, pc
  3b1c08:	e593f010 	ldr	pc, [r3, #16]
  3b1c0c:	e5943000 	ldr	r3, [r4]
  3b1c10:	e28330fa 	add	r3, r3, #250	; 0xfa
  3b1c14:	e1530000 	cmp	r3, r0
  3b1c18:	9a000002 	bls	3b1c28 <_ZN9GS3DStuff25checkInteractionProximityEv+0x78>
  3b1c1c:	e28dd018 	add	sp, sp, #24	; 0x18
  3b1c20:	ecbd8b02 	vldmia	sp!, {d8}
  3b1c24:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3b1c28:	e5963000 	ldr	r3, [r6]
  3b1c2c:	e59f91f8 	ldr	r9, [pc, #504]	; 3b1e2c <_ZN9GS3DStuff25checkInteractionProximityEv+0x27c>
  3b1c30:	e7933005 	ldr	r3, [r3, r5]
  3b1c34:	e593301c 	ldr	r3, [r3, #28]
  3b1c38:	e1a00003 	mov	r0, r3
  3b1c3c:	e5933000 	ldr	r3, [r3]
  3b1c40:	e1a0e00f 	mov	lr, pc
  3b1c44:	e593f010 	ldr	pc, [r3, #16]
  3b1c48:	e7983009 	ldr	r3, [r8, r9]
  3b1c4c:	e5933000 	ldr	r3, [r3]
  3b1c50:	e1a01003 	mov	r1, r3
  3b1c54:	e5840000 	str	r0, [r4]
  3b1c58:	e28d000c 	add	r0, sp, #12	; 0xc
  3b1c5c:	e5933000 	ldr	r3, [r3]
  3b1c60:	e1a0e00f 	mov	lr, pc
  3b1c64:	e593f06c 	ldr	pc, [r3, #108]
  3b1c68:	e59f31c0 	ldr	r3, [pc, #448]	; 3b1e30 <_ZN9GS3DStuff25checkInteractionProximityEv+0x280>
  3b1c6c:	e7980003 	ldr	r0, [r8, r3]
  3b1c70:	eb08b4c4 	bl	5def88 <_ZNK17GameObjectManager15GetInteractionsEv>
  3b1c74:	e5903000 	ldr	r3, [r0]
  3b1c78:	e1a06000 	mov	r6, r0
  3b1c7c:	e5902004 	ldr	r2, [r0, #4]
  3b1c80:	e0632002 	rsb	r2, r3, r2
  3b1c84:	e1a021c2 	asr	r2, r2, #3
  3b1c88:	e0824102 	add	r4, r2, r2, lsl #2
  3b1c8c:	e0844204 	add	r4, r4, r4, lsl #4
  3b1c90:	e0844404 	add	r4, r4, r4, lsl #8
  3b1c94:	e0844804 	add	r4, r4, r4, lsl #16
  3b1c98:	e0924084 	adds	r4, r2, r4, lsl #1
  3b1c9c:	0a000030 	beq	3b1d64 <_ZN9GS3DStuff25checkInteractionProximityEv+0x1b4>
  3b1ca0:	e3a01000 	mov	r1, #0	; 0x0
  3b1ca4:	e1a0a00d 	mov	sl, sp
  3b1ca8:	e1a05001 	mov	r5, r1
  3b1cac:	e1a07001 	mov	r7, r1
  3b1cb0:	ed9f8a58 	flds	s16, [pc, #352]
  3b1cb4:	e0811081 	add	r1, r1, r1, lsl #1
  3b1cb8:	e1a0000d 	mov	r0, sp
  3b1cbc:	e7933181 	ldr	r3, [r3, r1, lsl #3]
  3b1cc0:	e1a04181 	lsl	r4, r1, #3
  3b1cc4:	e1a01003 	mov	r1, r3
  3b1cc8:	e5933000 	ldr	r3, [r3]
  3b1ccc:	e1a0e00f 	mov	lr, pc
  3b1cd0:	e593f06c 	ldr	pc, [r3, #108]
  3b1cd4:	ed9d7a04 	flds	s14, [sp, #16]
  3b1cd8:	eddd7a01 	flds	s15, [sp, #4]
  3b1cdc:	ee777a67 	fsubs	s15, s14, s15
  3b1ce0:	ed9d6a03 	flds	s12, [sp, #12]
  3b1ce4:	ed9d7a00 	flds	s14, [sp]
  3b1ce8:	e5963000 	ldr	r3, [r6]
  3b1cec:	e0834004 	add	r4, r3, r4
  3b1cf0:	edd46a05 	flds	s13, [r4, #20]
  3b1cf4:	ee677aa7 	fmuls	s15, s15, s15
  3b1cf8:	ee367a47 	fsubs	s14, s12, s14
  3b1cfc:	ed9d6a05 	flds	s12, [sp, #20]
  3b1d00:	ee477a07 	fmacs	s15, s14, s14
  3b1d04:	ed9d7a02 	flds	s14, [sp, #8]
  3b1d08:	ee367a47 	fsubs	s14, s12, s14
  3b1d0c:	ee477a07 	fmacs	s15, s14, s14
  3b1d10:	eef46ae7 	fcmpes	s13, s15
  3b1d14:	eef1fa10 	fmstat
  3b1d18:	da000003 	ble	3b1d2c <_ZN9GS3DStuff25checkInteractionProximityEv+0x17c>
  3b1d1c:	eeb48ae7 	fcmpes	s16, s15
  3b1d20:	eef1fa10 	fmstat
  3b1d24:	ceb08a67 	fcpysgt	s16, s15
  3b1d28:	ca000000 	bgt	3b1d30 <_ZN9GS3DStuff25checkInteractionProximityEv+0x180>
  3b1d2c:	e1a04007 	mov	r4, r7
  3b1d30:	e5962004 	ldr	r2, [r6, #4]
  3b1d34:	e2855001 	add	r5, r5, #1	; 0x1
  3b1d38:	e1a07004 	mov	r7, r4
  3b1d3c:	e1a01005 	mov	r1, r5
  3b1d40:	e0632002 	rsb	r2, r3, r2
  3b1d44:	e1a021c2 	asr	r2, r2, #3
  3b1d48:	e0820102 	add	r0, r2, r2, lsl #2
  3b1d4c:	e0800200 	add	r0, r0, r0, lsl #4
  3b1d50:	e0800400 	add	r0, r0, r0, lsl #8
  3b1d54:	e0800800 	add	r0, r0, r0, lsl #16
  3b1d58:	e0822080 	add	r2, r2, r0, lsl #1
  3b1d5c:	e1520005 	cmp	r2, r5
  3b1d60:	8affffd3 	bhi	3b1cb4 <_ZN9GS3DStuff25checkInteractionProximityEv+0x104>
  3b1d64:	e7985009 	ldr	r5, [r8, r9]
  3b1d68:	e5953000 	ldr	r3, [r5]
  3b1d6c:	e5932cd0 	ldr	r2, [r3, #3280]
  3b1d70:	e1540002 	cmp	r4, r2
  3b1d74:	0affffa8 	beq	3b1c1c <_ZN9GS3DStuff25checkInteractionProximityEv+0x6c>
  3b1d78:	e3520000 	cmp	r2, #0	; 0x0
  3b1d7c:	0a00000b 	beq	3b1db0 <_ZN9GS3DStuff25checkInteractionProximityEv+0x200>
  3b1d80:	e5920000 	ldr	r0, [r2]
  3b1d84:	e3e01000 	mvn	r1, #0	; 0x0
  3b1d88:	eb00661c 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  3b1d8c:	ebff7b1e 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b1d90:	e5903004 	ldr	r3, [r0, #4]
  3b1d94:	e3530000 	cmp	r3, #0	; 0x0
  3b1d98:	0a000003 	beq	3b1dac <_ZN9GS3DStuff25checkInteractionProximityEv+0x1fc>
  3b1d9c:	ebff7b1a 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b1da0:	e3e01000 	mvn	r1, #0	; 0x0
  3b1da4:	e5900004 	ldr	r0, [r0, #4]
  3b1da8:	eb082f78 	bl	5bdb90 <_ZN16InGameTextLayout19setInGameTextDialogEi>
  3b1dac:	e5953000 	ldr	r3, [r5]
  3b1db0:	e3540000 	cmp	r4, #0	; 0x0
  3b1db4:	e5834cd0 	str	r4, [r3, #3280]
  3b1db8:	0affff97 	beq	3b1c1c <_ZN9GS3DStuff25checkInteractionProximityEv+0x6c>
  3b1dbc:	e5940000 	ldr	r0, [r4]
  3b1dc0:	e594100c 	ldr	r1, [r4, #12]
  3b1dc4:	eb00660d 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  3b1dc8:	ebff7b0f 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b1dcc:	e5903004 	ldr	r3, [r0, #4]
  3b1dd0:	e3530000 	cmp	r3, #0	; 0x0
  3b1dd4:	0affff90 	beq	3b1c1c <_ZN9GS3DStuff25checkInteractionProximityEv+0x6c>
  3b1dd8:	ebff7b0b 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b1ddc:	e5941010 	ldr	r1, [r4, #16]
  3b1de0:	e5900004 	ldr	r0, [r0, #4]
  3b1de4:	eb082f69 	bl	5bdb90 <_ZN16InGameTextLayout19setInGameTextDialogEi>
  3b1de8:	eaffff8b 	b	3b1c1c <_ZN9GS3DStuff25checkInteractionProximityEv+0x6c>
  3b1dec:	e1a00004 	mov	r0, r4
  3b1df0:	ebfefc30 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  3b1df4:	e3500000 	cmp	r0, #0	; 0x0
  3b1df8:	0affff76 	beq	3b1bd8 <_ZN9GS3DStuff25checkInteractionProximityEv+0x28>
  3b1dfc:	ebff635f 	bl	38ab80 <_ZN11Application7getTimeEv>
  3b1e00:	e59f302c 	ldr	r3, [pc, #44]	; 3b1e34 <_ZN9GS3DStuff25checkInteractionProximityEv+0x284>
  3b1e04:	e08f3003 	add	r3, pc, r3
  3b1e08:	e5830000 	str	r0, [r3]
  3b1e0c:	e1a00004 	mov	r0, r4
  3b1e10:	ebfefcd6 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  3b1e14:	eaffff6f 	b	3b1bd8 <_ZN9GS3DStuff25checkInteractionProximityEv+0x28>
  3b1e18:	6c4ecb8f 	.word	0x6c4ecb8f
  3b1e1c:	00aec634 	.word	0x00aec634
  3b1e20:	00ad38dc 	.word	0x00ad38dc
  3b1e24:	000047e0 	.word	0x000047e0
  3b1e28:	00aeca94 	.word	0x00aeca94
  3b1e2c:	00003748 	.word	0x00003748
  3b1e30:	00003600 	.word	0x00003600
  3b1e34:	00aec87c 	.word	0x00aec87c

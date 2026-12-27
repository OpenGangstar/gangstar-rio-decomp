/* _ZN7Vehicle6UpdateEi
 * Vehicle::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6355
 * Address: 0x006218ac  Size: 0x1700
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 6355
 * Status: analysis listing
 */

006218ac <_ZN7Vehicle6UpdateEi>:
  6218ac:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  6218b0:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  6218b4:	e1a04000 	mov	r4, r0
  6218b8:	e24ddf7d 	sub	sp, sp, #500	; 0x1f4
  6218bc:	e1a07001 	mov	r7, r1
  6218c0:	e59f5340 	ldr	r5, [pc, #832]	; 621c08 <_ZN7Vehicle6UpdateEi+0x35c>
  6218c4:	eb00314e 	bl	62de04 <_ZN7Vehicle11updateNitroEi>
  6218c8:	e1a00004 	mov	r0, r4
  6218cc:	eb001860 	bl	627a54 <_ZN7Vehicle13updateCrashedEv>
  6218d0:	e59f3334 	ldr	r3, [pc, #820]	; 621c0c <_ZN7Vehicle6UpdateEi+0x360>
  6218d4:	e08f5005 	add	r5, pc, r5
  6218d8:	e7953003 	ldr	r3, [r5, r3]
  6218dc:	e5d33000 	ldrb	r3, [r3]
  6218e0:	e3530000 	cmp	r3, #0	; 0x0
  6218e4:	1a00007f 	bne	621ae8 <_ZN7Vehicle6UpdateEi+0x23c>
  6218e8:	e1a01007 	mov	r1, r7
  6218ec:	e1a00004 	mov	r0, r4
  6218f0:	ebf6a946 	bl	3cbe10 <_ZN11LevelObject6UpdateEi>
  6218f4:	e59417c4 	ldr	r1, [r4, #1988]
  6218f8:	e3710001 	cmn	r1, #1	; 0x1
  6218fc:	0a00000b 	beq	621930 <_ZN7Vehicle6UpdateEi+0x84>
  621900:	e59437dc 	ldr	r3, [r4, #2012]
  621904:	e0812101 	add	r2, r1, r1, lsl #2
  621908:	e7932102 	ldr	r2, [r3, r2, lsl #2]
  62190c:	e3520000 	cmp	r2, #0	; 0x0
  621910:	0a000006 	beq	621930 <_ZN7Vehicle6UpdateEi+0x84>
  621914:	e59427c8 	ldr	r2, [r4, #1992]
  621918:	e3720001 	cmn	r2, #1	; 0x1
  62191c:	0a000003 	beq	621930 <_ZN7Vehicle6UpdateEi+0x84>
  621920:	e0820102 	add	r0, r2, r2, lsl #2
  621924:	e7933100 	ldr	r3, [r3, r0, lsl #2]
  621928:	e3530000 	cmp	r3, #0	; 0x0
  62192c:	0a0004b9 	beq	622c18 <_ZN7Vehicle6UpdateEi+0x136c>
  621930:	e5d431a8 	ldrb	r3, [r4, #424]
  621934:	e3530000 	cmp	r3, #0	; 0x0
  621938:	0a0000a6 	beq	621bd8 <_ZN7Vehicle6UpdateEi+0x32c>
  62193c:	e1a00004 	mov	r0, r4
  621940:	eb000ae9 	bl	6244ec <_ZN7Vehicle13showOccupantsEv>
  621944:	e5d436c1 	ldrb	r3, [r4, #1729]
  621948:	e3530000 	cmp	r3, #0	; 0x0
  62194c:	1a000083 	bne	621b60 <_ZN7Vehicle6UpdateEi+0x2b4>
  621950:	e5d436c0 	ldrb	r3, [r4, #1728]
  621954:	e3530000 	cmp	r3, #0	; 0x0
  621958:	1a000069 	bne	621b04 <_ZN7Vehicle6UpdateEi+0x258>
  62195c:	e5943374 	ldr	r3, [r4, #884]
  621960:	e3530002 	cmp	r3, #2	; 0x2
  621964:	0a0002d5 	beq	6224c0 <_ZN7Vehicle6UpdateEi+0xc14>
  621968:	e59430e0 	ldr	r3, [r4, #224]
  62196c:	e3530000 	cmp	r3, #0	; 0x0
  621970:	0a000003 	beq	621984 <_ZN7Vehicle6UpdateEi+0xd8>
  621974:	e59320f8 	ldr	r2, [r3, #248]
  621978:	e2022018 	and	r2, r2, #24	; 0x18
  62197c:	e3520018 	cmp	r2, #24	; 0x18
  621980:	0a0002d9 	beq	6224ec <_ZN7Vehicle6UpdateEi+0xc40>
  621984:	e59437d0 	ldr	r3, [r4, #2000]
  621988:	e3530000 	cmp	r3, #0	; 0x0
  62198c:	da000045 	ble	621aa8 <_ZN7Vehicle6UpdateEi+0x1fc>
  621990:	e59427dc 	ldr	r2, [r4, #2012]
  621994:	e5922000 	ldr	r2, [r2]
  621998:	e3520000 	cmp	r2, #0	; 0x0
  62199c:	0a000041 	beq	621aa8 <_ZN7Vehicle6UpdateEi+0x1fc>
  6219a0:	e5942590 	ldr	r2, [r4, #1424]
  6219a4:	e3520000 	cmp	r2, #0	; 0x0
  6219a8:	1a000008 	bne	6219d0 <_ZN7Vehicle6UpdateEi+0x124>
  6219ac:	e3530000 	cmp	r3, #0	; 0x0
  6219b0:	da000006 	ble	6219d0 <_ZN7Vehicle6UpdateEi+0x124>
  6219b4:	e59f825c 	ldr	r8, [pc, #604]	; 621c18 <_ZN7Vehicle6UpdateEi+0x36c>
  6219b8:	e59437dc 	ldr	r3, [r4, #2012]
  6219bc:	e7952008 	ldr	r2, [r5, r8]
  6219c0:	e5933000 	ldr	r3, [r3]
  6219c4:	e5922000 	ldr	r2, [r2]
  6219c8:	e1530002 	cmp	r3, r2
  6219cc:	0a000479 	beq	622bb8 <_ZN7Vehicle6UpdateEi+0x130c>
  6219d0:	e5d43792 	ldrb	r3, [r4, #1938]
  6219d4:	e3530000 	cmp	r3, #0	; 0x0
  6219d8:	1a000093 	bne	621c2c <_ZN7Vehicle6UpdateEi+0x380>
  6219dc:	e5d43791 	ldrb	r3, [r4, #1937]
  6219e0:	e3530000 	cmp	r3, #0	; 0x0
  6219e4:	1a000002 	bne	6219f4 <_ZN7Vehicle6UpdateEi+0x148>
  6219e8:	e5946374 	ldr	r6, [r4, #884]
  6219ec:	e3560000 	cmp	r6, #0	; 0x0
  6219f0:	0a0002da 	beq	622560 <_ZN7Vehicle6UpdateEi+0xcb4>
  6219f4:	e5943518 	ldr	r3, [r4, #1304]
  6219f8:	e3130402 	tst	r3, #33554432	; 0x2000000
  6219fc:	1a0002c9 	bne	622528 <_ZN7Vehicle6UpdateEi+0xc7c>
  621a00:	e1a00004 	mov	r0, r4
  621a04:	e3a01001 	mov	r1, #1	; 0x1
  621a08:	ebffec00 	bl	61ca10 <_ZN7Vehicle12getSmokeNodeEb>
  621a0c:	e5943124 	ldr	r3, [r4, #292]
  621a10:	e3530000 	cmp	r3, #0	; 0x0
  621a14:	e5840120 	str	r0, [r4, #288]
  621a18:	0a00000a 	beq	621a48 <_ZN7Vehicle6UpdateEi+0x19c>
  621a1c:	e1a00003 	mov	r0, r3
  621a20:	e5933000 	ldr	r3, [r3]
  621a24:	e5901010 	ldr	r1, [r0, #16]
  621a28:	e1a0e00f 	mov	lr, pc
  621a2c:	e593f010 	ldr	pc, [r3, #16]
  621a30:	e5943124 	ldr	r3, [r4, #292]
  621a34:	e3a01000 	mov	r1, #0	; 0x0
  621a38:	e1a00003 	mov	r0, r3
  621a3c:	e5933000 	ldr	r3, [r3]
  621a40:	e1a0e00f 	mov	lr, pc
  621a44:	e593f04c 	ldr	pc, [r3, #76]
  621a48:	e1a00004 	mov	r0, r4
  621a4c:	e3a01001 	mov	r1, #1	; 0x1
  621a50:	ebffec3e 	bl	61cb50 <_ZN7Vehicle11getFireNodeEb>
  621a54:	e594312c 	ldr	r3, [r4, #300]
  621a58:	e3530000 	cmp	r3, #0	; 0x0
  621a5c:	e5840128 	str	r0, [r4, #296]
  621a60:	0a00000a 	beq	621a90 <_ZN7Vehicle6UpdateEi+0x1e4>
  621a64:	e1a00003 	mov	r0, r3
  621a68:	e5933000 	ldr	r3, [r3]
  621a6c:	e5901010 	ldr	r1, [r0, #16]
  621a70:	e1a0e00f 	mov	lr, pc
  621a74:	e593f010 	ldr	pc, [r3, #16]
  621a78:	e594312c 	ldr	r3, [r4, #300]
  621a7c:	e3a01000 	mov	r1, #0	; 0x0
  621a80:	e1a00003 	mov	r0, r3
  621a84:	e5933000 	ldr	r3, [r3]
  621a88:	e1a0e00f 	mov	lr, pc
  621a8c:	e593f04c 	ldr	pc, [r3, #76]
  621a90:	e5d431e8 	ldrb	r3, [r4, #488]
  621a94:	e3530000 	cmp	r3, #0	; 0x0
  621a98:	1a00029b 	bne	62250c <_ZN7Vehicle6UpdateEi+0xc60>
  621a9c:	e28ddf7d 	add	sp, sp, #500	; 0x1f4
  621aa0:	ecbd8b06 	vldmia	sp!, {d8-d10}
  621aa4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  621aa8:	e5d427e0 	ldrb	r2, [r4, #2016]
  621aac:	e3520000 	cmp	r2, #0	; 0x0
  621ab0:	0affffba 	beq	6219a0 <_ZN7Vehicle6UpdateEi+0xf4>
  621ab4:	e5943000 	ldr	r3, [r4]
  621ab8:	e1a00004 	mov	r0, r4
  621abc:	e1a0e00f 	mov	lr, pc
  621ac0:	e593f18c 	ldr	pc, [r3, #396]
  621ac4:	e3500000 	cmp	r0, #0	; 0x0
  621ac8:	0affffc0 	beq	6219d0 <_ZN7Vehicle6UpdateEi+0x124>
  621acc:	e3a03000 	mov	r3, #0	; 0x0
  621ad0:	e1a00004 	mov	r0, r4
  621ad4:	e5c437e0 	strb	r3, [r4, #2016]
  621ad8:	e5943000 	ldr	r3, [r4]
  621adc:	e1a0e00f 	mov	lr, pc
  621ae0:	e593f11c 	ldr	pc, [r3, #284]
  621ae4:	eaffffb9 	b	6219d0 <_ZN7Vehicle6UpdateEi+0x124>
  621ae8:	e59f3120 	ldr	r3, [pc, #288]	; 621c10 <_ZN7Vehicle6UpdateEi+0x364>
  621aec:	e1a00004 	mov	r0, r4
  621af0:	e7953003 	ldr	r3, [r5, r3]
  621af4:	e5933000 	ldr	r3, [r3]
  621af8:	e5d31109 	ldrb	r1, [r3, #265]
  621afc:	eb0027f8 	bl	62bae4 <_ZN7Vehicle19setShaderTechniquesEb>
  621b00:	eaffff78 	b	6218e8 <_ZN7Vehicle6UpdateEi+0x3c>
  621b04:	e1a00004 	mov	r0, r4
  621b08:	ebf6a7c3 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  621b0c:	e3500000 	cmp	r0, #0	; 0x0
  621b10:	1affff91 	bne	62195c <_ZN7Vehicle6UpdateEi+0xb0>
  621b14:	e59436b8 	ldr	r3, [r4, #1720]
  621b18:	eef77a00 	fconsts	s15, #112
  621b1c:	e0873003 	add	r3, r7, r3
  621b20:	ee073a10 	fmsr	s14, r3
  621b24:	e58436b8 	str	r3, [r4, #1720]
  621b28:	eef86ac7 	fsitos	s13, s14
  621b2c:	ed9f7a33 	flds	s14, [pc, #204]
  621b30:	ee868a87 	fdivs	s16, s13, s14
  621b34:	ee388a27 	fadds	s16, s16, s15
  621b38:	eeb48ae7 	fcmpes	s16, s15
  621b3c:	eef1fa10 	fmstat
  621b40:	da00035e 	ble	6228c0 <_ZN7Vehicle6UpdateEi+0x1014>
  621b44:	ee172a90 	fmrs	r2, s15
  621b48:	e5943000 	ldr	r3, [r4]
  621b4c:	e1a00004 	mov	r0, r4
  621b50:	e3a01001 	mov	r1, #1	; 0x1
  621b54:	e1a0e00f 	mov	lr, pc
  621b58:	e593f14c 	ldr	pc, [r3, #332]
  621b5c:	eaffff7e 	b	62195c <_ZN7Vehicle6UpdateEi+0xb0>
  621b60:	e1a00004 	mov	r0, r4
  621b64:	ebf6a7ac 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  621b68:	e3500000 	cmp	r0, #0	; 0x0
  621b6c:	1a00034b 	bne	6228a0 <_ZN7Vehicle6UpdateEi+0xff4>
  621b70:	e59436bc 	ldr	r3, [r4, #1724]
  621b74:	eddf7a22 	flds	s15, [pc, #136]
  621b78:	eeb77a00 	fconsts	s14, #112
  621b7c:	e0673003 	rsb	r3, r7, r3
  621b80:	ee043a90 	fmsr	s9, r3
  621b84:	e58436bc 	str	r3, [r4, #1724]
  621b88:	eef86ae4 	fsitos	s13, s9
  621b8c:	eec67aa7 	fdivs	s15, s13, s15
  621b90:	ee777a87 	fadds	s15, s15, s14
  621b94:	eef47ac7 	fcmpes	s15, s14
  621b98:	eef1fa10 	fmstat
  621b9c:	cef07a47 	fcpysgt	s15, s14
  621ba0:	ca000003 	bgt	621bb4 <_ZN7Vehicle6UpdateEi+0x308>
  621ba4:	eef57a40 	fcmpzs	s15
  621ba8:	ed9f7a1c 	flds	s14, [pc, #112]
  621bac:	eef1fa10 	fmstat
  621bb0:	4ef07a47 	fcpysmi	s15, s14
  621bb4:	e3530000 	cmp	r3, #0	; 0x0
  621bb8:	da000338 	ble	6228a0 <_ZN7Vehicle6UpdateEi+0xff4>
  621bbc:	ee172a90 	fmrs	r2, s15
  621bc0:	e5943000 	ldr	r3, [r4]
  621bc4:	e1a00004 	mov	r0, r4
  621bc8:	e3a01001 	mov	r1, #1	; 0x1
  621bcc:	e1a0e00f 	mov	lr, pc
  621bd0:	e593f14c 	ldr	pc, [r3, #332]
  621bd4:	eaffff5d 	b	621950 <_ZN7Vehicle6UpdateEi+0xa4>
  621bd8:	e1a00004 	mov	r0, r4
  621bdc:	eb000b9c 	bl	624a54 <_ZNK7Vehicle15isAnyDoorOpenedEv>
  621be0:	e3500000 	cmp	r0, #0	; 0x0
  621be4:	1affff54 	bne	62193c <_ZN7Vehicle6UpdateEi+0x90>
  621be8:	e5d431a9 	ldrb	r3, [r4, #425]
  621bec:	e3530000 	cmp	r3, #0	; 0x0
  621bf0:	1affff51 	bne	62193c <_ZN7Vehicle6UpdateEi+0x90>
  621bf4:	e1a00004 	mov	r0, r4
  621bf8:	eb000a57 	bl	62455c <_ZN7Vehicle13hideOccupantsEv>
  621bfc:	eaffff50 	b	621944 <_ZN7Vehicle6UpdateEi+0x98>
  621c00:	c53b8000 	.word	0xc53b8000
  621c04:	c47a0000 	.word	0xc47a0000
  621c08:	00863bd0 	.word	0x00863bd0
  621c0c:	00002bb8 	.word	0x00002bb8
  621c10:	000019f8 	.word	0x000019f8
  621c14:	000047e0 	.word	0x000047e0
  621c18:	00003748 	.word	0x00003748
  621c1c:	0073360c 	.word	0x0073360c
  621c20:	00000000 	.word	0x00000000
  621c24:	447a0000 	.word	0x447a0000
  621c28:	45610000 	.word	0x45610000
  621c2c:	e51f6020 	ldr	r6, [pc, #-32]	; 621c14 <_ZN7Vehicle6UpdateEi+0x368>
  621c30:	e1a00004 	mov	r0, r4
  621c34:	e1a01007 	mov	r1, r7
  621c38:	e5943000 	ldr	r3, [r4]
  621c3c:	e1a0e00f 	mov	lr, pc
  621c40:	e593f17c 	ldr	pc, [r3, #380]
  621c44:	e3078abc 	movw	r8, #31420	; 0x7abc
  621c48:	e795a006 	ldr	sl, [r5, r6]
  621c4c:	e3408001 	movt	r8, #1	; 0x1
  621c50:	e59a3000 	ldr	r3, [sl]
  621c54:	e7933008 	ldr	r3, [r3, r8]
  621c58:	e593301c 	ldr	r3, [r3, #28]
  621c5c:	e1a00003 	mov	r0, r3
  621c60:	e5933000 	ldr	r3, [r3]
  621c64:	e1a0e00f 	mov	lr, pc
  621c68:	e593f010 	ldr	pc, [r3, #16]
  621c6c:	e5943490 	ldr	r3, [r4, #1168]
  621c70:	e0633000 	rsb	r3, r3, r0
  621c74:	e3530ffa 	cmp	r3, #1000	; 0x3e8
  621c78:	8a00025a 	bhi	6225e8 <_ZN7Vehicle6UpdateEi+0xd3c>
  621c7c:	e7952006 	ldr	r2, [r5, r6]
  621c80:	e3073abc 	movw	r3, #31420	; 0x7abc
  621c84:	e3403001 	movt	r3, #1	; 0x1
  621c88:	e5922000 	ldr	r2, [r2]
  621c8c:	e7923003 	ldr	r3, [r2, r3]
  621c90:	e593301c 	ldr	r3, [r3, #28]
  621c94:	e1a00003 	mov	r0, r3
  621c98:	e5933000 	ldr	r3, [r3]
  621c9c:	e1a0e00f 	mov	lr, pc
  621ca0:	e593f010 	ldr	pc, [r3, #16]
  621ca4:	e594348c 	ldr	r3, [r4, #1164]
  621ca8:	e3002bb8 	movw	r2, #3000	; 0xbb8
  621cac:	e0633000 	rsb	r3, r3, r0
  621cb0:	e1530002 	cmp	r3, r2
  621cb4:	83a03000 	movhi	r3, #0	; 0x0
  621cb8:	85c43792 	strbhi	r3, [r4, #1938]
  621cbc:	e59435dc 	ldr	r3, [r4, #1500]
  621cc0:	e3530000 	cmp	r3, #0	; 0x0
  621cc4:	da000286 	ble	6226e4 <_ZN7Vehicle6UpdateEi+0xe38>
  621cc8:	ee067a90 	fmsr	s13, r7
  621ccc:	eef88ae6 	fsitos	s17, s13
  621cd0:	e51f80c0 	ldr	r8, [pc, #-192]	; 621c18 <_ZN7Vehicle6UpdateEi+0x36c>
  621cd4:	e5943050 	ldr	r3, [r4, #80]
  621cd8:	e30021eb 	movw	r2, #491	; 0x1eb
  621cdc:	e1530002 	cmp	r3, r2
  621ce0:	0a00038d 	beq	622b1c <_ZN7Vehicle6UpdateEi+0x1270>
  621ce4:	e3530f7b 	cmp	r3, #492	; 0x1ec
  621ce8:	0a00038b 	beq	622b1c <_ZN7Vehicle6UpdateEi+0x1270>
  621cec:	e594302c 	ldr	r3, [r4, #44]
  621cf0:	e3a01006 	mov	r1, #6	; 0x6
  621cf4:	e5d4a795 	ldrb	sl, [r4, #1941]
  621cf8:	e5930094 	ldr	r0, [r3, #148]
  621cfc:	ebf6b7e5 	bl	3cfc98 <_ZN10PhysicInfo19IsCurrentMaterialIDEi>
  621d00:	e3500000 	cmp	r0, #0	; 0x0
  621d04:	05c40795 	strbeq	r0, [r4, #1941]
  621d08:	01a03000 	moveq	r3, r0
  621d0c:	1a00033b 	bne	622a00 <_ZN7Vehicle6UpdateEi+0x1154>
  621d10:	e15a0003 	cmp	sl, r3
  621d14:	0a00001a 	beq	621d84 <_ZN7Vehicle6UpdateEi+0x4d8>
  621d18:	e3530000 	cmp	r3, #0	; 0x0
  621d1c:	0a000018 	beq	621d84 <_ZN7Vehicle6UpdateEi+0x4d8>
  621d20:	e5942050 	ldr	r2, [r4, #80]
  621d24:	e300311d 	movw	r3, #285	; 0x11d
  621d28:	e1520003 	cmp	r2, r3
  621d2c:	0a000405 	beq	622d48 <_ZN7Vehicle6UpdateEi+0x149c>
  621d30:	ebf5bbfe 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  621d34:	e28dae16 	add	sl, sp, #352	; 0x160
  621d38:	e1a01004 	mov	r1, r4
  621d3c:	e5943000 	ldr	r3, [r4]
  621d40:	e28d9010 	add	r9, sp, #16	; 0x10
  621d44:	e1a0b000 	mov	fp, r0
  621d48:	e1a0000a 	mov	r0, sl
  621d4c:	e1a0e00f 	mov	lr, pc
  621d50:	e593f06c 	ldr	pc, [r3, #108]
  621d54:	e51f2140 	ldr	r2, [pc, #-320]	; 621c1c <_ZN7Vehicle6UpdateEi+0x370>
  621d58:	e1a0100b 	mov	r1, fp
  621d5c:	e08f2002 	add	r2, pc, r2
  621d60:	e1a00009 	mov	r0, r9
  621d64:	e1a0300a 	mov	r3, sl
  621d68:	e3a0c000 	mov	ip, #0	; 0x0
  621d6c:	ed5f7a55 	flds	s15, [pc, #-340]
  621d70:	e58dc000 	str	ip, [sp]
  621d74:	edcd7a01 	fsts	s15, [sp, #4]
  621d78:	eb003537 	bl	62f25c <_ZN10VehicleTabD0Ev+0xe8c>
  621d7c:	e1a00009 	mov	r0, r9
  621d80:	eb0bda9c 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  621d84:	e5943000 	ldr	r3, [r4]
  621d88:	e1a00004 	mov	r0, r4
  621d8c:	e594902c 	ldr	r9, [r4, #44]
  621d90:	e1a0e00f 	mov	lr, pc
  621d94:	e593f0bc 	ldr	pc, [r3, #188]
  621d98:	e28daf55 	add	sl, sp, #340	; 0x154
  621d9c:	e28d2088 	add	r2, sp, #136	; 0x88
  621da0:	e1a01007 	mov	r1, r7
  621da4:	e1a03000 	mov	r3, r0
  621da8:	e1a00009 	mov	r0, r9
  621dac:	edd37a00 	flds	s15, [r3]
  621db0:	edcd7a22 	fsts	s15, [sp, #136]
  621db4:	edd37a01 	flds	s15, [r3, #4]
  621db8:	edcd7a23 	fsts	s15, [sp, #140]
  621dbc:	edd37a02 	flds	s15, [r3, #8]
  621dc0:	edcd7a24 	fsts	s15, [sp, #144]
  621dc4:	edd37a03 	flds	s15, [r3, #12]
  621dc8:	edcd7a25 	fsts	s15, [sp, #148]
  621dcc:	edd37a04 	flds	s15, [r3, #16]
  621dd0:	edcd7a26 	fsts	s15, [sp, #152]
  621dd4:	edd37a05 	flds	s15, [r3, #20]
  621dd8:	edcd7a27 	fsts	s15, [sp, #156]
  621ddc:	ebf6fa67 	bl	3e0780 <_ZN16PhysicAttributes6UpdateEiN6glitch4core8aabbox3dIfEE>
  621de0:	e1a01004 	mov	r1, r4
  621de4:	e5943000 	ldr	r3, [r4]
  621de8:	e1a0000a 	mov	r0, sl
  621dec:	e1a0e00f 	mov	lr, pc
  621df0:	e593f06c 	ldr	pc, [r3, #108]
  621df4:	e1a00004 	mov	r0, r4
  621df8:	eb00098e 	bl	624438 <_ZN7Vehicle11getVelDirecEv>
  621dfc:	e7952006 	ldr	r2, [r5, r6]
  621e00:	e3073abc 	movw	r3, #31420	; 0x7abc
  621e04:	e3403001 	movt	r3, #1	; 0x1
  621e08:	e58402c4 	str	r0, [r4, #708]
  621e0c:	e5922000 	ldr	r2, [r2]
  621e10:	e7923003 	ldr	r3, [r2, r3]
  621e14:	e593301c 	ldr	r3, [r3, #28]
  621e18:	e1a00003 	mov	r0, r3
  621e1c:	e5933000 	ldr	r3, [r3]
  621e20:	e1a0e00f 	mov	lr, pc
  621e24:	e593f00c 	ldr	pc, [r3, #12]
  621e28:	e5943518 	ldr	r3, [r4, #1304]
  621e2c:	e3130802 	tst	r3, #131072	; 0x20000
  621e30:	e1a09000 	mov	r9, r0
  621e34:	1a0002bd 	bne	622930 <_ZN7Vehicle6UpdateEi+0x1084>
  621e38:	e59437d0 	ldr	r3, [r4, #2000]
  621e3c:	e3530000 	cmp	r3, #0	; 0x0
  621e40:	da000019 	ble	621eac <_ZN7Vehicle6UpdateEi+0x600>
  621e44:	e59437dc 	ldr	r3, [r4, #2012]
  621e48:	e5930000 	ldr	r0, [r3]
  621e4c:	e3500000 	cmp	r0, #0	; 0x0
  621e50:	0a000015 	beq	621eac <_ZN7Vehicle6UpdateEi+0x600>
  621e54:	ebfd23aa 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  621e58:	e3500000 	cmp	r0, #0	; 0x0
  621e5c:	0a000012 	beq	621eac <_ZN7Vehicle6UpdateEi+0x600>
  621e60:	edd47a40 	flds	s15, [r4, #256]
  621e64:	eef57ac0 	fcmpezs	s15
  621e68:	eef1fa10 	fmstat
  621e6c:	8a00000e 	bhi	621eac <_ZN7Vehicle6UpdateEi+0x600>
  621e70:	e59432c4 	ldr	r3, [r4, #708]
  621e74:	e2433001 	sub	r3, r3, #1	; 0x1
  621e78:	e3530001 	cmp	r3, #1	; 0x1
  621e7c:	9a000002 	bls	621e8c <_ZN7Vehicle6UpdateEi+0x5e0>
  621e80:	e59432c8 	ldr	r3, [r4, #712]
  621e84:	e3530001 	cmp	r3, #1	; 0x1
  621e88:	0a000373 	beq	622c5c <_ZN7Vehicle6UpdateEi+0x13b0>
  621e8c:	e5943518 	ldr	r3, [r4, #1304]
  621e90:	e3130020 	tst	r3, #32	; 0x20
  621e94:	0a000004 	beq	621eac <_ZN7Vehicle6UpdateEi+0x600>
  621e98:	e594251c 	ldr	r2, [r4, #1308]
  621e9c:	e0629009 	rsb	r9, r2, r9
  621ea0:	e35900c7 	cmp	r9, #199	; 0xc7
  621ea4:	83c33060 	bichi	r3, r3, #96	; 0x60
  621ea8:	85843518 	strhi	r3, [r4, #1304]
  621eac:	edd47a22 	flds	s15, [r4, #136]
  621eb0:	eef57ac0 	fcmpezs	s15
  621eb4:	e5943558 	ldr	r3, [r4, #1368]
  621eb8:	e0833007 	add	r3, r3, r7
  621ebc:	e5843558 	str	r3, [r4, #1368]
  621ec0:	eef1fa10 	fmstat
  621ec4:	ca0002aa 	bgt	622974 <_ZN7Vehicle6UpdateEi+0x10c8>
  621ec8:	4a00030e 	bmi	622b08 <_ZN7Vehicle6UpdateEi+0x125c>
  621ecc:	edd47a23 	flds	s15, [r4, #140]
  621ed0:	eef57ac0 	fcmpezs	s15
  621ed4:	eef1fa10 	fmstat
  621ed8:	ca0002ac 	bgt	622990 <_ZN7Vehicle6UpdateEi+0x10e4>
  621edc:	4a000301 	bmi	622ae8 <_ZN7Vehicle6UpdateEi+0x123c>
  621ee0:	e5d43324 	ldrb	r3, [r4, #804]
  621ee4:	e3530000 	cmp	r3, #0	; 0x0
  621ee8:	0a000004 	beq	621f00 <_ZN7Vehicle6UpdateEi+0x654>
  621eec:	edd47a24 	flds	s15, [r4, #144]
  621ef0:	eef57ac0 	fcmpezs	s15
  621ef4:	eef1fa10 	fmstat
  621ef8:	ca000327 	bgt	622b9c <_ZN7Vehicle6UpdateEi+0x12f0>
  621efc:	4a000389 	bmi	622d28 <_ZN7Vehicle6UpdateEi+0x147c>
  621f00:	edd47a25 	flds	s15, [r4, #148]
  621f04:	eef57a40 	fcmpzs	s15
  621f08:	eef1fa10 	fmstat
  621f0c:	1a0002e8 	bne	622ab4 <_ZN7Vehicle6UpdateEi+0x1208>
  621f10:	e5943518 	ldr	r3, [r4, #1304]
  621f14:	e3a02000 	mov	r2, #0	; 0x0
  621f18:	ed5f7ac0 	flds	s15, [pc, #-768]
  621f1c:	e5c4254e 	strb	r2, [r4, #1358]
  621f20:	e3130001 	tst	r3, #1	; 0x1
  621f24:	ee172a90 	fmrs	r2, s15
  621f28:	e5842550 	str	r2, [r4, #1360]
  621f2c:	1a0002d9 	bne	622a98 <_ZN7Vehicle6UpdateEi+0x11ec>
  621f30:	e3130002 	tst	r3, #2	; 0x2
  621f34:	1a0002e4 	bne	622acc <_ZN7Vehicle6UpdateEi+0x1220>
  621f38:	e3130008 	tst	r3, #8	; 0x8
  621f3c:	03a02001 	moveq	r2, #1	; 0x1
  621f40:	05c4254e 	strbeq	r2, [r4, #1358]
  621f44:	1a00030d 	bne	622b80 <_ZN7Vehicle6UpdateEi+0x12d4>
  621f48:	edd47a52 	flds	s15, [r4, #328]
  621f4c:	ee278aa7 	fmuls	s16, s15, s15
  621f50:	ed947a51 	flds	s14, [r4, #324]
  621f54:	edd47a53 	flds	s15, [r4, #332]
  621f58:	e3130004 	tst	r3, #4	; 0x4
  621f5c:	ee078a07 	fmacs	s16, s14, s14
  621f60:	ee078aa7 	fmacs	s16, s15, s15
  621f64:	eeb18ac8 	fsqrts	s16, s16
  621f68:	0a0002b4 	beq	622a40 <_ZN7Vehicle6UpdateEi+0x1194>
  621f6c:	ed5f7ad4 	flds	s15, [pc, #-848]
  621f70:	ee887a27 	fdivs	s14, s16, s15
  621f74:	e7953008 	ldr	r3, [r5, r8]
  621f78:	ed848a26 	fsts	s16, [r4, #152]
  621f7c:	ed5f7ad7 	flds	s15, [pc, #-860]
  621f80:	e5933000 	ldr	r3, [r3]
  621f84:	e1a00003 	mov	r0, r3
  621f88:	e5933000 	ldr	r3, [r3]
  621f8c:	ee278a27 	fmuls	s16, s14, s15
  621f90:	e1a0e00f 	mov	lr, pc
  621f94:	e593f140 	ldr	pc, [r3, #320]
  621f98:	e1540000 	cmp	r4, r0
  621f9c:	0a00039b 	beq	622e10 <_ZN7Vehicle6UpdateEi+0x1564>
  621fa0:	eefc6ac8 	ftouizs	s13, s16
  621fa4:	e1a00004 	mov	r0, r4
  621fa8:	e5943000 	ldr	r3, [r4]
  621fac:	ee168a90 	fmrs	r8, s13
  621fb0:	e1a0e00f 	mov	lr, pc
  621fb4:	e593f174 	ldr	pc, [r3, #372]
  621fb8:	ee181a90 	fmrs	r1, s17
  621fbc:	e1a00004 	mov	r0, r4
  621fc0:	e5943000 	ldr	r3, [r4]
  621fc4:	e1a0e00f 	mov	lr, pc
  621fc8:	e593f124 	ldr	pc, [r3, #292]
  621fcc:	e59432c4 	ldr	r3, [r4, #708]
  621fd0:	e1a00004 	mov	r0, r4
  621fd4:	e1a01008 	mov	r1, r8
  621fd8:	e58432c8 	str	r3, [r4, #712]
  621fdc:	eb0007bc 	bl	623ed4 <_ZN7Vehicle11_shiftGearsEj>
  621fe0:	eef07a08 	fconsts	s15, #8
  621fe4:	eeb48ae7 	fcmpes	s16, s15
  621fe8:	eef1fa10 	fmstat
  621fec:	da000005 	ble	622008 <_ZN7Vehicle6UpdateEi+0x75c>
  621ff0:	e5943548 	ldr	r3, [r4, #1352]
  621ff4:	e3530000 	cmp	r3, #0	; 0x0
  621ff8:	03a03001 	moveq	r3, #1	; 0x1
  621ffc:	05c4354c 	strbeq	r3, [r4, #1356]
  622000:	05843548 	streq	r3, [r4, #1352]
  622004:	0a000008 	beq	62202c <_ZN7Vehicle6UpdateEi+0x780>
  622008:	eef77a00 	fconsts	s15, #112
  62200c:	eeb48ae7 	fcmpes	s16, s15
  622010:	eef1fa10 	fmstat
  622014:	5a000004 	bpl	62202c <_ZN7Vehicle6UpdateEi+0x780>
  622018:	e5943548 	ldr	r3, [r4, #1352]
  62201c:	e3530001 	cmp	r3, #1	; 0x1
  622020:	05c4354d 	strbeq	r3, [r4, #1357]
  622024:	03a03000 	moveq	r3, #0	; 0x0
  622028:	05843548 	streq	r3, [r4, #1352]
  62202c:	e1a01008 	mov	r1, r8
  622030:	e5943000 	ldr	r3, [r4]
  622034:	e1a00004 	mov	r0, r4
  622038:	e1a0e00f 	mov	lr, pc
  62203c:	e593f120 	ldr	pc, [r3, #288]
  622040:	e1a00004 	mov	r0, r4
  622044:	e1a0100a 	mov	r1, sl
  622048:	e1a02007 	mov	r2, r7
  62204c:	ebfff93b 	bl	620540 <_ZN7Vehicle16_updateNPCEngineERKN6glitch4core8vector3dIfEEi>
  622050:	eef27a04 	fconsts	s15, #36
  622054:	eeb48ae7 	fcmpes	s16, s15
  622058:	eef1fa10 	fmstat
  62205c:	da000014 	ble	6220b4 <_ZN7Vehicle6UpdateEi+0x808>
  622060:	e59437d4 	ldr	r3, [r4, #2004]
  622064:	e3530000 	cmp	r3, #0	; 0x0
  622068:	da000011 	ble	6220b4 <_ZN7Vehicle6UpdateEi+0x808>
  62206c:	e3a07000 	mov	r7, #0	; 0x0
  622070:	ea000003 	b	622084 <_ZN7Vehicle6UpdateEi+0x7d8>
  622074:	e59437d4 	ldr	r3, [r4, #2004]
  622078:	e2877001 	add	r7, r7, #1	; 0x1
  62207c:	e1530007 	cmp	r3, r7
  622080:	da00000b 	ble	6220b4 <_ZN7Vehicle6UpdateEi+0x808>
  622084:	e1a01007 	mov	r1, r7
  622088:	e1a00004 	mov	r0, r4
  62208c:	eb000a5e 	bl	624a0c <_ZNK7Vehicle12isDoorOpenedEi>
  622090:	e3500000 	cmp	r0, #0	; 0x0
  622094:	0afffff6 	beq	622074 <_ZN7Vehicle6UpdateEi+0x7c8>
  622098:	e1a01007 	mov	r1, r7
  62209c:	e1a00004 	mov	r0, r4
  6220a0:	eb000aa7 	bl	624b44 <_ZN7Vehicle9closeDoorEi>
  6220a4:	e59437d4 	ldr	r3, [r4, #2004]
  6220a8:	e2877001 	add	r7, r7, #1	; 0x1
  6220ac:	e1530007 	cmp	r3, r7
  6220b0:	cafffff3 	bgt	622084 <_ZN7Vehicle6UpdateEi+0x7d8>
  6220b4:	e5943590 	ldr	r3, [r4, #1424]
  6220b8:	e3530000 	cmp	r3, #0	; 0x0
  6220bc:	1a00024a 	bne	6229ec <_ZN7Vehicle6UpdateEi+0x1140>
  6220c0:	e5d43164 	ldrb	r3, [r4, #356]
  6220c4:	e3530000 	cmp	r3, #0	; 0x0
  6220c8:	1a000237 	bne	6229ac <_ZN7Vehicle6UpdateEi+0x1100>
  6220cc:	e5d437ec 	ldrb	r3, [r4, #2028]
  6220d0:	e3530000 	cmp	r3, #0	; 0x0
  6220d4:	0a000078 	beq	6222bc <_ZN7Vehicle6UpdateEi+0xa10>
  6220d8:	e59437d4 	ldr	r3, [r4, #2004]
  6220dc:	e3530000 	cmp	r3, #0	; 0x0
  6220e0:	da000036 	ble	6221c0 <_ZN7Vehicle6UpdateEi+0x914>
  6220e4:	eeb38a04 	fconsts	s16, #52
  6220e8:	e3a05000 	mov	r5, #0	; 0x0
  6220ec:	e28d60b8 	add	r6, sp, #184	; 0xb8
  6220f0:	e28d7f52 	add	r7, sp, #328	; 0x148
  6220f4:	e28d8e13 	add	r8, sp, #304	; 0x130
  6220f8:	e28daf4f 	add	sl, sp, #316	; 0x13c
  6220fc:	e1a01005 	mov	r1, r5
  622100:	e1a00004 	mov	r0, r4
  622104:	eb002301 	bl	62ad10 <_ZNK7Vehicle12getDoorDummyEi>
  622108:	e1a01000 	mov	r1, r0
  62210c:	e1a00006 	mov	r0, r6
  622110:	eb01d9f2 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  622114:	e3002000 	movw	r2, #0	; 0x0
  622118:	e3442120 	movt	r2, #16672	; 0x4120
  62211c:	e3e03000 	mvn	r3, #0	; 0x0
  622120:	e1a00007 	mov	r0, r7
  622124:	e3a01000 	mov	r1, #0	; 0x0
  622128:	eddd7a2e 	flds	s15, [sp, #184]
  62212c:	edcd7a52 	fsts	s15, [sp, #328]
  622130:	eddd7a2f 	flds	s15, [sp, #188]
  622134:	edcd7a53 	fsts	s15, [sp, #332]
  622138:	eddd7a30 	flds	s15, [sp, #192]
  62213c:	edcd7a54 	fsts	s15, [sp, #336]
  622140:	ebf64494 	bl	3b3398 <_ZN9GS3DStuff9drawPointEN6glitch4core8vector3dIfEEffNS0_5video6SColorE>
  622144:	e1a01005 	mov	r1, r5
  622148:	e1a00004 	mov	r0, r4
  62214c:	e2855001 	add	r5, r5, #1	; 0x1
  622150:	eb0022ee 	bl	62ad10 <_ZNK7Vehicle12getDoorDummyEi>
  622154:	e5903000 	ldr	r3, [r0]
  622158:	e1a0e00f 	mov	lr, pc
  62215c:	e593f050 	ldr	pc, [r3, #80]
  622160:	eddd6a2e 	flds	s13, [sp, #184]
  622164:	eef04a66 	fcpys	s9, s13
  622168:	ed9d7a2f 	flds	s14, [sp, #188]
  62216c:	eddd7a30 	flds	s15, [sp, #192]
  622170:	e3e03000 	mvn	r3, #0	; 0x0
  622174:	e1a0100a 	mov	r1, sl
  622178:	e3a02000 	mov	r2, #0	; 0x0
  62217c:	ed906a06 	flds	s12, [r0, #24]
  622180:	edd05a04 	flds	s11, [r0, #16]
  622184:	ed905a05 	flds	s10, [r0, #20]
  622188:	ee454a88 	fmacs	s9, s11, s16
  62218c:	ed8d7a4d 	fsts	s14, [sp, #308]
  622190:	edcd7a4e 	fsts	s15, [sp, #312]
  622194:	e1a00008 	mov	r0, r8
  622198:	edcd6a4c 	fsts	s13, [sp, #304]
  62219c:	ee057a08 	fmacs	s14, s10, s16
  6221a0:	edcd4a4f 	fsts	s9, [sp, #316]
  6221a4:	ee467a08 	fmacs	s15, s12, s16
  6221a8:	ed8d7a50 	fsts	s14, [sp, #320]
  6221ac:	edcd7a51 	fsts	s15, [sp, #324]
  6221b0:	ebf64465 	bl	3b334c <_ZN9GS3DStuff8drawLineEN6glitch4core8vector3dIfEES3_fNS0_5video6SColorE>
  6221b4:	e59437d4 	ldr	r3, [r4, #2004]
  6221b8:	e1530005 	cmp	r3, r5
  6221bc:	caffffce 	bgt	6220fc <_ZN7Vehicle6UpdateEi+0x850>
  6221c0:	e59437d0 	ldr	r3, [r4, #2000]
  6221c4:	e3530000 	cmp	r3, #0	; 0x0
  6221c8:	da00003b 	ble	6222bc <_ZN7Vehicle6UpdateEi+0xa10>
  6221cc:	eeb38a04 	fconsts	s16, #52
  6221d0:	e3a07000 	mov	r7, #0	; 0x0
  6221d4:	e1a05007 	mov	r5, r7
  6221d8:	e28d60b8 	add	r6, sp, #184	; 0xb8
  6221dc:	e28d8f49 	add	r8, sp, #292	; 0x124
  6221e0:	e28daf43 	add	sl, sp, #268	; 0x10c
  6221e4:	e28d9f46 	add	r9, sp, #280	; 0x118
  6221e8:	e59437dc 	ldr	r3, [r4, #2012]
  6221ec:	e1a00006 	mov	r0, r6
  6221f0:	e0833007 	add	r3, r3, r7
  6221f4:	e5931004 	ldr	r1, [r3, #4]
  6221f8:	eb01d9b8 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  6221fc:	e3002000 	movw	r2, #0	; 0x0
  622200:	e3a01000 	mov	r1, #0	; 0x0
  622204:	e3e03000 	mvn	r3, #0	; 0x0
  622208:	e1a00008 	mov	r0, r8
  62220c:	e3442120 	movt	r2, #16672	; 0x4120
  622210:	eddd7a2e 	flds	s15, [sp, #184]
  622214:	edcd7a49 	fsts	s15, [sp, #292]
  622218:	eddd7a2f 	flds	s15, [sp, #188]
  62221c:	edcd7a4a 	fsts	s15, [sp, #296]
  622220:	eddd7a30 	flds	s15, [sp, #192]
  622224:	edcd7a4b 	fsts	s15, [sp, #300]
  622228:	ebf6445a 	bl	3b3398 <_ZN9GS3DStuff9drawPointEN6glitch4core8vector3dIfEEffNS0_5video6SColorE>
  62222c:	e59427d0 	ldr	r2, [r4, #2000]
  622230:	e3a03000 	mov	r3, #0	; 0x0
  622234:	e1520005 	cmp	r2, r5
  622238:	e2855001 	add	r5, r5, #1	; 0x1
  62223c:	c59437dc 	ldrgt	r3, [r4, #2012]
  622240:	c0833007 	addgt	r3, r3, r7
  622244:	e2877014 	add	r7, r7, #20	; 0x14
  622248:	c5933004 	ldrgt	r3, [r3, #4]
  62224c:	e1a00003 	mov	r0, r3
  622250:	e5933000 	ldr	r3, [r3]
  622254:	e1a0e00f 	mov	lr, pc
  622258:	e593f050 	ldr	pc, [r3, #80]
  62225c:	eddd6a2e 	flds	s13, [sp, #184]
  622260:	eef04a66 	fcpys	s9, s13
  622264:	ed9d7a2f 	flds	s14, [sp, #188]
  622268:	eddd7a30 	flds	s15, [sp, #192]
  62226c:	e3e03000 	mvn	r3, #0	; 0x0
  622270:	e1a01009 	mov	r1, r9
  622274:	e3a02000 	mov	r2, #0	; 0x0
  622278:	ed906a06 	flds	s12, [r0, #24]
  62227c:	edd05a04 	flds	s11, [r0, #16]
  622280:	ed905a05 	flds	s10, [r0, #20]
  622284:	ee454a88 	fmacs	s9, s11, s16
  622288:	ed8d7a44 	fsts	s14, [sp, #272]
  62228c:	edcd7a45 	fsts	s15, [sp, #276]
  622290:	e1a0000a 	mov	r0, sl
  622294:	edcd6a43 	fsts	s13, [sp, #268]
  622298:	ee057a08 	fmacs	s14, s10, s16
  62229c:	edcd4a46 	fsts	s9, [sp, #280]
  6222a0:	ee467a08 	fmacs	s15, s12, s16
  6222a4:	ed8d7a47 	fsts	s14, [sp, #284]
  6222a8:	edcd7a48 	fsts	s15, [sp, #288]
  6222ac:	ebf64426 	bl	3b334c <_ZN9GS3DStuff8drawLineEN6glitch4core8vector3dIfEES3_fNS0_5video6SColorE>
  6222b0:	e59437d0 	ldr	r3, [r4, #2000]
  6222b4:	e1530005 	cmp	r3, r5
  6222b8:	caffffca 	bgt	6221e8 <_ZN7Vehicle6UpdateEi+0x93c>
  6222bc:	e5d437f0 	ldrb	r3, [r4, #2032]
  6222c0:	e3530000 	cmp	r3, #0	; 0x0
  6222c4:	0afffdf4 	beq	621a9c <_ZN7Vehicle6UpdateEi+0x1f0>
  6222c8:	eddf9ae2 	flds	s19, [pc, #904]
  6222cc:	e5943184 	ldr	r3, [r4, #388]
  6222d0:	edd37a16 	flds	s15, [r3, #88]
  6222d4:	ee279aa9 	fmuls	s18, s15, s19
  6222d8:	edd37a15 	flds	s15, [r3, #84]
  6222dc:	e28d0c01 	add	r0, sp, #256	; 0x100
  6222e0:	e1a01004 	mov	r1, r4
  6222e4:	e5943000 	ldr	r3, [r4]
  6222e8:	e59422e0 	ldr	r2, [r4, #736]
  6222ec:	ed92aa0c 	flds	s20, [r2, #48]
  6222f0:	e28da0f4 	add	sl, sp, #244	; 0xf4
  6222f4:	e28d50b8 	add	r5, sp, #184	; 0xb8
  6222f8:	ed9f8adb 	flds	s16, [pc, #876]
  6222fc:	e28d80dc 	add	r8, sp, #220	; 0xdc
  622300:	e28d70c4 	add	r7, sp, #196	; 0xc4
  622304:	e28d60a0 	add	r6, sp, #160	; 0xa0
  622308:	ee678aa9 	fmuls	s17, s15, s19
  62230c:	e1a0e00f 	mov	lr, pc
  622310:	e593f06c 	ldr	pc, [r3, #108]
  622314:	eddd7a40 	flds	s15, [sp, #256]
  622318:	e5943000 	ldr	r3, [r4]
  62231c:	e1a0000a 	mov	r0, sl
  622320:	e1a01004 	mov	r1, r4
  622324:	ee788aa7 	fadds	s17, s17, s15
  622328:	eddd7a41 	flds	s15, [sp, #260]
  62232c:	ee399a27 	fadds	s18, s18, s15
  622330:	eddd7a42 	flds	s15, [sp, #264]
  622334:	edcd8a2e 	fsts	s17, [sp, #184]
  622338:	ee3aaa27 	fadds	s20, s20, s15
  62233c:	ed8d9a2f 	fsts	s18, [sp, #188]
  622340:	ed8daa30 	fsts	s20, [sp, #192]
  622344:	e1a0e00f 	mov	lr, pc
  622348:	e593f06c 	ldr	pc, [r3, #108]
  62234c:	e3e02000 	mvn	r2, #0	; 0x0
  622350:	e1a0000a 	mov	r0, sl
  622354:	e1a01005 	mov	r1, r5
  622358:	ebf64429 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  62235c:	e5943184 	ldr	r3, [r4, #388]
  622360:	edd37a15 	flds	s15, [r3, #84]
  622364:	ee678aa9 	fmuls	s17, s15, s19
  622368:	e28d00e8 	add	r0, sp, #232	; 0xe8
  62236c:	e1a01004 	mov	r1, r4
  622370:	e5943000 	ldr	r3, [r4]
  622374:	e1a0e00f 	mov	lr, pc
  622378:	e593f06c 	ldr	pc, [r3, #108]
  62237c:	eddd7a3a 	flds	s15, [sp, #232]
  622380:	ed9d7a3b 	flds	s14, [sp, #236]
  622384:	e5943000 	ldr	r3, [r4]
  622388:	e1a00008 	mov	r0, r8
  62238c:	e1a01004 	mov	r1, r4
  622390:	ee377a08 	fadds	s14, s14, s16
  622394:	ee788aa7 	fadds	s17, s17, s15
  622398:	eddd7a3c 	flds	s15, [sp, #240]
  62239c:	ed8d7a2f 	fsts	s14, [sp, #188]
  6223a0:	ee777a88 	fadds	s15, s15, s16
  6223a4:	edcd8a2e 	fsts	s17, [sp, #184]
  6223a8:	edcd7a30 	fsts	s15, [sp, #192]
  6223ac:	e1a0e00f 	mov	lr, pc
  6223b0:	e593f06c 	ldr	pc, [r3, #108]
  6223b4:	e3a020ff 	mov	r2, #255	; 0xff
  6223b8:	e7cf241f 	bfc	r2, #8, #8
  6223bc:	e1a00008 	mov	r0, r8
  6223c0:	e7d7281f 	bfc	r2, #16, #8
  6223c4:	e1a01005 	mov	r1, r5
  6223c8:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  6223cc:	ebf6440c 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  6223d0:	e5943184 	ldr	r3, [r4, #388]
  6223d4:	edd37a16 	flds	s15, [r3, #88]
  6223d8:	ee678aa9 	fmuls	s17, s15, s19
  6223dc:	e28d00d0 	add	r0, sp, #208	; 0xd0
  6223e0:	e1a01004 	mov	r1, r4
  6223e4:	e5943000 	ldr	r3, [r4]
  6223e8:	e1a0e00f 	mov	lr, pc
  6223ec:	e593f06c 	ldr	pc, [r3, #108]
  6223f0:	eddd7a35 	flds	s15, [sp, #212]
  6223f4:	ed9d7a34 	flds	s14, [sp, #208]
  6223f8:	e5943000 	ldr	r3, [r4]
  6223fc:	e1a00007 	mov	r0, r7
  622400:	e1a01004 	mov	r1, r4
  622404:	ee377a08 	fadds	s14, s14, s16
  622408:	ee788aa7 	fadds	s17, s17, s15
  62240c:	eddd7a36 	flds	s15, [sp, #216]
  622410:	ed8d7a2e 	fsts	s14, [sp, #184]
  622414:	ee777a88 	fadds	s15, s15, s16
  622418:	edcd8a2f 	fsts	s17, [sp, #188]
  62241c:	edcd7a30 	fsts	s15, [sp, #192]
  622420:	e1a0e00f 	mov	lr, pc
  622424:	e593f06c 	ldr	pc, [r3, #108]
  622428:	e3a02000 	mov	r2, #0	; 0x0
  62242c:	e7c7201f 	bfc	r2, #0, #8
  622430:	e1a00007 	mov	r0, r7
  622434:	e3822cff 	orr	r2, r2, #65280	; 0xff00
  622438:	e1a01005 	mov	r1, r5
  62243c:	e7d7281f 	bfc	r2, #16, #8
  622440:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  622444:	ebf643ee 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  622448:	e28d00ac 	add	r0, sp, #172	; 0xac
  62244c:	e1a01004 	mov	r1, r4
  622450:	e5943000 	ldr	r3, [r4]
  622454:	e59422e0 	ldr	r2, [r4, #736]
  622458:	edd28a0c 	flds	s17, [r2, #48]
  62245c:	e1a0e00f 	mov	lr, pc
  622460:	e593f06c 	ldr	pc, [r3, #108]
  622464:	eddd7a2b 	flds	s15, [sp, #172]
  622468:	ee777a88 	fadds	s15, s15, s16
  62246c:	e5943000 	ldr	r3, [r4]
  622470:	ed9d7a2c 	flds	s14, [sp, #176]
  622474:	e1a01004 	mov	r1, r4
  622478:	e1a00006 	mov	r0, r6
  62247c:	ee378a08 	fadds	s16, s14, s16
  622480:	edcd7a2e 	fsts	s15, [sp, #184]
  622484:	eddd7a2d 	flds	s15, [sp, #180]
  622488:	ee788aa7 	fadds	s17, s17, s15
  62248c:	ed8d8a2f 	fsts	s16, [sp, #188]
  622490:	edcd8a30 	fsts	s17, [sp, #192]
  622494:	e1a0e00f 	mov	lr, pc
  622498:	e593f06c 	ldr	pc, [r3, #108]
  62249c:	e3a02000 	mov	r2, #0	; 0x0
  6224a0:	e7c7201f 	bfc	r2, #0, #8
  6224a4:	e1a00006 	mov	r0, r6
  6224a8:	e7cf241f 	bfc	r2, #8, #8
  6224ac:	e1a01005 	mov	r1, r5
  6224b0:	e38228ff 	orr	r2, r2, #16711680	; 0xff0000
  6224b4:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  6224b8:	ebf643d1 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  6224bc:	eafffd76 	b	621a9c <_ZN7Vehicle6UpdateEi+0x1f0>
  6224c0:	e5946370 	ldr	r6, [r4, #880]
  6224c4:	e3560000 	cmp	r6, #0	; 0x0
  6224c8:	0a00006b 	beq	62267c <_ZN7Vehicle6UpdateEi+0xdd0>
  6224cc:	e3560ffa 	cmp	r6, #1000	; 0x3e8
  6224d0:	da000056 	ble	622630 <_ZN7Vehicle6UpdateEi+0xd84>
  6224d4:	e30e3c78 	movw	r3, #60536	; 0xec78
  6224d8:	e3a02003 	mov	r2, #3	; 0x3
  6224dc:	e34f3fff 	movt	r3, #65535	; 0xffff
  6224e0:	e5842374 	str	r2, [r4, #884]
  6224e4:	e58436b8 	str	r3, [r4, #1720]
  6224e8:	eafffd1e 	b	621968 <_ZN7Vehicle6UpdateEi+0xbc>
  6224ec:	e59f2168 	ldr	r2, [pc, #360]	; 62265c <_ZN7Vehicle6UpdateEi+0xdb0>
  6224f0:	e1a00003 	mov	r0, r3
  6224f4:	e5933000 	ldr	r3, [r3]
  6224f8:	e7952002 	ldr	r2, [r5, r2]
  6224fc:	e5d21000 	ldrb	r1, [r2]
  622500:	e1a0e00f 	mov	lr, pc
  622504:	e593f054 	ldr	pc, [r3, #84]
  622508:	eafffd1d 	b	621984 <_ZN7Vehicle6UpdateEi+0xd8>
  62250c:	ebf5ba07 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  622510:	e2841d07 	add	r1, r4, #448	; 0x1c0
  622514:	e3a02000 	mov	r2, #0	; 0x0
  622518:	ebfc7be9 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  62251c:	e3a03000 	mov	r3, #0	; 0x0
  622520:	e5c431e8 	strb	r3, [r4, #488]
  622524:	eafffd5c 	b	621a9c <_ZN7Vehicle6UpdateEi+0x1f0>
  622528:	e3a01000 	mov	r1, #0	; 0x0
  62252c:	e3a02001 	mov	r2, #1	; 0x1
  622530:	e1a00004 	mov	r0, r4
  622534:	eb001d86 	bl	629b54 <_ZN7Vehicle10tagForKillEbb>
  622538:	ebf5b9b8 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  62253c:	ebfccaca 	bl	55506c <_ZN13ScriptManager12taggedKilledEv>
  622540:	e1a00004 	mov	r0, r4
  622544:	e3a01001 	mov	r1, #1	; 0x1
  622548:	ebffe930 	bl	61ca10 <_ZN7Vehicle12getSmokeNodeEb>
  62254c:	e5943124 	ldr	r3, [r4, #292]
  622550:	e3530000 	cmp	r3, #0	; 0x0
  622554:	e5840120 	str	r0, [r4, #288]
  622558:	1afffd2f 	bne	621a1c <_ZN7Vehicle6UpdateEi+0x170>
  62255c:	eafffd39 	b	621a48 <_ZN7Vehicle6UpdateEi+0x19c>
  622560:	e1a00004 	mov	r0, r4
  622564:	e5943000 	ldr	r3, [r4]
  622568:	e1a01007 	mov	r1, r7
  62256c:	e1a0e00f 	mov	lr, pc
  622570:	e593f178 	ldr	pc, [r3, #376]
  622574:	e5940364 	ldr	r0, [r4, #868]
  622578:	e3500000 	cmp	r0, #0	; 0x0
  62257c:	0a0001fe 	beq	622d7c <_ZN7Vehicle6UpdateEi+0x14d0>
  622580:	ebf89de5 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  622584:	e2400028 	sub	r0, r0, #40	; 0x28
  622588:	e3500002 	cmp	r0, #2	; 0x2
  62258c:	8a00005a 	bhi	6226fc <_ZN7Vehicle6UpdateEi+0xe50>
  622590:	e1a01006 	mov	r1, r6
  622594:	e5940364 	ldr	r0, [r4, #868]
  622598:	ebf89d35 	bl	449a74 <_ZN6Weapon16reloadProjectileEP11WeaponInfos>
  62259c:	e3500000 	cmp	r0, #0	; 0x0
  6225a0:	0a000055 	beq	6226fc <_ZN7Vehicle6UpdateEi+0xe50>
  6225a4:	e59437d0 	ldr	r3, [r4, #2000]
  6225a8:	e3530000 	cmp	r3, #0	; 0x0
  6225ac:	da000274 	ble	622f84 <_ZN7Vehicle6UpdateEi+0x16d8>
  6225b0:	e59437dc 	ldr	r3, [r4, #2012]
  6225b4:	e59f80a8 	ldr	r8, [pc, #168]	; 622664 <_ZN7Vehicle6UpdateEi+0xdb8>
  6225b8:	e5932000 	ldr	r2, [r3]
  6225bc:	e3520000 	cmp	r2, #0	; 0x0
  6225c0:	0a000052 	beq	622710 <_ZN7Vehicle6UpdateEi+0xe64>
  6225c4:	e59f8098 	ldr	r8, [pc, #152]	; 622664 <_ZN7Vehicle6UpdateEi+0xdb8>
  6225c8:	e7951008 	ldr	r1, [r5, r8]
  6225cc:	e5911000 	ldr	r1, [r1]
  6225d0:	e1510002 	cmp	r1, r2
  6225d4:	1a00004d 	bne	622710 <_ZN7Vehicle6UpdateEi+0xe64>
  6225d8:	e5940364 	ldr	r0, [r4, #868]
  6225dc:	ebf892a2 	bl	44706c <_ZN6Weapon15playReloadSoundEP9Character>
  6225e0:	e59437d0 	ldr	r3, [r4, #2000]
  6225e4:	ea000046 	b	622704 <_ZN7Vehicle6UpdateEi+0xe58>
  6225e8:	e594c000 	ldr	ip, [r4]
  6225ec:	e3a0100a 	mov	r1, #10	; 0xa
  6225f0:	e3a02004 	mov	r2, #4	; 0x4
  6225f4:	e3a03000 	mov	r3, #0	; 0x0
  6225f8:	e3e00000 	mvn	r0, #0	; 0x0
  6225fc:	e58d0000 	str	r0, [sp]
  622600:	e1a00004 	mov	r0, r4
  622604:	e1a0e00f 	mov	lr, pc
  622608:	e59cf0d0 	ldr	pc, [ip, #208]
  62260c:	e59a3000 	ldr	r3, [sl]
  622610:	e7933008 	ldr	r3, [r3, r8]
  622614:	e593301c 	ldr	r3, [r3, #28]
  622618:	e1a00003 	mov	r0, r3
  62261c:	e5933000 	ldr	r3, [r3]
  622620:	e1a0e00f 	mov	lr, pc
  622624:	e593f010 	ldr	pc, [r3, #16]
  622628:	e5840490 	str	r0, [r4, #1168]
  62262c:	eafffd92 	b	621c7c <_ZN7Vehicle6UpdateEi+0x3d0>
  622630:	e0866007 	add	r6, r6, r7
  622634:	ee076a90 	fmsr	s15, r6
  622638:	eeb87ae7 	fsitos	s14, s15
  62263c:	eddf7a0c 	flds	s15, [pc, #48]
  622640:	e5846370 	str	r6, [r4, #880]
  622644:	e59405cc 	ldr	r0, [r4, #1484]
  622648:	eec74a27 	fdivs	s9, s14, s15
  62264c:	ee141a90 	fmrs	r1, s9
  622650:	ebf92b49 	bl	46d37c <_ZN16CCarMorphingMesh12addTopWeightEf>
  622654:	eafffcc3 	b	621968 <_ZN7Vehicle6UpdateEi+0xbc>
  622658:	42c80000 	.word	0x42c80000
  62265c:	000048c4 	.word	0x000048c4
  622660:	00732c74 	.word	0x00732c74
  622664:	00003748 	.word	0x00003748
  622668:	000047e0 	.word	0x000047e0
  62266c:	00000000 	.word	0x00000000
  622670:	3a83126f 	.word	0x3a83126f
  622674:	447a0000 	.word	0x447a0000
  622678:	45610000 	.word	0x45610000
  62267c:	e1a00004 	mov	r0, r4
  622680:	e28daf79 	add	sl, sp, #484	; 0x1e4
  622684:	eb001856 	bl	6287e4 <_ZN7Vehicle7destroyEv>
  622688:	e1a00004 	mov	r0, r4
  62268c:	eb001735 	bl	628368 <_ZN7Vehicle10immobilizeEv>
  622690:	e28d8060 	add	r8, sp, #96	; 0x60
  622694:	ebf5b9a5 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  622698:	e1a01004 	mov	r1, r4
  62269c:	e5943000 	ldr	r3, [r4]
  6226a0:	e1a09000 	mov	r9, r0
  6226a4:	e1a0000a 	mov	r0, sl
  6226a8:	e1a0e00f 	mov	lr, pc
  6226ac:	e593f06c 	ldr	pc, [r3, #108]
  6226b0:	e51f2058 	ldr	r2, [pc, #-88]	; 622660 <_ZN7Vehicle6UpdateEi+0xdb4>
  6226b4:	e1a01009 	mov	r1, r9
  6226b8:	e1a0300a 	mov	r3, sl
  6226bc:	e08f2002 	add	r2, pc, r2
  6226c0:	e1a00008 	mov	r0, r8
  6226c4:	ed5f7a18 	flds	s15, [pc, #-96]
  6226c8:	e58d6000 	str	r6, [sp]
  6226cc:	edcd7a01 	fsts	s15, [sp, #4]
  6226d0:	eb0032e1 	bl	62f25c <_ZN10VehicleTabD0Ev+0xe8c>
  6226d4:	e1a00008 	mov	r0, r8
  6226d8:	eb0bd846 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  6226dc:	e5946370 	ldr	r6, [r4, #880]
  6226e0:	eaffff79 	b	6224cc <_ZN7Vehicle6UpdateEi+0xc20>
  6226e4:	e3a03000 	mov	r3, #0	; 0x0
  6226e8:	ee077a10 	fmsr	s14, r7
  6226ec:	e5c43792 	strb	r3, [r4, #1938]
  6226f0:	eef88ac7 	fsitos	s17, s14
  6226f4:	e51f8098 	ldr	r8, [pc, #-152]	; 622664 <_ZN7Vehicle6UpdateEi+0xdb8>
  6226f8:	eafffd75 	b	621cd4 <_ZN7Vehicle6UpdateEi+0x428>
  6226fc:	e59437d0 	ldr	r3, [r4, #2000]
  622700:	e51f80a4 	ldr	r8, [pc, #-164]	; 622664 <_ZN7Vehicle6UpdateEi+0xdb8>
  622704:	e3530000 	cmp	r3, #0	; 0x0
  622708:	c59437dc 	ldrgt	r3, [r4, #2012]
  62270c:	da000162 	ble	622c9c <_ZN7Vehicle6UpdateEi+0x13f0>
  622710:	e5933000 	ldr	r3, [r3]
  622714:	e3530000 	cmp	r3, #0	; 0x0
  622718:	0e077a10 	fmsreq	s14, r7
  62271c:	0ef88ac7 	fsitoseq	s17, s14
  622720:	0a000042 	beq	622830 <_ZN7Vehicle6UpdateEi+0xf84>
  622724:	e5936960 	ldr	r6, [r3, #2400]
  622728:	e3560000 	cmp	r6, #0	; 0x0
  62272c:	0a0001da 	beq	622e9c <_ZN7Vehicle6UpdateEi+0x15f0>
  622730:	e5940024 	ldr	r0, [r4, #36]
  622734:	e3a01001 	mov	r1, #1	; 0x1
  622738:	eb01d970 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  62273c:	ed5f7a36 	flds	s15, [pc, #-216]
  622740:	edcd7a30 	fsts	s15, [sp, #192]
  622744:	edcd7a2e 	fsts	s15, [sp, #184]
  622748:	edcd7a2f 	fsts	s15, [sp, #188]
  62274c:	e596304c 	ldr	r3, [r6, #76]
  622750:	e3a00002 	mov	r0, #2	; 0x2
  622754:	e3a01000 	mov	r1, #0	; 0x0
  622758:	e1c3a1d8 	ldrd	sl, [r3, #24]
  62275c:	e00a2000 	and	r2, sl, r0
  622760:	e00b3001 	and	r3, fp, r1
  622764:	e1920003 	orrs	r0, r2, r3
  622768:	0a0001ce 	beq	622ea8 <_ZN7Vehicle6UpdateEi+0x15fc>
  62276c:	e5963884 	ldr	r3, [r6, #2180]
  622770:	e3530000 	cmp	r3, #0	; 0x0
  622774:	0a000007 	beq	622798 <_ZN7Vehicle6UpdateEi+0xeec>
  622778:	e30038b8 	movw	r3, #2232	; 0x8b8
  62277c:	e3a00c01 	mov	r0, #256	; 0x100
  622780:	e3a01000 	mov	r1, #0	; 0x0
  622784:	e186a0d3 	ldrd	sl, [r6, r3]
  622788:	e00a2000 	and	r2, sl, r0
  62278c:	e00b3001 	and	r3, fp, r1
  622790:	e3520c01 	cmp	r2, #256	; 0x100
  622794:	0a0001d3 	beq	622ee8 <_ZN7Vehicle6UpdateEi+0x163c>
  622798:	e5963000 	ldr	r3, [r6]
  62279c:	e1a00006 	mov	r0, r6
  6227a0:	e1a0e00f 	mov	lr, pc
  6227a4:	e593f144 	ldr	pc, [r3, #324]
  6227a8:	e3500000 	cmp	r0, #0	; 0x0
  6227ac:	0a0001c6 	beq	622ecc <_ZN7Vehicle6UpdateEi+0x1620>
  6227b0:	e596143c 	ldr	r1, [r6, #1084]
  6227b4:	e28d0f73 	add	r0, sp, #460	; 0x1cc
  6227b8:	eb01d848 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  6227bc:	ed9d8a73 	flds	s16, [sp, #460]
  6227c0:	eddd8a74 	flds	s17, [sp, #464]
  6227c4:	ed9d9a75 	flds	s18, [sp, #468]
  6227c8:	e5941158 	ldr	r1, [r4, #344]
  6227cc:	e3510000 	cmp	r1, #0	; 0x0
  6227d0:	0a0001d4 	beq	622f28 <_ZN7Vehicle6UpdateEi+0x167c>
  6227d4:	e28d0f6a 	add	r0, sp, #424	; 0x1a8
  6227d8:	eb01d840 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  6227dc:	eddd7a6a 	flds	s15, [sp, #424]
  6227e0:	ee378ac8 	fsubs	s16, s15, s16
  6227e4:	eddd7a6b 	flds	s15, [sp, #428]
  6227e8:	ee778ae8 	fsubs	s17, s15, s17
  6227ec:	eddd7a6c 	flds	s15, [sp, #432]
  6227f0:	ed8d8a2e 	fsts	s16, [sp, #184]
  6227f4:	ee379ac9 	fsubs	s18, s15, s18
  6227f8:	edcd8a2f 	fsts	s17, [sp, #188]
  6227fc:	ed8d9a30 	fsts	s18, [sp, #192]
  622800:	ee047a90 	fmsr	s9, r7
  622804:	eef88ae4 	fsitos	s17, s9
  622808:	e28d60b8 	add	r6, sp, #184	; 0xb8
  62280c:	e1a00006 	mov	r0, r6
  622810:	ebf747f0 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  622814:	ed5f7a6b 	flds	s15, [pc, #-428]
  622818:	e1a01006 	mov	r1, r6
  62281c:	e1a00004 	mov	r0, r4
  622820:	e3a03001 	mov	r3, #1	; 0x1
  622824:	ee686aa7 	fmuls	s13, s17, s15
  622828:	ee162a90 	fmrs	r2, s13
  62282c:	ebffe207 	bl	61b050 <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb>
  622830:	ebf5b93e 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  622834:	e5943050 	ldr	r3, [r4, #80]
  622838:	e35300a1 	cmp	r3, #161	; 0xa1
  62283c:	e1a0a000 	mov	sl, r0
  622840:	0a000151 	beq	622d8c <_ZN7Vehicle6UpdateEi+0x14e0>
  622844:	e2846e5f 	add	r6, r4, #1520	; 0x5f0
  622848:	e1a0000a 	mov	r0, sl
  62284c:	e2866008 	add	r6, r6, #8	; 0x8
  622850:	e1a01006 	mov	r1, r6
  622854:	ebfc7ee1 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  622858:	e3500000 	cmp	r0, #0	; 0x0
  62285c:	0a000126 	beq	622cfc <_ZN7Vehicle6UpdateEi+0x1450>
  622860:	e5943518 	ldr	r3, [r4, #1304]
  622864:	e3130302 	tst	r3, #134217728	; 0x8000000
  622868:	1a00016e 	bne	622e28 <_ZN7Vehicle6UpdateEi+0x157c>
  62286c:	e1a00004 	mov	r0, r4
  622870:	eb001135 	bl	626d4c <_ZN7Vehicle9stopSirenEv>
  622874:	e59437d0 	ldr	r3, [r4, #2000]
  622878:	e3530000 	cmp	r3, #0	; 0x0
  62287c:	da000005 	ble	622898 <_ZN7Vehicle6UpdateEi+0xfec>
  622880:	e59427dc 	ldr	r2, [r4, #2012]
  622884:	e7953008 	ldr	r3, [r5, r8]
  622888:	e5922000 	ldr	r2, [r2]
  62288c:	e5933000 	ldr	r3, [r3]
  622890:	e1520003 	cmp	r2, r3
  622894:	0a000103 	beq	622ca8 <_ZN7Vehicle6UpdateEi+0x13fc>
  622898:	e51f6238 	ldr	r6, [pc, #-568]	; 622668 <_ZN7Vehicle6UpdateEi+0xdbc>
  62289c:	eafffd0c 	b	621cd4 <_ZN7Vehicle6UpdateEi+0x428>
  6228a0:	e3a01000 	mov	r1, #0	; 0x0
  6228a4:	e5943000 	ldr	r3, [r4]
  6228a8:	e5c416c1 	strb	r1, [r4, #1729]
  6228ac:	e1a00004 	mov	r0, r4
  6228b0:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  6228b4:	e1a0e00f 	mov	lr, pc
  6228b8:	e593f14c 	ldr	pc, [r3, #332]
  6228bc:	eafffc23 	b	621950 <_ZN7Vehicle6UpdateEi+0xa4>
  6228c0:	eeb58ac0 	fcmpezs	s16
  6228c4:	eef1fa10 	fmstat
  6228c8:	5a00000e 	bpl	622908 <_ZN7Vehicle6UpdateEi+0x105c>
  6228cc:	e5943000 	ldr	r3, [r4]
  6228d0:	e1a00004 	mov	r0, r4
  6228d4:	e3a01001 	mov	r1, #1	; 0x1
  6228d8:	e3a02000 	mov	r2, #0	; 0x0
  6228dc:	e1a0e00f 	mov	lr, pc
  6228e0:	e593f14c 	ldr	pc, [r3, #332]
  6228e4:	e5943000 	ldr	r3, [r4]
  6228e8:	e1a00004 	mov	r0, r4
  6228ec:	e3a01001 	mov	r1, #1	; 0x1
  6228f0:	e1a0e00f 	mov	lr, pc
  6228f4:	e593f180 	ldr	pc, [r3, #384]
  6228f8:	e5943008 	ldr	r3, [r4, #8]
  6228fc:	e3833a01 	orr	r3, r3, #4096	; 0x1000
  622900:	e5843008 	str	r3, [r4, #8]
  622904:	eafffc64 	b	621a9c <_ZN7Vehicle6UpdateEi+0x1f0>
  622908:	e5943000 	ldr	r3, [r4]
  62290c:	e1a00004 	mov	r0, r4
  622910:	e3a01001 	mov	r1, #1	; 0x1
  622914:	ee182a10 	fmrs	r2, s16
  622918:	e1a0e00f 	mov	lr, pc
  62291c:	e593f14c 	ldr	pc, [r3, #332]
  622920:	eeb58a40 	fcmpzs	s16
  622924:	eef1fa10 	fmstat
  622928:	1afffc0b 	bne	62195c <_ZN7Vehicle6UpdateEi+0xb0>
  62292c:	eaffffec 	b	6228e4 <_ZN7Vehicle6UpdateEi+0x1038>
  622930:	edd47a52 	flds	s15, [r4, #328]
  622934:	ee677aa7 	fmuls	s15, s15, s15
  622938:	edd46a51 	flds	s13, [r4, #324]
  62293c:	ed947a53 	flds	s14, [r4, #332]
  622940:	ed946ab0 	flds	s12, [r4, #704]
  622944:	ee467aa6 	fmacs	s15, s13, s13
  622948:	ee477a07 	fmacs	s15, s14, s14
  62294c:	ed1f7ab8 	flds	s14, [pc, #-736]
  622950:	eef17ae7 	fsqrts	s15, s15
  622954:	ee877a87 	fdivs	s14, s15, s14
  622958:	ed5f7aba 	flds	s15, [pc, #-744]
  62295c:	ee677a27 	fmuls	s15, s14, s15
  622960:	eeb46ae7 	fcmpes	s12, s15
  622964:	eef1fa10 	fmstat
  622968:	43c33802 	bicmi	r3, r3, #131072	; 0x20000
  62296c:	45843518 	strmi	r3, [r4, #1304]
  622970:	eafffd30 	b	621e38 <_ZN7Vehicle6UpdateEi+0x58c>
  622974:	ee171a90 	fmrs	r1, s15
  622978:	e1a00004 	mov	r0, r4
  62297c:	ebfff879 	bl	620b68 <_ZN7Vehicle10accelerateEf>
  622980:	edd47a23 	flds	s15, [r4, #140]
  622984:	eef57ac0 	fcmpezs	s15
  622988:	eef1fa10 	fmstat
  62298c:	dafffd52 	ble	621edc <_ZN7Vehicle6UpdateEi+0x630>
  622990:	ee172a90 	fmrs	r2, s15
  622994:	e5943000 	ldr	r3, [r4]
  622998:	e1a00004 	mov	r0, r4
  62299c:	e3a01001 	mov	r1, #1	; 0x1
  6229a0:	e1a0e00f 	mov	lr, pc
  6229a4:	e593f128 	ldr	pc, [r3, #296]
  6229a8:	eafffd4c 	b	621ee0 <_ZN7Vehicle6UpdateEi+0x634>
  6229ac:	e7952006 	ldr	r2, [r5, r6]
  6229b0:	e3073abc 	movw	r3, #31420	; 0x7abc
  6229b4:	e3403001 	movt	r3, #1	; 0x1
  6229b8:	e5922000 	ldr	r2, [r2]
  6229bc:	e7923003 	ldr	r3, [r2, r3]
  6229c0:	e593301c 	ldr	r3, [r3, #28]
  6229c4:	e1a00003 	mov	r0, r3
  6229c8:	e5933000 	ldr	r3, [r3]
  6229cc:	e1a0e00f 	mov	lr, pc
  6229d0:	e593f010 	ldr	pc, [r3, #16]
  6229d4:	e5943168 	ldr	r3, [r4, #360]
  6229d8:	e2833f7d 	add	r3, r3, #500	; 0x1f4
  6229dc:	e1500003 	cmp	r0, r3
  6229e0:	83a03000 	movhi	r3, #0	; 0x0
  6229e4:	85c43164 	strbhi	r3, [r4, #356]
  6229e8:	eafffdb7 	b	6220cc <_ZN7Vehicle6UpdateEi+0x820>
  6229ec:	e5943000 	ldr	r3, [r4]
  6229f0:	e1a00004 	mov	r0, r4
  6229f4:	e1a0e00f 	mov	lr, pc
  6229f8:	e593f104 	ldr	pc, [r3, #260]
  6229fc:	eafffdaf 	b	6220c0 <_ZN7Vehicle6UpdateEi+0x814>
  622a00:	e5943000 	ldr	r3, [r4]
  622a04:	e1a01004 	mov	r1, r4
  622a08:	e28d0f5e 	add	r0, sp, #376	; 0x178
  622a0c:	e1a0e00f 	mov	lr, pc
  622a10:	e593f06c 	ldr	pc, [r3, #108]
  622a14:	e2841c07 	add	r1, r4, #1792	; 0x700
  622a18:	ed9d7a60 	flds	s14, [sp, #384]
  622a1c:	e2811004 	add	r1, r1, #4	; 0x4
  622a20:	edd17a00 	flds	s15, [r1]
  622a24:	ee777a67 	fsubs	s15, s14, s15
  622a28:	eef57ac0 	fcmpezs	s15
  622a2c:	eef1fa10 	fmstat
  622a30:	43a03001 	movmi	r3, #1	; 0x1
  622a34:	53a03000 	movpl	r3, #0	; 0x0
  622a38:	e5c43795 	strb	r3, [r4, #1941]
  622a3c:	eafffcb3 	b	621d10 <_ZN7Vehicle6UpdateEi+0x464>
  622a40:	eddf7ae9 	flds	s15, [pc, #932]
  622a44:	ee284a27 	fmuls	s8, s16, s15
  622a48:	ed9f6ae8 	flds	s12, [pc, #928]
  622a4c:	ed945aa7 	flds	s10, [r4, #668]
  622a50:	edd44aa8 	flds	s9, [r4, #672]
  622a54:	edd45aa9 	flds	s11, [r4, #676]
  622a58:	edd46aa4 	flds	s13, [r4, #656]
  622a5c:	ed947aa5 	flds	s14, [r4, #660]
  622a60:	edd47aa6 	flds	s15, [r4, #664]
  622a64:	e2840e29 	add	r0, r4, #656	; 0x290
  622a68:	ee846a06 	fdivs	s12, s8, s12
  622a6c:	ee655ac6 	fnmuls	s11, s11, s12
  622a70:	ee255a46 	fnmuls	s10, s10, s12
  622a74:	ee246ac6 	fnmuls	s12, s9, s12
  622a78:	ee486a85 	fmacs	s13, s17, s10
  622a7c:	ee087a86 	fmacs	s14, s17, s12
  622a80:	edc46aa4 	fsts	s13, [r4, #656]
  622a84:	ee487aa5 	fmacs	s15, s17, s11
  622a88:	ed847aa5 	fsts	s14, [r4, #660]
  622a8c:	edc47aa6 	fsts	s15, [r4, #664]
  622a90:	ebf74750 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  622a94:	eafffd34 	b	621f6c <_ZN7Vehicle6UpdateEi+0x6c0>
  622a98:	e5943000 	ldr	r3, [r4]
  622a9c:	e1a00004 	mov	r0, r4
  622aa0:	e1a01007 	mov	r1, r7
  622aa4:	e1a0e00f 	mov	lr, pc
  622aa8:	e593f168 	ldr	pc, [r3, #360]
  622aac:	e5943518 	ldr	r3, [r4, #1304]
  622ab0:	eafffd24 	b	621f48 <_ZN7Vehicle6UpdateEi+0x69c>
  622ab4:	ee171a90 	fmrs	r1, s15
  622ab8:	e5943000 	ldr	r3, [r4]
  622abc:	e1a00004 	mov	r0, r4
  622ac0:	e1a0e00f 	mov	lr, pc
  622ac4:	e593f12c 	ldr	pc, [r3, #300]
  622ac8:	eafffd10 	b	621f10 <_ZN7Vehicle6UpdateEi+0x664>
  622acc:	e5943000 	ldr	r3, [r4]
  622ad0:	e1a00004 	mov	r0, r4
  622ad4:	e1a01007 	mov	r1, r7
  622ad8:	e1a0e00f 	mov	lr, pc
  622adc:	e593f16c 	ldr	pc, [r3, #364]
  622ae0:	e5943518 	ldr	r3, [r4, #1304]
  622ae4:	eafffd17 	b	621f48 <_ZN7Vehicle6UpdateEi+0x69c>
  622ae8:	eef17a67 	fnegs	s15, s15
  622aec:	e5943000 	ldr	r3, [r4]
  622af0:	e1a00004 	mov	r0, r4
  622af4:	e3a01000 	mov	r1, #0	; 0x0
  622af8:	ee172a90 	fmrs	r2, s15
  622afc:	e1a0e00f 	mov	lr, pc
  622b00:	e593f128 	ldr	pc, [r3, #296]
  622b04:	eafffcf5 	b	621ee0 <_ZN7Vehicle6UpdateEi+0x634>
  622b08:	eef17a67 	fnegs	s15, s15
  622b0c:	e1a00004 	mov	r0, r4
  622b10:	ee171a90 	fmrs	r1, s15
  622b14:	ebfff837 	bl	620bf8 <_ZN7Vehicle5brakeEf>
  622b18:	eafffceb 	b	621ecc <_ZN7Vehicle6UpdateEi+0x620>
  622b1c:	e1a00004 	mov	r0, r4
  622b20:	e284ae62 	add	sl, r4, #1568	; 0x620
  622b24:	ebfff491 	bl	61fd70 <_ZNK7Vehicle12hasOccupantsEv>
  622b28:	e3500000 	cmp	r0, #0	; 0x0
  622b2c:	05943518 	ldreq	r3, [r4, #1304]
  622b30:	03c33902 	biceq	r3, r3, #32768	; 0x8000
  622b34:	05843518 	streq	r3, [r4, #1304]
  622b38:	ebf5b87c 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  622b3c:	e1a0100a 	mov	r1, sl
  622b40:	e1a09000 	mov	r9, r0
  622b44:	ebfc7e25 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  622b48:	e3500000 	cmp	r0, #0	; 0x0
  622b4c:	0a000005 	beq	622b68 <_ZN7Vehicle6UpdateEi+0x12bc>
  622b50:	e5943518 	ldr	r3, [r4, #1304]
  622b54:	e3130902 	tst	r3, #32768	; 0x8000
  622b58:	1a000034 	bne	622c30 <_ZN7Vehicle6UpdateEi+0x1384>
  622b5c:	e1a00004 	mov	r0, r4
  622b60:	eb0010ec 	bl	626f18 <_ZN7Vehicle10stopTurretEv>
  622b64:	eafffc60 	b	621cec <_ZN7Vehicle6UpdateEi+0x440>
  622b68:	e5943518 	ldr	r3, [r4, #1304]
  622b6c:	e3130902 	tst	r3, #32768	; 0x8000
  622b70:	0afffc5d 	beq	621cec <_ZN7Vehicle6UpdateEi+0x440>
  622b74:	e1a00004 	mov	r0, r4
  622b78:	eb001098 	bl	626de0 <_ZN7Vehicle10playTurretEv>
  622b7c:	eafffc5a 	b	621cec <_ZN7Vehicle6UpdateEi+0x440>
  622b80:	e5943000 	ldr	r3, [r4]
  622b84:	e1a00004 	mov	r0, r4
  622b88:	e1a01007 	mov	r1, r7
  622b8c:	e1a0e00f 	mov	lr, pc
  622b90:	e593f170 	ldr	pc, [r3, #368]
  622b94:	e5943518 	ldr	r3, [r4, #1304]
  622b98:	eafffcea 	b	621f48 <_ZN7Vehicle6UpdateEi+0x69c>
  622b9c:	ee172a90 	fmrs	r2, s15
  622ba0:	e5943000 	ldr	r3, [r4]
  622ba4:	e1a00004 	mov	r0, r4
  622ba8:	e3a01001 	mov	r1, #1	; 0x1
  622bac:	e1a0e00f 	mov	lr, pc
  622bb0:	e593f128 	ldr	pc, [r3, #296]
  622bb4:	eafffcd1 	b	621f00 <_ZN7Vehicle6UpdateEi+0x654>
  622bb8:	e30028b8 	movw	r2, #2232	; 0x8b8
  622bbc:	e3a08c01 	mov	r8, #256	; 0x100
  622bc0:	e0832002 	add	r2, r3, r2
  622bc4:	e3a09000 	mov	r9, #0	; 0x0
  622bc8:	e1c220d0 	ldrd	r2, [r2]
  622bcc:	e0020008 	and	r0, r2, r8
  622bd0:	e0031009 	and	r1, r3, r9
  622bd4:	e3500c01 	cmp	r0, #256	; 0x100
  622bd8:	1afffb7c 	bne	6219d0 <_ZN7Vehicle6UpdateEi+0x124>
  622bdc:	e3510000 	cmp	r1, #0	; 0x0
  622be0:	1afffb7a 	bne	6219d0 <_ZN7Vehicle6UpdateEi+0x124>
  622be4:	e3a08502 	mov	r8, #8388608	; 0x800000
  622be8:	e3a09000 	mov	r9, #0	; 0x0
  622bec:	e0020008 	and	r0, r2, r8
  622bf0:	e0031009 	and	r1, r3, r9
  622bf4:	e3500502 	cmp	r0, #8388608	; 0x800000
  622bf8:	1afffb74 	bne	6219d0 <_ZN7Vehicle6UpdateEi+0x124>
  622bfc:	e3510000 	cmp	r1, #0	; 0x0
  622c00:	1afffb72 	bne	6219d0 <_ZN7Vehicle6UpdateEi+0x124>
  622c04:	e5943000 	ldr	r3, [r4]
  622c08:	e1a00004 	mov	r0, r4
  622c0c:	e1a0e00f 	mov	lr, pc
  622c10:	e593f118 	ldr	pc, [r3, #280]
  622c14:	eafffb6d 	b	6219d0 <_ZN7Vehicle6UpdateEi+0x124>
  622c18:	e1a00004 	mov	r0, r4
  622c1c:	eb0006e9 	bl	6247c8 <_ZN7Vehicle9swapSeatsEiib>
  622c20:	e3e03000 	mvn	r3, #0	; 0x0
  622c24:	e58437c8 	str	r3, [r4, #1992]
  622c28:	e58437c4 	str	r3, [r4, #1988]
  622c2c:	eafffb3f 	b	621930 <_ZN7Vehicle6UpdateEi+0x84>
  622c30:	e28dbf61 	add	fp, sp, #388	; 0x184
  622c34:	e1a01004 	mov	r1, r4
  622c38:	e1a0000b 	mov	r0, fp
  622c3c:	e5943000 	ldr	r3, [r4]
  622c40:	e1a0e00f 	mov	lr, pc
  622c44:	e593f06c 	ldr	pc, [r3, #108]
  622c48:	e1a00009 	mov	r0, r9
  622c4c:	e1a0100a 	mov	r1, sl
  622c50:	e1a0200b 	mov	r2, fp
  622c54:	ebfc7ee9 	bl	542800 <_ZN12SoundManager12setSourcePosERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE>
  622c58:	eafffc23 	b	621cec <_ZN7Vehicle6UpdateEi+0x440>
  622c5c:	e1a00004 	mov	r0, r4
  622c60:	eb001955 	bl	6291bc <_ZNK7Vehicle20isCompletelyGroundedEv>
  622c64:	e3500000 	cmp	r0, #0	; 0x0
  622c68:	0afffc87 	beq	621e8c <_ZN7Vehicle6UpdateEi+0x5e0>
  622c6c:	e5943518 	ldr	r3, [r4, #1304]
  622c70:	e3130802 	tst	r3, #131072	; 0x20000
  622c74:	1afffc85 	bne	621e90 <_ZN7Vehicle6UpdateEi+0x5e4>
  622c78:	e5943000 	ldr	r3, [r4]
  622c7c:	e1a00004 	mov	r0, r4
  622c80:	e1a0e00f 	mov	lr, pc
  622c84:	e593f0c4 	ldr	pc, [r3, #196]
  622c88:	e5943518 	ldr	r3, [r4, #1304]
  622c8c:	e584951c 	str	r9, [r4, #1308]
  622c90:	e3833060 	orr	r3, r3, #96	; 0x60
  622c94:	e5843518 	str	r3, [r4, #1304]
  622c98:	eafffc7c 	b	621e90 <_ZN7Vehicle6UpdateEi+0x5e4>
  622c9c:	ee067a90 	fmsr	s13, r7
  622ca0:	eef88ae6 	fsitos	s17, s13
  622ca4:	eafffee1 	b	622830 <_ZN7Vehicle6UpdateEi+0xf84>
  622ca8:	e59f3144 	ldr	r3, [pc, #324]	; 622df4 <_ZN7Vehicle6UpdateEi+0x1548>
  622cac:	e7953003 	ldr	r3, [r5, r3]
  622cb0:	e5d33000 	ldrb	r3, [r3]
  622cb4:	e3530000 	cmp	r3, #0	; 0x0
  622cb8:	0afffef6 	beq	622898 <_ZN7Vehicle6UpdateEi+0xfec>
  622cbc:	ebf5b7d7 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  622cc0:	ebfccf11 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  622cc4:	e3500000 	cmp	r0, #0	; 0x0
  622cc8:	1afffef2 	bne	622898 <_ZN7Vehicle6UpdateEi+0xfec>
  622ccc:	e59433ac 	ldr	r3, [r4, #940]
  622cd0:	e0673003 	rsb	r3, r7, r3
  622cd4:	e58433ac 	str	r3, [r4, #940]
  622cd8:	e3530000 	cmp	r3, #0	; 0x0
  622cdc:	cafffeed 	bgt	622898 <_ZN7Vehicle6UpdateEi+0xfec>
  622ce0:	e2833cea 	add	r3, r3, #59904	; 0xea00
  622ce4:	e1a0000a 	mov	r0, sl
  622ce8:	e2833060 	add	r3, r3, #96	; 0x60
  622cec:	e58433ac 	str	r3, [r4, #940]
  622cf0:	ebfc82d1 	bl	54383c <_ZN12SoundManager24recordRadioListeningTimeEv>
  622cf4:	e59f60fc 	ldr	r6, [pc, #252]	; 622df8 <_ZN7Vehicle6UpdateEi+0x154c>
  622cf8:	eafffbf5 	b	621cd4 <_ZN7Vehicle6UpdateEi+0x428>
  622cfc:	e5943518 	ldr	r3, [r4, #1304]
  622d00:	e3130302 	tst	r3, #134217728	; 0x8000000
  622d04:	0afffeda 	beq	622874 <_ZN7Vehicle6UpdateEi+0xfc8>
  622d08:	e1a01006 	mov	r1, r6
  622d0c:	e1a0000a 	mov	r0, sl
  622d10:	ebfc82ff 	bl	543914 <_ZN12SoundManager13IsSoundPausedERN3vox13EmitterHandleE>
  622d14:	e3500000 	cmp	r0, #0	; 0x0
  622d18:	1afffed5 	bne	622874 <_ZN7Vehicle6UpdateEi+0xfc8>
  622d1c:	e1a00004 	mov	r0, r4
  622d20:	eb000fac 	bl	626bd8 <_ZN7Vehicle9playSirenEv>
  622d24:	eafffed2 	b	622874 <_ZN7Vehicle6UpdateEi+0xfc8>
  622d28:	eef17a67 	fnegs	s15, s15
  622d2c:	e5943000 	ldr	r3, [r4]
  622d30:	e1a00004 	mov	r0, r4
  622d34:	e3a01000 	mov	r1, #0	; 0x0
  622d38:	ee172a90 	fmrs	r2, s15
  622d3c:	e1a0e00f 	mov	lr, pc
  622d40:	e593f128 	ldr	pc, [r3, #296]
  622d44:	eafffc6d 	b	621f00 <_ZN7Vehicle6UpdateEi+0x654>
  622d48:	ebf5b7f8 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  622d4c:	e28daf5b 	add	sl, sp, #364	; 0x16c
  622d50:	e1a01004 	mov	r1, r4
  622d54:	e5943000 	ldr	r3, [r4]
  622d58:	e28d9038 	add	r9, sp, #56	; 0x38
  622d5c:	e1a0b000 	mov	fp, r0
  622d60:	e1a0000a 	mov	r0, sl
  622d64:	e1a0e00f 	mov	lr, pc
  622d68:	e593f06c 	ldr	pc, [r3, #108]
  622d6c:	e59f2088 	ldr	r2, [pc, #136]	; 622dfc <_ZN7Vehicle6UpdateEi+0x1550>
  622d70:	e1a0100b 	mov	r1, fp
  622d74:	e08f2002 	add	r2, pc, r2
  622d78:	eafffbf8 	b	621d60 <_ZN7Vehicle6UpdateEi+0x4b4>
  622d7c:	ee077a90 	fmsr	s15, r7
  622d80:	e59f8080 	ldr	r8, [pc, #128]	; 622e08 <_ZN7Vehicle6UpdateEi+0x155c>
  622d84:	eef88ae7 	fsitos	s17, s15
  622d88:	eafffea8 	b	622830 <_ZN7Vehicle6UpdateEi+0xf84>
  622d8c:	e59437d0 	ldr	r3, [r4, #2000]
  622d90:	e3530000 	cmp	r3, #0	; 0x0
  622d94:	da00000d 	ble	622dd0 <_ZN7Vehicle6UpdateEi+0x1524>
  622d98:	e59437dc 	ldr	r3, [r4, #2012]
  622d9c:	e5933000 	ldr	r3, [r3]
  622da0:	e3530000 	cmp	r3, #0	; 0x0
  622da4:	0a000009 	beq	622dd0 <_ZN7Vehicle6UpdateEi+0x1524>
  622da8:	e30028b8 	movw	r2, #2232	; 0x8b8
  622dac:	e18300d2 	ldrd	r0, [r3, r2]
  622db0:	e1cd00f8 	strd	r0, [sp, #8]
  622db4:	e3a00004 	mov	r0, #4	; 0x4
  622db8:	e1cd20d8 	ldrd	r2, [sp, #8]
  622dbc:	e3a01000 	mov	r1, #0	; 0x0
  622dc0:	e0022000 	and	r2, r2, r0
  622dc4:	e0033001 	and	r3, r3, r1
  622dc8:	e3520004 	cmp	r2, #4	; 0x4
  622dcc:	0a000063 	beq	622f60 <_ZN7Vehicle6UpdateEi+0x16b4>
  622dd0:	e5943000 	ldr	r3, [r4]
  622dd4:	e1a00004 	mov	r0, r4
  622dd8:	e3a0103f 	mov	r1, #63	; 0x3f
  622ddc:	e3a02000 	mov	r2, #0	; 0x0
  622de0:	e1a0e00f 	mov	lr, pc
  622de4:	e593f028 	ldr	pc, [r3, #40]
  622de8:	eafffe95 	b	622844 <_ZN7Vehicle6UpdateEi+0xf98>
  622dec:	42c80000 	.word	0x42c80000
  622df0:	43480000 	.word	0x43480000
  622df4:	000005b8 	.word	0x000005b8
  622df8:	000047e0 	.word	0x000047e0
  622dfc:	007325e0 	.word	0x007325e0
  622e00:	00001670 	.word	0x00001670
  622e04:	007324bc 	.word	0x007324bc
  622e08:	00003748 	.word	0x00003748
  622e0c:	007323ac 	.word	0x007323ac
  622e10:	eefd4ac8 	ftosizs	s9, s16
  622e14:	e51f301c 	ldr	r3, [pc, #-28]	; 622e00 <_ZN7Vehicle6UpdateEi+0x1554>
  622e18:	e7950003 	ldr	r0, [r5, r3]
  622e1c:	ee141a90 	fmrs	r1, s9
  622e20:	ebf8f541 	bl	46032c <_ZN18AchievementManager18recordVehicleSpeedEi>
  622e24:	eafffc5d 	b	621fa0 <_ZN7Vehicle6UpdateEi+0x6f4>
  622e28:	e1a0000a 	mov	r0, sl
  622e2c:	e1a01006 	mov	r1, r6
  622e30:	ebfc7d6a 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  622e34:	e3500000 	cmp	r0, #0	; 0x0
  622e38:	0afffe8d 	beq	622874 <_ZN7Vehicle6UpdateEi+0xfc8>
  622e3c:	e28d9e19 	add	r9, sp, #400	; 0x190
  622e40:	e5943000 	ldr	r3, [r4]
  622e44:	e1a00009 	mov	r0, r9
  622e48:	e1a01004 	mov	r1, r4
  622e4c:	e1a0e00f 	mov	lr, pc
  622e50:	e593f06c 	ldr	pc, [r3, #108]
  622e54:	e1a0000a 	mov	r0, sl
  622e58:	e1a01006 	mov	r1, r6
  622e5c:	e1a02009 	mov	r2, r9
  622e60:	ebfc7e66 	bl	542800 <_ZN12SoundManager12setSourcePosERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE>
  622e64:	e5d43794 	ldrb	r3, [r4, #1940]
  622e68:	e3530000 	cmp	r3, #0	; 0x0
  622e6c:	0afffe80 	beq	622874 <_ZN7Vehicle6UpdateEi+0xfc8>
  622e70:	e5d43793 	ldrb	r3, [r4, #1939]
  622e74:	e3530000 	cmp	r3, #0	; 0x0
  622e78:	0a000045 	beq	622f94 <_ZN7Vehicle6UpdateEi+0x16e8>
  622e7c:	e51f2080 	ldr	r2, [pc, #-128]	; 622e04 <_ZN7Vehicle6UpdateEi+0x1558>
  622e80:	e1a01006 	mov	r1, r6
  622e84:	e1a0000a 	mov	r0, sl
  622e88:	e08f2002 	add	r2, pc, r2
  622e8c:	ebfc7b5b 	bl	541c00 <_ZN12SoundManager24setInteractiveMusicStateERN3vox13EmitterHandleEPKc>
  622e90:	e3a03000 	mov	r3, #0	; 0x0
  622e94:	e5c43794 	strb	r3, [r4, #1940]
  622e98:	eafffe75 	b	622874 <_ZN7Vehicle6UpdateEi+0xfc8>
  622e9c:	ee077a90 	fmsr	s15, r7
  622ea0:	eef88ae7 	fsitos	s17, s15
  622ea4:	eafffe61 	b	622830 <_ZN7Vehicle6UpdateEi+0xf84>
  622ea8:	e1a01006 	mov	r1, r6
  622eac:	e5963000 	ldr	r3, [r6]
  622eb0:	e28d0f6d 	add	r0, sp, #436	; 0x1b4
  622eb4:	e1a0e00f 	mov	lr, pc
  622eb8:	e593f06c 	ldr	pc, [r3, #108]
  622ebc:	ed9d8a6d 	flds	s16, [sp, #436]
  622ec0:	eddd8a6e 	flds	s17, [sp, #440]
  622ec4:	ed9d9a6f 	flds	s18, [sp, #444]
  622ec8:	eafffe3e 	b	6227c8 <_ZN7Vehicle6UpdateEi+0xf1c>
  622ecc:	e5961430 	ldr	r1, [r6, #1072]
  622ed0:	e28d0d07 	add	r0, sp, #448	; 0x1c0
  622ed4:	eb01d681 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  622ed8:	ed9d8a70 	flds	s16, [sp, #448]
  622edc:	eddd8a71 	flds	s17, [sp, #452]
  622ee0:	ed9d9a72 	flds	s18, [sp, #456]
  622ee4:	eafffe37 	b	6227c8 <_ZN7Vehicle6UpdateEi+0xf1c>
  622ee8:	e3530000 	cmp	r3, #0	; 0x0
  622eec:	1afffe29 	bne	622798 <_ZN7Vehicle6UpdateEi+0xeec>
  622ef0:	e5963000 	ldr	r3, [r6]
  622ef4:	e1a00006 	mov	r0, r6
  622ef8:	e1a0e00f 	mov	lr, pc
  622efc:	e593f140 	ldr	pc, [r3, #320]
  622f00:	e1a03000 	mov	r3, r0
  622f04:	e1a01000 	mov	r1, r0
  622f08:	e28d0f76 	add	r0, sp, #472	; 0x1d8
  622f0c:	e5933000 	ldr	r3, [r3]
  622f10:	e1a0e00f 	mov	lr, pc
  622f14:	e593f06c 	ldr	pc, [r3, #108]
  622f18:	ed9d8a76 	flds	s16, [sp, #472]
  622f1c:	eddd8a77 	flds	s17, [sp, #476]
  622f20:	ed9d9a78 	flds	s18, [sp, #480]
  622f24:	eafffe27 	b	6227c8 <_ZN7Vehicle6UpdateEi+0xf1c>
  622f28:	e5943364 	ldr	r3, [r4, #868]
  622f2c:	e28d0f67 	add	r0, sp, #412	; 0x19c
  622f30:	e5931024 	ldr	r1, [r3, #36]
  622f34:	eb01d669 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  622f38:	eddd7a67 	flds	s15, [sp, #412]
  622f3c:	ee378ac8 	fsubs	s16, s15, s16
  622f40:	eddd7a68 	flds	s15, [sp, #416]
  622f44:	ee778ae8 	fsubs	s17, s15, s17
  622f48:	eddd7a69 	flds	s15, [sp, #420]
  622f4c:	ed8d8a2e 	fsts	s16, [sp, #184]
  622f50:	ee379ac9 	fsubs	s18, s15, s18
  622f54:	edcd8a2f 	fsts	s17, [sp, #188]
  622f58:	ed8d9a30 	fsts	s18, [sp, #192]
  622f5c:	eafffe27 	b	622800 <_ZN7Vehicle6UpdateEi+0xf54>
  622f60:	e3530000 	cmp	r3, #0	; 0x0
  622f64:	1affff99 	bne	622dd0 <_ZN7Vehicle6UpdateEi+0x1524>
  622f68:	e5943000 	ldr	r3, [r4]
  622f6c:	e1a00004 	mov	r0, r4
  622f70:	e3a0103f 	mov	r1, #63	; 0x3f
  622f74:	e3a02001 	mov	r2, #1	; 0x1
  622f78:	e1a0e00f 	mov	lr, pc
  622f7c:	e593f028 	ldr	pc, [r3, #40]
  622f80:	eafffe2f 	b	622844 <_ZN7Vehicle6UpdateEi+0xf98>
  622f84:	ee047a90 	fmsr	s9, r7
  622f88:	e51f8188 	ldr	r8, [pc, #-392]	; 622e08 <_ZN7Vehicle6UpdateEi+0x155c>
  622f8c:	eef88ae4 	fsitos	s17, s9
  622f90:	eafffe26 	b	622830 <_ZN7Vehicle6UpdateEi+0xf84>
  622f94:	e51f2190 	ldr	r2, [pc, #-400]	; 622e0c <_ZN7Vehicle6UpdateEi+0x1560>
  622f98:	e1a01006 	mov	r1, r6
  622f9c:	e1a0000a 	mov	r0, sl
  622fa0:	e08f2002 	add	r2, pc, r2
  622fa4:	ebfc7b15 	bl	541c00 <_ZN12SoundManager24setInteractiveMusicStateERN3vox13EmitterHandleEPKc>
  622fa8:	eaffffb8 	b	622e90 <_ZN7Vehicle6UpdateEi+0x15e4>

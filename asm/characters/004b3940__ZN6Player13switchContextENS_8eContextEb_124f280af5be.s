/* _ZN6Player13switchContextENS_8eContextEb
 * Player::switchContext(Player::eContext, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33055
 * Address: 0x004b3940  Size: 0x3f4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 33055
 * Status: analysis listing
 */

004b3940 <_ZN6Player13switchContextENS_8eContextEb>:
  4b3940:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4b3944:	e5906c14 	ldr	r6, [r0, #3092]
  4b3948:	e24dd030 	sub	sp, sp, #48	; 0x30
  4b394c:	e1a04000 	mov	r4, r0
  4b3950:	e1560001 	cmp	r6, r1
  4b3954:	e1a05001 	mov	r5, r1
  4b3958:	e1a07002 	mov	r7, r2
  4b395c:	0a00009d 	beq	4b3bd8 <_ZN6Player13switchContextENS_8eContextEb+0x298>
  4b3960:	ebfeb54d 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4b3964:	e5900004 	ldr	r0, [r0, #4]
  4b3968:	eb04654a 	bl	5cce98 <_ZNK7Mission8getStateEv>
  4b396c:	e3500005 	cmp	r0, #5	; 0x5
  4b3970:	0a000007 	beq	4b3994 <_ZN6Player13switchContextENS_8eContextEb+0x54>
  4b3974:	ebfb74a9 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4b3978:	e3a01000 	mov	r1, #0	; 0x0
  4b397c:	e5942c14 	ldr	r2, [r4, #3092]
  4b3980:	e3e03000 	mvn	r3, #0	; 0x0
  4b3984:	eb028d81 	bl	556f90 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi>
  4b3988:	e5845c14 	str	r5, [r4, #3092]
  4b398c:	ebfb74a3 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4b3990:	eb028da3 	bl	557024 <_ZN13ScriptManager19unlockFrozenScriptsEv>
  4b3994:	e5943024 	ldr	r3, [r4, #36]
  4b3998:	eddf7ad7 	flds	s15, [pc, #860]
  4b399c:	e5845c14 	str	r5, [r4, #3092]
  4b39a0:	edcd7a05 	fsts	s15, [sp, #20]
  4b39a4:	edcd7a07 	fsts	s15, [sp, #28]
  4b39a8:	edcd7a08 	fsts	s15, [sp, #32]
  4b39ac:	edcd7a09 	fsts	s15, [sp, #36]
  4b39b0:	edcd7a03 	fsts	s15, [sp, #12]
  4b39b4:	edcd7a04 	fsts	s15, [sp, #16]
  4b39b8:	eef77a00 	fconsts	s15, #112
  4b39bc:	e3530000 	cmp	r3, #0	; 0x0
  4b39c0:	edcd7a06 	fsts	s15, [sp, #24]
  4b39c4:	0a000018 	beq	4b3a2c <_ZN6Player13switchContextENS_8eContextEb+0xec>
  4b39c8:	e1a00003 	mov	r0, r3
  4b39cc:	e5933000 	ldr	r3, [r3]
  4b39d0:	e1a0e00f 	mov	lr, pc
  4b39d4:	e593f0a4 	ldr	pc, [r3, #164]
  4b39d8:	e5943024 	ldr	r3, [r4, #36]
  4b39dc:	e3530000 	cmp	r3, #0	; 0x0
  4b39e0:	edd07a00 	flds	s15, [r0]
  4b39e4:	edcd7a07 	fsts	s15, [sp, #28]
  4b39e8:	edd07a01 	flds	s15, [r0, #4]
  4b39ec:	edcd7a08 	fsts	s15, [sp, #32]
  4b39f0:	edd07a02 	flds	s15, [r0, #8]
  4b39f4:	edcd7a09 	fsts	s15, [sp, #36]
  4b39f8:	0a0000b5 	beq	4b3cd4 <_ZN6Player13switchContextENS_8eContextEb+0x394>
  4b39fc:	e1a00003 	mov	r0, r3
  4b3a00:	e5933000 	ldr	r3, [r3]
  4b3a04:	e1a0e00f 	mov	lr, pc
  4b3a08:	e593f09c 	ldr	pc, [r3, #156]
  4b3a0c:	edd07a00 	flds	s15, [r0]
  4b3a10:	edcd7a03 	fsts	s15, [sp, #12]
  4b3a14:	edd07a01 	flds	s15, [r0, #4]
  4b3a18:	edcd7a04 	fsts	s15, [sp, #16]
  4b3a1c:	edd07a02 	flds	s15, [r0, #8]
  4b3a20:	edcd7a05 	fsts	s15, [sp, #20]
  4b3a24:	edd07a03 	flds	s15, [r0, #12]
  4b3a28:	edcd7a06 	fsts	s15, [sp, #24]
  4b3a2c:	e59f32cc 	ldr	r3, [pc, #716]	; 4b3d00 <_ZN6Player13switchContextENS_8eContextEb+0x3c0>
  4b3a30:	e79f5003 	ldr	r5, [pc, r3]
  4b3a34:	e5958000 	ldr	r8, [r5]
  4b3a38:	e3580000 	cmp	r8, #0	; 0x0
  4b3a3c:	0a00009a 	beq	4b3cac <_ZN6Player13switchContextENS_8eContextEb+0x36c>
  4b3a40:	e1a00008 	mov	r0, r8
  4b3a44:	ebfe76dd 	bl	4515c0 <_ZN18WantedLevelManager16resetWantedLevelEv>
  4b3a48:	e5943c14 	ldr	r3, [r4, #3092]
  4b3a4c:	e2833fc1 	add	r3, r3, #772	; 0x304
  4b3a50:	e2833002 	add	r3, r3, #2	; 0x2
  4b3a54:	e0843103 	add	r3, r4, r3, lsl #2
  4b3a58:	e5935004 	ldr	r5, [r3, #4]
  4b3a5c:	e3550000 	cmp	r5, #0	; 0x0
  4b3a60:	0a00005e 	beq	4b3be0 <_ZN6Player13switchContextENS_8eContextEb+0x2a0>
  4b3a64:	e2831004 	add	r1, r3, #4	; 0x4
  4b3a68:	e2840024 	add	r0, r4, #36	; 0x24
  4b3a6c:	ebfd0ad8 	bl	3f65d4 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSERKS4_>
  4b3a70:	e5943c14 	ldr	r3, [r4, #3092]
  4b3a74:	e0833103 	add	r3, r3, r3, lsl #2
  4b3a78:	e0843183 	add	r3, r4, r3, lsl #3
  4b3a7c:	e5932c24 	ldr	r2, [r3, #3108]
  4b3a80:	e5842430 	str	r2, [r4, #1072]
  4b3a84:	e5932c28 	ldr	r2, [r3, #3112]
  4b3a88:	e5842434 	str	r2, [r4, #1076]
  4b3a8c:	e5932c2c 	ldr	r2, [r3, #3116]
  4b3a90:	e5842438 	str	r2, [r4, #1080]
  4b3a94:	e5932c30 	ldr	r2, [r3, #3120]
  4b3a98:	e584243c 	str	r2, [r4, #1084]
  4b3a9c:	e5932c34 	ldr	r2, [r3, #3124]
  4b3aa0:	e5842440 	str	r2, [r4, #1088]
  4b3aa4:	e5932c38 	ldr	r2, [r3, #3128]
  4b3aa8:	e5842444 	str	r2, [r4, #1092]
  4b3aac:	e5932c3c 	ldr	r2, [r3, #3132]
  4b3ab0:	e5842448 	str	r2, [r4, #1096]
  4b3ab4:	e5932c40 	ldr	r2, [r3, #3136]
  4b3ab8:	e584244c 	str	r2, [r4, #1100]
  4b3abc:	e5933c44 	ldr	r3, [r3, #3140]
  4b3ac0:	e5843450 	str	r3, [r4, #1104]
  4b3ac4:	e5943024 	ldr	r3, [r4, #36]
  4b3ac8:	e3530000 	cmp	r3, #0	; 0x0
  4b3acc:	0a000062 	beq	4b3c5c <_ZN6Player13switchContextENS_8eContextEb+0x31c>
  4b3ad0:	e1a00003 	mov	r0, r3
  4b3ad4:	e28d100c 	add	r1, sp, #12	; 0xc
  4b3ad8:	e5933000 	ldr	r3, [r3]
  4b3adc:	e1a0e00f 	mov	lr, pc
  4b3ae0:	e593f0a0 	ldr	pc, [r3, #160]
  4b3ae4:	e5943024 	ldr	r3, [r4, #36]
  4b3ae8:	e3530000 	cmp	r3, #0	; 0x0
  4b3aec:	0a000064 	beq	4b3c84 <_ZN6Player13switchContextENS_8eContextEb+0x344>
  4b3af0:	e1a00003 	mov	r0, r3
  4b3af4:	e28d101c 	add	r1, sp, #28	; 0x1c
  4b3af8:	e5933000 	ldr	r3, [r3]
  4b3afc:	e1a0e00f 	mov	lr, pc
  4b3b00:	e593f0a8 	ldr	pc, [r3, #168]
  4b3b04:	e5945880 	ldr	r5, [r4, #2176]
  4b3b08:	e59530a4 	ldr	r3, [r5, #164]
  4b3b0c:	e3530000 	cmp	r3, #0	; 0x0
  4b3b10:	0a000004 	beq	4b3b28 <_ZN6Player13switchContextENS_8eContextEb+0x1e8>
  4b3b14:	e3e02000 	mvn	r2, #0	; 0x0
  4b3b18:	e1a00003 	mov	r0, r3
  4b3b1c:	e5832000 	str	r2, [r3]
  4b3b20:	ebfb62cf 	bl	38c664 <_ZdlPv>
  4b3b24:	e5945880 	ldr	r5, [r4, #2176]
  4b3b28:	e59f11d4 	ldr	r1, [pc, #468]	; 4b3d04 <_ZN6Player13switchContextENS_8eContextEb+0x3c4>
  4b3b2c:	e300265d 	movw	r2, #1629	; 0x65d
  4b3b30:	e3a03001 	mov	r3, #1	; 0x1
  4b3b34:	e3a00014 	mov	r0, #20	; 0x14
  4b3b38:	e08f1001 	add	r1, pc, r1
  4b3b3c:	ebfb61da 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4b3b40:	e3a0e000 	mov	lr, #0	; 0x0
  4b3b44:	eddf7a6c 	flds	s15, [pc, #432]
  4b3b48:	e3a0104f 	mov	r1, #79	; 0x4f
  4b3b4c:	e3a0307d 	mov	r3, #125	; 0x7d
  4b3b50:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  4b3b54:	e580e00c 	str	lr, [r0, #12]
  4b3b58:	edc07a02 	fsts	s15, [r0, #8]
  4b3b5c:	edc07a01 	fsts	s15, [r0, #4]
  4b3b60:	e580e010 	str	lr, [r0, #16]
  4b3b64:	e5804000 	str	r4, [r0]
  4b3b68:	e1a0c000 	mov	ip, r0
  4b3b6c:	e585c0a4 	str	ip, [r5, #164]
  4b3b70:	e1a00004 	mov	r0, r4
  4b3b74:	e59fc18c 	ldr	ip, [pc, #396]	; 4b3d08 <_ZN6Player13switchContextENS_8eContextEb+0x3c8>
  4b3b78:	e58de004 	str	lr, [sp, #4]
  4b3b7c:	e79fc00c 	ldr	ip, [pc, ip]
  4b3b80:	e58dc000 	str	ip, [sp]
  4b3b84:	eb030dbd 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  4b3b88:	e1a00004 	mov	r0, r4
  4b3b8c:	eb02efe0 	bl	56fb14 <_ZN9Character15resetCollisionsEv>
  4b3b90:	ebfb5bd8 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b3b94:	e5941c14 	ldr	r1, [r4, #3092]
  4b3b98:	e2711001 	rsbs	r1, r1, #1	; 0x1
  4b3b9c:	33a01000 	movcc	r1, #0	; 0x0
  4b3ba0:	ebfdc1d8 	bl	424308 <_ZN11CHudManager8showCashEb>
  4b3ba4:	e3570000 	cmp	r7, #0	; 0x0
  4b3ba8:	0a00000a 	beq	4b3bd8 <_ZN6Player13switchContextENS_8eContextEb+0x298>
  4b3bac:	e3760001 	cmn	r6, #1	; 0x1
  4b3bb0:	0a000008 	beq	4b3bd8 <_ZN6Player13switchContextENS_8eContextEb+0x298>
  4b3bb4:	e28d4028 	add	r4, sp, #40	; 0x28
  4b3bb8:	e1a00004 	mov	r0, r4
  4b3bbc:	ebfe8e4f 	bl	457500 <_ZN8SaveGameC1Ev>
  4b3bc0:	ebfea201 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  4b3bc4:	e1a01000 	mov	r1, r0
  4b3bc8:	e1a00004 	mov	r0, r4
  4b3bcc:	ebfe8ea5 	bl	457668 <_ZN8SaveGame13SampleAndSaveEPKc>
  4b3bd0:	e1a00004 	mov	r0, r4
  4b3bd4:	ebfe8e64 	bl	45756c <_ZN8SaveGameD1Ev>
  4b3bd8:	e28dd030 	add	sp, sp, #48	; 0x30
  4b3bdc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4b3be0:	e2830004 	add	r0, r3, #4	; 0x4
  4b3be4:	e2841024 	add	r1, r4, #36	; 0x24
  4b3be8:	ebfd0a79 	bl	3f65d4 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSERKS4_>
  4b3bec:	e2841e42 	add	r1, r4, #1056	; 0x420
  4b3bf0:	e1a02005 	mov	r2, r5
  4b3bf4:	e3a03001 	mov	r3, #1	; 0x1
  4b3bf8:	e1a00004 	mov	r0, r4
  4b3bfc:	e281100c 	add	r1, r1, #12	; 0xc
  4b3c00:	eb02e9b2 	bl	56e2d0 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb>
  4b3c04:	e5943c14 	ldr	r3, [r4, #3092]
  4b3c08:	e5942430 	ldr	r2, [r4, #1072]
  4b3c0c:	e0833103 	add	r3, r3, r3, lsl #2
  4b3c10:	e0843183 	add	r3, r4, r3, lsl #3
  4b3c14:	e5832c24 	str	r2, [r3, #3108]
  4b3c18:	e5942434 	ldr	r2, [r4, #1076]
  4b3c1c:	e5832c28 	str	r2, [r3, #3112]
  4b3c20:	e5942438 	ldr	r2, [r4, #1080]
  4b3c24:	e5832c2c 	str	r2, [r3, #3116]
  4b3c28:	e594243c 	ldr	r2, [r4, #1084]
  4b3c2c:	e5832c30 	str	r2, [r3, #3120]
  4b3c30:	e5942440 	ldr	r2, [r4, #1088]
  4b3c34:	e5832c34 	str	r2, [r3, #3124]
  4b3c38:	e5942444 	ldr	r2, [r4, #1092]
  4b3c3c:	e5832c38 	str	r2, [r3, #3128]
  4b3c40:	e5942448 	ldr	r2, [r4, #1096]
  4b3c44:	e5832c3c 	str	r2, [r3, #3132]
  4b3c48:	e594244c 	ldr	r2, [r4, #1100]
  4b3c4c:	e5832c40 	str	r2, [r3, #3136]
  4b3c50:	e5942450 	ldr	r2, [r4, #1104]
  4b3c54:	e5832c44 	str	r2, [r3, #3140]
  4b3c58:	eaffff99 	b	4b3ac4 <_ZN6Player13switchContextENS_8eContextEb+0x184>
  4b3c5c:	e59f00a8 	ldr	r0, [pc, #168]	; 4b3d0c <_ZN6Player13switchContextENS_8eContextEb+0x3cc>
  4b3c60:	e3a010a6 	mov	r1, #166	; 0xa6
  4b3c64:	e59f20a4 	ldr	r2, [pc, #164]	; 4b3d10 <_ZN6Player13switchContextENS_8eContextEb+0x3d0>
  4b3c68:	e59f30a4 	ldr	r3, [pc, #164]	; 4b3d14 <_ZN6Player13switchContextENS_8eContextEb+0x3d4>
  4b3c6c:	e08f0000 	add	r0, pc, r0
  4b3c70:	e08f2002 	add	r2, pc, r2
  4b3c74:	e08f3003 	add	r3, pc, r3
  4b3c78:	ebfaf5c0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4b3c7c:	e5943024 	ldr	r3, [r4, #36]
  4b3c80:	eaffff92 	b	4b3ad0 <_ZN6Player13switchContextENS_8eContextEb+0x190>
  4b3c84:	e59f008c 	ldr	r0, [pc, #140]	; 4b3d18 <_ZN6Player13switchContextENS_8eContextEb+0x3d8>
  4b3c88:	e3a010a6 	mov	r1, #166	; 0xa6
  4b3c8c:	e59f2088 	ldr	r2, [pc, #136]	; 4b3d1c <_ZN6Player13switchContextENS_8eContextEb+0x3dc>
  4b3c90:	e59f3088 	ldr	r3, [pc, #136]	; 4b3d20 <_ZN6Player13switchContextENS_8eContextEb+0x3e0>
  4b3c94:	e08f0000 	add	r0, pc, r0
  4b3c98:	e08f2002 	add	r2, pc, r2
  4b3c9c:	e08f3003 	add	r3, pc, r3
  4b3ca0:	ebfaf5b6 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4b3ca4:	e5943024 	ldr	r3, [r4, #36]
  4b3ca8:	eaffff90 	b	4b3af0 <_ZN6Player13switchContextENS_8eContextEb+0x1b0>
  4b3cac:	e59f1070 	ldr	r1, [pc, #112]	; 4b3d24 <_ZN6Player13switchContextENS_8eContextEb+0x3e4>
  4b3cb0:	e3a02085 	mov	r2, #133	; 0x85
  4b3cb4:	e3a03001 	mov	r3, #1	; 0x1
  4b3cb8:	e3a00080 	mov	r0, #128	; 0x80
  4b3cbc:	e08f1001 	add	r1, pc, r1
  4b3cc0:	ebfb6179 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4b3cc4:	e1a08000 	mov	r8, r0
  4b3cc8:	ebfe7470 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  4b3ccc:	e5858000 	str	r8, [r5]
  4b3cd0:	eaffff5a 	b	4b3a40 <_ZN6Player13switchContextENS_8eContextEb+0x100>
  4b3cd4:	e59f004c 	ldr	r0, [pc, #76]	; 4b3d28 <_ZN6Player13switchContextENS_8eContextEb+0x3e8>
  4b3cd8:	e3a010a6 	mov	r1, #166	; 0xa6
  4b3cdc:	e59f2048 	ldr	r2, [pc, #72]	; 4b3d2c <_ZN6Player13switchContextENS_8eContextEb+0x3ec>
  4b3ce0:	e59f3048 	ldr	r3, [pc, #72]	; 4b3d30 <_ZN6Player13switchContextENS_8eContextEb+0x3f0>
  4b3ce4:	e08f0000 	add	r0, pc, r0
  4b3ce8:	e08f2002 	add	r2, pc, r2
  4b3cec:	e08f3003 	add	r3, pc, r3
  4b3cf0:	ebfaf5a2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4b3cf4:	e5943024 	ldr	r3, [r4, #36]
  4b3cf8:	eaffff3f 	b	4b39fc <_ZN6Player13switchContextENS_8eContextEb+0xbc>
  4b3cfc:	00000000 	.word	0x00000000
  4b3d00:	009d46c8 	.word	0x009d46c8
  4b3d04:	0088731c 	.word	0x0088731c
  4b3d08:	009d3c68 	.word	0x009d3c68
  4b3d0c:	00876128 	.word	0x00876128
  4b3d10:	00890e10 	.word	0x00890e10
  4b3d14:	0087615c 	.word	0x0087615c
  4b3d18:	00876100 	.word	0x00876100
  4b3d1c:	00890de8 	.word	0x00890de8
  4b3d20:	00876134 	.word	0x00876134
  4b3d24:	008762a8 	.word	0x008762a8
  4b3d28:	008760b0 	.word	0x008760b0
  4b3d2c:	00890d98 	.word	0x00890d98
  4b3d30:	008760e4 	.word	0x008760e4

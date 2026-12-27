/* _ZN7MiniMap22registerForMapTrackingEP11LevelObjectb
 * MiniMap::registerForMapTracking(LevelObject*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34837
 * Address: 0x00434978  Size: 0x2fc
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:MiniMap; source candidate from embedded path
 * Source file candidate: MiniMap.cpp
 * Section: .text
 * Alias symbol indices: 34837
 * Status: analysis listing
 */

00434978 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb>:
  434978:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  43497c:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  434980:	e1a07000 	mov	r7, r0
  434984:	e1a00001 	mov	r0, r1
  434988:	e1a05001 	mov	r5, r1
  43498c:	e58d2000 	str	r2, [sp]
  434990:	ebfe58c5 	bl	3cacac <_ZNK11LevelObject10getMapIconEv>
  434994:	e59f62cc 	ldr	r6, [pc, #716]	; 434c68 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0x2f0>
  434998:	e08f6006 	add	r6, pc, r6
  43499c:	e3700001 	cmn	r0, #1	; 0x1
  4349a0:	0a00002e 	beq	434a60 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0xe8>
  4349a4:	e1a02007 	mov	r2, r7
  4349a8:	e5b2407c 	ldr	r4, [r2, #124]!
  4349ac:	ea000003 	b	4349c0 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0x48>
  4349b0:	e5943014 	ldr	r3, [r4, #20]
  4349b4:	e1550003 	cmp	r5, r3
  4349b8:	0a000028 	beq	434a60 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0xe8>
  4349bc:	e5944000 	ldr	r4, [r4]
  4349c0:	e1520004 	cmp	r2, r4
  4349c4:	1afffff9 	bne	4349b0 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0x38>
  4349c8:	e5953008 	ldr	r3, [r5, #8]
  4349cc:	e3130020 	tst	r3, #32	; 0x20
  4349d0:	0a000022 	beq	434a60 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0xe8>
  4349d4:	e59f1290 	ldr	r1, [pc, #656]	; 434c6c <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0x2f4>
  4349d8:	e3a02080 	mov	r2, #128	; 0x80
  4349dc:	e3a03001 	mov	r3, #1	; 0x1
  4349e0:	e3a0002c 	mov	r0, #44	; 0x2c
  4349e4:	e08f1001 	add	r1, pc, r1
  4349e8:	ebfd5e2f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4349ec:	e58d0004 	str	r0, [sp, #4]
  4349f0:	eb06ca38 	bl	5e72d8 <_ZN10AnimObjectC1Ev>
  4349f4:	e597302c 	ldr	r3, [r7, #44]
  4349f8:	e1a00005 	mov	r0, r5
  4349fc:	e59d1004 	ldr	r1, [sp, #4]
  434a00:	e5813028 	str	r3, [r1, #40]
  434a04:	ebfe58a8 	bl	3cacac <_ZNK11LevelObject10getMapIconEv>
  434a08:	e3500024 	cmp	r0, #36	; 0x24
  434a0c:	0a000015 	beq	434a68 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0xf0>
  434a10:	e1a00005 	mov	r0, r5
  434a14:	ebfe58a4 	bl	3cacac <_ZNK11LevelObject10getMapIconEv>
  434a18:	e1a01000 	mov	r1, r0
  434a1c:	e59d0004 	ldr	r0, [sp, #4]
  434a20:	eb06ca6f 	bl	5e73e4 <_ZN10AnimObject7SetAnimEi>
  434a24:	e3a00020 	mov	r0, #32	; 0x20
  434a28:	ebfd5e4e 	bl	38c368 <_Z11CustomAllocj>
  434a2c:	e3700008 	cmn	r0, #8	; 0x8
  434a30:	0a000008 	beq	434a58 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0xe0>
  434a34:	e5805014 	str	r5, [r0, #20]
  434a38:	eddf7a89 	flds	s15, [pc, #548]
  434a3c:	e59d2004 	ldr	r2, [sp, #4]
  434a40:	edc07a04 	fsts	s15, [r0, #16]
  434a44:	e5802018 	str	r2, [r0, #24]
  434a48:	e59d3000 	ldr	r3, [sp]
  434a4c:	edc07a02 	fsts	s15, [r0, #8]
  434a50:	edc07a03 	fsts	s15, [r0, #12]
  434a54:	e5c0301c 	strb	r3, [r0, #28]
  434a58:	e1a01004 	mov	r1, r4
  434a5c:	eb201a6f 	bl	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  434a60:	e28dd04c 	add	sp, sp, #76	; 0x4c
  434a64:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  434a68:	e3a07000 	mov	r7, #0	; 0x0
  434a6c:	ebfd706b 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  434a70:	e28d1028 	add	r1, sp, #40	; 0x28
  434a74:	e1a02007 	mov	r2, r7
  434a78:	e58d7028 	str	r7, [sp, #40]
  434a7c:	e28da038 	add	sl, sp, #56	; 0x38
  434a80:	e58d7018 	str	r7, [sp, #24]
  434a84:	e58d702c 	str	r7, [sp, #44]
  434a88:	e58d7030 	str	r7, [sp, #48]
  434a8c:	eb048b0c 	bl	5576c4 <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb>
  434a90:	e59f31d8 	ldr	r3, [pc, #472]	; 434c70 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0x2f8>
  434a94:	e28d2044 	add	r2, sp, #68	; 0x44
  434a98:	e28d1034 	add	r1, sp, #52	; 0x34
  434a9c:	e58d2008 	str	r2, [sp, #8]
  434aa0:	e59d8028 	ldr	r8, [sp, #40]
  434aa4:	e28d2040 	add	r2, sp, #64	; 0x40
  434aa8:	e58d300c 	str	r3, [sp, #12]
  434aac:	e58d1020 	str	r1, [sp, #32]
  434ab0:	e58d2024 	str	r2, [sp, #36]
  434ab4:	e58d401c 	str	r4, [sp, #28]
  434ab8:	e58d6010 	str	r6, [sp, #16]
  434abc:	ea00000c 	b	434af4 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0x17c>
  434ac0:	e5943000 	ldr	r3, [r4]
  434ac4:	e1a00004 	mov	r0, r4
  434ac8:	e1a0e00f 	mov	lr, pc
  434acc:	e593f020 	ldr	pc, [r3, #32]
  434ad0:	e35000cf 	cmp	r0, #207	; 0xcf
  434ad4:	0a00000d 	beq	434b10 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0x198>
  434ad8:	e1a00004 	mov	r0, r4
  434adc:	e5943000 	ldr	r3, [r4]
  434ae0:	e1a0e00f 	mov	lr, pc
  434ae4:	e593f020 	ldr	pc, [r3, #32]
  434ae8:	e1500007 	cmp	r0, r7
  434aec:	0a000007 	beq	434b10 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0x198>
  434af0:	e2888004 	add	r8, r8, #4	; 0x4
  434af4:	e59d302c 	ldr	r3, [sp, #44]
  434af8:	e1530008 	cmp	r3, r8
  434afc:	0a000034 	beq	434bd4 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0x25c>
  434b00:	e3a06000 	mov	r6, #0	; 0x0
  434b04:	e3007105 	movw	r7, #261	; 0x105
  434b08:	e28d303c 	add	r3, sp, #60	; 0x3c
  434b0c:	e58d3014 	str	r3, [sp, #20]
  434b10:	e1a01006 	mov	r1, r6
  434b14:	e5980000 	ldr	r0, [r8]
  434b18:	eb013aaf 	bl	4835dc <_ZNK6Script11peekCommandEi>
  434b1c:	e2866001 	add	r6, r6, #1	; 0x1
  434b20:	e5903000 	ldr	r3, [r0]
  434b24:	e1a04000 	mov	r4, r0
  434b28:	e1a0e00f 	mov	lr, pc
  434b2c:	e593f020 	ldr	pc, [r3, #32]
  434b30:	e35000cf 	cmp	r0, #207	; 0xcf
  434b34:	1affffe1 	bne	434ac0 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0x148>
  434b38:	e1a00004 	mov	r0, r4
  434b3c:	eb076ed4 	bl	610694 <_ZNK14ScriptCommands19StoryWaitCheckpoint17getCheckpointNameEv>
  434b40:	e59d2008 	ldr	r2, [sp, #8]
  434b44:	e1a01000 	mov	r1, r0
  434b48:	e1a0000a 	mov	r0, sl
  434b4c:	ebff013d 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  434b50:	e1a0000a 	mov	r0, sl
  434b54:	eb04869d 	bl	5565d0 <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  434b58:	e59d2010 	ldr	r2, [sp, #16]
  434b5c:	e59d100c 	ldr	r1, [sp, #12]
  434b60:	e59d9038 	ldr	r9, [sp, #56]
  434b64:	e7923001 	ldr	r3, [r2, r1]
  434b68:	e249900c 	sub	r9, r9, #12	; 0xc
  434b6c:	e1590003 	cmp	r9, r3
  434b70:	e1a0b000 	mov	fp, r0
  434b74:	1a000031 	bne	434c40 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0x2c8>
  434b78:	e155000b 	cmp	r5, fp
  434b7c:	1affffcf 	bne	434ac0 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0x148>
  434b80:	ebfd7026 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  434b84:	e5981000 	ldr	r1, [r8]
  434b88:	eb04992c 	bl	55b040 <_ZNK13ScriptManager13getScriptNameEPK6Script>
  434b8c:	e59d2024 	ldr	r2, [sp, #36]
  434b90:	e1a01000 	mov	r1, r0
  434b94:	e59d0020 	ldr	r0, [sp, #32]
  434b98:	ebff012a 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  434b9c:	e59d2034 	ldr	r2, [sp, #52]
  434ba0:	e512000c 	ldr	r0, [r2, #-12]
  434ba4:	e3500000 	cmp	r0, #0	; 0x0
  434ba8:	1a000013 	bne	434bfc <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0x284>
  434bac:	e59d0004 	ldr	r0, [sp, #4]
  434bb0:	e3a01024 	mov	r1, #36	; 0x24
  434bb4:	eb06ca0a 	bl	5e73e4 <_ZN10AnimObject7SetAnimEi>
  434bb8:	e59d0034 	ldr	r0, [sp, #52]
  434bbc:	e3a03001 	mov	r3, #1	; 0x1
  434bc0:	e59d1014 	ldr	r1, [sp, #20]
  434bc4:	e240000c 	sub	r0, r0, #12	; 0xc
  434bc8:	e58d3018 	str	r3, [sp, #24]
  434bcc:	ebff4123 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  434bd0:	eaffffba 	b	434ac0 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0x148>
  434bd4:	e59d0028 	ldr	r0, [sp, #40]
  434bd8:	e59d401c 	ldr	r4, [sp, #28]
  434bdc:	e3500000 	cmp	r0, #0	; 0x0
  434be0:	0a000001 	beq	434bec <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0x274>
  434be4:	e3a01000 	mov	r1, #0	; 0x0
  434be8:	ebfd5de4 	bl	38c380 <_Z10CustomFreePvi>
  434bec:	e59d1018 	ldr	r1, [sp, #24]
  434bf0:	e3510000 	cmp	r1, #0	; 0x0
  434bf4:	0affff99 	beq	434a60 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0xe8>
  434bf8:	eaffff89 	b	434a24 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0xac>
  434bfc:	e1d230d0 	ldrsb	r3, [r2]
  434c00:	e3530053 	cmp	r3, #83	; 0x53
  434c04:	13a03001 	movne	r3, #1	; 0x1
  434c08:	0a000008 	beq	434c30 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0x2b8>
  434c0c:	e1530000 	cmp	r3, r0
  434c10:	e2833001 	add	r3, r3, #1	; 0x1
  434c14:	e0821003 	add	r1, r2, r3
  434c18:	0affffe3 	beq	434bac <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0x234>
  434c1c:	e15110d1 	ldrsb	r1, [r1, #-1]
  434c20:	e3510053 	cmp	r1, #83	; 0x53
  434c24:	1afffff8 	bne	434c0c <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0x294>
  434c28:	e3530000 	cmp	r3, #0	; 0x0
  434c2c:	0affffde 	beq	434bac <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0x234>
  434c30:	e59d0004 	ldr	r0, [sp, #4]
  434c34:	e3a01029 	mov	r1, #41	; 0x29
  434c38:	eb06c9e9 	bl	5e73e4 <_ZN10AnimObject7SetAnimEi>
  434c3c:	eaffffdd 	b	434bb8 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0x240>
  434c40:	e2890008 	add	r0, r9, #8	; 0x8
  434c44:	e3e01000 	mvn	r1, #0	; 0x0
  434c48:	eb213ca4 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  434c4c:	e3500000 	cmp	r0, #0	; 0x0
  434c50:	caffffc8 	bgt	434b78 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0x200>
  434c54:	e1a00009 	mov	r0, r9
  434c58:	e3a01000 	mov	r1, #0	; 0x0
  434c5c:	ebfd5dc7 	bl	38c380 <_Z10CustomFreePvi>
  434c60:	eaffffc4 	b	434b78 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0x200>
  434c64:	00000000 	.word	0x00000000
  434c68:	00a50b0c 	.word	0x00a50b0c
  434c6c:	00901c74 	.word	0x00901c74
  434c70:	000041b8 	.word	0x000041b8

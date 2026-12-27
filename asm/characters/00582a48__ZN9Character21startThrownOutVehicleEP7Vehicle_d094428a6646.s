/* _ZN9Character21startThrownOutVehicleEP7Vehicle
 * Character::startThrownOutVehicle(Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32002
 * Address: 0x00582a48  Size: 0x3d4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 32002
 * Status: analysis listing
 */

00582a48 <_ZN9Character21startThrownOutVehicleEP7Vehicle>:
  582a48:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  582a4c:	ed2d8b02 	vstmdb	sp!, {d8}
  582a50:	e1a04000 	mov	r4, r0
  582a54:	e24dd094 	sub	sp, sp, #148	; 0x94
  582a58:	e5903000 	ldr	r3, [r0]
  582a5c:	e1a05001 	mov	r5, r1
  582a60:	e1a0e00f 	mov	lr, pc
  582a64:	e593f13c 	ldr	pc, [r3, #316]
  582a68:	e59438a8 	ldr	r3, [r4, #2216]
  582a6c:	e5941704 	ldr	r1, [r4, #1796]
  582a70:	e59f6384 	ldr	r6, [pc, #900]	; 582dfc <_ZN9Character21startThrownOutVehicleEP7Vehicle+0x3b4>
  582a74:	e3530000 	cmp	r3, #0	; 0x0
  582a78:	e08f6006 	add	r6, pc, r6
  582a7c:	e58d100c 	str	r1, [sp, #12]
  582a80:	da000023 	ble	582b14 <_ZN9Character21startThrownOutVehicleEP7Vehicle+0xcc>
  582a84:	e59f2374 	ldr	r2, [pc, #884]	; 582e00 <_ZN9Character21startThrownOutVehicleEP7Vehicle+0x3b8>
  582a88:	e58d2008 	str	r2, [sp, #8]
  582a8c:	e5950050 	ldr	r0, [r5, #80]
  582a90:	e7962002 	ldr	r2, [r6, r2]
  582a94:	e1a03300 	lsl	r3, r0, #6
  582a98:	e5922010 	ldr	r2, [r2, #16]
  582a9c:	e0433180 	sub	r3, r3, r0, lsl #3
  582aa0:	e0823003 	add	r3, r2, r3
  582aa4:	e5933010 	ldr	r3, [r3, #16]
  582aa8:	e3530005 	cmp	r3, #5	; 0x5
  582aac:	0a000004 	beq	582ac4 <_ZN9Character21startThrownOutVehicleEP7Vehicle+0x7c>
  582ab0:	e3500005 	cmp	r0, #5	; 0x5
  582ab4:	0a000002 	beq	582ac4 <_ZN9Character21startThrownOutVehicleEP7Vehicle+0x7c>
  582ab8:	eb015fd1 	bl	5daa04 <_ZN17GameObjectManager9isJetpackEi>
  582abc:	e3500000 	cmp	r0, #0	; 0x0
  582ac0:	0a0000b2 	beq	582d90 <_ZN9Character21startThrownOutVehicleEP7Vehicle+0x348>
  582ac4:	e5943814 	ldr	r3, [r4, #2068]
  582ac8:	ed9f8ac8 	flds	s16, [pc, #800]
  582acc:	e28d1084 	add	r1, sp, #132	; 0x84
  582ad0:	e1a00003 	mov	r0, r3
  582ad4:	e5933000 	ldr	r3, [r3]
  582ad8:	e59330a8 	ldr	r3, [r3, #168]
  582adc:	ed8d8a21 	fsts	s16, [sp, #132]
  582ae0:	ed8d8a22 	fsts	s16, [sp, #136]
  582ae4:	ed8d8a23 	fsts	s16, [sp, #140]
  582ae8:	e12fff33 	blx	r3
  582aec:	e5943824 	ldr	r3, [r4, #2084]
  582af0:	e28d1078 	add	r1, sp, #120	; 0x78
  582af4:	e1a00003 	mov	r0, r3
  582af8:	e5933000 	ldr	r3, [r3]
  582afc:	e59330a8 	ldr	r3, [r3, #168]
  582b00:	ed8d8a20 	fsts	s16, [sp, #128]
  582b04:	ed8d8a1e 	fsts	s16, [sp, #120]
  582b08:	ed8d8a1f 	fsts	s16, [sp, #124]
  582b0c:	e12fff33 	blx	r3
  582b10:	ea000001 	b	582b1c <_ZN9Character21startThrownOutVehicleEP7Vehicle+0xd4>
  582b14:	e59f12e4 	ldr	r1, [pc, #740]	; 582e00 <_ZN9Character21startThrownOutVehicleEP7Vehicle+0x3b8>
  582b18:	e58d1008 	str	r1, [sp, #8]
  582b1c:	e30038b8 	movw	r3, #2232	; 0x8b8
  582b20:	e3a0a000 	mov	sl, #0	; 0x0
  582b24:	e3a0b002 	mov	fp, #2	; 0x2
  582b28:	e1a00004 	mov	r0, r4
  582b2c:	e18480d3 	ldrd	r8, [r4, r3]
  582b30:	e3a01001 	mov	r1, #1	; 0x1
  582b34:	e188800a 	orr	r8, r8, sl
  582b38:	e189900b 	orr	r9, r9, fp
  582b3c:	e3e0a000 	mvn	sl, #0	; 0x0
  582b40:	e3e0b001 	mvn	fp, #1	; 0x1
  582b44:	e008800a 	and	r8, r8, sl
  582b48:	e009900b 	and	r9, r9, fp
  582b4c:	e18480f3 	strd	r8, [r4, r3]
  582b50:	ebffc336 	bl	573830 <_ZN9Character15reparentToWorldEb>
  582b54:	e5943024 	ldr	r3, [r4, #36]
  582b58:	e3530000 	cmp	r3, #0	; 0x0
  582b5c:	0a00008f 	beq	582da0 <_ZN9Character21startThrownOutVehicleEP7Vehicle+0x358>
  582b60:	e1a00003 	mov	r0, r3
  582b64:	e5933000 	ldr	r3, [r3]
  582b68:	e1a0e00f 	mov	lr, pc
  582b6c:	e593f050 	ldr	pc, [r3, #80]
  582b70:	e28d701c 	add	r7, sp, #28	; 0x1c
  582b74:	e3a09000 	mov	r9, #0	; 0x0
  582b78:	e1a01000 	mov	r1, r0
  582b7c:	e1a00007 	mov	r0, r7
  582b80:	eb0058f8 	bl	598f68 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xcf4>
  582b84:	e5cd905c 	strb	r9, [sp, #92]
  582b88:	e28d006c 	add	r0, sp, #108	; 0x6c
  582b8c:	e5953000 	ldr	r3, [r5]
  582b90:	e1a01005 	mov	r1, r5
  582b94:	e1a0e00f 	mov	lr, pc
  582b98:	e593f06c 	ldr	pc, [r3, #108]
  582b9c:	e59db008 	ldr	fp, [sp, #8]
  582ba0:	e5953050 	ldr	r3, [r5, #80]
  582ba4:	eddd7a1d 	flds	s15, [sp, #116]
  582ba8:	edcd7a15 	fsts	s15, [sp, #84]
  582bac:	e796200b 	ldr	r2, [r6, fp]
  582bb0:	e1a01303 	lsl	r1, r3, #6
  582bb4:	e5922010 	ldr	r2, [r2, #16]
  582bb8:	e0413183 	sub	r3, r1, r3, lsl #3
  582bbc:	e0823003 	add	r3, r2, r3
  582bc0:	e5933010 	ldr	r3, [r3, #16]
  582bc4:	e3530006 	cmp	r3, #6	; 0x6
  582bc8:	0d9f7a89 	fldseq	s14, [pc, #548]
  582bcc:	05cd905c 	strbeq	r9, [sp, #92]
  582bd0:	0e777a87 	faddseq	s15, s15, s14
  582bd4:	0dcd7a15 	fstseq	s15, [sp, #84]
  582bd8:	e5940024 	ldr	r0, [r4, #36]
  582bdc:	e3500000 	cmp	r0, #0	; 0x0
  582be0:	0a000078 	beq	582dc8 <_ZN9Character21startThrownOutVehicleEP7Vehicle+0x380>
  582be4:	e1a01007 	mov	r1, r7
  582be8:	eb0453a5 	bl	697a84 <_ZN6glitch5scene10ISceneNode25setAbsoluteTransformationERKNS_4core8CMatrix4IfEE>
  582bec:	e3a02000 	mov	r2, #0	; 0x0
  582bf0:	e1a03002 	mov	r3, r2
  582bf4:	e594002c 	ldr	r0, [r4, #44]
  582bf8:	e595102c 	ldr	r1, [r5, #44]
  582bfc:	ebf978e8 	bl	3e0fa4 <_ZN16PhysicAttributes13SetPhysicInfoERKS_ii>
  582c00:	e30038b8 	movw	r3, #2232	; 0x8b8
  582c04:	e3a00402 	mov	r0, #33554432	; 0x2000000
  582c08:	e3a01000 	mov	r1, #0	; 0x0
  582c0c:	e18460d3 	ldrd	r6, [r4, r3]
  582c10:	e0062000 	and	r2, r6, r0
  582c14:	e0073001 	and	r3, r7, r1
  582c18:	e3520402 	cmp	r2, #33554432	; 0x2000000
  582c1c:	0a000054 	beq	582d74 <_ZN9Character21startThrownOutVehicleEP7Vehicle+0x32c>
  582c20:	e1a00005 	mov	r0, r5
  582c24:	e59d100c 	ldr	r1, [sp, #12]
  582c28:	eb029930 	bl	6290f0 <_ZNK7Vehicle21getThrownOutAnimationEi>
  582c2c:	e1a06000 	mov	r6, r0
  582c30:	e1a00004 	mov	r0, r4
  582c34:	e1a01006 	mov	r1, r6
  582c38:	ebffd13b 	bl	57712c <_ZNK9Character16isAnimationValidEi>
  582c3c:	e3500000 	cmp	r0, #0	; 0x0
  582c40:	1a00003b 	bne	582d34 <_ZN9Character21startThrownOutVehicleEP7Vehicle+0x2ec>
  582c44:	e5943000 	ldr	r3, [r4]
  582c48:	e28d5060 	add	r5, sp, #96	; 0x60
  582c4c:	e59d200c 	ldr	r2, [sp, #12]
  582c50:	e1a00005 	mov	r0, r5
  582c54:	e5941884 	ldr	r1, [r4, #2180]
  582c58:	e593607c 	ldr	r6, [r3, #124]
  582c5c:	eb029fe3 	bl	62abf0 <_ZNK7Vehicle15getDoorPositionEi>
  582c60:	e1a00004 	mov	r0, r4
  582c64:	e1a01005 	mov	r1, r5
  582c68:	e12fff36 	blx	r6
  582c6c:	e1a00004 	mov	r0, r4
  582c70:	ebff8e97 	bl	5666d4 <_ZN9Character23resetAnimationToMonitorEv>
  582c74:	e5942708 	ldr	r2, [r4, #1800]
  582c78:	e5943884 	ldr	r3, [r4, #2180]
  582c7c:	e3520000 	cmp	r2, #0	; 0x0
  582c80:	ba000006 	blt	582ca0 <_ZN9Character21startThrownOutVehicleEP7Vehicle+0x258>
  582c84:	e59317d0 	ldr	r1, [r3, #2000]
  582c88:	e1520001 	cmp	r2, r1
  582c8c:	b0822102 	addlt	r2, r2, r2, lsl #2
  582c90:	b3a01000 	movlt	r1, #0	; 0x0
  582c94:	b59337dc 	ldrlt	r3, [r3, #2012]
  582c98:	b7831102 	strlt	r1, [r3, r2, lsl #2]
  582c9c:	b5943884 	ldrlt	r3, [r4, #2180]
  582ca0:	e3a02000 	mov	r2, #0	; 0x0
  582ca4:	e5c4261f 	strb	r2, [r4, #1567]
  582ca8:	e3e02000 	mvn	r2, #0	; 0x0
  582cac:	e5842704 	str	r2, [r4, #1796]
  582cb0:	e5933050 	ldr	r3, [r3, #80]
  582cb4:	e3530024 	cmp	r3, #36	; 0x24
  582cb8:	0a000001 	beq	582cc4 <_ZN9Character21startThrownOutVehicleEP7Vehicle+0x27c>
  582cbc:	e1a00004 	mov	r0, r4
  582cc0:	ebffea64 	bl	57d658 <_ZN9Character8fallDownEv>
  582cc4:	e5941960 	ldr	r1, [r4, #2400]
  582cc8:	e3510000 	cmp	r1, #0	; 0x0
  582ccc:	0a000002 	beq	582cdc <_ZN9Character21startThrownOutVehicleEP7Vehicle+0x294>
  582cd0:	e1a00004 	mov	r0, r4
  582cd4:	e3a02001 	mov	r2, #1	; 0x1
  582cd8:	ebffe322 	bl	57b968 <_ZN9Character11setAttackedEP11LevelObjectb>
  582cdc:	e5943028 	ldr	r3, [r4, #40]
  582ce0:	e3530000 	cmp	r3, #0	; 0x0
  582ce4:	0a000005 	beq	582d00 <_ZN9Character21startThrownOutVehicleEP7Vehicle+0x2b8>
  582ce8:	e3e01000 	mvn	r1, #0	; 0x0
  582cec:	e5940884 	ldr	r0, [r4, #2180]
  582cf0:	ebf92242 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  582cf4:	e1a00004 	mov	r0, r4
  582cf8:	e3a01001 	mov	r1, #1	; 0x1
  582cfc:	ebf92309 	bl	3cb928 <_ZN11LevelObject19setHighlightVisibleEb>
  582d00:	e5942884 	ldr	r2, [r4, #2180]
  582d04:	e3a03000 	mov	r3, #0	; 0x0
  582d08:	e1a01003 	mov	r1, r3
  582d0c:	e3e0c000 	mvn	ip, #0	; 0x0
  582d10:	e1a00004 	mov	r0, r4
  582d14:	e584c704 	str	ip, [r4, #1796]
  582d18:	e5c23350 	strb	r3, [r2, #848]
  582d1c:	e5943000 	ldr	r3, [r4]
  582d20:	e1a0e00f 	mov	lr, pc
  582d24:	e593f13c 	ldr	pc, [r3, #316]
  582d28:	e28dd094 	add	sp, sp, #148	; 0x94
  582d2c:	ecbd8b02 	vldmia	sp!, {d8}
  582d30:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  582d34:	e1a00005 	mov	r0, r5
  582d38:	eb029963 	bl	6292cc <_ZNK7Vehicle9isOnWaterEv>
  582d3c:	e2505000 	subs	r5, r0, #0	; 0x0
  582d40:	1affffbf 	bne	582c44 <_ZN9Character21startThrownOutVehicleEP7Vehicle+0x1fc>
  582d44:	e1a02006 	mov	r2, r6
  582d48:	e1a00004 	mov	r0, r4
  582d4c:	e3a010b5 	mov	r1, #181	; 0xb5
  582d50:	e3a035fe 	mov	r3, #1065353216	; 0x3f800000
  582d54:	eddf7a27 	flds	s15, [pc, #156]
  582d58:	edcd7a00 	fsts	s15, [sp]
  582d5c:	ebffd132 	bl	57722c <_ZN9Character15setAnimationSetEiiff>
  582d60:	e1a00004 	mov	r0, r4
  582d64:	e1a02005 	mov	r2, r5
  582d68:	e3a010b5 	mov	r1, #181	; 0xb5
  582d6c:	ebff8e53 	bl	5666c0 <_ZN9Character21setAnimationToMonitorEib>
  582d70:	eaffffbf 	b	582c74 <_ZN9Character21startThrownOutVehicleEP7Vehicle+0x22c>
  582d74:	e3530000 	cmp	r3, #0	; 0x0
  582d78:	1affffa8 	bne	582c20 <_ZN9Character21startThrownOutVehicleEP7Vehicle+0x1d8>
  582d7c:	e1a00005 	mov	r0, r5
  582d80:	e5941708 	ldr	r1, [r4, #1800]
  582d84:	eb0298e9 	bl	629130 <_ZNK7Vehicle21getPushedOutAnimationEi>
  582d88:	e1a06000 	mov	r6, r0
  582d8c:	eaffffa7 	b	582c30 <_ZN9Character21startThrownOutVehicleEP7Vehicle+0x1e8>
  582d90:	e5953050 	ldr	r3, [r5, #80]
  582d94:	e3530f66 	cmp	r3, #408	; 0x198
  582d98:	1affff5f 	bne	582b1c <_ZN9Character21startThrownOutVehicleEP7Vehicle+0xd4>
  582d9c:	eaffff48 	b	582ac4 <_ZN9Character21startThrownOutVehicleEP7Vehicle+0x7c>
  582da0:	e59f005c 	ldr	r0, [pc, #92]	; 582e04 <_ZN9Character21startThrownOutVehicleEP7Vehicle+0x3bc>
  582da4:	e3a010a6 	mov	r1, #166	; 0xa6
  582da8:	e59f2058 	ldr	r2, [pc, #88]	; 582e08 <_ZN9Character21startThrownOutVehicleEP7Vehicle+0x3c0>
  582dac:	e59f3058 	ldr	r3, [pc, #88]	; 582e0c <_ZN9Character21startThrownOutVehicleEP7Vehicle+0x3c4>
  582db0:	e08f0000 	add	r0, pc, r0
  582db4:	e08f2002 	add	r2, pc, r2
  582db8:	e08f3003 	add	r3, pc, r3
  582dbc:	ebf7b96f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  582dc0:	e5943024 	ldr	r3, [r4, #36]
  582dc4:	eaffff65 	b	582b60 <_ZN9Character21startThrownOutVehicleEP7Vehicle+0x118>
  582dc8:	e59f0040 	ldr	r0, [pc, #64]	; 582e10 <_ZN9Character21startThrownOutVehicleEP7Vehicle+0x3c8>
  582dcc:	e3a010a6 	mov	r1, #166	; 0xa6
  582dd0:	e59f203c 	ldr	r2, [pc, #60]	; 582e14 <_ZN9Character21startThrownOutVehicleEP7Vehicle+0x3cc>
  582dd4:	e59f303c 	ldr	r3, [pc, #60]	; 582e18 <_ZN9Character21startThrownOutVehicleEP7Vehicle+0x3d0>
  582dd8:	e08f0000 	add	r0, pc, r0
  582ddc:	e08f2002 	add	r2, pc, r2
  582de0:	e08f3003 	add	r3, pc, r3
  582de4:	ebf7b965 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  582de8:	e5940024 	ldr	r0, [r4, #36]
  582dec:	eaffff7c 	b	582be4 <_ZN9Character21startThrownOutVehicleEP7Vehicle+0x19c>
  582df0:	00000000 	.word	0x00000000
  582df4:	42480000 	.word	0x42480000
  582df8:	42fa0000 	.word	0x42fa0000
  582dfc:	00902a2c 	.word	0x00902a2c
  582e00:	00003600 	.word	0x00003600
  582e04:	007a6fe4 	.word	0x007a6fe4
  582e08:	007ccbcc 	.word	0x007ccbcc
  582e0c:	007a7018 	.word	0x007a7018
  582e10:	007a6fbc 	.word	0x007a6fbc
  582e14:	007ccba4 	.word	0x007ccba4
  582e18:	007a6ff0 	.word	0x007a6ff0

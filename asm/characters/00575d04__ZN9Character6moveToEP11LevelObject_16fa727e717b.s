/* _ZN9Character6moveToEP11LevelObject
 * Character::moveTo(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29983
 * Address: 0x00575d04  Size: 0x320
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 29983
 * Status: analysis listing
 */

00575d04 <_ZN9Character6moveToEP11LevelObject>:
  575d04:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  575d08:	e1a04000 	mov	r4, r0
  575d0c:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  575d10:	e1a05001 	mov	r5, r1
  575d14:	e3a01000 	mov	r1, #0	; 0x0
  575d18:	ebffff4c 	bl	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
  575d1c:	e594383c 	ldr	r3, [r4, #2108]
  575d20:	e3530000 	cmp	r3, #0	; 0x0
  575d24:	0a0000a4 	beq	575fbc <_ZN9Character6moveToEP11LevelObject+0x2b8>
  575d28:	e5943670 	ldr	r3, [r4, #1648]
  575d2c:	e3130002 	tst	r3, #2	; 0x2
  575d30:	0a00006f 	beq	575ef4 <_ZN9Character6moveToEP11LevelObject+0x1f0>
  575d34:	e594183c 	ldr	r1, [r4, #2108]
  575d38:	e3510000 	cmp	r1, #0	; 0x0
  575d3c:	0a0000a5 	beq	575fd8 <_ZN9Character6moveToEP11LevelObject+0x2d4>
  575d40:	e5943000 	ldr	r3, [r4]
  575d44:	e1a00004 	mov	r0, r4
  575d48:	e3a02001 	mov	r2, #1	; 0x1
  575d4c:	e1a0e00f 	mov	lr, pc
  575d50:	e593f1dc 	ldr	pc, [r3, #476]
  575d54:	e5943884 	ldr	r3, [r4, #2180]
  575d58:	e3530000 	cmp	r3, #0	; 0x0
  575d5c:	0a000007 	beq	575d80 <_ZN9Character6moveToEP11LevelObject+0x7c>
  575d60:	e30038b8 	movw	r3, #2232	; 0x8b8
  575d64:	e3a00c01 	mov	r0, #256	; 0x100
  575d68:	e3a01000 	mov	r1, #0	; 0x0
  575d6c:	e18460d3 	ldrd	r6, [r4, r3]
  575d70:	e0062000 	and	r2, r6, r0
  575d74:	e0073001 	and	r3, r7, r1
  575d78:	e3520c01 	cmp	r2, #256	; 0x100
  575d7c:	0a000077 	beq	575f60 <_ZN9Character6moveToEP11LevelObject+0x25c>
  575d80:	e5d43554 	ldrb	r3, [r4, #1364]
  575d84:	e3530000 	cmp	r3, #0	; 0x0
  575d88:	1a00007b 	bne	575f7c <_ZN9Character6moveToEP11LevelObject+0x278>
  575d8c:	e595304c 	ldr	r3, [r5, #76]
  575d90:	e5d33020 	ldrb	r3, [r3, #32]
  575d94:	e3530000 	cmp	r3, #0	; 0x0
  575d98:	1a00003d 	bne	575e94 <_ZN9Character6moveToEP11LevelObject+0x190>
  575d9c:	e5943778 	ldr	r3, [r4, #1912]
  575da0:	e3530000 	cmp	r3, #0	; 0x0
  575da4:	1a000002 	bne	575db4 <_ZN9Character6moveToEP11LevelObject+0xb0>
  575da8:	e5943638 	ldr	r3, [r4, #1592]
  575dac:	e3530000 	cmp	r3, #0	; 0x0
  575db0:	0a000077 	beq	575f94 <_ZN9Character6moveToEP11LevelObject+0x290>
  575db4:	e1a00004 	mov	r0, r4
  575db8:	ebffe755 	bl	56fb14 <_ZN9Character15resetCollisionsEv>
  575dbc:	e1a00004 	mov	r0, r4
  575dc0:	e3a01000 	mov	r1, #0	; 0x0
  575dc4:	eb002af4 	bl	58099c <_ZN9Character11setClimbingEb>
  575dc8:	e5940430 	ldr	r0, [r4, #1072]
  575dcc:	e3500000 	cmp	r0, #0	; 0x0
  575dd0:	0a000007 	beq	575df4 <_ZN9Character6moveToEP11LevelObject+0xf0>
  575dd4:	e5903000 	ldr	r3, [r0]
  575dd8:	eddf7a8e 	flds	s15, [pc, #568]
  575ddc:	e28d100c 	add	r1, sp, #12	; 0xc
  575de0:	e59330a8 	ldr	r3, [r3, #168]
  575de4:	edcd7a05 	fsts	s15, [sp, #20]
  575de8:	edcd7a03 	fsts	s15, [sp, #12]
  575dec:	edcd7a04 	fsts	s15, [sp, #16]
  575df0:	e12fff33 	blx	r3
  575df4:	e59fc224 	ldr	ip, [pc, #548]	; 576020 <_ZN9Character6moveToEP11LevelObject+0x31c>
  575df8:	e3a0104f 	mov	r1, #79	; 0x4f
  575dfc:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  575e00:	e3a0307d 	mov	r3, #125	; 0x7d
  575e04:	e1a00004 	mov	r0, r4
  575e08:	e3a06000 	mov	r6, #0	; 0x0
  575e0c:	e79f700c 	ldr	r7, [pc, ip]
  575e10:	e58d6004 	str	r6, [sp, #4]
  575e14:	e58d7000 	str	r7, [sp]
  575e18:	eb000518 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  575e1c:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  575e20:	e3a0307d 	mov	r3, #125	; 0x7d
  575e24:	e1a00004 	mov	r0, r4
  575e28:	e3a01059 	mov	r1, #89	; 0x59
  575e2c:	e58d7000 	str	r7, [sp]
  575e30:	e58d6004 	str	r6, [sp, #4]
  575e34:	eb000511 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  575e38:	e3a03001 	mov	r3, #1	; 0x1
  575e3c:	eddf7a75 	flds	s15, [pc, #468]
  575e40:	ed9f7a75 	flds	s14, [pc, #468]
  575e44:	ee172a90 	fmrs	r2, s15
  575e48:	e5c46623 	strb	r6, [r4, #1571]
  575e4c:	e58426bc 	str	r2, [r4, #1724]
  575e50:	ee172a10 	fmrs	r2, s14
  575e54:	e5c43654 	strb	r3, [r4, #1620]
  575e58:	e5842658 	str	r2, [r4, #1624]
  575e5c:	ee172a90 	fmrs	r2, s15
  575e60:	e5c43520 	strb	r3, [r4, #1312]
  575e64:	e5c43521 	strb	r3, [r4, #1313]
  575e68:	e5c4665c 	strb	r6, [r4, #1628]
  575e6c:	e5846778 	str	r6, [r4, #1912]
  575e70:	e5c4666a 	strb	r6, [r4, #1642]
  575e74:	e5842660 	str	r2, [r4, #1632]
  575e78:	e5842664 	str	r2, [r4, #1636]
  575e7c:	e5842640 	str	r2, [r4, #1600]
  575e80:	e5842648 	str	r2, [r4, #1608]
  575e84:	e5842644 	str	r2, [r4, #1604]
  575e88:	e584264c 	str	r2, [r4, #1612]
  575e8c:	e5843650 	str	r3, [r4, #1616]
  575e90:	e5846638 	str	r6, [r4, #1592]
  575e94:	e1a00004 	mov	r0, r4
  575e98:	e3a01001 	mov	r1, #1	; 0x1
  575e9c:	ebfff663 	bl	573830 <_ZN9Character15reparentToWorldEb>
  575ea0:	e594002c 	ldr	r0, [r4, #44]
  575ea4:	ebf98600 	bl	3d76ac <_ZN16PhysicAttributes17ResetPlaneGroundsEv>
  575ea8:	e595304c 	ldr	r3, [r5, #76]
  575eac:	e5d33020 	ldrb	r3, [r3, #32]
  575eb0:	e3530000 	cmp	r3, #0	; 0x0
  575eb4:	0a000015 	beq	575f10 <_ZN9Character6moveToEP11LevelObject+0x20c>
  575eb8:	e59537d0 	ldr	r3, [r5, #2000]
  575ebc:	e3530000 	cmp	r3, #0	; 0x0
  575ec0:	da00001a 	ble	575f30 <_ZN9Character6moveToEP11LevelObject+0x22c>
  575ec4:	e59537dc 	ldr	r3, [r5, #2012]
  575ec8:	e5933000 	ldr	r3, [r3]
  575ecc:	e3530000 	cmp	r3, #0	; 0x0
  575ed0:	0a000016 	beq	575f30 <_ZN9Character6moveToEP11LevelObject+0x22c>
  575ed4:	e3a02000 	mov	r2, #0	; 0x0
  575ed8:	e1a00004 	mov	r0, r4
  575edc:	e1a01005 	mov	r1, r5
  575ee0:	e5943000 	ldr	r3, [r4]
  575ee4:	e1a0e00f 	mov	lr, pc
  575ee8:	e593f1dc 	ldr	pc, [r3, #476]
  575eec:	e28dd01c 	add	sp, sp, #28	; 0x1c
  575ef0:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  575ef4:	e3130004 	tst	r3, #4	; 0x4
  575ef8:	0affff95 	beq	575d54 <_ZN9Character6moveToEP11LevelObject+0x50>
  575efc:	e5943000 	ldr	r3, [r4]
  575f00:	e1a00004 	mov	r0, r4
  575f04:	e1a0e00f 	mov	lr, pc
  575f08:	e593f1e0 	ldr	pc, [r3, #480]
  575f0c:	eaffff90 	b	575d54 <_ZN9Character6moveToEP11LevelObject+0x50>
  575f10:	e1a01005 	mov	r1, r5
  575f14:	e1a00004 	mov	r0, r4
  575f18:	ebf9552e 	bl	3cb3d8 <_ZN11LevelObject6moveToEPS_>
  575f1c:	e1a00004 	mov	r0, r4
  575f20:	e3a01000 	mov	r1, #0	; 0x0
  575f24:	e3a02001 	mov	r2, #1	; 0x1
  575f28:	eb00131a 	bl	57ab98 <_ZN9Character16setMoveAnimationEfb>
  575f2c:	eaffffee 	b	575eec <_ZN9Character6moveToEP11LevelObject+0x1e8>
  575f30:	e30038b8 	movw	r3, #2232	; 0x8b8
  575f34:	e3a06301 	mov	r6, #67108864	; 0x4000000
  575f38:	e3a07000 	mov	r7, #0	; 0x0
  575f3c:	e3a02000 	mov	r2, #0	; 0x0
  575f40:	e18480d3 	ldrd	r8, [r4, r3]
  575f44:	e0080006 	and	r0, r8, r6
  575f48:	e0091007 	and	r1, r9, r7
  575f4c:	e3500301 	cmp	r0, #67108864	; 0x4000000
  575f50:	0a000016 	beq	575fb0 <_ZN9Character6moveToEP11LevelObject+0x2ac>
  575f54:	e3a02001 	mov	r2, #1	; 0x1
  575f58:	e6ef2072 	uxtb	r2, r2
  575f5c:	eaffffdd 	b	575ed8 <_ZN9Character6moveToEP11LevelObject+0x1d4>
  575f60:	e3530000 	cmp	r3, #0	; 0x0
  575f64:	1affff85 	bne	575d80 <_ZN9Character6moveToEP11LevelObject+0x7c>
  575f68:	e5943000 	ldr	r3, [r4]
  575f6c:	e1a00004 	mov	r0, r4
  575f70:	e1a0e00f 	mov	lr, pc
  575f74:	e593f1e0 	ldr	pc, [r3, #480]
  575f78:	eaffffc5 	b	575e94 <_ZN9Character6moveToEP11LevelObject+0x190>
  575f7c:	e5943000 	ldr	r3, [r4]
  575f80:	e1a00004 	mov	r0, r4
  575f84:	e3a01001 	mov	r1, #1	; 0x1
  575f88:	e1a0e00f 	mov	lr, pc
  575f8c:	e593f150 	ldr	pc, [r3, #336]
  575f90:	eaffff7d 	b	575d8c <_ZN9Character6moveToEP11LevelObject+0x88>
  575f94:	e5d43623 	ldrb	r3, [r4, #1571]
  575f98:	e3530000 	cmp	r3, #0	; 0x0
  575f9c:	1affff84 	bne	575db4 <_ZN9Character6moveToEP11LevelObject+0xb0>
  575fa0:	e5d43624 	ldrb	r3, [r4, #1572]
  575fa4:	e3530000 	cmp	r3, #0	; 0x0
  575fa8:	0affffb9 	beq	575e94 <_ZN9Character6moveToEP11LevelObject+0x190>
  575fac:	eaffff80 	b	575db4 <_ZN9Character6moveToEP11LevelObject+0xb0>
  575fb0:	e3510000 	cmp	r1, #0	; 0x0
  575fb4:	13a02001 	movne	r2, #1	; 0x1
  575fb8:	eaffffe6 	b	575f58 <_ZN9Character6moveToEP11LevelObject+0x254>
  575fbc:	e5943000 	ldr	r3, [r4]
  575fc0:	e1a00004 	mov	r0, r4
  575fc4:	e1a0e00f 	mov	lr, pc
  575fc8:	e593f140 	ldr	pc, [r3, #320]
  575fcc:	e3500000 	cmp	r0, #0	; 0x0
  575fd0:	1affff54 	bne	575d28 <_ZN9Character6moveToEP11LevelObject+0x24>
  575fd4:	eaffff5e 	b	575d54 <_ZN9Character6moveToEP11LevelObject+0x50>
  575fd8:	e5943000 	ldr	r3, [r4]
  575fdc:	e1a00004 	mov	r0, r4
  575fe0:	e1a0e00f 	mov	lr, pc
  575fe4:	e593f140 	ldr	pc, [r3, #320]
  575fe8:	e3500000 	cmp	r0, #0	; 0x0
  575fec:	0affff58 	beq	575d54 <_ZN9Character6moveToEP11LevelObject+0x50>
  575ff0:	e5943000 	ldr	r3, [r4]
  575ff4:	e1a00004 	mov	r0, r4
  575ff8:	e59361dc 	ldr	r6, [r3, #476]
  575ffc:	e1a0e00f 	mov	lr, pc
  576000:	e593f140 	ldr	pc, [r3, #320]
  576004:	e3a02001 	mov	r2, #1	; 0x1
  576008:	e1a01000 	mov	r1, r0
  57600c:	e1a00004 	mov	r0, r4
  576010:	e12fff36 	blx	r6
  576014:	eaffff4e 	b	575d54 <_ZN9Character6moveToEP11LevelObject+0x50>
  576018:	00000000 	.word	0x00000000
  57601c:	459c4000 	.word	0x459c4000
  576020:	009119d8 	.word	0x009119d8

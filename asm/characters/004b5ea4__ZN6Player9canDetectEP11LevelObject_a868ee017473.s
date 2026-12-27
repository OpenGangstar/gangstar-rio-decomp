/* _ZN6Player9canDetectEP11LevelObject
 * Player::canDetect(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25550
 * Address: 0x004b5ea4  Size: 0x3b0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 25550
 * Status: analysis listing
 */

004b5ea4 <_ZN6Player9canDetectEP11LevelObject>:
  4b5ea4:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  4b5ea8:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4b5eac:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  4b5eb0:	e1a05001 	mov	r5, r1
  4b5eb4:	e1a04000 	mov	r4, r0
  4b5eb8:	eb02d391 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4b5ebc:	e3500000 	cmp	r0, #0	; 0x0
  4b5ec0:	1a00003f 	bne	4b5fc4 <_ZN6Player9canDetectEP11LevelObject+0x120>
  4b5ec4:	e5943850 	ldr	r3, [r4, #2128]
  4b5ec8:	e3530000 	cmp	r3, #0	; 0x0
  4b5ecc:	0a00002b 	beq	4b5f80 <_ZN6Player9canDetectEP11LevelObject+0xdc>
  4b5ed0:	e593204c 	ldr	r2, [r3, #76]
  4b5ed4:	e3a06002 	mov	r6, #2	; 0x2
  4b5ed8:	e3a07000 	mov	r7, #0	; 0x0
  4b5edc:	e1c281d8 	ldrd	r8, [r2, #24]
  4b5ee0:	e0080006 	and	r0, r8, r6
  4b5ee4:	e0091007 	and	r1, r9, r7
  4b5ee8:	e1902001 	orrs	r2, r0, r1
  4b5eec:	1a000085 	bne	4b6108 <_ZN6Player9canDetectEP11LevelObject+0x264>
  4b5ef0:	e28d000c 	add	r0, sp, #12	; 0xc
  4b5ef4:	e1a01004 	mov	r1, r4
  4b5ef8:	e5943000 	ldr	r3, [r4]
  4b5efc:	e1a0e00f 	mov	lr, pc
  4b5f00:	e593f06c 	ldr	pc, [r3, #108]
  4b5f04:	e5953000 	ldr	r3, [r5]
  4b5f08:	e1a0000d 	mov	r0, sp
  4b5f0c:	e1a01005 	mov	r1, r5
  4b5f10:	e1a0e00f 	mov	lr, pc
  4b5f14:	e593f06c 	ldr	pc, [r3, #108]
  4b5f18:	e3a01000 	mov	r1, #0	; 0x0
  4b5f1c:	e1a00004 	mov	r0, r4
  4b5f20:	eddd7a01 	flds	s15, [sp, #4]
  4b5f24:	ed9d8a04 	flds	s16, [sp, #16]
  4b5f28:	eddd8a03 	flds	s17, [sp, #12]
  4b5f2c:	ee388a67 	fsubs	s16, s16, s15
  4b5f30:	ed9d9a05 	flds	s18, [sp, #20]
  4b5f34:	eddd7a00 	flds	s15, [sp]
  4b5f38:	ee788ae7 	fsubs	s17, s17, s15
  4b5f3c:	eddd7a02 	flds	s15, [sp, #8]
  4b5f40:	ee399a67 	fsubs	s18, s18, s15
  4b5f44:	eb032814 	bl	57ff9c <_ZNK9Character14getWeaponRangeEP11LevelObject>
  4b5f48:	e3a01000 	mov	r1, #0	; 0x0
  4b5f4c:	e1a06000 	mov	r6, r0
  4b5f50:	e1a00004 	mov	r0, r4
  4b5f54:	eb032810 	bl	57ff9c <_ZNK9Character14getWeaponRangeEP11LevelObject>
  4b5f58:	ee687a08 	fmuls	s15, s16, s16
  4b5f5c:	ee487aa8 	fmacs	s15, s17, s17
  4b5f60:	e0000690 	mul	r0, r0, r6
  4b5f64:	ee497a09 	fmacs	s15, s18, s18
  4b5f68:	e1a00080 	lsl	r0, r0, #1
  4b5f6c:	ee070a10 	fmsr	s14, r0
  4b5f70:	eeb87ac7 	fsitos	s14, s14
  4b5f74:	eeb47ae7 	fcmpes	s14, s15
  4b5f78:	eef1fa10 	fmstat
  4b5f7c:	4a00000e 	bmi	4b5fbc <_ZN6Player9canDetectEP11LevelObject+0x118>
  4b5f80:	e1a00004 	mov	r0, r4
  4b5f84:	e1a01005 	mov	r1, r5
  4b5f88:	eb032476 	bl	57f168 <_ZN9Character9canDetectEP11LevelObject>
  4b5f8c:	e28dd04c 	add	sp, sp, #76	; 0x4c
  4b5f90:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4b5f94:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  4b5f98:	e3530000 	cmp	r3, #0	; 0x0
  4b5f9c:	1a000073 	bne	4b6170 <_ZN6Player9canDetectEP11LevelObject+0x2cc>
  4b5fa0:	e5953000 	ldr	r3, [r5]
  4b5fa4:	e1a00005 	mov	r0, r5
  4b5fa8:	e1a0e00f 	mov	lr, pc
  4b5fac:	e593f140 	ldr	pc, [r3, #320]
  4b5fb0:	ebfc5d4f 	bl	3cd4f4 <_ZN11LevelObject17isVisibleOnScreenEv>
  4b5fb4:	e3500000 	cmp	r0, #0	; 0x0
  4b5fb8:	1a00006c 	bne	4b6170 <_ZN6Player9canDetectEP11LevelObject+0x2cc>
  4b5fbc:	e3a00000 	mov	r0, #0	; 0x0
  4b5fc0:	eafffff1 	b	4b5f8c <_ZN6Player9canDetectEP11LevelObject+0xe8>
  4b5fc4:	e5943000 	ldr	r3, [r4]
  4b5fc8:	e1a00004 	mov	r0, r4
  4b5fcc:	e1a0e00f 	mov	lr, pc
  4b5fd0:	e593f140 	ldr	pc, [r3, #320]
  4b5fd4:	e1550000 	cmp	r5, r0
  4b5fd8:	0afffff7 	beq	4b5fbc <_ZN6Player9canDetectEP11LevelObject+0x118>
  4b5fdc:	e595304c 	ldr	r3, [r5, #76]
  4b5fe0:	e3a01000 	mov	r1, #0	; 0x0
  4b5fe4:	e3a00002 	mov	r0, #2	; 0x2
  4b5fe8:	e1c361d8 	ldrd	r6, [r3, #24]
  4b5fec:	e0062000 	and	r2, r6, r0
  4b5ff0:	e0073001 	and	r3, r7, r1
  4b5ff4:	e1921003 	orrs	r1, r2, r3
  4b5ff8:	1a00004a 	bne	4b6128 <_ZN6Player9canDetectEP11LevelObject+0x284>
  4b5ffc:	e5943884 	ldr	r3, [r4, #2180]
  4b6000:	eddf7a92 	flds	s15, [pc, #584]
  4b6004:	edcd7a11 	fsts	s15, [sp, #68]
  4b6008:	edcd7a0f 	fsts	s15, [sp, #60]
  4b600c:	e3530000 	cmp	r3, #0	; 0x0
  4b6010:	edcd7a10 	fsts	s15, [sp, #64]
  4b6014:	0a000007 	beq	4b6038 <_ZN6Player9canDetectEP11LevelObject+0x194>
  4b6018:	e30038b8 	movw	r3, #2232	; 0x8b8
  4b601c:	e3a00c01 	mov	r0, #256	; 0x100
  4b6020:	e3a01000 	mov	r1, #0	; 0x0
  4b6024:	e18460d3 	ldrd	r6, [r4, r3]
  4b6028:	e0062000 	and	r2, r6, r0
  4b602c:	e0073001 	and	r3, r7, r1
  4b6030:	e3520c01 	cmp	r2, #256	; 0x100
  4b6034:	0a000072 	beq	4b6204 <_ZN6Player9canDetectEP11LevelObject+0x360>
  4b6038:	e595304c 	ldr	r3, [r5, #76]
  4b603c:	e5d33020 	ldrb	r3, [r3, #32]
  4b6040:	e3530000 	cmp	r3, #0	; 0x0
  4b6044:	0a000002 	beq	4b6054 <_ZN6Player9canDetectEP11LevelObject+0x1b0>
  4b6048:	e5953008 	ldr	r3, [r5, #8]
  4b604c:	e3130a02 	tst	r3, #8192	; 0x2000
  4b6050:	1a000061 	bne	4b61dc <_ZN6Player9canDetectEP11LevelObject+0x338>
  4b6054:	e5953000 	ldr	r3, [r5]
  4b6058:	e28d0024 	add	r0, sp, #36	; 0x24
  4b605c:	e1a01005 	mov	r1, r5
  4b6060:	e1a0e00f 	mov	lr, pc
  4b6064:	e593f06c 	ldr	pc, [r3, #108]
  4b6068:	eddd7a09 	flds	s15, [sp, #36]
  4b606c:	edcd7a0f 	fsts	s15, [sp, #60]
  4b6070:	eddd7a0a 	flds	s15, [sp, #40]
  4b6074:	edcd7a10 	fsts	s15, [sp, #64]
  4b6078:	eddd7a0b 	flds	s15, [sp, #44]
  4b607c:	edcd7a11 	fsts	s15, [sp, #68]
  4b6080:	e28d6018 	add	r6, sp, #24	; 0x18
  4b6084:	e5943000 	ldr	r3, [r4]
  4b6088:	e1a00006 	mov	r0, r6
  4b608c:	e1a01004 	mov	r1, r4
  4b6090:	e1a0e00f 	mov	lr, pc
  4b6094:	e593f06c 	ldr	pc, [r3, #108]
  4b6098:	e1a00006 	mov	r0, r6
  4b609c:	e28d103c 	add	r1, sp, #60	; 0x3c
  4b60a0:	ebfcfb4a 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  4b60a4:	e3a01000 	mov	r1, #0	; 0x0
  4b60a8:	ee080a10 	fmsr	s16, r0
  4b60ac:	e1a00004 	mov	r0, r4
  4b60b0:	eb0327b9 	bl	57ff9c <_ZNK9Character14getWeaponRangeEP11LevelObject>
  4b60b4:	e3a01000 	mov	r1, #0	; 0x0
  4b60b8:	e1a06000 	mov	r6, r0
  4b60bc:	e1a00004 	mov	r0, r4
  4b60c0:	eb0327b5 	bl	57ff9c <_ZNK9Character14getWeaponRangeEP11LevelObject>
  4b60c4:	e0060096 	mul	r6, r6, r0
  4b60c8:	ee076a90 	fmsr	s15, r6
  4b60cc:	eef87ae7 	fsitos	s15, s15
  4b60d0:	eeb48ae7 	fcmpes	s16, s15
  4b60d4:	eef1fa10 	fmstat
  4b60d8:	caffffb7 	bgt	4b5fbc <_ZN6Player9canDetectEP11LevelObject+0x118>
  4b60dc:	e5943960 	ldr	r3, [r4, #2400]
  4b60e0:	e1550003 	cmp	r5, r3
  4b60e4:	0a000051 	beq	4b6230 <_ZN6Player9canDetectEP11LevelObject+0x38c>
  4b60e8:	ebfb5282 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b60ec:	e1a01005 	mov	r1, r5
  4b60f0:	e59000bc 	ldr	r0, [r0, #188]
  4b60f4:	ebfe07a7 	bl	437f98 <_ZNK9HudScreen23isInsideScreenInnerZoneEP11LevelObject>
  4b60f8:	e3500000 	cmp	r0, #0	; 0x0
  4b60fc:	0a000032 	beq	4b61cc <_ZN6Player9canDetectEP11LevelObject+0x328>
  4b6100:	e3a00001 	mov	r0, #1	; 0x1
  4b6104:	eaffffa0 	b	4b5f8c <_ZN6Player9canDetectEP11LevelObject+0xe8>
  4b6108:	e5932960 	ldr	r2, [r3, #2400]
  4b610c:	e1550002 	cmp	r5, r2
  4b6110:	0afffffa 	beq	4b6100 <_ZN6Player9canDetectEP11LevelObject+0x25c>
  4b6114:	e5952960 	ldr	r2, [r5, #2400]
  4b6118:	e1530002 	cmp	r3, r2
  4b611c:	1affff73 	bne	4b5ef0 <_ZN6Player9canDetectEP11LevelObject+0x4c>
  4b6120:	e3a00001 	mov	r0, #1	; 0x1
  4b6124:	eaffff98 	b	4b5f8c <_ZN6Player9canDetectEP11LevelObject+0xe8>
  4b6128:	e1a00005 	mov	r0, r5
  4b612c:	ebfc563a 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  4b6130:	e3500000 	cmp	r0, #0	; 0x0
  4b6134:	1a000035 	bne	4b6210 <_ZN6Player9canDetectEP11LevelObject+0x36c>
  4b6138:	e5953850 	ldr	r3, [r5, #2128]
  4b613c:	e1540003 	cmp	r4, r3
  4b6140:	0affff9d 	beq	4b5fbc <_ZN6Player9canDetectEP11LevelObject+0x118>
  4b6144:	e5953884 	ldr	r3, [r5, #2180]
  4b6148:	e3530000 	cmp	r3, #0	; 0x0
  4b614c:	0a000007 	beq	4b6170 <_ZN6Player9canDetectEP11LevelObject+0x2cc>
  4b6150:	e30038b8 	movw	r3, #2232	; 0x8b8
  4b6154:	e3a00c01 	mov	r0, #256	; 0x100
  4b6158:	e3a01000 	mov	r1, #0	; 0x0
  4b615c:	e18560d3 	ldrd	r6, [r5, r3]
  4b6160:	e0062000 	and	r2, r6, r0
  4b6164:	e0073001 	and	r3, r7, r1
  4b6168:	e3520c01 	cmp	r2, #256	; 0x100
  4b616c:	0affff89 	beq	4b5f98 <_ZN6Player9canDetectEP11LevelObject+0xf4>
  4b6170:	e1a00005 	mov	r0, r5
  4b6174:	ebfc5cde 	bl	3cd4f4 <_ZN11LevelObject17isVisibleOnScreenEv>
  4b6178:	e3500000 	cmp	r0, #0	; 0x0
  4b617c:	0affff8e 	beq	4b5fbc <_ZN6Player9canDetectEP11LevelObject+0x118>
  4b6180:	e5943960 	ldr	r3, [r4, #2400]
  4b6184:	e3530000 	cmp	r3, #0	; 0x0
  4b6188:	0a000001 	beq	4b6194 <_ZN6Player9canDetectEP11LevelObject+0x2f0>
  4b618c:	e1550003 	cmp	r5, r3
  4b6190:	1affff99 	bne	4b5ffc <_ZN6Player9canDetectEP11LevelObject+0x158>
  4b6194:	e59539c4 	ldr	r3, [r5, #2500]
  4b6198:	e3530000 	cmp	r3, #0	; 0x0
  4b619c:	0affff96 	beq	4b5ffc <_ZN6Player9canDetectEP11LevelObject+0x158>
  4b61a0:	e5953000 	ldr	r3, [r5]
  4b61a4:	e1a00005 	mov	r0, r5
  4b61a8:	e1a0e00f 	mov	lr, pc
  4b61ac:	e593f164 	ldr	pc, [r3, #356]
  4b61b0:	ebfe4f4a 	bl	449ee0 <_ZNK6Weapon7isMeleeEv>
  4b61b4:	e3500000 	cmp	r0, #0	; 0x0
  4b61b8:	0affff8f 	beq	4b5ffc <_ZN6Player9canDetectEP11LevelObject+0x158>
  4b61bc:	e5953960 	ldr	r3, [r5, #2400]
  4b61c0:	e1540003 	cmp	r4, r3
  4b61c4:	1affff8c 	bne	4b5ffc <_ZN6Player9canDetectEP11LevelObject+0x158>
  4b61c8:	eaffffcc 	b	4b6100 <_ZN6Player9canDetectEP11LevelObject+0x25c>
  4b61cc:	e1a00004 	mov	r0, r4
  4b61d0:	e1a01005 	mov	r1, r5
  4b61d4:	eb0327b2 	bl	5800a4 <_ZNK9Character8canMeleeEP11LevelObject>
  4b61d8:	eaffff6b 	b	4b5f8c <_ZN6Player9canDetectEP11LevelObject+0xe8>
  4b61dc:	e28d0030 	add	r0, sp, #48	; 0x30
  4b61e0:	e1a01004 	mov	r1, r4
  4b61e4:	eb02d8fa 	bl	56c5d4 <_ZNK9Character19getCoverDestinationEv>
  4b61e8:	eddd7a0c 	flds	s15, [sp, #48]
  4b61ec:	edcd7a0f 	fsts	s15, [sp, #60]
  4b61f0:	eddd7a0d 	flds	s15, [sp, #52]
  4b61f4:	edcd7a10 	fsts	s15, [sp, #64]
  4b61f8:	eddd7a0e 	flds	s15, [sp, #56]
  4b61fc:	edcd7a11 	fsts	s15, [sp, #68]
  4b6200:	eaffff9e 	b	4b6080 <_ZN6Player9canDetectEP11LevelObject+0x1dc>
  4b6204:	e3530000 	cmp	r3, #0	; 0x0
  4b6208:	1affff8a 	bne	4b6038 <_ZN6Player9canDetectEP11LevelObject+0x194>
  4b620c:	eaffff90 	b	4b6054 <_ZN6Player9canDetectEP11LevelObject+0x1b0>
  4b6210:	ebfb68af 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  4b6214:	e59418d0 	ldr	r1, [r4, #2256]
  4b6218:	e59528d0 	ldr	r2, [r5, #2256]
  4b621c:	ebff4fbf 	bl	48a120 <_ZN15FactionsManager10isFriendlyEii>
  4b6220:	e3500000 	cmp	r0, #0	; 0x0
  4b6224:	0affffc3 	beq	4b6138 <_ZN6Player9canDetectEP11LevelObject+0x294>
  4b6228:	e3a00000 	mov	r0, #0	; 0x0
  4b622c:	eaffff56 	b	4b5f8c <_ZN6Player9canDetectEP11LevelObject+0xe8>
  4b6230:	ebfb5230 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b6234:	e1a01005 	mov	r1, r5
  4b6238:	e59000bc 	ldr	r0, [r0, #188]
  4b623c:	ebfe0762 	bl	437fcc <_ZNK9HudScreen23isInsideScreenOuterZoneEP11LevelObject>
  4b6240:	e3500000 	cmp	r0, #0	; 0x0
  4b6244:	0affffa7 	beq	4b60e8 <_ZN6Player9canDetectEP11LevelObject+0x244>
  4b6248:	e3a00001 	mov	r0, #1	; 0x1
  4b624c:	eaffff4e 	b	4b5f8c <_ZN6Player9canDetectEP11LevelObject+0xe8>
  4b6250:	00000000 	.word	0x00000000

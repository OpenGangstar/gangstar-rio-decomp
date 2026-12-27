/* _ZN9Character14notifyAttackedEP11LevelObject
 * Character::notifyAttacked(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17938
 * Address: 0x00591db4  Size: 0x4c4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 17938
 * Status: analysis listing
 */

00591db4 <_ZN9Character14notifyAttackedEP11LevelObject>:
  591db4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  591db8:	ed2d8b02 	vstmdb	sp!, {d8}
  591dbc:	e2517000 	subs	r7, r1, #0	; 0x0
  591dc0:	e59f6474 	ldr	r6, [pc, #1140]	; 59223c <_ZN9Character14notifyAttackedEP11LevelObject+0x488>
  591dc4:	e24dd094 	sub	sp, sp, #148	; 0x94
  591dc8:	e1a05000 	mov	r5, r0
  591dcc:	e08f6006 	add	r6, pc, r6
  591dd0:	0a00001b 	beq	591e44 <_ZN9Character14notifyAttackedEP11LevelObject+0x90>
  591dd4:	e597304c 	ldr	r3, [r7, #76]
  591dd8:	e3a01000 	mov	r1, #0	; 0x0
  591ddc:	e3a00002 	mov	r0, #2	; 0x2
  591de0:	e1c381d8 	ldrd	r8, [r3, #24]
  591de4:	e0082000 	and	r2, r8, r0
  591de8:	e0093001 	and	r3, r9, r1
  591dec:	e1921003 	orrs	r1, r2, r3
  591df0:	0a000013 	beq	591e44 <_ZN9Character14notifyAttackedEP11LevelObject+0x90>
  591df4:	e59f3444 	ldr	r3, [pc, #1092]	; 592240 <_ZN9Character14notifyAttackedEP11LevelObject+0x48c>
  591df8:	e7964003 	ldr	r4, [r6, r3]
  591dfc:	e5940000 	ldr	r0, [r4]
  591e00:	e3500000 	cmp	r0, #0	; 0x0
  591e04:	0a0000fa 	beq	5921f4 <_ZN9Character14notifyAttackedEP11LevelObject+0x440>
  591e08:	e59518d0 	ldr	r1, [r5, #2256]
  591e0c:	e59728d0 	ldr	r2, [r7, #2256]
  591e10:	ebfbe0c2 	bl	48a120 <_ZN15FactionsManager10isFriendlyEii>
  591e14:	e3500000 	cmp	r0, #0	; 0x0
  591e18:	1a000009 	bne	591e44 <_ZN9Character14notifyAttackedEP11LevelObject+0x90>
  591e1c:	e5953960 	ldr	r3, [r5, #2400]
  591e20:	e3530000 	cmp	r3, #0	; 0x0
  591e24:	e5d53736 	ldrb	r3, [r5, #1846]
  591e28:	05857960 	streq	r7, [r5, #2400]
  591e2c:	e3530000 	cmp	r3, #0	; 0x0
  591e30:	1a000036 	bne	591f10 <_ZN9Character14notifyAttackedEP11LevelObject+0x15c>
  591e34:	e1a00005 	mov	r0, r5
  591e38:	eb0122df 	bl	5da9bc <_ZN17GameObjectManager9isCritterEP11LevelObject>
  591e3c:	e2501000 	subs	r1, r0, #0	; 0x0
  591e40:	0a000002 	beq	591e50 <_ZN9Character14notifyAttackedEP11LevelObject+0x9c>
  591e44:	e28dd094 	add	sp, sp, #148	; 0x94
  591e48:	ecbd8b02 	vldmia	sp!, {d8}
  591e4c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  591e50:	e595000c 	ldr	r0, [r5, #12]
  591e54:	eb012fa1 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  591e58:	e2504000 	subs	r4, r0, #0	; 0x0
  591e5c:	0afffff8 	beq	591e44 <_ZN9Character14notifyAttackedEP11LevelObject+0x90>
  591e60:	e59f33dc 	ldr	r3, [pc, #988]	; 592244 <_ZN9Character14notifyAttackedEP11LevelObject+0x490>
  591e64:	e1a08007 	mov	r8, r7
  591e68:	e59f23d8 	ldr	r2, [pc, #984]	; 592248 <_ZN9Character14notifyAttackedEP11LevelObject+0x494>
  591e6c:	e08f3003 	add	r3, pc, r3
  591e70:	e58d3030 	str	r3, [sp, #48]
  591e74:	e59f33d0 	ldr	r3, [pc, #976]	; 59224c <_ZN9Character14notifyAttackedEP11LevelObject+0x498>
  591e78:	e58d201c 	str	r2, [sp, #28]
  591e7c:	e08f3003 	add	r3, pc, r3
  591e80:	e58d303c 	str	r3, [sp, #60]
  591e84:	e59f33c4 	ldr	r3, [pc, #964]	; 592250 <_ZN9Character14notifyAttackedEP11LevelObject+0x49c>
  591e88:	e08f3003 	add	r3, pc, r3
  591e8c:	e58d3034 	str	r3, [sp, #52]
  591e90:	e59f33bc 	ldr	r3, [pc, #956]	; 592254 <_ZN9Character14notifyAttackedEP11LevelObject+0x4a0>
  591e94:	e08f3003 	add	r3, pc, r3
  591e98:	e58d3038 	str	r3, [sp, #56]
  591e9c:	ea000002 	b	591eac <_ZN9Character14notifyAttackedEP11LevelObject+0xf8>
  591ea0:	e5944014 	ldr	r4, [r4, #20]
  591ea4:	e3540000 	cmp	r4, #0	; 0x0
  591ea8:	0affffe5 	beq	591e44 <_ZN9Character14notifyAttackedEP11LevelObject+0x90>
  591eac:	e1540005 	cmp	r4, r5
  591eb0:	0afffffa 	beq	591ea0 <_ZN9Character14notifyAttackedEP11LevelObject+0xec>
  591eb4:	e594304c 	ldr	r3, [r4, #76]
  591eb8:	e3a01000 	mov	r1, #0	; 0x0
  591ebc:	e3a00002 	mov	r0, #2	; 0x2
  591ec0:	e1c3a1d8 	ldrd	sl, [r3, #24]
  591ec4:	e00a2000 	and	r2, sl, r0
  591ec8:	e00b3001 	and	r3, fp, r1
  591ecc:	e1921003 	orrs	r1, r2, r3
  591ed0:	0afffff2 	beq	591ea0 <_ZN9Character14notifyAttackedEP11LevelObject+0xec>
  591ed4:	e5d53736 	ldrb	r3, [r5, #1846]
  591ed8:	e3530000 	cmp	r3, #0	; 0x0
  591edc:	1a000012 	bne	591f2c <_ZN9Character14notifyAttackedEP11LevelObject+0x178>
  591ee0:	e5d4361d 	ldrb	r3, [r4, #1565]
  591ee4:	e3530000 	cmp	r3, #0	; 0x0
  591ee8:	1a000002 	bne	591ef8 <_ZN9Character14notifyAttackedEP11LevelObject+0x144>
  591eec:	e5d4361e 	ldrb	r3, [r4, #1566]
  591ef0:	e3530000 	cmp	r3, #0	; 0x0
  591ef4:	0a00006d 	beq	5920b0 <_ZN9Character14notifyAttackedEP11LevelObject+0x2fc>
  591ef8:	e5d53736 	ldrb	r3, [r5, #1846]
  591efc:	e3530000 	cmp	r3, #0	; 0x0
  591f00:	0affffe6 	beq	591ea0 <_ZN9Character14notifyAttackedEP11LevelObject+0xec>
  591f04:	e59d0030 	ldr	r0, [sp, #48]
  591f08:	eb0dcbfe 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  591f0c:	eaffffe3 	b	591ea0 <_ZN9Character14notifyAttackedEP11LevelObject+0xec>
  591f10:	e28d408c 	add	r4, sp, #140	; 0x8c
  591f14:	e1a01007 	mov	r1, r7
  591f18:	e1a00004 	mov	r0, r4
  591f1c:	ebf8ef3f 	bl	3cdc20 <_ZNK11LevelObject11getIdStringEv>
  591f20:	e1a00004 	mov	r0, r4
  591f24:	ebfb0218 	bl	45278c <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEED1Ev>
  591f28:	eaffffc1 	b	591e34 <_ZN9Character14notifyAttackedEP11LevelObject+0x80>
  591f2c:	e28d7088 	add	r7, sp, #136	; 0x88
  591f30:	e1a01004 	mov	r1, r4
  591f34:	e1a00007 	mov	r0, r7
  591f38:	ebf8ef38 	bl	3cdc20 <_ZNK11LevelObject11getIdStringEv>
  591f3c:	e5d4361d 	ldrb	r3, [r4, #1565]
  591f40:	e59d2088 	ldr	r2, [sp, #136]
  591f44:	e3530000 	cmp	r3, #0	; 0x0
  591f48:	e58d202c 	str	r2, [sp, #44]
  591f4c:	1a000053 	bne	5920a0 <_ZN9Character14notifyAttackedEP11LevelObject+0x2ec>
  591f50:	e59f3300 	ldr	r3, [pc, #768]	; 592258 <_ZN9Character14notifyAttackedEP11LevelObject+0x4a4>
  591f54:	e08f3003 	add	r3, pc, r3
  591f58:	e58d3028 	str	r3, [sp, #40]
  591f5c:	ebf7f95c 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  591f60:	e59d301c 	ldr	r3, [sp, #28]
  591f64:	e7962003 	ldr	r2, [r6, r3]
  591f68:	e59438d0 	ldr	r3, [r4, #2256]
  591f6c:	e7d23003 	ldrb	r3, [r2, r3]
  591f70:	e3530000 	cmp	r3, #0	; 0x0
  591f74:	1a000045 	bne	592090 <_ZN9Character14notifyAttackedEP11LevelObject+0x2dc>
  591f78:	e59f32dc 	ldr	r3, [pc, #732]	; 59225c <_ZN9Character14notifyAttackedEP11LevelObject+0x4a8>
  591f7c:	e08f3003 	add	r3, pc, r3
  591f80:	e58d3024 	str	r3, [sp, #36]
  591f84:	ebf7f952 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  591f88:	e59418d0 	ldr	r1, [r4, #2256]
  591f8c:	e59528d0 	ldr	r2, [r5, #2256]
  591f90:	ebfbe062 	bl	48a120 <_ZN15FactionsManager10isFriendlyEii>
  591f94:	e3500000 	cmp	r0, #0	; 0x0
  591f98:	1a000038 	bne	592080 <_ZN9Character14notifyAttackedEP11LevelObject+0x2cc>
  591f9c:	e59f32bc 	ldr	r3, [pc, #700]	; 592260 <_ZN9Character14notifyAttackedEP11LevelObject+0x4ac>
  591fa0:	e08f3003 	add	r3, pc, r3
  591fa4:	e58d3020 	str	r3, [sp, #32]
  591fa8:	e28d907c 	add	r9, sp, #124	; 0x7c
  591fac:	e1a01004 	mov	r1, r4
  591fb0:	e1a00009 	mov	r0, r9
  591fb4:	e28da070 	add	sl, sp, #112	; 0x70
  591fb8:	e5943000 	ldr	r3, [r4]
  591fbc:	e1a0e00f 	mov	lr, pc
  591fc0:	e593f06c 	ldr	pc, [r3, #108]
  591fc4:	e5953000 	ldr	r3, [r5]
  591fc8:	e1a0000a 	mov	r0, sl
  591fcc:	e1a01005 	mov	r1, r5
  591fd0:	e1a0e00f 	mov	lr, pc
  591fd4:	e593f06c 	ldr	pc, [r3, #108]
  591fd8:	e1a00009 	mov	r0, r9
  591fdc:	e1a0100a 	mov	r1, sl
  591fe0:	ebf98b7a 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  591fe4:	eddf7a92 	flds	s15, [pc, #584]
  591fe8:	ee060a90 	fmsr	s13, r0
  591fec:	eef46ae7 	fcmpes	s13, s15
  591ff0:	eef1fa10 	fmstat
  591ff4:	959db038 	ldrls	fp, [sp, #56]
  591ff8:	859fb264 	ldrhi	fp, [pc, #612]	; 592264 <_ZN9Character14notifyAttackedEP11LevelObject+0x4b0>
  591ffc:	808fb00b 	addhi	fp, pc, fp
  592000:	e28d9064 	add	r9, sp, #100	; 0x64
  592004:	e1a01004 	mov	r1, r4
  592008:	e1a00009 	mov	r0, r9
  59200c:	e28da058 	add	sl, sp, #88	; 0x58
  592010:	e5943000 	ldr	r3, [r4]
  592014:	e1a0e00f 	mov	lr, pc
  592018:	e593f06c 	ldr	pc, [r3, #108]
  59201c:	e5953000 	ldr	r3, [r5]
  592020:	e1a0000a 	mov	r0, sl
  592024:	e1a01005 	mov	r1, r5
  592028:	e1a0e00f 	mov	lr, pc
  59202c:	e593f06c 	ldr	pc, [r3, #108]
  592030:	e1a0100a 	mov	r1, sl
  592034:	e1a00009 	mov	r0, r9
  592038:	ebf98b64 	bl	3f4dd0 <_ZNK6glitch4core8vector3dIfE17getDistanceFromSQERKS2_>
  59203c:	e59de020 	ldr	lr, [sp, #32]
  592040:	e59d102c 	ldr	r1, [sp, #44]
  592044:	e304c240 	movw	ip, #16960	; 0x4240
  592048:	e59d2028 	ldr	r2, [sp, #40]
  59204c:	e340c00f 	movt	ip, #15	; 0xf
  592050:	e59d3024 	ldr	r3, [sp, #36]
  592054:	e58de000 	str	lr, [sp]
  592058:	e58db004 	str	fp, [sp, #4]
  59205c:	e58dc010 	str	ip, [sp, #16]
  592060:	ee060a90 	fmsr	s13, r0
  592064:	eeb77ae6 	fcvtds	d7, s13
  592068:	e59d0034 	ldr	r0, [sp, #52]
  59206c:	ed8d7b02 	vstr	d7, [sp, #8]
  592070:	eb0dcba4 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  592074:	e1a00007 	mov	r0, r7
  592078:	ebfb01c3 	bl	45278c <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEED1Ev>
  59207c:	eaffff97 	b	591ee0 <_ZN9Character14notifyAttackedEP11LevelObject+0x12c>
  592080:	e59f31e0 	ldr	r3, [pc, #480]	; 592268 <_ZN9Character14notifyAttackedEP11LevelObject+0x4b4>
  592084:	e08f3003 	add	r3, pc, r3
  592088:	e58d3020 	str	r3, [sp, #32]
  59208c:	eaffffc5 	b	591fa8 <_ZN9Character14notifyAttackedEP11LevelObject+0x1f4>
  592090:	e59f31d4 	ldr	r3, [pc, #468]	; 59226c <_ZN9Character14notifyAttackedEP11LevelObject+0x4b8>
  592094:	e08f3003 	add	r3, pc, r3
  592098:	e58d3024 	str	r3, [sp, #36]
  59209c:	eaffffb8 	b	591f84 <_ZN9Character14notifyAttackedEP11LevelObject+0x1d0>
  5920a0:	e59f31c8 	ldr	r3, [pc, #456]	; 592270 <_ZN9Character14notifyAttackedEP11LevelObject+0x4bc>
  5920a4:	e08f3003 	add	r3, pc, r3
  5920a8:	e58d3028 	str	r3, [sp, #40]
  5920ac:	eaffffaa 	b	591f5c <_ZN9Character14notifyAttackedEP11LevelObject+0x1a8>
  5920b0:	ebf7f907 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  5920b4:	e59d101c 	ldr	r1, [sp, #28]
  5920b8:	e59438d0 	ldr	r3, [r4, #2256]
  5920bc:	e7962001 	ldr	r2, [r6, r1]
  5920c0:	e7d23003 	ldrb	r3, [r2, r3]
  5920c4:	e3530000 	cmp	r3, #0	; 0x0
  5920c8:	0affff8a 	beq	591ef8 <_ZN9Character14notifyAttackedEP11LevelObject+0x144>
  5920cc:	ebf7f900 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  5920d0:	e59418d0 	ldr	r1, [r4, #2256]
  5920d4:	e59528d0 	ldr	r2, [r5, #2256]
  5920d8:	ebfbe010 	bl	48a120 <_ZN15FactionsManager10isFriendlyEii>
  5920dc:	e3500000 	cmp	r0, #0	; 0x0
  5920e0:	0affff84 	beq	591ef8 <_ZN9Character14notifyAttackedEP11LevelObject+0x144>
  5920e4:	e5943884 	ldr	r3, [r4, #2180]
  5920e8:	e3530000 	cmp	r3, #0	; 0x0
  5920ec:	0a000007 	beq	592110 <_ZN9Character14notifyAttackedEP11LevelObject+0x35c>
  5920f0:	e30038b8 	movw	r3, #2232	; 0x8b8
  5920f4:	e3a00c01 	mov	r0, #256	; 0x100
  5920f8:	e3a01000 	mov	r1, #0	; 0x0
  5920fc:	e184a0d3 	ldrd	sl, [r4, r3]
  592100:	e00a2000 	and	r2, sl, r0
  592104:	e00b3001 	and	r3, fp, r1
  592108:	e3520c01 	cmp	r2, #256	; 0x100
  59210c:	0a000034 	beq	5921e4 <_ZN9Character14notifyAttackedEP11LevelObject+0x430>
  592110:	ed9f8a47 	flds	s16, [pc, #284]
  592114:	e28d004c 	add	r0, sp, #76	; 0x4c
  592118:	e1a01004 	mov	r1, r4
  59211c:	e5943000 	ldr	r3, [r4]
  592120:	e1a0e00f 	mov	lr, pc
  592124:	e593f06c 	ldr	pc, [r3, #108]
  592128:	e5953000 	ldr	r3, [r5]
  59212c:	e28d0040 	add	r0, sp, #64	; 0x40
  592130:	e1a01005 	mov	r1, r5
  592134:	e1a0e00f 	mov	lr, pc
  592138:	e593f06c 	ldr	pc, [r3, #108]
  59213c:	ed9d7a14 	flds	s14, [sp, #80]
  592140:	eddd7a11 	flds	s15, [sp, #68]
  592144:	ee777a67 	fsubs	s15, s14, s15
  592148:	eddd6a13 	flds	s13, [sp, #76]
  59214c:	ed9d7a10 	flds	s14, [sp, #64]
  592150:	ee677aa7 	fmuls	s15, s15, s15
  592154:	ee367ac7 	fsubs	s14, s13, s14
  592158:	eddd6a15 	flds	s13, [sp, #84]
  59215c:	ee477a07 	fmacs	s15, s14, s14
  592160:	ed9d7a12 	flds	s14, [sp, #72]
  592164:	ee367ac7 	fsubs	s14, s13, s14
  592168:	ee477a07 	fmacs	s15, s14, s14
  59216c:	eef47ac8 	fcmpes	s15, s16
  592170:	eef1fa10 	fmstat
  592174:	8affff5f 	bhi	591ef8 <_ZN9Character14notifyAttackedEP11LevelObject+0x144>
  592178:	e5d53736 	ldrb	r3, [r5, #1846]
  59217c:	e3530000 	cmp	r3, #0	; 0x0
  592180:	1a000028 	bne	592228 <_ZN9Character14notifyAttackedEP11LevelObject+0x474>
  592184:	e1a00004 	mov	r0, r4
  592188:	eb00043f 	bl	59328c <_ZNK9Character12isAggressiveEv>
  59218c:	e3500000 	cmp	r0, #0	; 0x0
  592190:	03a03001 	moveq	r3, #1	; 0x1
  592194:	05c4361e 	strbeq	r3, [r4, #1566]
  592198:	0affff56 	beq	591ef8 <_ZN9Character14notifyAttackedEP11LevelObject+0x144>
  59219c:	e1a00004 	mov	r0, r4
  5921a0:	e1a01008 	mov	r1, r8
  5921a4:	e3a02001 	mov	r2, #1	; 0x1
  5921a8:	ebffa5ee 	bl	57b968 <_ZN9Character11setAttackedEP11LevelObjectb>
  5921ac:	e5983000 	ldr	r3, [r8]
  5921b0:	e1a00008 	mov	r0, r8
  5921b4:	e1a0e00f 	mov	lr, pc
  5921b8:	e593f190 	ldr	pc, [r3, #400]
  5921bc:	e3500000 	cmp	r0, #0	; 0x0
  5921c0:	0affff4c 	beq	591ef8 <_ZN9Character14notifyAttackedEP11LevelObject+0x144>
  5921c4:	e5943000 	ldr	r3, [r4]
  5921c8:	e1a00004 	mov	r0, r4
  5921cc:	e1a01008 	mov	r1, r8
  5921d0:	e1a0e00f 	mov	lr, pc
  5921d4:	e593f194 	ldr	pc, [r3, #404]
  5921d8:	e3500000 	cmp	r0, #0	; 0x0
  5921dc:	15848960 	strne	r8, [r4, #2400]
  5921e0:	eaffff44 	b	591ef8 <_ZN9Character14notifyAttackedEP11LevelObject+0x144>
  5921e4:	e3530000 	cmp	r3, #0	; 0x0
  5921e8:	1affffc8 	bne	592110 <_ZN9Character14notifyAttackedEP11LevelObject+0x35c>
  5921ec:	ed9f8a11 	flds	s16, [pc, #68]
  5921f0:	eaffffc7 	b	592114 <_ZN9Character14notifyAttackedEP11LevelObject+0x360>
  5921f4:	e59f1078 	ldr	r1, [pc, #120]	; 592274 <_ZN9Character14notifyAttackedEP11LevelObject+0x4c0>
  5921f8:	e3a00001 	mov	r0, #1	; 0x1
  5921fc:	e3a02036 	mov	r2, #54	; 0x36
  592200:	e1a03000 	mov	r3, r0
  592204:	e08f1001 	add	r1, pc, r1
  592208:	ebf7e827 	bl	38c2ac <_Z11CustomAllocjPKcii>
  59220c:	e1a08000 	mov	r8, r0
  592210:	ebfbdec4 	bl	489d28 <_ZN15FactionsManagerC1Ev>
  592214:	e1a00008 	mov	r0, r8
  592218:	e5848000 	str	r8, [r4]
  59221c:	ebfbdec4 	bl	489d34 <_ZN15FactionsManager4initEv>
  592220:	e5940000 	ldr	r0, [r4]
  592224:	eafffef7 	b	591e08 <_ZN9Character14notifyAttackedEP11LevelObject+0x54>
  592228:	e59d003c 	ldr	r0, [sp, #60]
  59222c:	eb0dcb35 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  592230:	eaffffd3 	b	592184 <_ZN9Character14notifyAttackedEP11LevelObject+0x3d0>
  592234:	49742400 	.word	0x49742400
  592238:	4a742400 	.word	0x4a742400
  59223c:	008f36d8 	.word	0x008f36d8
  592240:	00002ee4 	.word	0x00002ee4
  592244:	00803e98 	.word	0x00803e98
  592248:	00003650 	.word	0x00003650
  59224c:	007bd804 	.word	0x007bd804
  592250:	007bd7a4 	.word	0x007bd7a4
  592254:	007fed10 	.word	0x007fed10
  592258:	007fec5c 	.word	0x007fec5c
  59225c:	007fec34 	.word	0x007fec34
  592260:	007fec10 	.word	0x007fec10
  592264:	007febb4 	.word	0x007febb4
  592268:	007feb20 	.word	0x007feb20
  59226c:	007feb10 	.word	0x007feb10
  592270:	007feb00 	.word	0x007feb00
  592274:	00797d04 	.word	0x00797d04

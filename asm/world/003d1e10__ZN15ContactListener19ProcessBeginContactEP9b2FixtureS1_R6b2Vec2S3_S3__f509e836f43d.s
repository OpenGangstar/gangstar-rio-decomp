/* _ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_
 * ContactListener::ProcessBeginContact(b2Fixture*, b2Fixture*, b2Vec2&, b2Vec2&, b2Vec2&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25861
 * Address: 0x003d1e10  Size: 0xd08
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ContactListener
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25861
 * Status: analysis listing
 */

003d1e10 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_>:
  3d1e10:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3d1e14:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  3d1e18:	e1a07002 	mov	r7, r2
  3d1e1c:	e5912020 	ldr	r2, [r1, #32]
  3d1e20:	e24dd0dc 	sub	sp, sp, #220	; 0xdc
  3d1e24:	e59f5350 	ldr	r5, [pc, #848]	; 3d217c <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x36c>
  3d1e28:	e1a06001 	mov	r6, r1
  3d1e2c:	e59db118 	ldr	fp, [sp, #280]
  3d1e30:	e59280a4 	ldr	r8, [r2, #164]
  3d1e34:	e08f5005 	add	r5, pc, r5
  3d1e38:	e5972020 	ldr	r2, [r7, #32]
  3d1e3c:	e3580000 	cmp	r8, #0	; 0x0
  3d1e40:	e59d911c 	ldr	r9, [sp, #284]
  3d1e44:	01a04008 	moveq	r4, r8
  3d1e48:	e592a0a4 	ldr	sl, [r2, #164]
  3d1e4c:	15984000 	ldrne	r4, [r8]
  3d1e50:	e5d1203a 	ldrb	r2, [r1, #58]
  3d1e54:	e35a0000 	cmp	sl, #0	; 0x0
  3d1e58:	159aa000 	ldrne	sl, [sl]
  3d1e5c:	e3520000 	cmp	r2, #0	; 0x0
  3d1e60:	0a000003 	beq	3d1e74 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x64>
  3d1e64:	e5911024 	ldr	r1, [r1, #36]
  3d1e68:	e5911004 	ldr	r1, [r1, #4]
  3d1e6c:	e3510000 	cmp	r1, #0	; 0x0
  3d1e70:	0a000025 	beq	3d1f0c <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0xfc>
  3d1e74:	e3540000 	cmp	r4, #0	; 0x0
  3d1e78:	0a000003 	beq	3d1e8c <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x7c>
  3d1e7c:	e594304c 	ldr	r3, [r4, #76]
  3d1e80:	e5933010 	ldr	r3, [r3, #16]
  3d1e84:	e3530014 	cmp	r3, #20	; 0x14
  3d1e88:	0a000089 	beq	3d20b4 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x2a4>
  3d1e8c:	e3520000 	cmp	r2, #0	; 0x0
  3d1e90:	1a00002e 	bne	3d1f50 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x140>
  3d1e94:	e3540000 	cmp	r4, #0	; 0x0
  3d1e98:	0a000316 	beq	3d2af8 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0xce8>
  3d1e9c:	e594c04c 	ldr	ip, [r4, #76]
  3d1ea0:	e5dc0020 	ldrb	r0, [ip, #32]
  3d1ea4:	e3500000 	cmp	r0, #0	; 0x0
  3d1ea8:	e58d001c 	str	r0, [sp, #28]
  3d1eac:	0a0000b7 	beq	3d2190 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x380>
  3d1eb0:	e35a0000 	cmp	sl, #0	; 0x0
  3d1eb4:	0a0000b5 	beq	3d2190 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x380>
  3d1eb8:	e59a304c 	ldr	r3, [sl, #76]
  3d1ebc:	e3a02002 	mov	r2, #2	; 0x2
  3d1ec0:	e1c301d8 	ldrd	r0, [r3, #24]
  3d1ec4:	e3a03000 	mov	r3, #0	; 0x0
  3d1ec8:	e1cd02f0 	strd	r0, [sp, #32]
  3d1ecc:	e0000002 	and	r0, r0, r2
  3d1ed0:	e0011003 	and	r1, r1, r3
  3d1ed4:	e1903001 	orrs	r3, r0, r1
  3d1ed8:	0a0000ac 	beq	3d2190 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x380>
  3d1edc:	e1a0000a 	mov	r0, sl
  3d1ee0:	e1a01004 	mov	r1, r4
  3d1ee4:	e28d20c8 	add	r2, sp, #200	; 0xc8
  3d1ee8:	edd97a00 	flds	s15, [r9]
  3d1eec:	edcd7a32 	fsts	s15, [sp, #200]
  3d1ef0:	edd97a01 	flds	s15, [r9, #4]
  3d1ef4:	edcd7a33 	fsts	s15, [sp, #204]
  3d1ef8:	eddf7aa3 	flds	s15, [pc, #652]
  3d1efc:	edcd7a34 	fsts	s15, [sp, #208]
  3d1f00:	eb067717 	bl	56fb64 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE>
  3d1f04:	e3a00001 	mov	r0, #1	; 0x1
  3d1f08:	ea00000d 	b	3d1f44 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x134>
  3d1f0c:	e59f026c 	ldr	r0, [pc, #620]	; 3d2180 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x370>
  3d1f10:	e5941050 	ldr	r1, [r4, #80]
  3d1f14:	e7950000 	ldr	r0, [r5, r0]
  3d1f18:	e1a0c301 	lsl	ip, r1, #6
  3d1f1c:	e5900010 	ldr	r0, [r0, #16]
  3d1f20:	e04c1181 	sub	r1, ip, r1, lsl #3
  3d1f24:	e0800001 	add	r0, r0, r1
  3d1f28:	e5901010 	ldr	r1, [r0, #16]
  3d1f2c:	e3510007 	cmp	r1, #7	; 0x7
  3d1f30:	1affffcf 	bne	3d1e74 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x64>
  3d1f34:	e5d7203a 	ldrb	r2, [r7, #58]
  3d1f38:	e3520000 	cmp	r2, #0	; 0x0
  3d1f3c:	0a000120 	beq	3d23c4 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x5b4>
  3d1f40:	e3a00001 	mov	r0, #1	; 0x1
  3d1f44:	e28dd0dc 	add	sp, sp, #220	; 0xdc
  3d1f48:	ecbd8b06 	vldmia	sp!, {d8-d10}
  3d1f4c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3d1f50:	e3540000 	cmp	r4, #0	; 0x0
  3d1f54:	0a0002e7 	beq	3d2af8 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0xce8>
  3d1f58:	e594c04c 	ldr	ip, [r4, #76]
  3d1f5c:	e5dc2020 	ldrb	r2, [ip, #32]
  3d1f60:	e3520000 	cmp	r2, #0	; 0x0
  3d1f64:	058d201c 	streq	r2, [sp, #28]
  3d1f68:	0a000088 	beq	3d2190 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x380>
  3d1f6c:	e5d7303a 	ldrb	r3, [r7, #58]
  3d1f70:	e3530000 	cmp	r3, #0	; 0x0
  3d1f74:	1afffff1 	bne	3d1f40 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x130>
  3d1f78:	e35a0000 	cmp	sl, #0	; 0x0
  3d1f7c:	0affffef 	beq	3d1f40 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x130>
  3d1f80:	e59a304c 	ldr	r3, [sl, #76]
  3d1f84:	e5d32020 	ldrb	r2, [r3, #32]
  3d1f88:	e3520000 	cmp	r2, #0	; 0x0
  3d1f8c:	1a000006 	bne	3d1fac <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x19c>
  3d1f90:	e1c361d8 	ldrd	r6, [r3, #24]
  3d1f94:	e3a00002 	mov	r0, #2	; 0x2
  3d1f98:	e3a01000 	mov	r1, #0	; 0x0
  3d1f9c:	e0062000 	and	r2, r6, r0
  3d1fa0:	e0073001 	and	r3, r7, r1
  3d1fa4:	e1920003 	orrs	r0, r2, r3
  3d1fa8:	0affffe4 	beq	3d1f40 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x130>
  3d1fac:	e5943108 	ldr	r3, [r4, #264]
  3d1fb0:	e2833001 	add	r3, r3, #1	; 0x1
  3d1fb4:	e5843108 	str	r3, [r4, #264]
  3d1fb8:	e59a304c 	ldr	r3, [sl, #76]
  3d1fbc:	e5d33020 	ldrb	r3, [r3, #32]
  3d1fc0:	e3530000 	cmp	r3, #0	; 0x0
  3d1fc4:	0584a10c 	streq	sl, [r4, #268]
  3d1fc8:	0a00001a 	beq	3d2038 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x228>
  3d1fcc:	e59a310c 	ldr	r3, [sl, #268]
  3d1fd0:	e3530000 	cmp	r3, #0	; 0x0
  3d1fd4:	0a000003 	beq	3d1fe8 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x1d8>
  3d1fd8:	e1540003 	cmp	r4, r3
  3d1fdc:	03a03000 	moveq	r3, #0	; 0x0
  3d1fe0:	0584310c 	streq	r3, [r4, #268]
  3d1fe4:	0a000000 	beq	3d1fec <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x1dc>
  3d1fe8:	e584a10c 	str	sl, [r4, #268]
  3d1fec:	e59a310c 	ldr	r3, [sl, #268]
  3d1ff0:	e3530000 	cmp	r3, #0	; 0x0
  3d1ff4:	0a00000f 	beq	3d2038 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x228>
  3d1ff8:	e593204c 	ldr	r2, [r3, #76]
  3d1ffc:	e5d22020 	ldrb	r2, [r2, #32]
  3d2000:	e3520000 	cmp	r2, #0	; 0x0
  3d2004:	0a00000b 	beq	3d2038 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x228>
  3d2008:	e59327d0 	ldr	r2, [r3, #2000]
  3d200c:	e3520000 	cmp	r2, #0	; 0x0
  3d2010:	da000008 	ble	3d2038 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x228>
  3d2014:	e59337dc 	ldr	r3, [r3, #2012]
  3d2018:	e5933000 	ldr	r3, [r3]
  3d201c:	e3530000 	cmp	r3, #0	; 0x0
  3d2020:	0a000004 	beq	3d2038 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x228>
  3d2024:	e593302c 	ldr	r3, [r3, #44]
  3d2028:	e5d33090 	ldrb	r3, [r3, #144]
  3d202c:	e3530000 	cmp	r3, #0	; 0x0
  3d2030:	13a03000 	movne	r3, #0	; 0x0
  3d2034:	1584310c 	strne	r3, [r4, #268]
  3d2038:	e5d43110 	ldrb	r3, [r4, #272]
  3d203c:	e3530000 	cmp	r3, #0	; 0x0
  3d2040:	1affffbe 	bne	3d1f40 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x130>
  3d2044:	e59437d0 	ldr	r3, [r4, #2000]
  3d2048:	e3530000 	cmp	r3, #0	; 0x0
  3d204c:	daffffbb 	ble	3d1f40 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x130>
  3d2050:	e59437dc 	ldr	r3, [r4, #2012]
  3d2054:	e5933000 	ldr	r3, [r3]
  3d2058:	e3530000 	cmp	r3, #0	; 0x0
  3d205c:	0affffb7 	beq	3d1f40 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x130>
  3d2060:	e5943000 	ldr	r3, [r4]
  3d2064:	e1a00004 	mov	r0, r4
  3d2068:	e1a0e00f 	mov	lr, pc
  3d206c:	e593f098 	ldr	pc, [r3, #152]
  3d2070:	e3500000 	cmp	r0, #0	; 0x0
  3d2074:	1affffb1 	bne	3d1f40 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x130>
  3d2078:	e59f3104 	ldr	r3, [pc, #260]	; 3d2184 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x374>
  3d207c:	e7953003 	ldr	r3, [r5, r3]
  3d2080:	e5933000 	ldr	r3, [r3]
  3d2084:	e15a0003 	cmp	sl, r3
  3d2088:	0a000005 	beq	3d20a4 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x294>
  3d208c:	e1a00003 	mov	r0, r3
  3d2090:	e5933000 	ldr	r3, [r3]
  3d2094:	e1a0e00f 	mov	lr, pc
  3d2098:	e593f140 	ldr	pc, [r3, #320]
  3d209c:	e15a0000 	cmp	sl, r0
  3d20a0:	1affffa6 	bne	3d1f40 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x130>
  3d20a4:	e1a00004 	mov	r0, r4
  3d20a8:	eb0961bb 	bl	62a79c <_ZN7Vehicle8playHornEv>
  3d20ac:	e3a00001 	mov	r0, #1	; 0x1
  3d20b0:	eaffffa3 	b	3d1f44 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x134>
  3d20b4:	e35a0000 	cmp	sl, #0	; 0x0
  3d20b8:	e5943074 	ldr	r3, [r4, #116]
  3d20bc:	0a00000c 	beq	3d20f4 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x2e4>
  3d20c0:	e3530000 	cmp	r3, #0	; 0x0
  3d20c4:	0a000007 	beq	3d20e8 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x2d8>
  3d20c8:	e15a0003 	cmp	sl, r3
  3d20cc:	0affff9b 	beq	3d1f40 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x130>
  3d20d0:	e1a00003 	mov	r0, r3
  3d20d4:	e5933000 	ldr	r3, [r3]
  3d20d8:	e1a0e00f 	mov	lr, pc
  3d20dc:	e593f140 	ldr	pc, [r3, #320]
  3d20e0:	e15a0000 	cmp	sl, r0
  3d20e4:	0affff95 	beq	3d1f40 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x130>
  3d20e8:	e5d7303a 	ldrb	r3, [r7, #58]
  3d20ec:	e3530000 	cmp	r3, #0	; 0x0
  3d20f0:	1affff92 	bne	3d1f40 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x130>
  3d20f4:	e5d430a0 	ldrb	r3, [r4, #160]
  3d20f8:	e3530000 	cmp	r3, #0	; 0x0
  3d20fc:	15d6203a 	ldrbne	r2, [r6, #58]
  3d2100:	1affff61 	bne	3d1e8c <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x7c>
  3d2104:	e5942050 	ldr	r2, [r4, #80]
  3d2108:	e300310b 	movw	r3, #267	; 0x10b
  3d210c:	e1520003 	cmp	r2, r3
  3d2110:	0a0000f1 	beq	3d24dc <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x6cc>
  3d2114:	e1a00004 	mov	r0, r4
  3d2118:	eb01cbe6 	bl	4450b8 <_ZNK10Projectile11isExplosiveEv>
  3d211c:	e3500000 	cmp	r0, #0	; 0x0
  3d2120:	1a0000af 	bne	3d23e4 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x5d4>
  3d2124:	e1a00004 	mov	r0, r4
  3d2128:	e1a0100a 	mov	r1, sl
  3d212c:	eb01cbb4 	bl	445004 <_ZN10Projectile12strikeObjectEP11LevelObject>
  3d2130:	e35a0000 	cmp	sl, #0	; 0x0
  3d2134:	0affff81 	beq	3d1f40 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x130>
  3d2138:	e59a304c 	ldr	r3, [sl, #76]
  3d213c:	e5d33020 	ldrb	r3, [r3, #32]
  3d2140:	e3530000 	cmp	r3, #0	; 0x0
  3d2144:	0affff7d 	beq	3d1f40 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x130>
  3d2148:	e59a3000 	ldr	r3, [sl]
  3d214c:	e1a0000a 	mov	r0, sl
  3d2150:	e1a0e00f 	mov	lr, pc
  3d2154:	e593f098 	ldr	pc, [r3, #152]
  3d2158:	e3500000 	cmp	r0, #0	; 0x0
  3d215c:	0affff77 	beq	3d1f40 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x130>
  3d2160:	e5da356d 	ldrb	r3, [sl, #1389]
  3d2164:	e3530000 	cmp	r3, #0	; 0x0
  3d2168:	03013770 	movweq	r3, #6000	; 0x1770
  3d216c:	03a00001 	moveq	r0, #1	; 0x1
  3d2170:	058a35ec 	streq	r3, [sl, #1516]
  3d2174:	0affff72 	beq	3d1f44 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x134>
  3d2178:	eaffff70 	b	3d1f40 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x130>
  3d217c:	00ab3670 	.word	0x00ab3670
  3d2180:	00003600 	.word	0x00003600
  3d2184:	00003748 	.word	0x00003748
  3d2188:	447a0000 	.word	0x447a0000
  3d218c:	00000000 	.word	0x00000000
  3d2190:	e5941050 	ldr	r1, [r4, #80]
  3d2194:	e30001f9 	movw	r0, #505	; 0x1f9
  3d2198:	e1510000 	cmp	r1, r0
  3d219c:	0a000095 	beq	3d23f8 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x5e8>
  3d21a0:	e35100d6 	cmp	r1, #214	; 0xd6
  3d21a4:	0a000093 	beq	3d23f8 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x5e8>
  3d21a8:	e3510f56 	cmp	r1, #344	; 0x158
  3d21ac:	0a000091 	beq	3d23f8 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x5e8>
  3d21b0:	e35100ec 	cmp	r1, #236	; 0xec
  3d21b4:	0a00008f 	beq	3d23f8 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x5e8>
  3d21b8:	e351004d 	cmp	r1, #77	; 0x4d
  3d21bc:	0a00008d 	beq	3d23f8 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x5e8>
  3d21c0:	e59d001c 	ldr	r0, [sp, #28]
  3d21c4:	e3500000 	cmp	r0, #0	; 0x0
  3d21c8:	0a00002e 	beq	3d2288 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x478>
  3d21cc:	e5d7203a 	ldrb	r2, [r7, #58]
  3d21d0:	e3520000 	cmp	r2, #0	; 0x0
  3d21d4:	1a00002b 	bne	3d2288 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x478>
  3d21d8:	e35a0000 	cmp	sl, #0	; 0x0
  3d21dc:	0a000003 	beq	3d21f0 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x3e0>
  3d21e0:	e59a204c 	ldr	r2, [sl, #76]
  3d21e4:	e5922010 	ldr	r2, [r2, #16]
  3d21e8:	e3520014 	cmp	r2, #20	; 0x14
  3d21ec:	0a000025 	beq	3d2288 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x478>
  3d21f0:	eddb6a01 	flds	s13, [fp, #4]
  3d21f4:	edd97a01 	flds	s15, [r9, #4]
  3d21f8:	ee667aa7 	fmuls	s15, s13, s15
  3d21fc:	ed9b7a00 	flds	s14, [fp]
  3d2200:	ed996a00 	flds	s12, [r9]
  3d2204:	e5943000 	ldr	r3, [r4]
  3d2208:	e35a0000 	cmp	sl, #0	; 0x0
  3d220c:	ed1f8a22 	flds	s16, [pc, #-136]
  3d2210:	e59331ac 	ldr	r3, [r3, #428]
  3d2214:	edcd6a2a 	fsts	s13, [sp, #168]
  3d2218:	ed8d7a29 	fsts	s14, [sp, #164]
  3d221c:	ed8d8a2e 	fsts	s16, [sp, #184]
  3d2220:	ed8d8a2b 	fsts	s16, [sp, #172]
  3d2224:	e58d3020 	str	r3, [sp, #32]
  3d2228:	ee477a06 	fmacs	s15, s14, s12
  3d222c:	ee666aa7 	fmuls	s13, s13, s15
  3d2230:	ee677a27 	fmuls	s15, s14, s15
  3d2234:	edcd6a2d 	fsts	s13, [sp, #180]
  3d2238:	edcd7a2c 	fsts	s15, [sp, #176]
  3d223c:	0a000156 	beq	3d279c <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x98c>
  3d2240:	e59a304c 	ldr	r3, [sl, #76]
  3d2244:	e1a00004 	mov	r0, r4
  3d2248:	e28d10b0 	add	r1, sp, #176	; 0xb0
  3d224c:	e28d20a4 	add	r2, sp, #164	; 0xa4
  3d2250:	e5d3e020 	ldrb	lr, [r3, #32]
  3d2254:	e593c010 	ldr	ip, [r3, #16]
  3d2258:	e35e0000 	cmp	lr, #0	; 0x0
  3d225c:	11a0300a 	movne	r3, sl
  3d2260:	03a03000 	moveq	r3, #0	; 0x0
  3d2264:	e58d3000 	str	r3, [sp]
  3d2268:	e1a0300c 	mov	r3, ip
  3d226c:	e59dc020 	ldr	ip, [sp, #32]
  3d2270:	e12fff3c 	blx	ip
  3d2274:	e59a304c 	ldr	r3, [sl, #76]
  3d2278:	e5d33020 	ldrb	r3, [r3, #32]
  3d227c:	e3530000 	cmp	r3, #0	; 0x0
  3d2280:	1a000074 	bne	3d2458 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x648>
  3d2284:	e594c04c 	ldr	ip, [r4, #76]
  3d2288:	e1cc01d8 	ldrd	r0, [ip, #24]
  3d228c:	e1cd02f0 	strd	r0, [sp, #32]
  3d2290:	e3a00002 	mov	r0, #2	; 0x2
  3d2294:	e1cd22d0 	ldrd	r2, [sp, #32]
  3d2298:	e3a01000 	mov	r1, #0	; 0x0
  3d229c:	e0022000 	and	r2, r2, r0
  3d22a0:	e0033001 	and	r3, r3, r1
  3d22a4:	e192c003 	orrs	ip, r2, r3
  3d22a8:	0a000008 	beq	3d22d0 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x4c0>
  3d22ac:	e35a0000 	cmp	sl, #0	; 0x0
  3d22b0:	0a000006 	beq	3d22d0 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x4c0>
  3d22b4:	e59ac04c 	ldr	ip, [sl, #76]
  3d22b8:	e1cc21d8 	ldrd	r2, [ip, #24]
  3d22bc:	e1cd22f0 	strd	r2, [sp, #32]
  3d22c0:	e0022000 	and	r2, r2, r0
  3d22c4:	e0033001 	and	r3, r3, r1
  3d22c8:	e192c003 	orrs	ip, r2, r3
  3d22cc:	1a0000e6 	bne	3d266c <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x85c>
  3d22d0:	e2583000 	subs	r3, r8, #0	; 0x0
  3d22d4:	13a03001 	movne	r3, #1	; 0x1
  3d22d8:	e3530000 	cmp	r3, #0	; 0x0
  3d22dc:	1a0000b1 	bne	3d25a8 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x798>
  3d22e0:	e3530000 	cmp	r3, #0	; 0x0
  3d22e4:	0a0000ad 	beq	3d25a0 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x790>
  3d22e8:	e5981010 	ldr	r1, [r8, #16]
  3d22ec:	e3510000 	cmp	r1, #0	; 0x0
  3d22f0:	0a0000aa 	beq	3d25a0 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x790>
  3d22f4:	e5d7303a 	ldrb	r3, [r7, #58]
  3d22f8:	e3530000 	cmp	r3, #0	; 0x0
  3d22fc:	1a0000a7 	bne	3d25a0 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x790>
  3d2300:	e28d40d4 	add	r4, sp, #212	; 0xd4
  3d2304:	e2811010 	add	r1, r1, #16	; 0x10
  3d2308:	e1a00004 	mov	r0, r4
  3d230c:	eb0570a2 	bl	52e59c <_ZN15AutoLockSegmentC1ER13SegmentHandle>
  3d2310:	e5989010 	ldr	r9, [r8, #16]
  3d2314:	e1d930f0 	ldrsh	r3, [r9]
  3d2318:	e3530003 	cmp	r3, #3	; 0x3
  3d231c:	0a000126 	beq	3d27bc <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x9ac>
  3d2320:	e3530002 	cmp	r3, #2	; 0x2
  3d2324:	1a000144 	bne	3d283c <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0xa2c>
  3d2328:	e35a0000 	cmp	sl, #0	; 0x0
  3d232c:	0a000146 	beq	3d284c <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0xa3c>
  3d2330:	e59a304c 	ldr	r3, [sl, #76]
  3d2334:	e5d33020 	ldrb	r3, [r3, #32]
  3d2338:	e3530000 	cmp	r3, #0	; 0x0
  3d233c:	0a000142 	beq	3d284c <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0xa3c>
  3d2340:	e59a37d0 	ldr	r3, [sl, #2000]
  3d2344:	e3530000 	cmp	r3, #0	; 0x0
  3d2348:	da00013f 	ble	3d284c <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0xa3c>
  3d234c:	e59a37dc 	ldr	r3, [sl, #2012]
  3d2350:	e5933000 	ldr	r3, [r3]
  3d2354:	e3530000 	cmp	r3, #0	; 0x0
  3d2358:	0a00013b 	beq	3d284c <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0xa3c>
  3d235c:	e51f21e0 	ldr	r2, [pc, #-480]	; 3d2184 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x374>
  3d2360:	e7952002 	ldr	r2, [r5, r2]
  3d2364:	e5922000 	ldr	r2, [r2]
  3d2368:	e1520003 	cmp	r2, r3
  3d236c:	0a000136 	beq	3d284c <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0xa3c>
  3d2370:	ed1f6a7b 	flds	s12, [pc, #-492]
  3d2374:	e5973020 	ldr	r3, [r7, #32]
  3d2378:	ed5f7a7e 	flds	s15, [pc, #-504]
  3d237c:	ed937a22 	flds	s14, [r3, #136]
  3d2380:	eec76a27 	fdivs	s13, s14, s15
  3d2384:	edd37a16 	flds	s15, [r3, #88]
  3d2388:	ed937a15 	flds	s14, [r3, #84]
  3d238c:	ee677aa7 	fmuls	s15, s15, s15
  3d2390:	ee477a07 	fmacs	s15, s14, s14
  3d2394:	ee667aa7 	fmuls	s15, s13, s15
  3d2398:	eef47ac6 	fcmpes	s15, s12
  3d239c:	eef1fa10 	fmstat
  3d23a0:	ca00017c 	bgt	3d2998 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0xb88>
  3d23a4:	e59a304c 	ldr	r3, [sl, #76]
  3d23a8:	e5d33020 	ldrb	r3, [r3, #32]
  3d23ac:	e3530000 	cmp	r3, #0	; 0x0
  3d23b0:	1a000129 	bne	3d285c <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0xa4c>
  3d23b4:	e1a00004 	mov	r0, r4
  3d23b8:	eb05707b 	bl	52e5ac <_ZN15AutoLockSegmentD1Ev>
  3d23bc:	e3a00001 	mov	r0, #1	; 0x1
  3d23c0:	eafffedf 	b	3d1f44 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x134>
  3d23c4:	e597c024 	ldr	ip, [r7, #36]
  3d23c8:	e1a00004 	mov	r0, r4
  3d23cc:	e893000c 	ldm	r3, {r2, r3}
  3d23d0:	e1a0100a 	mov	r1, sl
  3d23d4:	e58dc000 	str	ip, [sp]
  3d23d8:	eb0457e6 	bl	4e8378 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape>
  3d23dc:	e3a00001 	mov	r0, #1	; 0x1
  3d23e0:	eafffed7 	b	3d1f44 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x134>
  3d23e4:	e3a01001 	mov	r1, #1	; 0x1
  3d23e8:	e1a00004 	mov	r0, r4
  3d23ec:	e1a02001 	mov	r2, r1
  3d23f0:	eb01ca85 	bl	444e0c <_ZN10Projectile7explodeEbb>
  3d23f4:	eaffff4d 	b	3d2130 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x320>
  3d23f8:	e35a0000 	cmp	sl, #0	; 0x0
  3d23fc:	0affff6f 	beq	3d21c0 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x3b0>
  3d2400:	e59a104c 	ldr	r1, [sl, #76]
  3d2404:	e1c121d8 	ldrd	r2, [r1, #24]
  3d2408:	e1a00002 	mov	r0, r2
  3d240c:	e1a01003 	mov	r1, r3
  3d2410:	e3a02002 	mov	r2, #2	; 0x2
  3d2414:	e3a03000 	mov	r3, #0	; 0x0
  3d2418:	e0000002 	and	r0, r0, r2
  3d241c:	e0011003 	and	r1, r1, r3
  3d2420:	e1903001 	orrs	r3, r0, r1
  3d2424:	0affff65 	beq	3d21c0 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x3b0>
  3d2428:	e1a0000a 	mov	r0, sl
  3d242c:	e1a01004 	mov	r1, r4
  3d2430:	e28d20bc 	add	r2, sp, #188	; 0xbc
  3d2434:	edd97a00 	flds	s15, [r9]
  3d2438:	edcd7a2f 	fsts	s15, [sp, #188]
  3d243c:	edd97a01 	flds	s15, [r9, #4]
  3d2440:	edcd7a30 	fsts	s15, [sp, #192]
  3d2444:	ed5f7ab0 	flds	s15, [pc, #-704]
  3d2448:	edcd7a31 	fsts	s15, [sp, #196]
  3d244c:	eb06773c 	bl	570144 <_ZN9Character21collisionWithTrainCarEP8TrainCarN6glitch4core8vector3dIfEE>
  3d2450:	e3a00001 	mov	r0, #1	; 0x1
  3d2454:	eafffeba 	b	3d1f44 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x134>
  3d2458:	e5d6303a 	ldrb	r3, [r6, #58]
  3d245c:	e3530000 	cmp	r3, #0	; 0x0
  3d2460:	1afffeb6 	bne	3d1f40 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x130>
  3d2464:	eddb6a01 	flds	s13, [fp, #4]
  3d2468:	edd97a01 	flds	s15, [r9, #4]
  3d246c:	ee667aa7 	fmuls	s15, s13, s15
  3d2470:	ed9b7a00 	flds	s14, [fp]
  3d2474:	ed996a00 	flds	s12, [r9]
  3d2478:	e59a3000 	ldr	r3, [sl]
  3d247c:	e1a0000a 	mov	r0, sl
  3d2480:	e28d1098 	add	r1, sp, #152	; 0x98
  3d2484:	e28d208c 	add	r2, sp, #140	; 0x8c
  3d2488:	e593c1ac 	ldr	ip, [r3, #428]
  3d248c:	ed8d8a25 	fsts	s16, [sp, #148]
  3d2490:	ed8d8a28 	fsts	s16, [sp, #160]
  3d2494:	ee477a06 	fmacs	s15, s14, s12
  3d2498:	eef16a66 	fnegs	s13, s13
  3d249c:	eeb17a47 	fnegs	s14, s14
  3d24a0:	edcd6a24 	fsts	s13, [sp, #144]
  3d24a4:	ee266aa7 	fmuls	s12, s13, s15
  3d24a8:	ed8d7a23 	fsts	s14, [sp, #140]
  3d24ac:	ee677a27 	fmuls	s15, s14, s15
  3d24b0:	ed8d6a27 	fsts	s12, [sp, #156]
  3d24b4:	edcd7a26 	fsts	s15, [sp, #152]
  3d24b8:	e594304c 	ldr	r3, [r4, #76]
  3d24bc:	e5d3e020 	ldrb	lr, [r3, #32]
  3d24c0:	e5933010 	ldr	r3, [r3, #16]
  3d24c4:	e35e0000 	cmp	lr, #0	; 0x0
  3d24c8:	03a04000 	moveq	r4, #0	; 0x0
  3d24cc:	e58d4000 	str	r4, [sp]
  3d24d0:	e12fff3c 	blx	ip
  3d24d4:	e3a00001 	mov	r0, #1	; 0x1
  3d24d8:	eafffe99 	b	3d1f44 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x134>
  3d24dc:	e5943000 	ldr	r3, [r4]
  3d24e0:	e1a00004 	mov	r0, r4
  3d24e4:	e1a0e00f 	mov	lr, pc
  3d24e8:	e593f08c 	ldr	pc, [r3, #140]
  3d24ec:	e5943000 	ldr	r3, [r4]
  3d24f0:	e1a02000 	mov	r2, r0
  3d24f4:	e1a00004 	mov	r0, r4
  3d24f8:	edd28a15 	flds	s17, [r2, #84]
  3d24fc:	ed928a16 	flds	s16, [r2, #88]
  3d2500:	e1a0e00f 	mov	lr, pc
  3d2504:	e593f08c 	ldr	pc, [r3, #140]
  3d2508:	ee687a08 	fmuls	s15, s16, s16
  3d250c:	e3a0143f 	mov	r1, #1056964608	; 0x3f000000
  3d2510:	ee487aa8 	fmacs	s15, s17, s17
  3d2514:	e5903078 	ldr	r3, [r0, #120]
  3d2518:	ed939a0b 	flds	s18, [r3, #44]
  3d251c:	ee170a90 	fmrs	r0, s15
  3d2520:	ebfe7b5d 	bl	37129c <_ZN3glf11GlobalsBaseD1Ev-0x2ac>
  3d2524:	e5943000 	ldr	r3, [r4]
  3d2528:	e5945084 	ldr	r5, [r4, #132]
  3d252c:	ed9baa01 	flds	s20, [fp, #4]
  3d2530:	eddbaa00 	flds	s21, [fp]
  3d2534:	ee090a90 	fmsr	s19, r0
  3d2538:	e1a00004 	mov	r0, r4
  3d253c:	e1a0e00f 	mov	lr, pc
  3d2540:	e593f08c 	ldr	pc, [r3, #140]
  3d2544:	e5903000 	ldr	r3, [r0]
  3d2548:	e1a04000 	mov	r4, r0
  3d254c:	e3530000 	cmp	r3, #0	; 0x0
  3d2550:	0afffe7a 	beq	3d1f40 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x130>
  3d2554:	ee075a10 	fmsr	s14, r5
  3d2558:	eef87ac7 	fsitos	s15, s14
  3d255c:	ee897aa7 	fdivs	s14, s19, s15
  3d2560:	ee676a8a 	fmuls	s13, s15, s20
  3d2564:	ee677aaa 	fmuls	s15, s15, s21
  3d2568:	ee068ac7 	fnmacs	s16, s13, s14
  3d256c:	ee478ac7 	fnmacs	s17, s15, s14
  3d2570:	eeb07a68 	fcpys	s14, s17
  3d2574:	ee688a09 	fmuls	s17, s16, s18
  3d2578:	ee278a09 	fmuls	s16, s14, s18
  3d257c:	ee687aa8 	fmuls	s15, s17, s17
  3d2580:	ee487a08 	fmacs	s15, s16, s16
  3d2584:	eef57ac0 	fcmpezs	s15
  3d2588:	eef1fa10 	fmstat
  3d258c:	ca0000b0 	bgt	3d2854 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0xa44>
  3d2590:	ed848a15 	fsts	s16, [r4, #84]
  3d2594:	edc48a16 	fsts	s17, [r4, #88]
  3d2598:	e3a00001 	mov	r0, #1	; 0x1
  3d259c:	eafffe68 	b	3d1f44 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x134>
  3d25a0:	e3a00000 	mov	r0, #0	; 0x0
  3d25a4:	eafffe66 	b	3d1f44 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x134>
  3d25a8:	e594304c 	ldr	r3, [r4, #76]
  3d25ac:	e5d33020 	ldrb	r3, [r3, #32]
  3d25b0:	e3530000 	cmp	r3, #0	; 0x0
  3d25b4:	1affff4b 	bne	3d22e8 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x4d8>
  3d25b8:	e5943008 	ldr	r3, [r4, #8]
  3d25bc:	e3130a02 	tst	r3, #8192	; 0x2000
  3d25c0:	0affff48 	beq	3d22e8 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x4d8>
  3d25c4:	e59a304c 	ldr	r3, [sl, #76]
  3d25c8:	e1c301d8 	ldrd	r0, [r3, #24]
  3d25cc:	e1cd02f0 	strd	r0, [sp, #32]
  3d25d0:	e3a01000 	mov	r1, #0	; 0x0
  3d25d4:	e1cd22d0 	ldrd	r2, [sp, #32]
  3d25d8:	e3a00002 	mov	r0, #2	; 0x2
  3d25dc:	e0022000 	and	r2, r2, r0
  3d25e0:	e0033001 	and	r3, r3, r1
  3d25e4:	e1921003 	orrs	r1, r2, r3
  3d25e8:	0affff3e 	beq	3d22e8 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x4d8>
  3d25ec:	e5da3554 	ldrb	r3, [sl, #1364]
  3d25f0:	e3530000 	cmp	r3, #0	; 0x0
  3d25f4:	0affff3b 	beq	3d22e8 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x4d8>
  3d25f8:	e59a35ac 	ldr	r3, [sl, #1452]
  3d25fc:	e1530006 	cmp	r3, r6
  3d2600:	0affff38 	beq	3d22e8 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x4d8>
  3d2604:	e5962024 	ldr	r2, [r6, #36]
  3d2608:	e5920004 	ldr	r0, [r2, #4]
  3d260c:	e3500001 	cmp	r0, #1	; 0x1
  3d2610:	1affff34 	bne	3d22e8 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x4d8>
  3d2614:	e5963020 	ldr	r3, [r6, #32]
  3d2618:	ed927a0e 	flds	s14, [r2, #56]
  3d261c:	edd37a08 	flds	s15, [r3, #32]
  3d2620:	ee677a27 	fmuls	s15, s14, s15
  3d2624:	edd26a0d 	flds	s13, [r2, #52]
  3d2628:	edd34a07 	flds	s9, [r3, #28]
  3d262c:	ed934a06 	flds	s8, [r3, #24]
  3d2630:	ed935a05 	flds	s10, [r3, #20]
  3d2634:	eddb5a01 	flds	s11, [fp, #4]
  3d2638:	ed9b6a00 	flds	s12, [fp]
  3d263c:	ee467a84 	fmacs	s15, s13, s8
  3d2640:	ee277a24 	fmuls	s14, s14, s9
  3d2644:	ee067a85 	fmacs	s14, s13, s10
  3d2648:	ee677aa5 	fmuls	s15, s15, s11
  3d264c:	ee477a06 	fmacs	s15, s14, s12
  3d2650:	ed9f7ac8 	flds	s14, [pc, #800]
  3d2654:	eef07ae7 	fabss	s15, s15
  3d2658:	eef47ac7 	fcmpes	s15, s14
  3d265c:	eef1fa10 	fmstat
  3d2660:	c5ca05b0 	strbgt	r0, [sl, #1456]
  3d2664:	daffff1f 	ble	3d22e8 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x4d8>
  3d2668:	eafffe35 	b	3d1f44 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x134>
  3d266c:	e1a00004 	mov	r0, r4
  3d2670:	eb0094e4 	bl	3f7a08 <_ZN12ILevelObject2isI6PlayerEEbv>
  3d2674:	e3500000 	cmp	r0, #0	; 0x0
  3d2678:	1a00010a 	bne	3d2aa8 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0xc98>
  3d267c:	e1a00004 	mov	r0, r4
  3d2680:	eb06619f 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  3d2684:	e3500000 	cmp	r0, #0	; 0x0
  3d2688:	0a00001f 	beq	3d270c <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x8fc>
  3d268c:	e5943000 	ldr	r3, [r4]
  3d2690:	e1a00004 	mov	r0, r4
  3d2694:	e1a0e00f 	mov	lr, pc
  3d2698:	e593f08c 	ldr	pc, [r3, #140]
  3d269c:	e59a3000 	ldr	r3, [sl]
  3d26a0:	e1a02000 	mov	r2, r0
  3d26a4:	e1a0000a 	mov	r0, sl
  3d26a8:	edd28a15 	flds	s17, [r2, #84]
  3d26ac:	ed928a16 	flds	s16, [r2, #88]
  3d26b0:	e1a0e00f 	mov	lr, pc
  3d26b4:	e593f08c 	ldr	pc, [r3, #140]
  3d26b8:	ee287a08 	fmuls	s14, s16, s16
  3d26bc:	ee087aa8 	fmacs	s14, s17, s17
  3d26c0:	edd07a16 	flds	s15, [r0, #88]
  3d26c4:	edd06a15 	flds	s13, [r0, #84]
  3d26c8:	ee677aa7 	fmuls	s15, s15, s15
  3d26cc:	ee467aa6 	fmacs	s15, s13, s13
  3d26d0:	eeb47ae7 	fcmpes	s14, s15
  3d26d4:	eef1fa10 	fmstat
  3d26d8:	bafffe18 	blt	3d1f40 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x130>
  3d26dc:	e1a0000a 	mov	r0, sl
  3d26e0:	e1a01004 	mov	r1, r4
  3d26e4:	e28d2080 	add	r2, sp, #128	; 0x80
  3d26e8:	edd97a00 	flds	s15, [r9]
  3d26ec:	edcd7a20 	fsts	s15, [sp, #128]
  3d26f0:	edd97a01 	flds	s15, [r9, #4]
  3d26f4:	edcd7a21 	fsts	s15, [sp, #132]
  3d26f8:	eddf7a9f 	flds	s15, [pc, #636]
  3d26fc:	edcd7a22 	fsts	s15, [sp, #136]
  3d2700:	eb06b93b 	bl	580bf4 <_ZN9Character8onBumpedEPS_N6glitch4core8vector3dIfEE>
  3d2704:	e3a00001 	mov	r0, #1	; 0x1
  3d2708:	eafffe0d 	b	3d1f44 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x134>
  3d270c:	e1a0000a 	mov	r0, sl
  3d2710:	eb06617b 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  3d2714:	e3500000 	cmp	r0, #0	; 0x0
  3d2718:	0afffe08 	beq	3d1f40 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x130>
  3d271c:	e59a3000 	ldr	r3, [sl]
  3d2720:	e1a0000a 	mov	r0, sl
  3d2724:	e1a0e00f 	mov	lr, pc
  3d2728:	e593f08c 	ldr	pc, [r3, #140]
  3d272c:	e5943000 	ldr	r3, [r4]
  3d2730:	e1a02000 	mov	r2, r0
  3d2734:	e1a00004 	mov	r0, r4
  3d2738:	edd28a15 	flds	s17, [r2, #84]
  3d273c:	ed928a16 	flds	s16, [r2, #88]
  3d2740:	e1a0e00f 	mov	lr, pc
  3d2744:	e593f08c 	ldr	pc, [r3, #140]
  3d2748:	ee287a08 	fmuls	s14, s16, s16
  3d274c:	ee087aa8 	fmacs	s14, s17, s17
  3d2750:	edd07a16 	flds	s15, [r0, #88]
  3d2754:	edd06a15 	flds	s13, [r0, #84]
  3d2758:	ee677aa7 	fmuls	s15, s15, s15
  3d275c:	ee467aa6 	fmacs	s15, s13, s13
  3d2760:	eeb47ae7 	fcmpes	s14, s15
  3d2764:	eef1fa10 	fmstat
  3d2768:	bafffdf4 	blt	3d1f40 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x130>
  3d276c:	e1a00004 	mov	r0, r4
  3d2770:	e1a0100a 	mov	r1, sl
  3d2774:	e28d2074 	add	r2, sp, #116	; 0x74
  3d2778:	edd97a00 	flds	s15, [r9]
  3d277c:	edcd7a1d 	fsts	s15, [sp, #116]
  3d2780:	edd97a01 	flds	s15, [r9, #4]
  3d2784:	edcd7a1e 	fsts	s15, [sp, #120]
  3d2788:	eddf7a7b 	flds	s15, [pc, #492]
  3d278c:	edcd7a1f 	fsts	s15, [sp, #124]
  3d2790:	eb06b917 	bl	580bf4 <_ZN9Character8onBumpedEPS_N6glitch4core8vector3dIfEE>
  3d2794:	e3a00001 	mov	r0, #1	; 0x1
  3d2798:	eafffde9 	b	3d1f44 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x134>
  3d279c:	e1a0c003 	mov	ip, r3
  3d27a0:	e58da000 	str	sl, [sp]
  3d27a4:	e1a00004 	mov	r0, r4
  3d27a8:	e28d10b0 	add	r1, sp, #176	; 0xb0
  3d27ac:	e28d20a4 	add	r2, sp, #164	; 0xa4
  3d27b0:	e3e03000 	mvn	r3, #0	; 0x0
  3d27b4:	e12fff3c 	blx	ip
  3d27b8:	eafffeb1 	b	3d2284 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x474>
  3d27bc:	e35a0000 	cmp	sl, #0	; 0x0
  3d27c0:	0a00001d 	beq	3d283c <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0xa2c>
  3d27c4:	e59a304c 	ldr	r3, [sl, #76]
  3d27c8:	e3a00002 	mov	r0, #2	; 0x2
  3d27cc:	e3a01000 	mov	r1, #0	; 0x0
  3d27d0:	e1c381d8 	ldrd	r8, [r3, #24]
  3d27d4:	e0082000 	and	r2, r8, r0
  3d27d8:	e0093001 	and	r3, r9, r1
  3d27dc:	e192c003 	orrs	ip, r2, r3
  3d27e0:	0a000015 	beq	3d283c <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0xa2c>
  3d27e4:	e5da3554 	ldrb	r3, [sl, #1364]
  3d27e8:	e3530000 	cmp	r3, #0	; 0x0
  3d27ec:	0a000012 	beq	3d283c <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0xa2c>
  3d27f0:	e59a35ac 	ldr	r3, [sl, #1452]
  3d27f4:	e1530006 	cmp	r3, r6
  3d27f8:	0a00000f 	beq	3d283c <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0xa2c>
  3d27fc:	e5963024 	ldr	r3, [r6, #36]
  3d2800:	e5932004 	ldr	r2, [r3, #4]
  3d2804:	e3520001 	cmp	r2, #1	; 0x1
  3d2808:	1a00000b 	bne	3d283c <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0xa2c>
  3d280c:	ed9b7a01 	flds	s14, [fp, #4]
  3d2810:	edd37a0e 	flds	s15, [r3, #56]
  3d2814:	ee677a27 	fmuls	s15, s14, s15
  3d2818:	eddb6a00 	flds	s13, [fp]
  3d281c:	ed937a0d 	flds	s14, [r3, #52]
  3d2820:	ee467a87 	fmacs	s15, s13, s14
  3d2824:	ed9f7a53 	flds	s14, [pc, #332]
  3d2828:	eef07ae7 	fabss	s15, s15
  3d282c:	eef47ac7 	fcmpes	s15, s14
  3d2830:	eef1fa10 	fmstat
  3d2834:	c5ca25b0 	strbgt	r2, [sl, #1456]
  3d2838:	cafffedd 	bgt	3d23b4 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x5a4>
  3d283c:	e1a00004 	mov	r0, r4
  3d2840:	eb056f59 	bl	52e5ac <_ZN15AutoLockSegmentD1Ev>
  3d2844:	e3a00000 	mov	r0, #0	; 0x0
  3d2848:	eafffdbd 	b	3d1f44 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x134>
  3d284c:	ed9f6a4b 	flds	s12, [pc, #300]
  3d2850:	eafffec7 	b	3d2374 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x564>
  3d2854:	eb011e49 	bl	41a180 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1968>
  3d2858:	eaffff4c 	b	3d2590 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x780>
  3d285c:	e59a3000 	ldr	r3, [sl]
  3d2860:	e1a0000a 	mov	r0, sl
  3d2864:	e1a0e00f 	mov	lr, pc
  3d2868:	e593f0a0 	ldr	pc, [r3, #160]
  3d286c:	eef27a0e 	fconsts	s15, #46
  3d2870:	ee070a10 	fmsr	s14, r0
  3d2874:	eeb47a67 	fcmps	s14, s15
  3d2878:	eef1fa10 	fmstat
  3d287c:	dafffecc 	ble	3d23b4 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x5a4>
  3d2880:	e59a3000 	ldr	r3, [sl]
  3d2884:	e1a0000a 	mov	r0, sl
  3d2888:	e59361b8 	ldr	r6, [r3, #440]
  3d288c:	e1a0e00f 	mov	lr, pc
  3d2890:	e593f0a0 	ldr	pc, [r3, #160]
  3d2894:	e3a02002 	mov	r2, #2	; 0x2
  3d2898:	e3a03000 	mov	r3, #0	; 0x0
  3d289c:	e1a01000 	mov	r1, r0
  3d28a0:	e1a0000a 	mov	r0, sl
  3d28a4:	e12fff36 	blx	r6
  3d28a8:	e250b000 	subs	fp, r0, #0	; 0x0
  3d28ac:	0afffec0 	beq	3d23b4 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x5a4>
  3d28b0:	e59f30cc 	ldr	r3, [pc, #204]	; 3d2984 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0xb74>
  3d28b4:	e30028b8 	movw	r2, #2232	; 0x8b8
  3d28b8:	e3a06000 	mov	r6, #0	; 0x0
  3d28bc:	e3a07002 	mov	r7, #2	; 0x2
  3d28c0:	e7953003 	ldr	r3, [r5, r3]
  3d28c4:	e5933000 	ldr	r3, [r3]
  3d28c8:	e18380d2 	ldrd	r8, [r3, r2]
  3d28cc:	e0080006 	and	r0, r8, r6
  3d28d0:	e0091007 	and	r1, r9, r7
  3d28d4:	e3500000 	cmp	r0, #0	; 0x0
  3d28d8:	1a000001 	bne	3d28e4 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0xad4>
  3d28dc:	e3510002 	cmp	r1, #2	; 0x2
  3d28e0:	0afffeb3 	beq	3d23b4 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x5a4>
  3d28e4:	e1a00003 	mov	r0, r3
  3d28e8:	e5933000 	ldr	r3, [r3]
  3d28ec:	e1a0e00f 	mov	lr, pc
  3d28f0:	e593f140 	ldr	pc, [r3, #320]
  3d28f4:	e15a0000 	cmp	sl, r0
  3d28f8:	1afffead 	bne	3d23b4 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x5a4>
  3d28fc:	ebfef90b 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3d2900:	e28d9050 	add	r9, sp, #80	; 0x50
  3d2904:	e1a0100a 	mov	r1, sl
  3d2908:	e59a3000 	ldr	r3, [sl]
  3d290c:	e1a08000 	mov	r8, r0
  3d2910:	e1a00009 	mov	r0, r9
  3d2914:	e1a0e00f 	mov	lr, pc
  3d2918:	e593f06c 	ldr	pc, [r3, #108]
  3d291c:	eb05bf6d 	bl	5426d8 <_ZN12SoundManager11isSuspendedEv>
  3d2920:	e2507000 	subs	r7, r0, #0	; 0x0
  3d2924:	1a000064 	bne	3d2abc <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0xcac>
  3d2928:	eef77a00 	fconsts	s15, #112
  3d292c:	e28d6028 	add	r6, sp, #40	; 0x28
  3d2930:	e3a0c001 	mov	ip, #1	; 0x1
  3d2934:	e1a0200b 	mov	r2, fp
  3d2938:	e5c8c13c 	strb	ip, [r8, #316]
  3d293c:	e1a03009 	mov	r3, r9
  3d2940:	e1a00006 	mov	r0, r6
  3d2944:	e1a01008 	mov	r1, r8
  3d2948:	ed9f7a0b 	flds	s14, [pc, #44]
  3d294c:	e58dc00c 	str	ip, [sp, #12]
  3d2950:	ed8d7a02 	fsts	s14, [sp, #8]
  3d2954:	e58d7000 	str	r7, [sp]
  3d2958:	e58d7014 	str	r7, [sp, #20]
  3d295c:	edcd7a04 	fsts	s15, [sp, #16]
  3d2960:	edcd7a01 	fsts	s15, [sp, #4]
  3d2964:	eb05b9b4 	bl	54103c <_ZN12SoundManager6playExEPKcPKN6glitch4core8vector3dIfEEbffbfPFvRN3vox13EmitterHandleEPvNS8_18EmitterExternStateEE>
  3d2968:	e5c8713c 	strb	r7, [r8, #316]
  3d296c:	e1a00006 	mov	r0, r6
  3d2970:	eb1517a0 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  3d2974:	eafffe8e 	b	3d23b4 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x5a4>
  3d2978:	3f34fdf4 	.word	0x3f34fdf4
  3d297c:	00000000 	.word	0x00000000
  3d2980:	41f6e9df 	.word	0x41f6e9df
  3d2984:	00003748 	.word	0x00003748
  3d2988:	00002e28 	.word	0x00002e28
  3d298c:	00001670 	.word	0x00001670
  3d2990:	42c80000 	.word	0x42c80000
  3d2994:	42480000 	.word	0x42480000
  3d2998:	ebfff3ca 	bl	3cf8c8 <_Z19AcquireDestructiblev>
  3d299c:	e2508000 	subs	r8, r0, #0	; 0x0
  3d29a0:	0afffe7f 	beq	3d23a4 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x594>
  3d29a4:	e5886000 	str	r6, [r8]
  3d29a8:	ed5f7a08 	flds	s15, [pc, #-32]
  3d29ac:	e5887004 	str	r7, [r8, #4]
  3d29b0:	e28d0068 	add	r0, sp, #104	; 0x68
  3d29b4:	e5973020 	ldr	r3, [r7, #32]
  3d29b8:	ed937a03 	flds	s14, [r3, #12]
  3d29bc:	e5962020 	ldr	r2, [r6, #32]
  3d29c0:	ed926a04 	flds	s12, [r2, #16]
  3d29c4:	edd26a03 	flds	s13, [r2, #12]
  3d29c8:	ee766ac7 	fsubs	s13, s13, s14
  3d29cc:	ed937a04 	flds	s14, [r3, #16]
  3d29d0:	edd35a15 	flds	s11, [r3, #84]
  3d29d4:	ed935a16 	flds	s10, [r3, #88]
  3d29d8:	edc85a02 	fsts	s11, [r8, #8]
  3d29dc:	ed885a03 	fsts	s10, [r8, #12]
  3d29e0:	ed5f5a15 	flds	s11, [pc, #-84]
  3d29e4:	edcd5a1c 	fsts	s11, [sp, #112]
  3d29e8:	ee367a47 	fsubs	s14, s12, s14
  3d29ec:	ee277a27 	fmuls	s14, s14, s15
  3d29f0:	ee667aa7 	fmuls	s15, s13, s15
  3d29f4:	ed8d7a1b 	fsts	s14, [sp, #108]
  3d29f8:	edcd7a1a 	fsts	s15, [sp, #104]
  3d29fc:	eb008775 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3d2a00:	edd87a03 	flds	s15, [r8, #12]
  3d2a04:	ee677aa7 	fmuls	s15, s15, s15
  3d2a08:	ed987a02 	flds	s14, [r8, #8]
  3d2a0c:	ee477a07 	fmacs	s15, s14, s14
  3d2a10:	e1a01000 	mov	r1, r0
  3d2a14:	e28d005c 	add	r0, sp, #92	; 0x5c
  3d2a18:	eef17ae7 	fsqrts	s15, s15
  3d2a1c:	ee172a90 	fmrs	r2, s15
  3d2a20:	eb008785 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3d2a24:	eddd7a17 	flds	s15, [sp, #92]
  3d2a28:	e35a0000 	cmp	sl, #0	; 0x0
  3d2a2c:	edc87a04 	fsts	s15, [r8, #16]
  3d2a30:	eddd7a18 	flds	s15, [sp, #96]
  3d2a34:	edc87a05 	fsts	s15, [r8, #20]
  3d2a38:	eddd7a19 	flds	s15, [sp, #100]
  3d2a3c:	e3a03e7d 	mov	r3, #2000	; 0x7d0
  3d2a40:	edc87a06 	fsts	s15, [r8, #24]
  3d2a44:	e588901c 	str	r9, [r8, #28]
  3d2a48:	e5883168 	str	r3, [r8, #360]
  3d2a4c:	0a00000e 	beq	3d2a8c <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0xc7c>
  3d2a50:	e59a304c 	ldr	r3, [sl, #76]
  3d2a54:	e5d33020 	ldrb	r3, [r3, #32]
  3d2a58:	e3530000 	cmp	r3, #0	; 0x0
  3d2a5c:	0a00000a 	beq	3d2a8c <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0xc7c>
  3d2a60:	e51f30e4 	ldr	r3, [pc, #-228]	; 3d2984 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0xb74>
  3d2a64:	e7953003 	ldr	r3, [r5, r3]
  3d2a68:	e5933000 	ldr	r3, [r3]
  3d2a6c:	e1a00003 	mov	r0, r3
  3d2a70:	e5933000 	ldr	r3, [r3]
  3d2a74:	e1a0e00f 	mov	lr, pc
  3d2a78:	e593f140 	ldr	pc, [r3, #320]
  3d2a7c:	e3500000 	cmp	r0, #0	; 0x0
  3d2a80:	0a000001 	beq	3d2a8c <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0xc7c>
  3d2a84:	e15a0000 	cmp	sl, r0
  3d2a88:	0a00001d 	beq	3d2b04 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0xcf4>
  3d2a8c:	e1a00008 	mov	r0, r8
  3d2a90:	ebfffa61 	bl	3d141c <_ZN16DestructibleInfo3HitEv>
  3d2a94:	e3500000 	cmp	r0, #0	; 0x0
  3d2a98:	1afffe41 	bne	3d23a4 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x594>
  3d2a9c:	e1a00008 	mov	r0, r8
  3d2aa0:	ebfff60a 	bl	3d02d0 <_ZN16DestructibleInfo6DeinitEv>
  3d2aa4:	eafffe3e 	b	3d23a4 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x594>
  3d2aa8:	e1a0000a 	mov	r0, sl
  3d2aac:	eb0093d5 	bl	3f7a08 <_ZN12ILevelObject2isI6PlayerEEbv>
  3d2ab0:	e3500000 	cmp	r0, #0	; 0x0
  3d2ab4:	1afffe05 	bne	3d22d0 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x4c0>
  3d2ab8:	eafffeef 	b	3d267c <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x86c>
  3d2abc:	e51f213c 	ldr	r2, [pc, #-316]	; 3d2988 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0xb78>
  3d2ac0:	e28d60d8 	add	r6, sp, #216	; 0xd8
  3d2ac4:	e3a03000 	mov	r3, #0	; 0x0
  3d2ac8:	e3e00000 	mvn	r0, #0	; 0x0
  3d2acc:	e3e01000 	mvn	r1, #0	; 0x0
  3d2ad0:	e58d3048 	str	r3, [sp, #72]
  3d2ad4:	e7952002 	ldr	r2, [r5, r2]
  3d2ad8:	e58d3038 	str	r3, [sp, #56]
  3d2adc:	e2822008 	add	r2, r2, #8	; 0x8
  3d2ae0:	e1cd03f0 	strd	r0, [sp, #48]
  3d2ae4:	e52620b0 	str	r2, [r6, #-176]!
  3d2ae8:	e58d303c 	str	r3, [sp, #60]
  3d2aec:	e58d3040 	str	r3, [sp, #64]
  3d2af0:	e58d3044 	str	r3, [sp, #68]
  3d2af4:	eaffff9c 	b	3d296c <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0xb5c>
  3d2af8:	e2583000 	subs	r3, r8, #0	; 0x0
  3d2afc:	13a03001 	movne	r3, #1	; 0x1
  3d2b00:	eafffdf6 	b	3d22e0 <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0x4d0>
  3d2b04:	e51f3180 	ldr	r3, [pc, #-384]	; 3d298c <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0xb7c>
  3d2b08:	e1a01008 	mov	r1, r8
  3d2b0c:	e7950003 	ldr	r0, [r5, r3]
  3d2b10:	eb0235e1 	bl	46029c <_ZN18AchievementManager27recordDestroyedDestructibleERK16DestructibleInfo>
  3d2b14:	eaffffdc 	b	3d2a8c <_ZN15ContactListener19ProcessBeginContactEP9b2FixtureS1_R6b2Vec2S3_S3_+0xc7c>

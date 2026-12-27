/* _ZN10GameObject10CreateBodyEv
 * GameObject::CreateBody()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34571
 * Address: 0x004f6e94  Size: 0x3d4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObject; source candidate from embedded path
 * Source file candidate: GameObject.cpp
 * Section: .text
 * Alias symbol indices: 34571
 * Status: analysis listing
 */

004f6e94 <_ZN10GameObject10CreateBodyEv>:
  4f6e94:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4f6e98:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4f6e9c:	e59060b0 	ldr	r6, [r0, #176]
  4f6ea0:	e59f43ac 	ldr	r4, [pc, #940]	; 4f7254 <_ZN10GameObject10CreateBodyEv+0x3c0>
  4f6ea4:	e24ddf5b 	sub	sp, sp, #364	; 0x16c
  4f6ea8:	e3560000 	cmp	r6, #0	; 0x0
  4f6eac:	e1a05000 	mov	r5, r0
  4f6eb0:	e08f4004 	add	r4, pc, r4
  4f6eb4:	0a000002 	beq	4f6ec4 <_ZN10GameObject10CreateBodyEv+0x30>
  4f6eb8:	e28ddf5b 	add	sp, sp, #364	; 0x16c
  4f6ebc:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4f6ec0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4f6ec4:	eeb79a00 	fconsts	s18, #112
  4f6ec8:	e5903024 	ldr	r3, [r0, #36]
  4f6ecc:	eddf8adc 	flds	s17, [pc, #880]
  4f6ed0:	e3a07001 	mov	r7, #1	; 0x1
  4f6ed4:	e3530000 	cmp	r3, #0	; 0x0
  4f6ed8:	e58d60b0 	str	r6, [sp, #176]
  4f6edc:	edcd8a22 	fsts	s17, [sp, #136]
  4f6ee0:	edcd8a23 	fsts	s17, [sp, #140]
  4f6ee4:	edcd8a24 	fsts	s17, [sp, #144]
  4f6ee8:	edcd8a25 	fsts	s17, [sp, #148]
  4f6eec:	edcd8a26 	fsts	s17, [sp, #152]
  4f6ef0:	edcd8a27 	fsts	s17, [sp, #156]
  4f6ef4:	edcd8a28 	fsts	s17, [sp, #160]
  4f6ef8:	edcd8a29 	fsts	s17, [sp, #164]
  4f6efc:	e5cd70a8 	strb	r7, [sp, #168]
  4f6f00:	edcd8a2e 	fsts	s17, [sp, #184]
  4f6f04:	e5cd70a9 	strb	r7, [sp, #169]
  4f6f08:	edcd8a2f 	fsts	s17, [sp, #188]
  4f6f0c:	e5cd60aa 	strb	r6, [sp, #170]
  4f6f10:	e5cd60ab 	strb	r6, [sp, #171]
  4f6f14:	ed8d9a2d 	fsts	s18, [sp, #180]
  4f6f18:	e58d6084 	str	r6, [sp, #132]
  4f6f1c:	e5cd70ac 	strb	r7, [sp, #172]
  4f6f20:	0affffe4 	beq	4f6eb8 <_ZN10GameObject10CreateBodyEv+0x24>
  4f6f24:	e1a00003 	mov	r0, r3
  4f6f28:	e5933000 	ldr	r3, [r3]
  4f6f2c:	e1a0e00f 	mov	lr, pc
  4f6f30:	e593f044 	ldr	pc, [r3, #68]
  4f6f34:	e1a01005 	mov	r1, r5
  4f6f38:	e28d800c 	add	r8, sp, #12	; 0xc
  4f6f3c:	e28daf42 	add	sl, sp, #264	; 0x108
  4f6f40:	e28d90f8 	add	r9, sp, #248	; 0xf8
  4f6f44:	e28db0c0 	add	fp, sp, #192	; 0xc0
  4f6f48:	edd07a00 	flds	s15, [r0]
  4f6f4c:	e1a02000 	mov	r2, r0
  4f6f50:	edcd7a38 	fsts	s15, [sp, #224]
  4f6f54:	e28d0f55 	add	r0, sp, #340	; 0x154
  4f6f58:	edd27a01 	flds	s15, [r2, #4]
  4f6f5c:	edcd7a39 	fsts	s15, [sp, #228]
  4f6f60:	ed928a02 	flds	s16, [r2, #8]
  4f6f64:	e5953000 	ldr	r3, [r5]
  4f6f68:	ed8d8a3a 	fsts	s16, [sp, #232]
  4f6f6c:	edd27a03 	flds	s15, [r2, #12]
  4f6f70:	edcd7a3b 	fsts	s15, [sp, #236]
  4f6f74:	edd27a04 	flds	s15, [r2, #16]
  4f6f78:	edcd7a3c 	fsts	s15, [sp, #240]
  4f6f7c:	edd27a05 	flds	s15, [r2, #20]
  4f6f80:	e28d20e0 	add	r2, sp, #224	; 0xe0
  4f6f84:	edcd7a3d 	fsts	s15, [sp, #244]
  4f6f88:	e58d2004 	str	r2, [sp, #4]
  4f6f8c:	e1a0e00f 	mov	lr, pc
  4f6f90:	e593f06c 	ldr	pc, [r3, #108]
  4f6f94:	e28d0f52 	add	r0, sp, #328	; 0x148
  4f6f98:	e1a01005 	mov	r1, r5
  4f6f9c:	e5953000 	ldr	r3, [r5]
  4f6fa0:	eddd9a57 	flds	s19, [sp, #348]
  4f6fa4:	ee789a29 	fadds	s19, s16, s19
  4f6fa8:	ed9d8a3d 	flds	s16, [sp, #244]
  4f6fac:	e1a0e00f 	mov	lr, pc
  4f6fb0:	e593f06c 	ldr	pc, [r3, #108]
  4f6fb4:	e59f129c 	ldr	r1, [pc, #668]	; 4f7258 <_ZN10GameObject10CreateBodyEv+0x3c4>
  4f6fb8:	e1a03007 	mov	r3, r7
  4f6fbc:	e3a02f57 	mov	r2, #348	; 0x15c
  4f6fc0:	e3a00014 	mov	r0, #20	; 0x14
  4f6fc4:	e08f1001 	add	r1, pc, r1
  4f6fc8:	eddd7a54 	flds	s15, [sp, #336]
  4f6fcc:	ee388a27 	fadds	s16, s16, s15
  4f6fd0:	ebfa54b5 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4f6fd4:	e59f2280 	ldr	r2, [pc, #640]	; 4f725c <_ZN10GameObject10CreateBodyEv+0x3c8>
  4f6fd8:	e28d1084 	add	r1, sp, #132	; 0x84
  4f6fdc:	e7942002 	ldr	r2, [r4, r2]
  4f6fe0:	e1a03000 	mov	r3, r0
  4f6fe4:	edc09a01 	fsts	s19, [r0, #4]
  4f6fe8:	e5805000 	str	r5, [r0]
  4f6fec:	ed808a02 	fsts	s16, [r0, #8]
  4f6ff0:	e580600c 	str	r6, [r0, #12]
  4f6ff4:	e5806010 	str	r6, [r0, #16]
  4f6ff8:	e5920000 	ldr	r0, [r2]
  4f6ffc:	e58d30b0 	str	r3, [sp, #176]
  4f7000:	eb11d33d 	bl	96bcfc <_ZN7b2World10CreateBodyEPK9b2BodyDef>
  4f7004:	e3001000 	movw	r1, #0	; 0x0
  4f7008:	e34412c8 	movt	r1, #17096	; 0x42c8
  4f700c:	e58500b0 	str	r0, [r5, #176]
  4f7010:	e59d0004 	ldr	r0, [sp, #4]
  4f7014:	eb007739 	bl	514d00 <_ZN6glitch4core8vector3dIfEdVEf>
  4f7018:	e59d3004 	ldr	r3, [sp, #4]
  4f701c:	e3001000 	movw	r1, #0	; 0x0
  4f7020:	e283000c 	add	r0, r3, #12	; 0xc
  4f7024:	e34412c8 	movt	r1, #17096	; 0x42c8
  4f7028:	eb007734 	bl	514d00 <_ZN6glitch4core8vector3dIfEdVEf>
  4f702c:	e5953000 	ldr	r3, [r5]
  4f7030:	e28d0e13 	add	r0, sp, #304	; 0x130
  4f7034:	e1a01005 	mov	r1, r5
  4f7038:	e1a0e00f 	mov	lr, pc
  4f703c:	e593f06c 	ldr	pc, [r3, #108]
  4f7040:	e3001000 	movw	r1, #0	; 0x0
  4f7044:	e34412c8 	movt	r1, #17096	; 0x42c8
  4f7048:	e28d0f4f 	add	r0, sp, #316	; 0x13c
  4f704c:	eddd7a4c 	flds	s15, [sp, #304]
  4f7050:	edcd7a4f 	fsts	s15, [sp, #316]
  4f7054:	eddd7a4d 	flds	s15, [sp, #308]
  4f7058:	edcd7a50 	fsts	s15, [sp, #320]
  4f705c:	eddd7a4e 	flds	s15, [sp, #312]
  4f7060:	edcd7a51 	fsts	s15, [sp, #324]
  4f7064:	eb007725 	bl	514d00 <_ZN6glitch4core8vector3dIfEdVEf>
  4f7068:	e3e03000 	mvn	r3, #0	; 0x0
  4f706c:	e59f21ec 	ldr	r2, [pc, #492]	; 4f7260 <_ZN10GameObject10CreateBodyEv+0x3cc>
  4f7070:	edcd8a34 	fsts	s17, [sp, #208]
  4f7074:	e1cd3dbc 	strh	r3, [sp, #220]
  4f7078:	edcd8a06 	fsts	s17, [sp, #24]
  4f707c:	e59f31e0 	ldr	r3, [pc, #480]	; 4f7264 <_ZN10GameObject10CreateBodyEv+0x3d0>
  4f7080:	edcd8a07 	fsts	s17, [sp, #28]
  4f7084:	e7942002 	ldr	r2, [r4, r2]
  4f7088:	ed8d9a35 	fsts	s18, [sp, #212]
  4f708c:	e58d7010 	str	r7, [sp, #16]
  4f7090:	edcd8a49 	fsts	s17, [sp, #292]
  4f7094:	e7943003 	ldr	r3, [r4, r3]
  4f7098:	e2822008 	add	r2, r2, #8	; 0x8
  4f709c:	e58d6080 	str	r6, [sp, #128]
  4f70a0:	edcd8a4a 	fsts	s17, [sp, #296]
  4f70a4:	e58d20c0 	str	r2, [sp, #192]
  4f70a8:	edcd8a4b 	fsts	s17, [sp, #300]
  4f70ac:	e58d60c8 	str	r6, [sp, #200]
  4f70b0:	e1a00005 	mov	r0, r5
  4f70b4:	e1cd7dba 	strh	r7, [sp, #218]
  4f70b8:	eddf7a62 	flds	s15, [pc, #392]
  4f70bc:	e1cd6dbe 	strh	r6, [sp, #222]
  4f70c0:	edcd7a33 	fsts	s15, [sp, #204]
  4f70c4:	e5cd60d8 	strb	r6, [sp, #216]
  4f70c8:	eddf7a5f 	flds	s15, [pc, #380]
  4f70cc:	e58d80c4 	str	r8, [sp, #196]
  4f70d0:	edcd7a05 	fsts	s15, [sp, #20]
  4f70d4:	e2833008 	add	r3, r3, #8	; 0x8
  4f70d8:	e58d300c 	str	r3, [sp, #12]
  4f70dc:	e5953000 	ldr	r3, [r5]
  4f70e0:	e1a0e00f 	mov	lr, pc
  4f70e4:	e593f070 	ldr	pc, [r3, #112]
  4f70e8:	e28d1f49 	add	r1, sp, #292	; 0x124
  4f70ec:	ebfeb0f9 	bl	4a34d8 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  4f70f0:	e59500b0 	ldr	r0, [r5, #176]
  4f70f4:	e59d1144 	ldr	r1, [sp, #324]
  4f70f8:	e28d2f46 	add	r2, sp, #280	; 0x118
  4f70fc:	edcd8a47 	fsts	s17, [sp, #284]
  4f7100:	ed8d9a48 	fsts	s18, [sp, #288]
  4f7104:	edcd8a46 	fsts	s17, [sp, #280]
  4f7108:	eb11cb76 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  4f710c:	e1a03009 	mov	r3, r9
  4f7110:	e3a02002 	mov	r2, #2	; 0x2
  4f7114:	e1a00008 	mov	r0, r8
  4f7118:	e1a0100a 	mov	r1, sl
  4f711c:	eddd6a3c 	flds	s13, [sp, #240]
  4f7120:	ed9d7a3d 	flds	s14, [sp, #244]
  4f7124:	edcd6a45 	fsts	s13, [sp, #276]
  4f7128:	edcd6a43 	fsts	s13, [sp, #268]
  4f712c:	eddd7a3a 	flds	s15, [sp, #232]
  4f7130:	ed9d6a3b 	flds	s12, [sp, #236]
  4f7134:	ed8d7a3f 	fsts	s14, [sp, #252]
  4f7138:	edcd7a41 	fsts	s15, [sp, #260]
  4f713c:	ed8d7a3e 	fsts	s14, [sp, #248]
  4f7140:	edcd7a40 	fsts	s15, [sp, #256]
  4f7144:	ed8d6a42 	fsts	s12, [sp, #264]
  4f7148:	ed9d6a38 	flds	s12, [sp, #224]
  4f714c:	ed8d6a44 	fsts	s12, [sp, #272]
  4f7150:	eb11c4a2 	bl	9683e0 <_ZN14b2PolygonShape3SetEPK6b2Vec2iPKf>
  4f7154:	e1a0100b 	mov	r1, fp
  4f7158:	e59500b0 	ldr	r0, [r5, #176]
  4f715c:	eb11c9e0 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4f7160:	e1a03009 	mov	r3, r9
  4f7164:	e3a02002 	mov	r2, #2	; 0x2
  4f7168:	e1a00008 	mov	r0, r8
  4f716c:	e1a0100a 	mov	r1, sl
  4f7170:	eddd7a38 	flds	s15, [sp, #224]
  4f7174:	ed9d7a3c 	flds	s14, [sp, #240]
  4f7178:	edcd7a44 	fsts	s15, [sp, #272]
  4f717c:	edcd7a42 	fsts	s15, [sp, #264]
  4f7180:	ed8d7a43 	fsts	s14, [sp, #268]
  4f7184:	ed9d7a39 	flds	s14, [sp, #228]
  4f7188:	ed8d7a45 	fsts	s14, [sp, #276]
  4f718c:	eb11c493 	bl	9683e0 <_ZN14b2PolygonShape3SetEPK6b2Vec2iPKf>
  4f7190:	e1a0100b 	mov	r1, fp
  4f7194:	e59500b0 	ldr	r0, [r5, #176]
  4f7198:	eb11c9d1 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4f719c:	e1a03009 	mov	r3, r9
  4f71a0:	e3a02002 	mov	r2, #2	; 0x2
  4f71a4:	e1a00008 	mov	r0, r8
  4f71a8:	e1a0100a 	mov	r1, sl
  4f71ac:	eddd7a39 	flds	s15, [sp, #228]
  4f71b0:	ed9d7a38 	flds	s14, [sp, #224]
  4f71b4:	edcd7a45 	fsts	s15, [sp, #276]
  4f71b8:	edcd7a43 	fsts	s15, [sp, #268]
  4f71bc:	ed8d7a42 	fsts	s14, [sp, #264]
  4f71c0:	ed9d7a3b 	flds	s14, [sp, #236]
  4f71c4:	ed8d7a44 	fsts	s14, [sp, #272]
  4f71c8:	eb11c484 	bl	9683e0 <_ZN14b2PolygonShape3SetEPK6b2Vec2iPKf>
  4f71cc:	e1a0100b 	mov	r1, fp
  4f71d0:	e59500b0 	ldr	r0, [r5, #176]
  4f71d4:	eb11c9c2 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4f71d8:	e1a00008 	mov	r0, r8
  4f71dc:	e1a0100a 	mov	r1, sl
  4f71e0:	e1a03009 	mov	r3, r9
  4f71e4:	e3a02002 	mov	r2, #2	; 0x2
  4f71e8:	eddd7a3b 	flds	s15, [sp, #236]
  4f71ec:	ed9d7a39 	flds	s14, [sp, #228]
  4f71f0:	edcd7a44 	fsts	s15, [sp, #272]
  4f71f4:	edcd7a42 	fsts	s15, [sp, #264]
  4f71f8:	ed8d7a43 	fsts	s14, [sp, #268]
  4f71fc:	ed9d7a3c 	flds	s14, [sp, #240]
  4f7200:	ed8d7a45 	fsts	s14, [sp, #276]
  4f7204:	eb11c475 	bl	9683e0 <_ZN14b2PolygonShape3SetEPK6b2Vec2iPKf>
  4f7208:	e1a0100b 	mov	r1, fp
  4f720c:	e59500b0 	ldr	r0, [r5, #176]
  4f7210:	eb11c9b3 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4f7214:	eddf7a0d 	flds	s15, [pc, #52]
  4f7218:	ed9d7a4b 	flds	s14, [sp, #300]
  4f721c:	ee676a27 	fmuls	s13, s14, s15
  4f7220:	e59500b0 	ldr	r0, [r5, #176]
  4f7224:	e28d1e16 	add	r1, sp, #352	; 0x160
  4f7228:	eddd7a50 	flds	s15, [sp, #320]
  4f722c:	edcd7a59 	fsts	s15, [sp, #356]
  4f7230:	eddd7a4f 	flds	s15, [sp, #316]
  4f7234:	edcd7a58 	fsts	s15, [sp, #352]
  4f7238:	ee162a90 	fmrs	r2, s13
  4f723c:	eb11cb87 	bl	96a060 <_ZN6b2Body12SetTransformERK6b2Vec2f>
  4f7240:	eaffff1c 	b	4f6eb8 <_ZN10GameObject10CreateBodyEv+0x24>
  4f7244:	00000000 	.word	0x00000000
  4f7248:	3e4ccccd 	.word	0x3e4ccccd
  4f724c:	3c23d70a 	.word	0x3c23d70a
  4f7250:	3c8efa35 	.word	0x3c8efa35
  4f7254:	0098e5f4 	.word	0x0098e5f4
  4f7258:	0084cc4c 	.word	0x0084cc4c
  4f725c:	0000192c 	.word	0x0000192c
  4f7260:	000026a0 	.word	0x000026a0
  4f7264:	00001828 	.word	0x00001828

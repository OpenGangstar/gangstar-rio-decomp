/* _ZNK9SpawnZone8canSpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEii
 * SpawnZone::canSpawn(SpawnPointInfo const&, glitch::core::vector3d<float> const&, int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25466
 * Address: 0x004c3f88  Size: 0x4b0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25466
 * Status: analysis listing
 */

004c3f88 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEii>:
  4c3f88:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4c3f8c:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4c3f90:	e1a05002 	mov	r5, r2
  4c3f94:	e5912020 	ldr	r2, [r1, #32]
  4c3f98:	e24dd0c4 	sub	sp, sp, #196	; 0xc4
  4c3f9c:	e59f4158 	ldr	r4, [pc, #344]	; 4c40fc <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEii+0x174>
  4c3fa0:	e1a06001 	mov	r6, r1
  4c3fa4:	e3520000 	cmp	r2, #0	; 0x0
  4c3fa8:	e1a07000 	mov	r7, r0
  4c3fac:	e08f4004 	add	r4, pc, r4
  4c3fb0:	e1a08003 	mov	r8, r3
  4c3fb4:	0a000009 	beq	4c3fe0 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEii+0x58>
  4c3fb8:	e5923050 	ldr	r3, [r2, #80]
  4c3fbc:	e30021b5 	movw	r2, #437	; 0x1b5
  4c3fc0:	e1530002 	cmp	r3, r2
  4c3fc4:	0a000015 	beq	4c4020 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEii+0x98>
  4c3fc8:	e30021a7 	movw	r2, #423	; 0x1a7
  4c3fcc:	e1530002 	cmp	r3, r2
  4c3fd0:	0a000012 	beq	4c4020 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEii+0x98>
  4c3fd4:	e30021a9 	movw	r2, #425	; 0x1a9
  4c3fd8:	e1530002 	cmp	r3, r2
  4c3fdc:	0a00000f 	beq	4c4020 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEii+0x98>
  4c3fe0:	e597a090 	ldr	sl, [r7, #144]
  4c3fe4:	ed957a02 	flds	s14, [r5, #8]
  4c3fe8:	ed9a8a09 	flds	s16, [sl, #36]
  4c3fec:	ee387a47 	fsubs	s14, s16, s14
  4c3ff0:	eddf7a40 	flds	s15, [pc, #256]
  4c3ff4:	edd58a00 	flds	s17, [r5]
  4c3ff8:	ed959a01 	flds	s18, [r5, #4]
  4c3ffc:	eebd7ac7 	ftosizs	s14, s14
  4c4000:	ee173a10 	fmrs	r3, s14
  4c4004:	e3530000 	cmp	r3, #0	; 0x0
  4c4008:	b2633000 	rsblt	r3, r3, #0	; 0x0
  4c400c:	ee073a10 	fmsr	s14, r3
  4c4010:	eeb87ac7 	fsitos	s14, s14
  4c4014:	eeb47ae7 	fcmpes	s14, s15
  4c4018:	eef1fa10 	fmstat
  4c401c:	ba000004 	blt	4c4034 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEii+0xac>
  4c4020:	e3a04000 	mov	r4, #0	; 0x0
  4c4024:	e1a00004 	mov	r0, r4
  4c4028:	e28dd0c4 	add	sp, sp, #196	; 0xc4
  4c402c:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4c4030:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4c4034:	edda7a07 	flds	s15, [sl, #28]
  4c4038:	ee776ae8 	fsubs	s13, s15, s17
  4c403c:	edcd7a03 	fsts	s15, [sp, #12]
  4c4040:	edda7a08 	flds	s15, [sl, #32]
  4c4044:	edcd7a04 	fsts	s15, [sp, #16]
  4c4048:	ed9a7a09 	flds	s14, [sl, #36]
  4c404c:	e28d000c 	add	r0, sp, #12	; 0xc
  4c4050:	ee777ac9 	fsubs	s15, s15, s18
  4c4054:	edcd6a03 	fsts	s13, [sp, #12]
  4c4058:	ee377a48 	fsubs	s14, s14, s16
  4c405c:	edcd7a04 	fsts	s15, [sp, #16]
  4c4060:	ed8d7a05 	fsts	s14, [sp, #20]
  4c4064:	ebfcca5e 	bl	3f69e4 <_ZNK6glitch4core8vector3dIfE9getLengthEv>
  4c4068:	edda7a0a 	flds	s15, [sl, #40]
  4c406c:	edcd7a00 	fsts	s15, [sp]
  4c4070:	ee778ae8 	fsubs	s17, s15, s17
  4c4074:	edda7a0b 	flds	s15, [sl, #44]
  4c4078:	edcd7a01 	fsts	s15, [sp, #4]
  4c407c:	ed9a7a0c 	flds	s14, [sl, #48]
  4c4080:	ee379ac9 	fsubs	s18, s15, s18
  4c4084:	edcd8a00 	fsts	s17, [sp]
  4c4088:	ee378a48 	fsubs	s16, s14, s16
  4c408c:	ed8d9a01 	fsts	s18, [sp, #4]
  4c4090:	ee090a90 	fmsr	s19, r0
  4c4094:	e1a0000d 	mov	r0, sp
  4c4098:	ed8d8a02 	fsts	s16, [sp, #8]
  4c409c:	ebfcca50 	bl	3f69e4 <_ZNK6glitch4core8vector3dIfE9getLengthEv>
  4c40a0:	edda7a04 	flds	s15, [sl, #16]
  4c40a4:	ee070a10 	fmsr	s14, r0
  4c40a8:	eef47ac7 	fcmpes	s15, s14
  4c40ac:	eef1fa10 	fmstat
  4c40b0:	4affffda 	bmi	4c4020 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEii+0x98>
  4c40b4:	edda7a03 	flds	s15, [sl, #12]
  4c40b8:	eef47ae9 	fcmpes	s15, s19
  4c40bc:	eef1fa10 	fmstat
  4c40c0:	ca0000d6 	bgt	4c4420 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEii+0x498>
  4c40c4:	e5972090 	ldr	r2, [r7, #144]
  4c40c8:	e1a00007 	mov	r0, r7
  4c40cc:	e1a01005 	mov	r1, r5
  4c40d0:	e3a03000 	mov	r3, #0	; 0x0
  4c40d4:	e5922004 	ldr	r2, [r2, #4]
  4c40d8:	ebfff566 	bl	4c1678 <_ZNK10SpawnPoint17hasCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject>
  4c40dc:	e3500000 	cmp	r0, #0	; 0x0
  4c40e0:	1affffce 	bne	4c4020 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEii+0x98>
  4c40e4:	e5973088 	ldr	r3, [r7, #136]
  4c40e8:	e3530001 	cmp	r3, #1	; 0x1
  4c40ec:	0a000008 	beq	4c4114 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEii+0x18c>
  4c40f0:	e3a04001 	mov	r4, #1	; 0x1
  4c40f4:	eaffffca 	b	4c4024 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEii+0x9c>
  4c40f8:	453b8000 	.word	0x453b8000
  4c40fc:	009c14f8 	.word	0x009c14f8
  4c4100:	00003748 	.word	0x00003748
  4c4104:	000029f4 	.word	0x000029f4
  4c4108:	bf79c2d8 	.word	0xbf79c2d8
  4c410c:	00000000 	.word	0x00000000
  4c4110:	3f333333 	.word	0x3f333333
  4c4114:	e597308c 	ldr	r3, [r7, #140]
  4c4118:	e3530001 	cmp	r3, #1	; 0x1
  4c411c:	8afffff3 	bhi	4c40f0 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEii+0x168>
  4c4120:	e59d10f8 	ldr	r1, [sp, #248]
  4c4124:	e1a00008 	mov	r0, r8
  4c4128:	e3a02078 	mov	r2, #120	; 0x78
  4c412c:	eb05923e 	bl	628a2c <_ZN7Vehicle20getSpawnInitialSpeedEiii>
  4c4130:	e51f3038 	ldr	r3, [pc, #-56]	; 4c4100 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEii+0x178>
  4c4134:	e7943003 	ldr	r3, [r4, r3]
  4c4138:	e593a000 	ldr	sl, [r3]
  4c413c:	e59a3000 	ldr	r3, [sl]
  4c4140:	e1a0b000 	mov	fp, r0
  4c4144:	e1a0000a 	mov	r0, sl
  4c4148:	e1a0e00f 	mov	lr, pc
  4c414c:	e593f140 	ldr	pc, [r3, #320]
  4c4150:	e3500000 	cmp	r0, #0	; 0x0
  4c4154:	01a0800a 	moveq	r8, sl
  4c4158:	0a000004 	beq	4c4170 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEii+0x1e8>
  4c415c:	e59a3000 	ldr	r3, [sl]
  4c4160:	e1a0000a 	mov	r0, sl
  4c4164:	e1a0e00f 	mov	lr, pc
  4c4168:	e593f140 	ldr	pc, [r3, #320]
  4c416c:	e1a08000 	mov	r8, r0
  4c4170:	e28d90a8 	add	r9, sp, #168	; 0xa8
  4c4174:	e1a01008 	mov	r1, r8
  4c4178:	e5983000 	ldr	r3, [r8]
  4c417c:	e1a00009 	mov	r0, r9
  4c4180:	e1a0e00f 	mov	lr, pc
  4c4184:	e593f078 	ldr	pc, [r3, #120]
  4c4188:	e1a00009 	mov	r0, r9
  4c418c:	ebfcc191 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4c4190:	e28d9090 	add	r9, sp, #144	; 0x90
  4c4194:	e1a01007 	mov	r1, r7
  4c4198:	e1a02006 	mov	r2, r6
  4c419c:	e1a03000 	mov	r3, r0
  4c41a0:	e1a00009 	mov	r0, r9
  4c41a4:	edd37a00 	flds	s15, [r3]
  4c41a8:	edcd7a2d 	fsts	s15, [sp, #180]
  4c41ac:	edd37a01 	flds	s15, [r3, #4]
  4c41b0:	edcd7a2e 	fsts	s15, [sp, #184]
  4c41b4:	edd37a02 	flds	s15, [r3, #8]
  4c41b8:	edcd7a2f 	fsts	s15, [sp, #188]
  4c41bc:	eb00009d 	bl	4c4438 <_ZNK9SpawnZone8GetFrontERK14SpawnPointInfo>
  4c41c0:	e1a00009 	mov	r0, r9
  4c41c4:	ebfcc183 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4c41c8:	e51f30cc 	ldr	r3, [pc, #-204]	; 4c4104 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEii+0x17c>
  4c41cc:	e7943003 	ldr	r3, [r4, r3]
  4c41d0:	e5933090 	ldr	r3, [r3, #144]
  4c41d4:	e3530000 	cmp	r3, #0	; 0x0
  4c41d8:	edd07a00 	flds	s15, [r0]
  4c41dc:	edcd7a27 	fsts	s15, [sp, #156]
  4c41e0:	edd07a01 	flds	s15, [r0, #4]
  4c41e4:	edcd7a28 	fsts	s15, [sp, #160]
  4c41e8:	edd07a02 	flds	s15, [r0, #8]
  4c41ec:	edcd7a29 	fsts	s15, [sp, #164]
  4c41f0:	0a000017 	beq	4c4254 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEii+0x2cc>
  4c41f4:	e5932024 	ldr	r2, [r3, #36]
  4c41f8:	e3520000 	cmp	r2, #0	; 0x0
  4c41fc:	0a000014 	beq	4c4254 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEii+0x2cc>
  4c4200:	e28d4084 	add	r4, sp, #132	; 0x84
  4c4204:	e1a01003 	mov	r1, r3
  4c4208:	e1a00004 	mov	r0, r4
  4c420c:	e5933000 	ldr	r3, [r3]
  4c4210:	e1a0e00f 	mov	lr, pc
  4c4214:	e593f078 	ldr	pc, [r3, #120]
  4c4218:	e1a00004 	mov	r0, r4
  4c421c:	ebfcc16d 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4c4220:	eddd7a28 	flds	s15, [sp, #160]
  4c4224:	ed907a01 	flds	s14, [r0, #4]
  4c4228:	ee677a27 	fmuls	s15, s14, s15
  4c422c:	ed906a00 	flds	s12, [r0]
  4c4230:	ed9d7a27 	flds	s14, [sp, #156]
  4c4234:	edd06a02 	flds	s13, [r0, #8]
  4c4238:	ee467a07 	fmacs	s15, s12, s14
  4c423c:	ed9d7a29 	flds	s14, [sp, #164]
  4c4240:	ee467a87 	fmacs	s15, s13, s14
  4c4244:	ed1f7a51 	flds	s14, [pc, #-324]
  4c4248:	eef47ac7 	fcmpes	s15, s14
  4c424c:	eef1fa10 	fmstat
  4c4250:	caffff72 	bgt	4c4020 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEii+0x98>
  4c4254:	e28d9078 	add	r9, sp, #120	; 0x78
  4c4258:	e1a0200b 	mov	r2, fp
  4c425c:	e28d109c 	add	r1, sp, #156	; 0x9c
  4c4260:	e1a00009 	mov	r0, r9
  4c4264:	ebfcc174 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  4c4268:	e5983000 	ldr	r3, [r8]
  4c426c:	e1a00008 	mov	r0, r8
  4c4270:	e28d406c 	add	r4, sp, #108	; 0x6c
  4c4274:	e1a0e00f 	mov	lr, pc
  4c4278:	e593f0a0 	ldr	pc, [r3, #160]
  4c427c:	e28d10b4 	add	r1, sp, #180	; 0xb4
  4c4280:	e28db048 	add	fp, sp, #72	; 0x48
  4c4284:	ed1f8a60 	flds	s16, [pc, #-384]
  4c4288:	e1a02000 	mov	r2, r0
  4c428c:	e1a00004 	mov	r0, r4
  4c4290:	ebfcc169 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  4c4294:	e1a02004 	mov	r2, r4
  4c4298:	e1a01009 	mov	r1, r9
  4c429c:	e28d0060 	add	r0, sp, #96	; 0x60
  4c42a0:	ebfcc172 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  4c42a4:	e5983000 	ldr	r3, [r8]
  4c42a8:	e1a0000b 	mov	r0, fp
  4c42ac:	e1a01008 	mov	r1, r8
  4c42b0:	e1a0e00f 	mov	lr, pc
  4c42b4:	e593f06c 	ldr	pc, [r3, #108]
  4c42b8:	e1a0200b 	mov	r2, fp
  4c42bc:	e28d0054 	add	r0, sp, #84	; 0x54
  4c42c0:	e1a01005 	mov	r1, r5
  4c42c4:	ebfcc169 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  4c42c8:	ed9d7a16 	flds	s14, [sp, #88]
  4c42cc:	eddd7a19 	flds	s15, [sp, #100]
  4c42d0:	ee677a27 	fmuls	s15, s14, s15
  4c42d4:	eddd6a15 	flds	s13, [sp, #84]
  4c42d8:	ed9d7a18 	flds	s14, [sp, #96]
  4c42dc:	e1a0000a 	mov	r0, sl
  4c42e0:	e59a3000 	ldr	r3, [sl]
  4c42e4:	ee467a87 	fmacs	s15, s13, s14
  4c42e8:	ed9d7a1a 	flds	s14, [sp, #104]
  4c42ec:	eddd6a17 	flds	s13, [sp, #92]
  4c42f0:	ee467a87 	fmacs	s15, s13, s14
  4c42f4:	eef47ac8 	fcmpes	s15, s16
  4c42f8:	eef1fa10 	fmstat
  4c42fc:	83a04000 	movhi	r4, #0	; 0x0
  4c4300:	93a04001 	movls	r4, #1	; 0x1
  4c4304:	e1a0e00f 	mov	lr, pc
  4c4308:	e593f140 	ldr	pc, [r3, #320]
  4c430c:	e3500000 	cmp	r0, #0	; 0x0
  4c4310:	1affff43 	bne	4c4024 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEii+0x9c>
  4c4314:	e28db030 	add	fp, sp, #48	; 0x30
  4c4318:	e5983000 	ldr	r3, [r8]
  4c431c:	e1a01008 	mov	r1, r8
  4c4320:	e1a0000b 	mov	r0, fp
  4c4324:	e28da03c 	add	sl, sp, #60	; 0x3c
  4c4328:	e1a0e00f 	mov	lr, pc
  4c432c:	e593f06c 	ldr	pc, [r3, #108]
  4c4330:	e1a0200b 	mov	r2, fp
  4c4334:	e1a01005 	mov	r1, r5
  4c4338:	e1a0000a 	mov	r0, sl
  4c433c:	e28d9024 	add	r9, sp, #36	; 0x24
  4c4340:	ebfcc14a 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  4c4344:	e1a0000a 	mov	r0, sl
  4c4348:	ed8d8a11 	fsts	s16, [sp, #68]
  4c434c:	ebfcc121 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4c4350:	e5983000 	ldr	r3, [r8]
  4c4354:	e1a01008 	mov	r1, r8
  4c4358:	e1a00009 	mov	r0, r9
  4c435c:	e1a0e00f 	mov	lr, pc
  4c4360:	e593f078 	ldr	pc, [r3, #120]
  4c4364:	e1a00009 	mov	r0, r9
  4c4368:	ed8d8a0b 	fsts	s16, [sp, #44]
  4c436c:	ebfcc119 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4c4370:	ed9d7a0a 	flds	s14, [sp, #40]
  4c4374:	eddd7a10 	flds	s15, [sp, #64]
  4c4378:	ee677a27 	fmuls	s15, s14, s15
  4c437c:	eddd6a09 	flds	s13, [sp, #36]
  4c4380:	ed9d7a0f 	flds	s14, [sp, #60]
  4c4384:	ee467a87 	fmacs	s15, s13, s14
  4c4388:	ed9d7a11 	flds	s14, [sp, #68]
  4c438c:	eddd6a0b 	flds	s13, [sp, #44]
  4c4390:	ee467a87 	fmacs	s15, s13, s14
  4c4394:	eefd7ae7 	ftosizs	s15, s15
  4c4398:	ee173a90 	fmrs	r3, s15
  4c439c:	e3530000 	cmp	r3, #0	; 0x0
  4c43a0:	b2633000 	rsblt	r3, r3, #0	; 0x0
  4c43a4:	ee073a10 	fmsr	s14, r3
  4c43a8:	eeb87ac7 	fsitos	s14, s14
  4c43ac:	ed5f7aa9 	flds	s15, [pc, #-676]
  4c43b0:	eeb47ae7 	fcmpes	s14, s15
  4c43b4:	eef1fa10 	fmstat
  4c43b8:	5affff19 	bpl	4c4024 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEii+0x9c>
  4c43bc:	e28d4018 	add	r4, sp, #24	; 0x18
  4c43c0:	e1a01007 	mov	r1, r7
  4c43c4:	e1a00004 	mov	r0, r4
  4c43c8:	e1a02006 	mov	r2, r6
  4c43cc:	eb000019 	bl	4c4438 <_ZNK9SpawnZone8GetFrontERK14SpawnPointInfo>
  4c43d0:	eddd7a07 	flds	s15, [sp, #28]
  4c43d4:	eef17a67 	fnegs	s15, s15
  4c43d8:	e1a00004 	mov	r0, r4
  4c43dc:	ed8d8a08 	fsts	s16, [sp, #32]
  4c43e0:	edcd7a07 	fsts	s15, [sp, #28]
  4c43e4:	ebfcc0fb 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4c43e8:	ed9d7a07 	flds	s14, [sp, #28]
  4c43ec:	eddd7a10 	flds	s15, [sp, #64]
  4c43f0:	ee677a27 	fmuls	s15, s14, s15
  4c43f4:	eddd6a06 	flds	s13, [sp, #24]
  4c43f8:	ed9d7a0f 	flds	s14, [sp, #60]
  4c43fc:	ee467a87 	fmacs	s15, s13, s14
  4c4400:	ed9d7a11 	flds	s14, [sp, #68]
  4c4404:	eddd6a08 	flds	s13, [sp, #32]
  4c4408:	ee467a87 	fmacs	s15, s13, s14
  4c440c:	eef47ac8 	fcmpes	s15, s16
  4c4410:	eef1fa10 	fmstat
  4c4414:	d3a04000 	movle	r4, #0	; 0x0
  4c4418:	c3a04001 	movgt	r4, #1	; 0x1
  4c441c:	eaffff00 	b	4c4024 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEii+0x9c>
  4c4420:	e51f3324 	ldr	r3, [pc, #-804]	; 4c4104 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEii+0x17c>
  4c4424:	e7940003 	ldr	r0, [r4, r3]
  4c4428:	ebffe1b0 	bl	4bcaf0 <_ZN8SpawnMgr14IsForceRespawnEv>
  4c442c:	e3500000 	cmp	r0, #0	; 0x0
  4c4430:	0afffefa 	beq	4c4020 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEii+0x98>
  4c4434:	eaffff22 	b	4c40c4 <_ZNK9SpawnZone8canSpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEii+0x13c>

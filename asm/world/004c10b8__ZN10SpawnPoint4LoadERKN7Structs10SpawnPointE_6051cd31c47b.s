/* _ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE
 * SpawnPoint::Load(Structs::SpawnPoint const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27081
 * Address: 0x004c10b8  Size: 0x5c0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint; source candidate from embedded path
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Alias symbol indices: 27081
 * Status: analysis listing
 */

004c10b8 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE>:
  4c10b8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4c10bc:	e1a04001 	mov	r4, r1
  4c10c0:	edd46a11 	flds	s13, [r4, #68]
  4c10c4:	ed947a12 	flds	s14, [r4, #72]
  4c10c8:	edd47a10 	flds	s15, [r4, #64]
  4c10cc:	eef86ae6 	fsitos	s13, s13
  4c10d0:	e5903000 	ldr	r3, [r0]
  4c10d4:	e24dd044 	sub	sp, sp, #68	; 0x44
  4c10d8:	e1a05000 	mov	r5, r0
  4c10dc:	e28d1028 	add	r1, sp, #40	; 0x28
  4c10e0:	e59f63d0 	ldr	r6, [pc, #976]	; 4c14b8 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x400>
  4c10e4:	e593307c 	ldr	r3, [r3, #124]
  4c10e8:	e59f93cc 	ldr	r9, [pc, #972]	; 4c14bc <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x404>
  4c10ec:	e08f6006 	add	r6, pc, r6
  4c10f0:	eeb87ac7 	fsitos	s14, s14
  4c10f4:	edcd6a0b 	fsts	s13, [sp, #44]
  4c10f8:	eef87ae7 	fsitos	s15, s15
  4c10fc:	ed8d7a0c 	fsts	s14, [sp, #48]
  4c1100:	edcd7a0a 	fsts	s15, [sp, #40]
  4c1104:	e12fff33 	blx	r3
  4c1108:	ed943a16 	flds	s6, [r4, #88]
  4c110c:	ed944a17 	flds	s8, [r4, #92]
  4c1110:	eeb83bc3 	fsitod	d3, s6
  4c1114:	ed9f7be5 	vldr	d7, [pc, #916]	; 4c14b0 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x3f8>
  4c1118:	ed945a14 	flds	s10, [r4, #80]
  4c111c:	ed946a15 	flds	s12, [r4, #84]
  4c1120:	e5953000 	ldr	r3, [r5]
  4c1124:	e28d1018 	add	r1, sp, #24	; 0x18
  4c1128:	e1a00005 	mov	r0, r5
  4c112c:	e5933084 	ldr	r3, [r3, #132]
  4c1130:	eeb84bc4 	fsitod	d4, s8
  4c1134:	ee833b07 	fdivd	d3, d3, d7
  4c1138:	ee844b07 	fdivd	d4, d4, d7
  4c113c:	eeb85bc5 	fsitod	d5, s10
  4c1140:	eeb86bc6 	fsitod	d6, s12
  4c1144:	ee855b07 	fdivd	d5, d5, d7
  4c1148:	ee866b07 	fdivd	d6, d6, d7
  4c114c:	eeb77bc3 	fcvtsd	s14, d3
  4c1150:	eef77bc4 	fcvtsd	s15, d4
  4c1154:	ed8d7a07 	fsts	s14, [sp, #28]
  4c1158:	edcd7a08 	fsts	s15, [sp, #32]
  4c115c:	eeb77bc5 	fcvtsd	s14, d5
  4c1160:	eef77bc6 	fcvtsd	s15, d6
  4c1164:	ed8d7a09 	fsts	s14, [sp, #36]
  4c1168:	edcd7a06 	fsts	s15, [sp, #24]
  4c116c:	e12fff33 	blx	r3
  4c1170:	e5942074 	ldr	r2, [r4, #116]
  4c1174:	e1a00005 	mov	r0, r5
  4c1178:	e5941078 	ldr	r1, [r4, #120]
  4c117c:	ebffff94 	bl	4c0fd4 <_ZN10SpawnPoint12setSpawnTypeEii>
  4c1180:	e5941004 	ldr	r1, [r4, #4]
  4c1184:	e595000c 	ldr	r0, [r5, #12]
  4c1188:	eb046ade 	bl	5dbd08 <_ZN17GameObjectManager19GetMetatypeFromNameEPKc>
  4c118c:	e1a01000 	mov	r1, r0
  4c1190:	e1a00005 	mov	r0, r5
  4c1194:	ebfc29fe 	bl	3cb994 <_ZN11LevelObject11setMetatypeEi>
  4c1198:	e5957050 	ldr	r7, [r5, #80]
  4c119c:	e7962009 	ldr	r2, [r6, r9]
  4c11a0:	e1a08307 	lsl	r8, r7, #6
  4c11a4:	e1a07187 	lsl	r7, r7, #3
  4c11a8:	e0673008 	rsb	r3, r7, r8
  4c11ac:	e0823003 	add	r3, r2, r3
  4c11b0:	e59330c0 	ldr	r3, [r3, #192]
  4c11b4:	e3530000 	cmp	r3, #0	; 0x0
  4c11b8:	0a000001 	beq	4c11c4 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x10c>
  4c11bc:	e28dd044 	add	sp, sp, #68	; 0x44
  4c11c0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4c11c4:	e594b004 	ldr	fp, [r4, #4]
  4c11c8:	e51bc00c 	ldr	ip, [fp, #-12]
  4c11cc:	e35c0005 	cmp	ip, #5	; 0x5
  4c11d0:	9a000083 	bls	4c13e4 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x32c>
  4c11d4:	e59f22e4 	ldr	r2, [pc, #740]	; 4c14c0 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x408>
  4c11d8:	e24cc006 	sub	ip, ip, #6	; 0x6
  4c11dc:	e58d5010 	str	r5, [sp, #16]
  4c11e0:	e1a0a006 	mov	sl, r6
  4c11e4:	e08f2002 	add	r2, pc, r2
  4c11e8:	e1a05003 	mov	r5, r3
  4c11ec:	e2822001 	add	r2, r2, #1	; 0x1
  4c11f0:	e58d4014 	str	r4, [sp, #20]
  4c11f4:	e58d200c 	str	r2, [sp, #12]
  4c11f8:	e1a0600c 	mov	r6, ip
  4c11fc:	ea000002 	b	4c120c <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x154>
  4c1200:	e1560004 	cmp	r6, r4
  4c1204:	e1a05004 	mov	r5, r4
  4c1208:	3a000072 	bcc	4c13d8 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x320>
  4c120c:	e0db30d1 	ldrsb	r3, [fp], #1
  4c1210:	e2854001 	add	r4, r5, #1	; 0x1
  4c1214:	e3530050 	cmp	r3, #80	; 0x50
  4c1218:	1afffff8 	bne	4c1200 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x148>
  4c121c:	e1a0000b 	mov	r0, fp
  4c1220:	e59d100c 	ldr	r1, [sp, #12]
  4c1224:	e3a02005 	mov	r2, #5	; 0x5
  4c1228:	ebfabeb9 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  4c122c:	e3500000 	cmp	r0, #0	; 0x0
  4c1230:	1afffff2 	bne	4c1200 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x148>
  4c1234:	e1a03005 	mov	r3, r5
  4c1238:	e59d4014 	ldr	r4, [sp, #20]
  4c123c:	e59d5010 	ldr	r5, [sp, #16]
  4c1240:	e1a0600a 	mov	r6, sl
  4c1244:	e2933001 	adds	r3, r3, #1	; 0x1
  4c1248:	13a03001 	movne	r3, #1	; 0x1
  4c124c:	e796c009 	ldr	ip, [r6, r9]
  4c1250:	e0670008 	rsb	r0, r7, r8
  4c1254:	e08ca000 	add	sl, ip, r0
  4c1258:	e5ca30c8 	strb	r3, [sl, #200]
  4c125c:	e5951090 	ldr	r1, [r5, #144]
  4c1260:	e59a30b8 	ldr	r3, [sl, #184]
  4c1264:	e59a20b4 	ldr	r2, [sl, #180]
  4c1268:	e591e008 	ldr	lr, [r1, #8]
  4c126c:	e0621003 	rsb	r1, r2, r3
  4c1270:	e58ae0c0 	str	lr, [sl, #192]
  4c1274:	e1a01141 	asr	r1, r1, #2
  4c1278:	e594b06c 	ldr	fp, [r4, #108]
  4c127c:	e594e068 	ldr	lr, [r4, #104]
  4c1280:	e06eb00b 	rsb	fp, lr, fp
  4c1284:	e1a0b14b 	asr	fp, fp, #2
  4c1288:	e15b0001 	cmp	fp, r1
  4c128c:	2a00001b 	bcs	4c1300 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x248>
  4c1290:	e082b10b 	add	fp, r2, fp, lsl #2
  4c1294:	e58ab0b8 	str	fp, [sl, #184]
  4c1298:	e062b00b 	rsb	fp, r2, fp
  4c129c:	e1a0114b 	asr	r1, fp, #2
  4c12a0:	e3510000 	cmp	r1, #0	; 0x0
  4c12a4:	0a00000e 	beq	4c12e4 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x22c>
  4c12a8:	e7960009 	ldr	r0, [r6, r9]
  4c12ac:	e0671008 	rsb	r1, r7, r8
  4c12b0:	e3a03000 	mov	r3, #0	; 0x0
  4c12b4:	e0800001 	add	r0, r0, r1
  4c12b8:	e280c0b8 	add	ip, r0, #184	; 0xb8
  4c12bc:	e28000b4 	add	r0, r0, #180	; 0xb4
  4c12c0:	e5941068 	ldr	r1, [r4, #104]
  4c12c4:	e7911103 	ldr	r1, [r1, r3, lsl #2]
  4c12c8:	e7821103 	str	r1, [r2, r3, lsl #2]
  4c12cc:	e2833001 	add	r3, r3, #1	; 0x1
  4c12d0:	e5902000 	ldr	r2, [r0]
  4c12d4:	e59c1000 	ldr	r1, [ip]
  4c12d8:	e0621001 	rsb	r1, r2, r1
  4c12dc:	e1530141 	cmp	r3, r1, asr #2
  4c12e0:	3afffff6 	bcc	4c12c0 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x208>
  4c12e4:	e1a00005 	mov	r0, r5
  4c12e8:	e0677008 	rsb	r7, r7, r8
  4c12ec:	eb000204 	bl	4c1b04 <_ZNK10SpawnPoint17getGameObjectTypeEv>
  4c12f0:	e7963009 	ldr	r3, [r6, r9]
  4c12f4:	e0837007 	add	r7, r3, r7
  4c12f8:	e58700c4 	str	r0, [r7, #196]
  4c12fc:	eaffffae 	b	4c11bc <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x104>
  4c1300:	e05bb001 	subs	fp, fp, r1
  4c1304:	e58d303c 	str	r3, [sp, #60]
  4c1308:	0affffe4 	beq	4c12a0 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x1e8>
  4c130c:	e59a20bc 	ldr	r2, [sl, #188]
  4c1310:	e0632002 	rsb	r2, r3, r2
  4c1314:	e15b0142 	cmp	fp, r2, asr #2
  4c1318:	8a00006a 	bhi	4c14c8 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x410>
  4c131c:	e28d0040 	add	r0, sp, #64	; 0x40
  4c1320:	e28d103c 	add	r1, sp, #60	; 0x3c
  4c1324:	e5203008 	str	r3, [r0, #-8]!
  4c1328:	eb0155bf 	bl	516a2c <_ZN9__gnu_cxxmiIPN8Metatype4EnumESt6vectorIS2_13GameAllocatorIS2_EEEENS_17__normal_iteratorIT_T0_E15difference_typeERKSB_SE_>
  4c132c:	e59a20b8 	ldr	r2, [sl, #184]
  4c1330:	e15b0000 	cmp	fp, r0
  4c1334:	2a00002c 	bcs	4c13ec <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x334>
  4c1338:	e1a0b10b 	lsl	fp, fp, #2
  4c133c:	e06b1002 	rsb	r1, fp, r2
  4c1340:	e1520001 	cmp	r2, r1
  4c1344:	0a00000b 	beq	4c1378 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x2c0>
  4c1348:	e281c004 	add	ip, r1, #4	; 0x4
  4c134c:	e3a03000 	mov	r3, #0	; 0x0
  4c1350:	e06cc002 	rsb	ip, ip, r2
  4c1354:	e3ccc003 	bic	ip, ip, #3	; 0x3
  4c1358:	e28cc004 	add	ip, ip, #4	; 0x4
  4c135c:	e0820003 	add	r0, r2, r3
  4c1360:	e3500000 	cmp	r0, #0	; 0x0
  4c1364:	17910003 	ldrne	r0, [r1, r3]
  4c1368:	17820003 	strne	r0, [r2, r3]
  4c136c:	e2833004 	add	r3, r3, #4	; 0x4
  4c1370:	e153000c 	cmp	r3, ip
  4c1374:	1afffff8 	bne	4c135c <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x2a4>
  4c1378:	e796a009 	ldr	sl, [r6, r9]
  4c137c:	e0673008 	rsb	r3, r7, r8
  4c1380:	e08aa003 	add	sl, sl, r3
  4c1384:	e59a30b8 	ldr	r3, [sl, #184]
  4c1388:	e083300b 	add	r3, r3, fp
  4c138c:	e58a30b8 	str	r3, [sl, #184]
  4c1390:	e59d003c 	ldr	r0, [sp, #60]
  4c1394:	eb015e1b 	bl	518c08 <_ZSt13copy_backwardIPN8Metatype4EnumES2_ET0_T_S4_S3_>
  4c1398:	e59d303c 	ldr	r3, [sp, #60]
  4c139c:	e083b00b 	add	fp, r3, fp
  4c13a0:	e153000b 	cmp	r3, fp
  4c13a4:	13a02000 	movne	r2, #0	; 0x0
  4c13a8:	0a0000ad 	beq	4c1664 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x5ac>
  4c13ac:	e4832004 	str	r2, [r3], #4
  4c13b0:	e15b0003 	cmp	fp, r3
  4c13b4:	1afffffc 	bne	4c13ac <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x2f4>
  4c13b8:	e7962009 	ldr	r2, [r6, r9]
  4c13bc:	e0673008 	rsb	r3, r7, r8
  4c13c0:	e0823003 	add	r3, r2, r3
  4c13c4:	e59310b8 	ldr	r1, [r3, #184]
  4c13c8:	e59320b4 	ldr	r2, [r3, #180]
  4c13cc:	e0621001 	rsb	r1, r2, r1
  4c13d0:	e1a01141 	asr	r1, r1, #2
  4c13d4:	eaffffb1 	b	4c12a0 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x1e8>
  4c13d8:	e59d5010 	ldr	r5, [sp, #16]
  4c13dc:	e1a0600a 	mov	r6, sl
  4c13e0:	e59d4014 	ldr	r4, [sp, #20]
  4c13e4:	e3a03000 	mov	r3, #0	; 0x0
  4c13e8:	eaffff97 	b	4c124c <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x194>
  4c13ec:	e05bb000 	subs	fp, fp, r0
  4c13f0:	0a000007 	beq	4c1414 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x35c>
  4c13f4:	e1a0100b 	mov	r1, fp
  4c13f8:	e1a03002 	mov	r3, r2
  4c13fc:	e3a0c000 	mov	ip, #0	; 0x0
  4c1400:	e3530000 	cmp	r3, #0	; 0x0
  4c1404:	1583c000 	strne	ip, [r3]
  4c1408:	e2511001 	subs	r1, r1, #1	; 0x1
  4c140c:	e2833004 	add	r3, r3, #4	; 0x4
  4c1410:	1afffffa 	bne	4c1400 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x348>
  4c1414:	e7961009 	ldr	r1, [r6, r9]
  4c1418:	e0673008 	rsb	r3, r7, r8
  4c141c:	e0813003 	add	r3, r1, r3
  4c1420:	e59310b8 	ldr	r1, [r3, #184]
  4c1424:	e081110b 	add	r1, r1, fp, lsl #2
  4c1428:	e58310b8 	str	r1, [r3, #184]
  4c142c:	e59dc03c 	ldr	ip, [sp, #60]
  4c1430:	e152000c 	cmp	r2, ip
  4c1434:	0a000084 	beq	4c164c <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x594>
  4c1438:	e28ce004 	add	lr, ip, #4	; 0x4
  4c143c:	e3a03000 	mov	r3, #0	; 0x0
  4c1440:	e06e2002 	rsb	r2, lr, r2
  4c1444:	e3c2e003 	bic	lr, r2, #3	; 0x3
  4c1448:	e28ee004 	add	lr, lr, #4	; 0x4
  4c144c:	e0812003 	add	r2, r1, r3
  4c1450:	e3520000 	cmp	r2, #0	; 0x0
  4c1454:	179c2003 	ldrne	r2, [ip, r3]
  4c1458:	17812003 	strne	r2, [r1, r3]
  4c145c:	e2833004 	add	r3, r3, #4	; 0x4
  4c1460:	e153000e 	cmp	r3, lr
  4c1464:	1afffff8 	bne	4c144c <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x394>
  4c1468:	e7961009 	ldr	r1, [r6, r9]
  4c146c:	e0672008 	rsb	r2, r7, r8
  4c1470:	e08c3003 	add	r3, ip, r3
  4c1474:	e0811002 	add	r1, r1, r2
  4c1478:	e59120b8 	ldr	r2, [r1, #184]
  4c147c:	e0820100 	add	r0, r2, r0, lsl #2
  4c1480:	e58100b8 	str	r0, [r1, #184]
  4c1484:	e59d203c 	ldr	r2, [sp, #60]
  4c1488:	e1520003 	cmp	r2, r3
  4c148c:	059120b4 	ldreq	r2, [r1, #180]
  4c1490:	00621000 	rsbeq	r1, r2, r0
  4c1494:	01a01141 	asreq	r1, r1, #2
  4c1498:	0affff80 	beq	4c12a0 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x1e8>
  4c149c:	e3a01000 	mov	r1, #0	; 0x0
  4c14a0:	e4821004 	str	r1, [r2], #4
  4c14a4:	e1520003 	cmp	r2, r3
  4c14a8:	1afffffc 	bne	4c14a0 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x3e8>
  4c14ac:	eaffffc1 	b	4c13b8 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x300>
  4c14b0:	ffc00000 	.word	0xffc00000
  4c14b4:	41dfffff 	.word	0x41dfffff
  4c14b8:	009c43b8 	.word	0x009c43b8
  4c14bc:	000029f4 	.word	0x000029f4
  4c14c0:	00879fb8 	.word	0x00879fb8
  4c14c4:	007ce2d0 	.word	0x007ce2d0
  4c14c8:	e51f200c 	ldr	r2, [pc, #-12]	; 4c14c4 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x40c>
  4c14cc:	e08c0000 	add	r0, ip, r0
  4c14d0:	e1a0100b 	mov	r1, fp
  4c14d4:	e28000b4 	add	r0, r0, #180	; 0xb4
  4c14d8:	e08f2002 	add	r2, pc, r2
  4c14dc:	eb015dd3 	bl	518c30 <_ZNKSt6vectorIN8Metatype4EnumE13GameAllocatorIS1_EE12_M_check_lenEjPKc>
  4c14e0:	e59a20b4 	ldr	r2, [sl, #180]
  4c14e4:	e28d1034 	add	r1, sp, #52	; 0x34
  4c14e8:	e58d2034 	str	r2, [sp, #52]
  4c14ec:	e1a03000 	mov	r3, r0
  4c14f0:	e28d003c 	add	r0, sp, #60	; 0x3c
  4c14f4:	e58d3004 	str	r3, [sp, #4]
  4c14f8:	eb01554b 	bl	516a2c <_ZN9__gnu_cxxmiIPN8Metatype4EnumESt6vectorIS2_13GameAllocatorIS2_EEEENS_17__normal_iteratorIT_T0_E15difference_typeERKSB_SE_>
  4c14fc:	e59d3004 	ldr	r3, [sp, #4]
  4c1500:	e3530000 	cmp	r3, #0	; 0x0
  4c1504:	01a0a003 	moveq	sl, r3
  4c1508:	e1a02000 	mov	r2, r0
  4c150c:	1a000045 	bne	4c1628 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x570>
  4c1510:	e08a1102 	add	r1, sl, r2, lsl #2
  4c1514:	e3a00000 	mov	r0, #0	; 0x0
  4c1518:	e1a0200b 	mov	r2, fp
  4c151c:	e3510000 	cmp	r1, #0	; 0x0
  4c1520:	15810000 	strne	r0, [r1]
  4c1524:	e2522001 	subs	r2, r2, #1	; 0x1
  4c1528:	e2811004 	add	r1, r1, #4	; 0x4
  4c152c:	1afffffa 	bne	4c151c <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x464>
  4c1530:	e796c009 	ldr	ip, [r6, r9]
  4c1534:	e0670008 	rsb	r0, r7, r8
  4c1538:	e59d103c 	ldr	r1, [sp, #60]
  4c153c:	e08c0000 	add	r0, ip, r0
  4c1540:	e59000b4 	ldr	r0, [r0, #180]
  4c1544:	e1500001 	cmp	r0, r1
  4c1548:	01a0c00a 	moveq	ip, sl
  4c154c:	0a00000c 	beq	4c1584 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x4cc>
  4c1550:	e280c004 	add	ip, r0, #4	; 0x4
  4c1554:	e06c1001 	rsb	r1, ip, r1
  4c1558:	e3c1c003 	bic	ip, r1, #3	; 0x3
  4c155c:	e28cc004 	add	ip, ip, #4	; 0x4
  4c1560:	e08a1002 	add	r1, sl, r2
  4c1564:	e3510000 	cmp	r1, #0	; 0x0
  4c1568:	17901002 	ldrne	r1, [r0, r2]
  4c156c:	178a1002 	strne	r1, [sl, r2]
  4c1570:	e2822004 	add	r2, r2, #4	; 0x4
  4c1574:	e152000c 	cmp	r2, ip
  4c1578:	1afffff8 	bne	4c1560 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x4a8>
  4c157c:	e59d103c 	ldr	r1, [sp, #60]
  4c1580:	e08ac002 	add	ip, sl, r2
  4c1584:	e7962009 	ldr	r2, [r6, r9]
  4c1588:	e0670008 	rsb	r0, r7, r8
  4c158c:	e08cb10b 	add	fp, ip, fp, lsl #2
  4c1590:	e0822000 	add	r2, r2, r0
  4c1594:	e59200b8 	ldr	r0, [r2, #184]
  4c1598:	e1510000 	cmp	r1, r0
  4c159c:	0a00000c 	beq	4c15d4 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x51c>
  4c15a0:	e281c004 	add	ip, r1, #4	; 0x4
  4c15a4:	e3a02000 	mov	r2, #0	; 0x0
  4c15a8:	e06c0000 	rsb	r0, ip, r0
  4c15ac:	e3c0c003 	bic	ip, r0, #3	; 0x3
  4c15b0:	e28cc004 	add	ip, ip, #4	; 0x4
  4c15b4:	e08b0002 	add	r0, fp, r2
  4c15b8:	e3500000 	cmp	r0, #0	; 0x0
  4c15bc:	17910002 	ldrne	r0, [r1, r2]
  4c15c0:	178b0002 	strne	r0, [fp, r2]
  4c15c4:	e2822004 	add	r2, r2, #4	; 0x4
  4c15c8:	e152000c 	cmp	r2, ip
  4c15cc:	1afffff8 	bne	4c15b4 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x4fc>
  4c15d0:	e08bb002 	add	fp, fp, r2
  4c15d4:	e7961009 	ldr	r1, [r6, r9]
  4c15d8:	e0672008 	rsb	r2, r7, r8
  4c15dc:	e0812002 	add	r2, r1, r2
  4c15e0:	e59200b4 	ldr	r0, [r2, #180]
  4c15e4:	e3500000 	cmp	r0, #0	; 0x0
  4c15e8:	0a000003 	beq	4c15fc <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x544>
  4c15ec:	e3a01000 	mov	r1, #0	; 0x0
  4c15f0:	e58d3004 	str	r3, [sp, #4]
  4c15f4:	ebfb2b61 	bl	38c380 <_Z10CustomFreePvi>
  4c15f8:	e59d3004 	ldr	r3, [sp, #4]
  4c15fc:	e796c009 	ldr	ip, [r6, r9]
  4c1600:	e0670008 	rsb	r0, r7, r8
  4c1604:	e06a100b 	rsb	r1, sl, fp
  4c1608:	e08a3003 	add	r3, sl, r3
  4c160c:	e08c0000 	add	r0, ip, r0
  4c1610:	e1a0200a 	mov	r2, sl
  4c1614:	e1a01141 	asr	r1, r1, #2
  4c1618:	e58030bc 	str	r3, [r0, #188]
  4c161c:	e580a0b4 	str	sl, [r0, #180]
  4c1620:	e580b0b8 	str	fp, [r0, #184]
  4c1624:	eaffff1d 	b	4c12a0 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x1e8>
  4c1628:	e1a03103 	lsl	r3, r3, #2
  4c162c:	e58d2008 	str	r2, [sp, #8]
  4c1630:	e1a00003 	mov	r0, r3
  4c1634:	e58d3004 	str	r3, [sp, #4]
  4c1638:	ebfb2b4a 	bl	38c368 <_Z11CustomAllocj>
  4c163c:	e59d3004 	ldr	r3, [sp, #4]
  4c1640:	e59d2008 	ldr	r2, [sp, #8]
  4c1644:	e1a0a000 	mov	sl, r0
  4c1648:	eaffffb0 	b	4c1510 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x458>
  4c164c:	e59320b4 	ldr	r2, [r3, #180]
  4c1650:	e0811100 	add	r1, r1, r0, lsl #2
  4c1654:	e58310b8 	str	r1, [r3, #184]
  4c1658:	e0621001 	rsb	r1, r2, r1
  4c165c:	e1a01141 	asr	r1, r1, #2
  4c1660:	eaffff0e 	b	4c12a0 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x1e8>
  4c1664:	e59a10b8 	ldr	r1, [sl, #184]
  4c1668:	e59a20b4 	ldr	r2, [sl, #180]
  4c166c:	e0621001 	rsb	r1, r2, r1
  4c1670:	e1a01141 	asr	r1, r1, #2
  4c1674:	eaffff09 	b	4c12a0 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE+0x1e8>

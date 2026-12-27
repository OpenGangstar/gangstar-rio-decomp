/* _ZN8Airplane12UpdatePhysicEf
 * Airplane::UpdatePhysic(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5895
 * Address: 0x004d1098  Size: 0x2118
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 5895
 * Status: analysis listing
 */

004d1098 <_ZN8Airplane12UpdatePhysicEf>:
  4d1098:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4d109c:	ed2d8b10 	vstmdb	sp!, {d8-d15}
  4d10a0:	e580181c 	str	r1, [r0, #2076]
  4d10a4:	ee0d1a10 	fmsr	s26, r1
  4d10a8:	e59072e0 	ldr	r7, [r0, #736]
  4d10ac:	edd77a0b 	flds	s15, [r7, #44]
  4d10b0:	eef57ac0 	fcmpezs	s15
  4d10b4:	e59f621c 	ldr	r6, [pc, #540]	; 4d12d8 <_ZN8Airplane12UpdatePhysicEf+0x240>
  4d10b8:	e24ddf51 	sub	sp, sp, #324	; 0x144
  4d10bc:	e1a04000 	mov	r4, r0
  4d10c0:	e08f6006 	add	r6, pc, r6
  4d10c4:	eef1fa10 	fmstat
  4d10c8:	53a03000 	movpl	r3, #0	; 0x0
  4d10cc:	43a03001 	movmi	r3, #1	; 0x1
  4d10d0:	5a000003 	bpl	4d10e4 <_ZN8Airplane12UpdatePhysicEf+0x4c>
  4d10d4:	ed977a47 	flds	s14, [r7, #284]
  4d10d8:	eeb57ac0 	fcmpezs	s14
  4d10dc:	eef1fa10 	fmstat
  4d10e0:	4a000088 	bmi	4d1308 <_ZN8Airplane12UpdatePhysicEf+0x270>
  4d10e4:	ed977a1f 	flds	s14, [r7, #124]
  4d10e8:	eeb57ac0 	fcmpezs	s14
  4d10ec:	eef1fa10 	fmstat
  4d10f0:	53a02000 	movpl	r2, #0	; 0x0
  4d10f4:	43a02001 	movmi	r2, #1	; 0x1
  4d10f8:	5a00000a 	bpl	4d1128 <_ZN8Airplane12UpdatePhysicEf+0x90>
  4d10fc:	edd76a33 	flds	s13, [r7, #204]
  4d1100:	eef56ac0 	fcmpezs	s13
  4d1104:	eef1fa10 	fmstat
  4d1108:	5a000006 	bpl	4d1128 <_ZN8Airplane12UpdatePhysicEf+0x90>
  4d110c:	eef57ac0 	fcmpezs	s15
  4d1110:	eef1fa10 	fmstat
  4d1114:	da000003 	ble	4d1128 <_ZN8Airplane12UpdatePhysicEf+0x90>
  4d1118:	edd76a47 	flds	s13, [r7, #284]
  4d111c:	eef56ac0 	fcmpezs	s13
  4d1120:	eef1fa10 	fmstat
  4d1124:	ca00007f 	bgt	4d1328 <_ZN8Airplane12UpdatePhysicEf+0x290>
  4d1128:	e3530000 	cmp	r3, #0	; 0x0
  4d112c:	0a00000a 	beq	4d115c <_ZN8Airplane12UpdatePhysicEf+0xc4>
  4d1130:	edd76a33 	flds	s13, [r7, #204]
  4d1134:	eef56ac0 	fcmpezs	s13
  4d1138:	eef1fa10 	fmstat
  4d113c:	5a000006 	bpl	4d115c <_ZN8Airplane12UpdatePhysicEf+0xc4>
  4d1140:	edd76a47 	flds	s13, [r7, #284]
  4d1144:	eef56ac0 	fcmpezs	s13
  4d1148:	eef1fa10 	fmstat
  4d114c:	da000002 	ble	4d115c <_ZN8Airplane12UpdatePhysicEf+0xc4>
  4d1150:	eeb57ac0 	fcmpezs	s14
  4d1154:	eef1fa10 	fmstat
  4d1158:	ca000072 	bgt	4d1328 <_ZN8Airplane12UpdatePhysicEf+0x290>
  4d115c:	e3520000 	cmp	r2, #0	; 0x0
  4d1160:	0a00000a 	beq	4d1190 <_ZN8Airplane12UpdatePhysicEf+0xf8>
  4d1164:	ed977a47 	flds	s14, [r7, #284]
  4d1168:	eeb57ac0 	fcmpezs	s14
  4d116c:	eef1fa10 	fmstat
  4d1170:	5a000006 	bpl	4d1190 <_ZN8Airplane12UpdatePhysicEf+0xf8>
  4d1174:	ed977a33 	flds	s14, [r7, #204]
  4d1178:	eeb57ac0 	fcmpezs	s14
  4d117c:	eef1fa10 	fmstat
  4d1180:	da000002 	ble	4d1190 <_ZN8Airplane12UpdatePhysicEf+0xf8>
  4d1184:	eef57ac0 	fcmpezs	s15
  4d1188:	eef1fa10 	fmstat
  4d118c:	ca000065 	bgt	4d1328 <_ZN8Airplane12UpdatePhysicEf+0x290>
  4d1190:	ed947a26 	flds	s14, [r4, #152]
  4d1194:	eddf7a4d 	flds	s15, [pc, #308]
  4d1198:	eeb47ae7 	fcmpes	s14, s15
  4d119c:	eef1fa10 	fmstat
  4d11a0:	da000060 	ble	4d1328 <_ZN8Airplane12UpdatePhysicEf+0x290>
  4d11a4:	e2840e6d 	add	r0, r4, #1744	; 0x6d0
  4d11a8:	e2800004 	add	r0, r0, #4	; 0x4
  4d11ac:	edd07a00 	flds	s15, [r0]
  4d11b0:	ed9f7a47 	flds	s14, [pc, #284]
  4d11b4:	ee4d7a07 	fmacs	s15, s26, s14
  4d11b8:	eef57ac0 	fcmpezs	s15
  4d11bc:	ee172a90 	fmrs	r2, s15
  4d11c0:	e58426d4 	str	r2, [r4, #1748]
  4d11c4:	eef1fa10 	fmstat
  4d11c8:	4ddf7a4d 	fldsmi	s15, [pc, #308]
  4d11cc:	4e173a90 	fmrsmi	r3, s15
  4d11d0:	458436d4 	strmi	r3, [r4, #1748]
  4d11d4:	e59432dc 	ldr	r3, [r4, #732]
  4d11d8:	e3530000 	cmp	r3, #0	; 0x0
  4d11dc:	da000057 	ble	4d1340 <_ZN8Airplane12UpdatePhysicEf+0x2a8>
  4d11e0:	e59f80f4 	ldr	r8, [pc, #244]	; 4d12dc <_ZN8Airplane12UpdatePhysicEf+0x244>
  4d11e4:	e3a05000 	mov	r5, #0	; 0x0
  4d11e8:	e59fa0f0 	ldr	sl, [pc, #240]	; 4d12e0 <_ZN8Airplane12UpdatePhysicEf+0x248>
  4d11ec:	e1a07005 	mov	r7, r5
  4d11f0:	e59f90ec 	ldr	r9, [pc, #236]	; 4d12e4 <_ZN8Airplane12UpdatePhysicEf+0x24c>
  4d11f4:	e08f8008 	add	r8, pc, r8
  4d11f8:	e08fa00a 	add	sl, pc, sl
  4d11fc:	e08f9009 	add	r9, pc, r9
  4d1200:	ea000027 	b	4d12a4 <_ZN8Airplane12UpdatePhysicEf+0x20c>
  4d1204:	e1a00003 	mov	r0, r3
  4d1208:	e5933000 	ldr	r3, [r3]
  4d120c:	e1a0e00f 	mov	lr, pc
  4d1210:	e593f050 	ldr	pc, [r3, #80]
  4d1214:	e59432e0 	ldr	r3, [r4, #736]
  4d1218:	e0833005 	add	r3, r3, r5
  4d121c:	ed936a07 	flds	s12, [r3, #28]
  4d1220:	edd36a06 	flds	s13, [r3, #24]
  4d1224:	ed937a08 	flds	s14, [r3, #32]
  4d1228:	e2855050 	add	r5, r5, #80	; 0x50
  4d122c:	edd07a04 	flds	s15, [r0, #16]
  4d1230:	ee667a27 	fmuls	s15, s12, s15
  4d1234:	edd04a00 	flds	s9, [r0]
  4d1238:	ed905a08 	flds	s10, [r0, #32]
  4d123c:	edd05a0c 	flds	s11, [r0, #48]
  4d1240:	ee467aa4 	fmacs	s15, s13, s9
  4d1244:	ee477a05 	fmacs	s15, s14, s10
  4d1248:	ee777aa5 	fadds	s15, s15, s11
  4d124c:	edc37a03 	fsts	s15, [r3, #12]
  4d1250:	edd07a05 	flds	s15, [r0, #20]
  4d1254:	ee667a27 	fmuls	s15, s12, s15
  4d1258:	edd04a01 	flds	s9, [r0, #4]
  4d125c:	ed905a09 	flds	s10, [r0, #36]
  4d1260:	edd05a0d 	flds	s11, [r0, #52]
  4d1264:	ee467aa4 	fmacs	s15, s13, s9
  4d1268:	ee477a05 	fmacs	s15, s14, s10
  4d126c:	ee777aa5 	fadds	s15, s15, s11
  4d1270:	edc37a04 	fsts	s15, [r3, #16]
  4d1274:	edd07a06 	flds	s15, [r0, #24]
  4d1278:	ee667a27 	fmuls	s15, s12, s15
  4d127c:	ed905a02 	flds	s10, [r0, #8]
  4d1280:	edd05a0a 	flds	s11, [r0, #40]
  4d1284:	ed906a0e 	flds	s12, [r0, #56]
  4d1288:	ee467a85 	fmacs	s15, s13, s10
  4d128c:	ee477a25 	fmacs	s15, s14, s11
  4d1290:	ee777a86 	fadds	s15, s15, s12
  4d1294:	edc37a05 	fsts	s15, [r3, #20]
  4d1298:	e59432dc 	ldr	r3, [r4, #732]
  4d129c:	e1530007 	cmp	r3, r7
  4d12a0:	da0000d8 	ble	4d1608 <_ZN8Airplane12UpdatePhysicEf+0x570>
  4d12a4:	e5943024 	ldr	r3, [r4, #36]
  4d12a8:	e2877001 	add	r7, r7, #1	; 0x1
  4d12ac:	e3530000 	cmp	r3, #0	; 0x0
  4d12b0:	1affffd3 	bne	4d1204 <_ZN8Airplane12UpdatePhysicEf+0x16c>
  4d12b4:	e1a03009 	mov	r3, r9
  4d12b8:	e1a00008 	mov	r0, r8
  4d12bc:	e3a010a6 	mov	r1, #166	; 0xa6
  4d12c0:	e1a0200a 	mov	r2, sl
  4d12c4:	ebfa802d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d12c8:	e5943024 	ldr	r3, [r4, #36]
  4d12cc:	eaffffcc 	b	4d1204 <_ZN8Airplane12UpdatePhysicEf+0x16c>
  4d12d0:	3c23d70a 	.word	0x3c23d70a
  4d12d4:	c47a0000 	.word	0xc47a0000
  4d12d8:	009b43e4 	.word	0x009b43e4
  4d12dc:	00858ba0 	.word	0x00858ba0
  4d12e0:	00873888 	.word	0x00873888
  4d12e4:	00858bd4 	.word	0x00858bd4
  4d12e8:	00003780 	.word	0x00003780
  4d12ec:	42c80000 	.word	0x42c80000
  4d12f0:	3e19999a 	.word	0x3e19999a
  4d12f4:	3c8efa35 	.word	0x3c8efa35
  4d12f8:	40490fdb 	.word	0x40490fdb
  4d12fc:	40c90fdb 	.word	0x40c90fdb
  4d1300:	3fc90fdb 	.word	0x3fc90fdb
  4d1304:	00000000 	.word	0x00000000
  4d1308:	ed977a1f 	flds	s14, [r7, #124]
  4d130c:	eeb57ac0 	fcmpezs	s14
  4d1310:	eef1fa10 	fmstat
  4d1314:	daffff73 	ble	4d10e8 <_ZN8Airplane12UpdatePhysicEf+0x50>
  4d1318:	edd76a33 	flds	s13, [r7, #204]
  4d131c:	eef56ac0 	fcmpezs	s13
  4d1320:	eef1fa10 	fmstat
  4d1324:	daffff6f 	ble	4d10e8 <_ZN8Airplane12UpdatePhysicEf+0x50>
  4d1328:	e2841e6d 	add	r1, r4, #1744	; 0x6d0
  4d132c:	e2811004 	add	r1, r1, #4	; 0x4
  4d1330:	edd17a00 	flds	s15, [r1]
  4d1334:	eef57ac0 	fcmpezs	s15
  4d1338:	eef1fa10 	fmstat
  4d133c:	caffff9b 	bgt	4d11b0 <_ZN8Airplane12UpdatePhysicEf+0x118>
  4d1340:	e59487d0 	ldr	r8, [r4, #2000]
  4d1344:	e3580000 	cmp	r8, #0	; 0x0
  4d1348:	da0000b2 	ble	4d1618 <_ZN8Airplane12UpdatePhysicEf+0x580>
  4d134c:	e59437dc 	ldr	r3, [r4, #2012]
  4d1350:	e5933000 	ldr	r3, [r3]
  4d1354:	e3530000 	cmp	r3, #0	; 0x0
  4d1358:	0a0000ae 	beq	4d1618 <_ZN8Airplane12UpdatePhysicEf+0x580>
  4d135c:	e59435dc 	ldr	r3, [r4, #1500]
  4d1360:	e3530000 	cmp	r3, #0	; 0x0
  4d1364:	da0000ab 	ble	4d1618 <_ZN8Airplane12UpdatePhysicEf+0x580>
  4d1368:	e5943838 	ldr	r3, [r4, #2104]
  4d136c:	e3530001 	cmp	r3, #1	; 0x1
  4d1370:	13530003 	cmpne	r3, #3	; 0x3
  4d1374:	0a0004d1 	beq	4d26c0 <_ZN8Airplane12UpdatePhysicEf+0x1628>
  4d1378:	e5945198 	ldr	r5, [r4, #408]
  4d137c:	e1a00005 	mov	r0, r5
  4d1380:	ebfa7ec3 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  4d1384:	ee080a10 	fmsr	s16, r0
  4d1388:	e1a00005 	mov	r0, r5
  4d138c:	ebfa7fad 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  4d1390:	e5943184 	ldr	r3, [r4, #388]
  4d1394:	edd37a08 	flds	s15, [r3, #32]
  4d1398:	ed935a07 	flds	s10, [r3, #28]
  4d139c:	ed936a06 	flds	s12, [r3, #24]
  4d13a0:	edd35a05 	flds	s11, [r3, #20]
  4d13a4:	e2831014 	add	r1, r3, #20	; 0x14
  4d13a8:	e28d5e13 	add	r5, sp, #304	; 0x130
  4d13ac:	e28720f0 	add	r2, r7, #240	; 0xf0
  4d13b0:	e287c0a0 	add	ip, r7, #160	; 0xa0
  4d13b4:	e287e050 	add	lr, r7, #80	; 0x50
  4d13b8:	e3580000 	cmp	r8, #0	; 0x0
  4d13bc:	ee060a90 	fmsr	s13, r0
  4d13c0:	ee267aa7 	fmuls	s14, s13, s15
  4d13c4:	ed5f7a38 	flds	s15, [pc, #-224]
  4d13c8:	ee666a85 	fmuls	s13, s13, s10
  4d13cc:	ee087a06 	fmacs	s14, s16, s12
  4d13d0:	ee486a25 	fmacs	s13, s16, s11
  4d13d4:	ed8d7a4f 	fsts	s14, [sp, #316]
  4d13d8:	edcd6a4e 	fsts	s13, [sp, #312]
  4d13dc:	e8910003 	ldm	r1, {r0, r1}
  4d13e0:	eeb67a00 	fconsts	s14, #96
  4d13e4:	e8850003 	stm	r5, {r0, r1}
  4d13e8:	ed9c3a03 	flds	s6, [ip, #12]
  4d13ec:	edd23a03 	flds	s7, [r2, #12]
  4d13f0:	eddc2a04 	flds	s5, [ip, #16]
  4d13f4:	edd24a04 	flds	s9, [r2, #16]
  4d13f8:	ed9e4a03 	flds	s8, [lr, #12]
  4d13fc:	edd71a04 	flds	s3, [r7, #16]
  4d1400:	ed9e5a04 	flds	s10, [lr, #16]
  4d1404:	ed972a03 	flds	s4, [r7, #12]
  4d1408:	ed936a11 	flds	s12, [r3, #68]
  4d140c:	edd35a12 	flds	s11, [r3, #72]
  4d1410:	edd36a17 	flds	s13, [r3, #92]
  4d1414:	ed938a16 	flds	s16, [r3, #88]
  4d1418:	ed939a15 	flds	s18, [r3, #84]
  4d141c:	ee724aa4 	fadds	s9, s5, s9
  4d1420:	ee733a23 	fadds	s7, s6, s7
  4d1424:	ee315a85 	fadds	s10, s3, s10
  4d1428:	ee324a04 	fadds	s8, s4, s8
  4d142c:	ee633a87 	fmuls	s7, s7, s14
  4d1430:	ee644a87 	fmuls	s9, s9, s14
  4d1434:	ee255a07 	fmuls	s10, s10, s14
  4d1438:	ee244a07 	fmuls	s8, s8, s14
  4d143c:	eec38aa7 	fdivs	s17, s7, s15
  4d1440:	eec49aa7 	fdivs	s19, s9, s15
  4d1444:	ee855a27 	fdivs	s10, s10, s15
  4d1448:	ee847a27 	fdivs	s14, s8, s15
  4d144c:	ee788ac6 	fsubs	s17, s17, s12
  4d1450:	ee799ae5 	fsubs	s19, s19, s11
  4d1454:	ee376a46 	fsubs	s12, s14, s12
  4d1458:	ee755a65 	fsubs	s11, s10, s11
  4d145c:	eef17a66 	fnegs	s15, s13
  4d1460:	eeb05a48 	fcpys	s10, s16
  4d1464:	eeb07a49 	fcpys	s14, s18
  4d1468:	ee065aa8 	fmacs	s10, s13, s17
  4d146c:	ee077aa9 	fmacs	s14, s15, s19
  4d1470:	eef08a45 	fcpys	s17, s10
  4d1474:	eef09a47 	fcpys	s19, s14
  4d1478:	ee059aa7 	fmacs	s18, s11, s15
  4d147c:	ee068a86 	fmacs	s16, s13, s12
  4d1480:	da000007 	ble	4d14a4 <_ZN8Airplane12UpdatePhysicEf+0x40c>
  4d1484:	e59437dc 	ldr	r3, [r4, #2012]
  4d1488:	e5930000 	ldr	r0, [r3]
  4d148c:	e3500000 	cmp	r0, #0	; 0x0
  4d1490:	0a000003 	beq	4d14a4 <_ZN8Airplane12UpdatePhysicEf+0x40c>
  4d1494:	eb02661a 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4d1498:	e3500000 	cmp	r0, #0	; 0x0
  4d149c:	159487d0 	ldrne	r8, [r4, #2000]
  4d14a0:	0a00042f 	beq	4d2564 <_ZN8Airplane12UpdatePhysicEf+0x14cc>
  4d14a4:	eddd5a4f 	flds	s11, [sp, #316]
  4d14a8:	ee287a25 	fmuls	s14, s16, s11
  4d14ac:	ed9d5a4d 	flds	s10, [sp, #308]
  4d14b0:	ed9d6a4e 	flds	s12, [sp, #312]
  4d14b4:	eddd6a4c 	flds	s13, [sp, #304]
  4d14b8:	edd43abc 	flds	s7, [r4, #752]
  4d14bc:	ed5f4a75 	flds	s9, [pc, #-468]
  4d14c0:	ee687a85 	fmuls	s15, s17, s10
  4d14c4:	ee067a09 	fmacs	s14, s12, s18
  4d14c8:	ee467aa9 	fmacs	s15, s13, s19
  4d14cc:	eebd4a08 	fconsts	s8, #216
  4d14d0:	ee277a04 	fmuls	s14, s14, s8
  4d14d4:	eebf4a08 	fconsts	s8, #248
  4d14d8:	ee274a84 	fmuls	s8, s15, s8
  4d14dc:	eef87a63 	fuitos	s15, s7
  4d14e0:	ee244a27 	fmuls	s8, s8, s15
  4d14e4:	ee277a27 	fmuls	s14, s14, s15
  4d14e8:	e3580000 	cmp	r8, #0	; 0x0
  4d14ec:	ee647a24 	fmuls	s15, s8, s9
  4d14f0:	ee277a24 	fmuls	s14, s14, s9
  4d14f4:	ee255a27 	fmuls	s10, s10, s15
  4d14f8:	ee655a87 	fmuls	s11, s11, s14
  4d14fc:	ed8d5a4d 	fsts	s10, [sp, #308]
  4d1500:	ee277a06 	fmuls	s14, s14, s12
  4d1504:	edcd5a4f 	fsts	s11, [sp, #316]
  4d1508:	ee677aa6 	fmuls	s15, s15, s13
  4d150c:	ed8d7a4e 	fsts	s14, [sp, #312]
  4d1510:	edcd7a4c 	fsts	s15, [sp, #304]
  4d1514:	da000007 	ble	4d1538 <_ZN8Airplane12UpdatePhysicEf+0x4a0>
  4d1518:	e59437dc 	ldr	r3, [r4, #2012]
  4d151c:	e5933000 	ldr	r3, [r3]
  4d1520:	e3530000 	cmp	r3, #0	; 0x0
  4d1524:	0a000003 	beq	4d1538 <_ZN8Airplane12UpdatePhysicEf+0x4a0>
  4d1528:	e1a00004 	mov	r0, r4
  4d152c:	eb055f0f 	bl	629170 <_ZNK7Vehicle10isAirborneEv>
  4d1530:	e3500000 	cmp	r0, #0	; 0x0
  4d1534:	0a00041b 	beq	4d25a8 <_ZN8Airplane12UpdatePhysicEf+0x1510>
  4d1538:	e5943024 	ldr	r3, [r4, #36]
  4d153c:	ed5f7a90 	flds	s15, [pc, #-576]
  4d1540:	edcd7a39 	fsts	s15, [sp, #228]
  4d1544:	edcd7a37 	fsts	s15, [sp, #220]
  4d1548:	edcd7a38 	fsts	s15, [sp, #224]
  4d154c:	e1a00003 	mov	r0, r3
  4d1550:	e5933000 	ldr	r3, [r3]
  4d1554:	e1a0e00f 	mov	lr, pc
  4d1558:	e593f09c 	ldr	pc, [r3, #156]
  4d155c:	e28d10dc 	add	r1, sp, #220	; 0xdc
  4d1560:	ebff47dc 	bl	4a34d8 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  4d1564:	ed5f7a9e 	flds	s15, [pc, #-632]
  4d1568:	ed9d7a37 	flds	s14, [sp, #220]
  4d156c:	ee278a27 	fmuls	s16, s14, s15
  4d1570:	ed9d7a39 	flds	s14, [sp, #228]
  4d1574:	eddd6a38 	flds	s13, [sp, #224]
  4d1578:	e2840e82 	add	r0, r4, #2080	; 0x820
  4d157c:	e280000c 	add	r0, r0, #12	; 0xc
  4d1580:	ee277a27 	fmuls	s14, s14, s15
  4d1584:	ed8d8a37 	fsts	s16, [sp, #220]
  4d1588:	ee667aa7 	fmuls	s15, s13, s15
  4d158c:	ed8d7a39 	fsts	s14, [sp, #228]
  4d1590:	ed1f7aa8 	flds	s14, [pc, #-672]
  4d1594:	eeb48ac7 	fcmpes	s16, s14
  4d1598:	edcd7a38 	fsts	s15, [sp, #224]
  4d159c:	e5943184 	ldr	r3, [r4, #388]
  4d15a0:	edd36a15 	flds	s13, [r3, #84]
  4d15a4:	ed906a00 	flds	s12, [r0]
  4d15a8:	eef1fa10 	fmstat
  4d15ac:	cd1f7aae 	fldsgt	s14, [pc, #-696]
  4d15b0:	ce388a47 	fsubsgt	s16, s16, s14
  4d15b4:	ed1f7ab1 	flds	s14, [pc, #-708]
  4d15b8:	eef47ac7 	fcmpes	s15, s14
  4d15bc:	eef1fa10 	fmstat
  4d15c0:	cd1f7ab3 	fldsgt	s14, [pc, #-716]
  4d15c4:	ce777ac7 	fsubsgt	s15, s15, s14
  4d15c8:	ed937a16 	flds	s14, [r3, #88]
  4d15cc:	ee277a07 	fmuls	s14, s14, s14
  4d15d0:	ee067aa6 	fmacs	s14, s13, s13
  4d15d4:	eeb17ac7 	fsqrts	s14, s14
  4d15d8:	ee877a06 	fdivs	s14, s14, s12
  4d15dc:	eef76a00 	fconsts	s13, #112
  4d15e0:	eeb47ae6 	fcmpes	s14, s13
  4d15e4:	eef1fa10 	fmstat
  4d15e8:	da000013 	ble	4d163c <_ZN8Airplane12UpdatePhysicEf+0x5a4>
  4d15ec:	ed947a25 	flds	s14, [r4, #148]
  4d15f0:	eeb57a40 	fcmpzs	s14
  4d15f4:	eef1fa10 	fmstat
  4d15f8:	0a0005c0 	beq	4d2d00 <_ZN8Airplane12UpdatePhysicEf+0x1c68>
  4d15fc:	e3a02000 	mov	r2, #0	; 0x0
  4d1600:	e5c42960 	strb	r2, [r4, #2400]
  4d1604:	ea000011 	b	4d1650 <_ZN8Airplane12UpdatePhysicEf+0x5b8>
  4d1608:	e59487d0 	ldr	r8, [r4, #2000]
  4d160c:	e59472e0 	ldr	r7, [r4, #736]
  4d1610:	e3580000 	cmp	r8, #0	; 0x0
  4d1614:	caffff4c 	bgt	4d134c <_ZN8Airplane12UpdatePhysicEf+0x2b4>
  4d1618:	ed5f7ac7 	flds	s15, [pc, #-796]
  4d161c:	e3a03001 	mov	r3, #1	; 0x1
  4d1620:	ee17ea90 	fmrs	lr, s15
  4d1624:	edc47a25 	fsts	s15, [r4, #148]
  4d1628:	e584e524 	str	lr, [r4, #1316]
  4d162c:	e5c4354e 	strb	r3, [r4, #1358]
  4d1630:	e584e510 	str	lr, [r4, #1296]
  4d1634:	e584e52c 	str	lr, [r4, #1324]
  4d1638:	eaffff4e 	b	4d1378 <_ZN8Airplane12UpdatePhysicEf+0x2e0>
  4d163c:	eeb57ac0 	fcmpezs	s14
  4d1640:	eef1fa10 	fmstat
  4d1644:	5a00045a 	bpl	4d27b4 <_ZN8Airplane12UpdatePhysicEf+0x171c>
  4d1648:	e3a02001 	mov	r2, #1	; 0x1
  4d164c:	e5c42960 	strb	r2, [r4, #2400]
  4d1650:	eef07ae7 	fabss	s15, s15
  4d1654:	ed1f7ad7 	flds	s14, [pc, #-860]
  4d1658:	e5d4254e 	ldrb	r2, [r4, #1358]
  4d165c:	e3520000 	cmp	r2, #0	; 0x0
  4d1660:	e51f2380 	ldr	r2, [pc, #-896]	; 4d12e8 <_ZN8Airplane12UpdatePhysicEf+0x250>
  4d1664:	eec7ba87 	fdivs	s23, s15, s14
  4d1668:	e7962002 	ldr	r2, [r6, r2]
  4d166c:	edd26a00 	flds	s13, [r2]
  4d1670:	eef07ac8 	fabss	s15, s16
  4d1674:	ee2bcaa6 	fmuls	s24, s23, s13
  4d1678:	ee879a87 	fdivs	s18, s15, s14
  4d167c:	0a000004 	beq	4d1694 <_ZN8Airplane12UpdatePhysicEf+0x5fc>
  4d1680:	eef67a00 	fconsts	s15, #96
  4d1684:	ed947a26 	flds	s14, [r4, #152]
  4d1688:	eeb47ae7 	fcmpes	s14, s15
  4d168c:	eef1fa10 	fmstat
  4d1690:	ca000420 	bgt	4d2718 <_ZN8Airplane12UpdatePhysicEf+0x1680>
  4d1694:	ed5f8ae6 	flds	s17, [pc, #-920]
  4d1698:	eef09a68 	fcpys	s19, s17
  4d169c:	e28d70d0 	add	r7, sp, #208	; 0xd0
  4d16a0:	e1a01004 	mov	r1, r4
  4d16a4:	e1a00007 	mov	r0, r7
  4d16a8:	e5943000 	ldr	r3, [r4]
  4d16ac:	e1a0e00f 	mov	lr, pc
  4d16b0:	e593f06c 	ldr	pc, [r3, #108]
  4d16b4:	e1a01007 	mov	r1, r7
  4d16b8:	e594002c 	ldr	r0, [r4, #44]
  4d16bc:	ebfc1784 	bl	3d74d4 <_ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE>
  4d16c0:	eddd7a36 	flds	s15, [sp, #216]
  4d16c4:	ee0a0a10 	fmsr	s20, r0
  4d16c8:	eeb4aae7 	fcmpes	s20, s15
  4d16cc:	eef1fa10 	fmstat
  4d16d0:	eeb58ac0 	fcmpezs	s16
  4d16d4:	d3a07000 	movle	r7, #0	; 0x0
  4d16d8:	c3a07001 	movgt	r7, #1	; 0x1
  4d16dc:	eef1fa10 	fmstat
  4d16e0:	d3a08000 	movle	r8, #0	; 0x0
  4d16e4:	c3a08001 	movgt	r8, #1	; 0x1
  4d16e8:	ca00050c 	bgt	4d2b20 <_ZN8Airplane12UpdatePhysicEf+0x1a88>
  4d16ec:	ed5fdafc 	flds	s27, [pc, #-1008]
  4d16f0:	eef07a6d 	fcpys	s15, s27
  4d16f4:	eef76a00 	fconsts	s13, #112
  4d16f8:	e2842e55 	add	r2, r4, #1360	; 0x550
  4d16fc:	ed927a00 	flds	s14, [r2]
  4d1700:	e5943184 	ldr	r3, [r4, #388]
  4d1704:	ed936a08 	flds	s12, [r3, #32]
  4d1708:	edd35a07 	flds	s11, [r3, #28]
  4d170c:	e3580000 	cmp	r8, #0	; 0x0
  4d1710:	ee365ac9 	fsubs	s10, s13, s18
  4d1714:	ee457a07 	fmacs	s15, s10, s14
  4d1718:	ee266a67 	fnmuls	s12, s12, s15
  4d171c:	ee657ae7 	fnmuls	s15, s11, s15
  4d1720:	ed846a58 	fsts	s12, [r4, #352]
  4d1724:	edc47a57 	fsts	s15, [r4, #348]
  4d1728:	0a000375 	beq	4d2504 <_ZN8Airplane12UpdatePhysicEf+0x146c>
  4d172c:	eeb57ac0 	fcmpezs	s14
  4d1730:	eef1fa10 	fmstat
  4d1734:	ceff1a00 	fconstsgt	s3, #240
  4d1738:	da000375 	ble	4d2514 <_ZN8Airplane12UpdatePhysicEf+0x147c>
  4d173c:	e594302c 	ldr	r3, [r4, #44]
  4d1740:	eef56a00 	fconsts	s13, #80
  4d1744:	e59f2298 	ldr	r2, [pc, #664]	; 4d19e4 <_ZN8Airplane12UpdatePhysicEf+0x94c>
  4d1748:	e5933094 	ldr	r3, [r3, #148]
  4d174c:	e7962002 	ldr	r2, [r6, r2]
  4d1750:	edd25a00 	flds	s11, [r2]
  4d1754:	e283ee4f 	add	lr, r3, #1264	; 0x4f0
  4d1758:	e2831f9a 	add	r1, r3, #616	; 0x268
  4d175c:	e28ee00c 	add	lr, lr, #12	; 0xc
  4d1760:	ed915a0b 	flds	s10, [r1, #44]
  4d1764:	edde7a00 	flds	s15, [lr]
  4d1768:	e2832e73 	add	r2, r3, #1840	; 0x730
  4d176c:	e2822008 	add	r2, r2, #8	; 0x8
  4d1770:	edd20a0b 	flds	s1, [r2, #44]
  4d1774:	e2830e4f 	add	r0, r3, #1264	; 0x4f0
  4d1778:	ed911a0a 	flds	s2, [r1, #40]
  4d177c:	ee757a27 	fadds	s15, s10, s15
  4d1780:	e2800008 	add	r0, r0, #8	; 0x8
  4d1784:	ed906a00 	flds	s12, [r0]
  4d1788:	e283ed27 	add	lr, r3, #2496	; 0x9c0
  4d178c:	e28ee00c 	add	lr, lr, #12	; 0xc
  4d1790:	ed9e2a00 	flds	s4, [lr]
  4d1794:	edd22a0a 	flds	s5, [r2, #40]
  4d1798:	e2830d27 	add	r0, r3, #2496	; 0x9c0
  4d179c:	e2800008 	add	r0, r0, #8	; 0x8
  4d17a0:	ed903a00 	flds	s6, [r0]
  4d17a4:	e283ec05 	add	lr, r3, #1280	; 0x500
  4d17a8:	edd13a0c 	flds	s7, [r1, #48]
  4d17ac:	ed9e5a00 	flds	s10, [lr]
  4d17b0:	ed924a0c 	flds	s8, [r2, #48]
  4d17b4:	e2833e9d 	add	r3, r3, #2512	; 0x9d0
  4d17b8:	edd34a00 	flds	s9, [r3]
  4d17bc:	ee777aa0 	fadds	s15, s15, s1
  4d17c0:	ee316a06 	fadds	s12, s2, s12
  4d17c4:	ee777a82 	fadds	s15, s15, s4
  4d17c8:	ee366a22 	fadds	s12, s12, s5
  4d17cc:	ee677aa6 	fmuls	s15, s15, s13
  4d17d0:	ee366a03 	fadds	s12, s12, s6
  4d17d4:	ee335a85 	fadds	s10, s7, s10
  4d17d8:	ee266a26 	fmuls	s12, s12, s13
  4d17dc:	ee677aa7 	fmuls	s15, s15, s15
  4d17e0:	ee355a04 	fadds	s10, s10, s8
  4d17e4:	ee355a24 	fadds	s10, s10, s9
  4d17e8:	ee467a06 	fmacs	s15, s12, s12
  4d17ec:	ee656a26 	fmuls	s13, s10, s13
  4d17f0:	ee467aa6 	fmacs	s15, s13, s13
  4d17f4:	ee217a87 	fmuls	s14, s3, s14
  4d17f8:	ee277a09 	fmuls	s14, s14, s18
  4d17fc:	eef57a40 	fcmpzs	s15
  4d1800:	eec7ca25 	fdivs	s25, s14, s11
  4d1804:	eef1fa10 	fmstat
  4d1808:	1a00048f 	bne	4d2a4c <_ZN8Airplane12UpdatePhysicEf+0x19b4>
  4d180c:	e5d430fc 	ldrb	r3, [r4, #252]
  4d1810:	e2133001 	ands	r3, r3, #1	; 0x1
  4d1814:	1a000002 	bne	4d1824 <_ZN8Airplane12UpdatePhysicEf+0x78c>
  4d1818:	e5942518 	ldr	r2, [r4, #1304]
  4d181c:	e3120020 	tst	r2, #32	; 0x20
  4d1820:	0a000409 	beq	4d284c <_ZN8Airplane12UpdatePhysicEf+0x17b4>
  4d1824:	e3530000 	cmp	r3, #0	; 0x0
  4d1828:	0a000049 	beq	4d1954 <_ZN8Airplane12UpdatePhysicEf+0x8bc>
  4d182c:	e594c2dc 	ldr	ip, [r4, #732]
  4d1830:	e35c0000 	cmp	ip, #0	; 0x0
  4d1834:	d3a00000 	movle	r0, #0	; 0x0
  4d1838:	da00000e 	ble	4d1878 <_ZN8Airplane12UpdatePhysicEf+0x7e0>
  4d183c:	e3a02000 	mov	r2, #0	; 0x0
  4d1840:	e59432e0 	ldr	r3, [r4, #736]
  4d1844:	e1a00002 	mov	r0, r2
  4d1848:	e5d31034 	ldrb	r1, [r3, #52]
  4d184c:	e2822001 	add	r2, r2, #1	; 0x1
  4d1850:	e3510000 	cmp	r1, #0	; 0x0
  4d1854:	1a000003 	bne	4d1868 <_ZN8Airplane12UpdatePhysicEf+0x7d0>
  4d1858:	edd37a09 	flds	s15, [r3, #36]
  4d185c:	eef57ac0 	fcmpezs	s15
  4d1860:	eef1fa10 	fmstat
  4d1864:	5a000000 	bpl	4d186c <_ZN8Airplane12UpdatePhysicEf+0x7d4>
  4d1868:	e2800001 	add	r0, r0, #1	; 0x1
  4d186c:	e152000c 	cmp	r2, ip
  4d1870:	e2833050 	add	r3, r3, #80	; 0x50
  4d1874:	1afffff3 	bne	4d1848 <_ZN8Airplane12UpdatePhysicEf+0x7b0>
  4d1878:	eef57a00 	fconsts	s15, #80
  4d187c:	ee060a10 	fmsr	s12, r0
  4d1880:	eeb87ac6 	fsitos	s14, s12
  4d1884:	ee677a27 	fmuls	s15, s14, s15
  4d1888:	eeb77a00 	fconsts	s14, #112
  4d188c:	ee6d6a27 	fmuls	s13, s26, s15
  4d1890:	eeff7a08 	fconsts	s15, #248
  4d1894:	eeb05a47 	fcpys	s10, s14
  4d1898:	ee065aa7 	fmacs	s10, s13, s15
  4d189c:	eeb45ac7 	fcmpes	s10, s14
  4d18a0:	eef07a45 	fcpys	s15, s10
  4d18a4:	eef1fa10 	fmstat
  4d18a8:	5ef07a47 	fcpyspl	s15, s14
  4d18ac:	5ef09a67 	fcpyspl	s19, s15
  4d18b0:	4a0003c4 	bmi	4d27c8 <_ZN8Airplane12UpdatePhysicEf+0x1730>
  4d18b4:	e5945184 	ldr	r5, [r4, #388]
  4d18b8:	edd56a16 	flds	s13, [r5, #88]
  4d18bc:	ed957a15 	flds	s14, [r5, #84]
  4d18c0:	e5953000 	ldr	r3, [r5]
  4d18c4:	e3530000 	cmp	r3, #0	; 0x0
  4d18c8:	0d956a17 	fldseq	s12, [r5, #92]
  4d18cc:	0a000019 	beq	4d1938 <_ZN8Airplane12UpdatePhysicEf+0x8a0>
  4d18d0:	ee668aa7 	fmuls	s17, s13, s15
  4d18d4:	ee278a27 	fmuls	s16, s14, s15
  4d18d8:	ee687aa8 	fmuls	s15, s17, s17
  4d18dc:	ee487a08 	fmacs	s15, s16, s16
  4d18e0:	eef57ac0 	fcmpezs	s15
  4d18e4:	eef1fa10 	fmstat
  4d18e8:	ca0005e2 	bgt	4d3078 <_ZN8Airplane12UpdatePhysicEf+0x1fe0>
  4d18ec:	ed858a15 	fsts	s16, [r5, #84]
  4d18f0:	edc58a16 	fsts	s17, [r5, #88]
  4d18f4:	e5945184 	ldr	r5, [r4, #388]
  4d18f8:	ed956a17 	flds	s12, [r5, #92]
  4d18fc:	e5953000 	ldr	r3, [r5]
  4d1900:	e3530000 	cmp	r3, #0	; 0x0
  4d1904:	0dd56a16 	fldseq	s13, [r5, #88]
  4d1908:	0d957a15 	fldseq	s14, [r5, #84]
  4d190c:	0a000009 	beq	4d1938 <_ZN8Airplane12UpdatePhysicEf+0x8a0>
  4d1910:	ee298a86 	fmuls	s16, s19, s12
  4d1914:	ee687a08 	fmuls	s15, s16, s16
  4d1918:	eef57ac0 	fcmpezs	s15
  4d191c:	eef1fa10 	fmstat
  4d1920:	ca0005d7 	bgt	4d3084 <_ZN8Airplane12UpdatePhysicEf+0x1fec>
  4d1924:	ed858a17 	fsts	s16, [r5, #92]
  4d1928:	e5945184 	ldr	r5, [r4, #388]
  4d192c:	ed956a17 	flds	s12, [r5, #92]
  4d1930:	ed957a15 	flds	s14, [r5, #84]
  4d1934:	edd56a16 	flds	s13, [r5, #88]
  4d1938:	ee667aa6 	fmuls	s15, s13, s13
  4d193c:	ee477a07 	fmacs	s15, s14, s14
  4d1940:	ed9f7a24 	flds	s14, [pc, #144]
  4d1944:	ee777a86 	fadds	s15, s15, s12
  4d1948:	eef47ac7 	fcmpes	s15, s14
  4d194c:	eef1fa10 	fmstat
  4d1950:	4a0004d3 	bmi	4d2ca4 <_ZN8Airplane12UpdatePhysicEf+0x1c0c>
  4d1954:	e3a08000 	mov	r8, #0	; 0x0
  4d1958:	eddf9a2b 	flds	s19, [pc, #172]
  4d195c:	e59422dc 	ldr	r2, [r4, #732]
  4d1960:	e3a07f9a 	mov	r7, #616	; 0x268
  4d1964:	eeb0aa69 	fcpys	s20, s19
  4d1968:	e1a05008 	mov	r5, r8
  4d196c:	e1a0a008 	mov	sl, r8
  4d1970:	eddf8a19 	flds	s17, [pc, #100]
  4d1974:	eddfaa19 	flds	s21, [pc, #100]
  4d1978:	ea000001 	b	4d1984 <_ZN8Airplane12UpdatePhysicEf+0x8ec>
  4d197c:	e2877f9a 	add	r7, r7, #616	; 0x268
  4d1980:	e2888050 	add	r8, r8, #80	; 0x50
  4d1984:	e1550002 	cmp	r5, r2
  4d1988:	e2855001 	add	r5, r5, #1	; 0x1
  4d198c:	aa00001f 	bge	4d1a10 <_ZN8Airplane12UpdatePhysicEf+0x978>
  4d1990:	e594302c 	ldr	r3, [r4, #44]
  4d1994:	e5930094 	ldr	r0, [r3, #148]
  4d1998:	e0800007 	add	r0, r0, r7
  4d199c:	ed908a0c 	flds	s16, [r0, #48]
  4d19a0:	eeb48ae8 	fcmpes	s16, s17
  4d19a4:	eef1fa10 	fmstat
  4d19a8:	5afffff3 	bpl	4d197c <_ZN8Airplane12UpdatePhysicEf+0x8e4>
  4d19ac:	e59432e0 	ldr	r3, [r4, #736]
  4d19b0:	e0833008 	add	r3, r3, r8
  4d19b4:	e5d33034 	ldrb	r3, [r3, #52]
  4d19b8:	e3530000 	cmp	r3, #0	; 0x0
  4d19bc:	0affffee 	beq	4d197c <_ZN8Airplane12UpdatePhysicEf+0x8e4>
  4d19c0:	e3a01007 	mov	r1, #7	; 0x7
  4d19c4:	ebfbf8b3 	bl	3cfc98 <_ZN10PhysicInfo19IsCurrentMaterialIDEi>
  4d19c8:	e2501000 	subs	r1, r0, #0	; 0x0
  4d19cc:	0a0002d2 	beq	4d251c <_ZN8Airplane12UpdatePhysicEf+0x1484>
  4d19d0:	e59422dc 	ldr	r2, [r4, #732]
  4d19d4:	eaffffe8 	b	4d197c <_ZN8Airplane12UpdatePhysicEf+0x8e4>
  4d19d8:	3a83126f 	.word	0x3a83126f
  4d19dc:	3f441893 	.word	0x3f441893
  4d19e0:	3ed91686 	.word	0x3ed91686
  4d19e4:	000020e8 	.word	0x000020e8
  4d19e8:	00003c08 	.word	0x00003c08
  4d19ec:	00004160 	.word	0x00004160
  4d19f0:	000038ac 	.word	0x000038ac
  4d19f4:	47b79800 	.word	0x47b79800
  4d19f8:	3c8efa35 	.word	0x3c8efa35
  4d19fc:	c4f52a8f 	.word	0xc4f52a8f
  4d1a00:	42c80000 	.word	0x42c80000
  4d1a04:	3e8e38e4 	.word	0x3e8e38e4
  4d1a08:	3c23d70a 	.word	0x3c23d70a
  4d1a0c:	00000000 	.word	0x00000000
  4d1a10:	e35a0000 	cmp	sl, #0	; 0x0
  4d1a14:	0a000014 	beq	4d1a6c <_ZN8Airplane12UpdatePhysicEf+0x9d4>
  4d1a18:	e5945184 	ldr	r5, [r4, #388]
  4d1a1c:	edd56a16 	flds	s13, [r5, #88]
  4d1a20:	ed957a15 	flds	s14, [r5, #84]
  4d1a24:	e5953000 	ldr	r3, [r5]
  4d1a28:	e3530000 	cmp	r3, #0	; 0x0
  4d1a2c:	0a00000e 	beq	4d1a6c <_ZN8Airplane12UpdatePhysicEf+0x9d4>
  4d1a30:	ee06aa10 	fmsr	s12, sl
  4d1a34:	eef87ac6 	fsitos	s15, s12
  4d1a38:	eeb76a00 	fconsts	s12, #112
  4d1a3c:	eec67a27 	fdivs	s15, s12, s15
  4d1a40:	ee476a8a 	fmacs	s13, s15, s20
  4d1a44:	ee077aa9 	fmacs	s14, s15, s19
  4d1a48:	ee667aa6 	fmuls	s15, s13, s13
  4d1a4c:	ee477a07 	fmacs	s15, s14, s14
  4d1a50:	eef57ac0 	fcmpezs	s15
  4d1a54:	eeb0aa66 	fcpys	s20, s13
  4d1a58:	eef1fa10 	fmstat
  4d1a5c:	eef09a47 	fcpys	s19, s14
  4d1a60:	ca000581 	bgt	4d306c <_ZN8Airplane12UpdatePhysicEf+0x1fd4>
  4d1a64:	edc59a15 	fsts	s19, [r5, #84]
  4d1a68:	ed85aa16 	fsts	s20, [r5, #88]
  4d1a6c:	e28d0094 	add	r0, sp, #148	; 0x94
  4d1a70:	e1a01004 	mov	r1, r4
  4d1a74:	e5943000 	ldr	r3, [r4]
  4d1a78:	e1a0e00f 	mov	lr, pc
  4d1a7c:	e593f06c 	ldr	pc, [r3, #108]
  4d1a80:	ed9d8a25 	flds	s16, [sp, #148]
  4d1a84:	eeb08ac8 	fabss	s16, s16
  4d1a88:	ed5f7a27 	flds	s15, [pc, #-156]
  4d1a8c:	e5943000 	ldr	r3, [r4]
  4d1a90:	e28d0088 	add	r0, sp, #136	; 0x88
  4d1a94:	e1a01004 	mov	r1, r4
  4d1a98:	ee388a67 	fsubs	s16, s16, s15
  4d1a9c:	e1a0e00f 	mov	lr, pc
  4d1aa0:	e593f06c 	ldr	pc, [r3, #108]
  4d1aa4:	eddd8a23 	flds	s17, [sp, #140]
  4d1aa8:	eeb58ac0 	fcmpezs	s16
  4d1aac:	eef1fa10 	fmstat
  4d1ab0:	ca0003ec 	bgt	4d2a68 <_ZN8Airplane12UpdatePhysicEf+0x19d0>
  4d1ab4:	eeb08ae8 	fabss	s16, s17
  4d1ab8:	ed5f7a33 	flds	s15, [pc, #-204]
  4d1abc:	ee388a67 	fsubs	s16, s16, s15
  4d1ac0:	eeb58ac0 	fcmpezs	s16
  4d1ac4:	eef1fa10 	fmstat
  4d1ac8:	ca00043b 	bgt	4d2bbc <_ZN8Airplane12UpdatePhysicEf+0x1b24>
  4d1acc:	e5d430fc 	ldrb	r3, [r4, #252]
  4d1ad0:	e3130001 	tst	r3, #1	; 0x1
  4d1ad4:	1a00002d 	bne	4d1b90 <_ZN8Airplane12UpdatePhysicEf+0xaf8>
  4d1ad8:	e59437d0 	ldr	r3, [r4, #2000]
  4d1adc:	e2840e51 	add	r0, r4, #1296	; 0x510
  4d1ae0:	ed908a00 	flds	s16, [r0]
  4d1ae4:	e3530000 	cmp	r3, #0	; 0x0
  4d1ae8:	da000422 	ble	4d2b78 <_ZN8Airplane12UpdatePhysicEf+0x1ae0>
  4d1aec:	e59437dc 	ldr	r3, [r4, #2012]
  4d1af0:	e5930000 	ldr	r0, [r3]
  4d1af4:	e3500000 	cmp	r0, #0	; 0x0
  4d1af8:	0a00041e 	beq	4d2b78 <_ZN8Airplane12UpdatePhysicEf+0x1ae0>
  4d1afc:	eb026480 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4d1b00:	e3500000 	cmp	r0, #0	; 0x0
  4d1b04:	0a000414 	beq	4d2b5c <_ZN8Airplane12UpdatePhysicEf+0x1ac4>
  4d1b08:	e2841e51 	add	r1, r4, #1296	; 0x510
  4d1b0c:	edd17a00 	flds	s15, [r1]
  4d1b10:	eef57a40 	fcmpzs	s15
  4d1b14:	eef1fa10 	fmstat
  4d1b18:	0a0004dc 	beq	4d2e90 <_ZN8Airplane12UpdatePhysicEf+0x1df8>
  4d1b1c:	eeb75a00 	fconsts	s10, #112
  4d1b20:	eef47a45 	fcmps	s15, s10
  4d1b24:	eef1fa10 	fmstat
  4d1b28:	1a000581 	bne	4d3134 <_ZN8Airplane12UpdatePhysicEf+0x209c>
  4d1b2c:	ed947a26 	flds	s14, [r4, #152]
  4d1b30:	edd47a3d 	flds	s15, [r4, #244]
  4d1b34:	eec75a27 	fdivs	s11, s14, s15
  4d1b38:	ed946ac0 	flds	s12, [r4, #768]
  4d1b3c:	ed5f7a53 	flds	s15, [pc, #-332]
  4d1b40:	e2840e49 	add	r0, r4, #1168	; 0x490
  4d1b44:	e2800004 	add	r0, r0, #4	; 0x4
  4d1b48:	edd06a00 	flds	s13, [r0]
  4d1b4c:	e5d4350c 	ldrb	r3, [r4, #1292]
  4d1b50:	e2841e49 	add	r1, r4, #1168	; 0x490
  4d1b54:	e2811008 	add	r1, r1, #8	; 0x8
  4d1b58:	ed917a00 	flds	s14, [r1]
  4d1b5c:	e3530000 	cmp	r3, #0	; 0x0
  4d1b60:	ee266a27 	fmuls	s12, s12, s15
  4d1b64:	eef77a00 	fconsts	s15, #112
  4d1b68:	ee256a06 	fmuls	s12, s10, s12
  4d1b6c:	eeb05a67 	fcpys	s10, s15
  4d1b70:	ee055ae6 	fnmacs	s10, s11, s13
  4d1b74:	eeff5a00 	fconsts	s11, #240
  4d1b78:	0ef07a65 	fcpyseq	s15, s11
  4d1b7c:	ee667a27 	fmuls	s15, s12, s15
  4d1b80:	ee677a85 	fmuls	s15, s15, s10
  4d1b84:	ee677a87 	fmuls	s15, s15, s14
  4d1b88:	eef17a67 	fnegs	s15, s15
  4d1b8c:	edc47a66 	fsts	s15, [r4, #408]
  4d1b90:	edd47a4e 	flds	s15, [r4, #312]
  4d1b94:	ed94fa51 	flds	s30, [r4, #324]
  4d1b98:	ed947a53 	flds	s14, [r4, #332]
  4d1b9c:	ee3ffa67 	fsubs	s30, s30, s15
  4d1ba0:	edd47a50 	flds	s15, [r4, #320]
  4d1ba4:	e59432dc 	ldr	r3, [r4, #732]
  4d1ba8:	edd4fa52 	flds	s31, [r4, #328]
  4d1bac:	edd46a4f 	flds	s13, [r4, #316]
  4d1bb0:	e3530000 	cmp	r3, #0	; 0x0
  4d1bb4:	ee777a67 	fsubs	s15, s14, s15
  4d1bb8:	ee7ffae6 	fsubs	s31, s31, s13
  4d1bbc:	edcd7a05 	fsts	s15, [sp, #20]
  4d1bc0:	da000050 	ble	4d1d08 <_ZN8Airplane12UpdatePhysicEf+0xc70>
  4d1bc4:	ed5f7a74 	flds	s15, [pc, #-464]
  4d1bc8:	ee2dba27 	fmuls	s22, s26, s15
  4d1bcc:	e51f01ec 	ldr	r0, [pc, #-492]	; 4d19e8 <_ZN8Airplane12UpdatePhysicEf+0x950>
  4d1bd0:	e3a08f9a 	mov	r8, #616	; 0x268
  4d1bd4:	e51fb1f0 	ldr	fp, [pc, #-496]	; 4d19ec <_ZN8Airplane12UpdatePhysicEf+0x954>
  4d1bd8:	e3a07001 	mov	r7, #1	; 0x1
  4d1bdc:	e51f91f4 	ldr	r9, [pc, #-500]	; 4d19f0 <_ZN8Airplane12UpdatePhysicEf+0x958>
  4d1be0:	e3a05000 	mov	r5, #0	; 0x0
  4d1be4:	e58d0010 	str	r0, [sp, #16]
  4d1be8:	ed1f8a79 	flds	s16, [pc, #-484]
  4d1bec:	ed5f9a7d 	flds	s19, [pc, #-500]
  4d1bf0:	ed1fea7c 	flds	s28, [pc, #-496]
  4d1bf4:	ed5faa7e 	flds	s21, [pc, #-504]
  4d1bf8:	eef7ea00 	fconsts	s29, #112
  4d1bfc:	e594002c 	ldr	r0, [r4, #44]
  4d1c00:	e1a0a007 	mov	sl, r7
  4d1c04:	e3500000 	cmp	r0, #0	; 0x0
  4d1c08:	0a00000a 	beq	4d1c38 <_ZN8Airplane12UpdatePhysicEf+0xba0>
  4d1c0c:	e5903094 	ldr	r3, [r0, #148]
  4d1c10:	ed9d5a05 	flds	s10, [sp, #20]
  4d1c14:	e0833008 	add	r3, r3, r8
  4d1c18:	edd37a0b 	flds	s15, [r3, #44]
  4d1c1c:	ee677aef 	fnmuls	s15, s15, s31
  4d1c20:	edd36a0a 	flds	s13, [r3, #40]
  4d1c24:	ed937a0c 	flds	s14, [r3, #48]
  4d1c28:	ee467acf 	fnmacs	s15, s13, s30
  4d1c2c:	ee477a45 	fnmacs	s15, s14, s10
  4d1c30:	ee677aa9 	fmuls	s15, s15, s19
  4d1c34:	ee278a8d 	fmuls	s16, s15, s26
  4d1c38:	e59412e0 	ldr	r1, [r4, #736]
  4d1c3c:	ee7b8a08 	fadds	s17, s22, s16
  4d1c40:	e0811005 	add	r1, r1, r5
  4d1c44:	e281100c 	add	r1, r1, #12	; 0xc
  4d1c48:	ebfc1621 	bl	3d74d4 <_ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE>
  4d1c4c:	e796300b 	ldr	r3, [r6, fp]
  4d1c50:	edd37a00 	flds	s15, [r3]
  4d1c54:	ee6b7aa7 	fmuls	s15, s23, s15
  4d1c58:	eeb06a49 	fcpys	s12, s18
  4d1c5c:	ee076a8e 	fmacs	s12, s15, s28
  4d1c60:	ee3caae8 	fsubs	s20, s25, s17
  4d1c64:	ee3aaa2d 	fadds	s20, s20, s27
  4d1c68:	eeb46aee 	fcmpes	s12, s29
  4d1c6c:	eef07a46 	fcpys	s15, s12
  4d1c70:	eef1fa10 	fmstat
  4d1c74:	ee3aaa0c 	fadds	s20, s20, s24
  4d1c78:	cef77a00 	fconstsgt	s15, #112
  4d1c7c:	ca000004 	bgt	4d1c94 <_ZN8Airplane12UpdatePhysicEf+0xbfc>
  4d1c80:	eef57a40 	fcmpzs	s15
  4d1c84:	e3a00000 	mov	r0, #0	; 0x0
  4d1c88:	ee060a90 	fmsr	s13, r0
  4d1c8c:	eef1fa10 	fmstat
  4d1c90:	4ef07a66 	fcpysmi	s15, s13
  4d1c94:	e59d1010 	ldr	r1, [sp, #16]
  4d1c98:	e2877001 	add	r7, r7, #1	; 0x1
  4d1c9c:	e7962009 	ldr	r2, [r6, r9]
  4d1ca0:	e2888f9a 	add	r8, r8, #616	; 0x268
  4d1ca4:	ed926a00 	flds	s12, [r2]
  4d1ca8:	e7963001 	ldr	r3, [r6, r1]
  4d1cac:	ed937a00 	flds	s14, [r3]
  4d1cb0:	ee297a07 	fmuls	s14, s18, s14
  4d1cb4:	e59432e0 	ldr	r3, [r4, #736]
  4d1cb8:	e0833005 	add	r3, r3, r5
  4d1cbc:	edd36a0c 	flds	s13, [r3, #48]
  4d1cc0:	e2855050 	add	r5, r5, #80	; 0x50
  4d1cc4:	ee277a2a 	fmuls	s14, s14, s21
  4d1cc8:	ee788aa6 	fadds	s17, s17, s13
  4d1ccc:	ee277a29 	fmuls	s14, s14, s19
  4d1cd0:	ee38aa8a 	fadds	s20, s17, s20
  4d1cd4:	eeb47aca 	fcmpes	s14, s20
  4d1cd8:	eef1fa10 	fmstat
  4d1cdc:	4a000005 	bmi	4d1cf8 <_ZN8Airplane12UpdatePhysicEf+0xc60>
  4d1ce0:	ee667a27 	fmuls	s15, s12, s15
  4d1ce4:	ee677aaa 	fmuls	s15, s15, s21
  4d1ce8:	ee277aa9 	fmuls	s14, s15, s19
  4d1cec:	eeb47aca 	fcmpes	s14, s20
  4d1cf0:	eef1fa10 	fmstat
  4d1cf4:	deb07a4a 	fcpysle	s14, s20
  4d1cf8:	ed837a0c 	fsts	s14, [r3, #48]
  4d1cfc:	e59432dc 	ldr	r3, [r4, #732]
  4d1d00:	e15a0003 	cmp	sl, r3
  4d1d04:	baffffbc 	blt	4d1bfc <_ZN8Airplane12UpdatePhysicEf+0xb64>
  4d1d08:	e59422e0 	ldr	r2, [r4, #736]
  4d1d0c:	ed927a0a 	flds	s14, [r2, #40]
  4d1d10:	eeb57ac0 	fcmpezs	s14
  4d1d14:	eef1fa10 	fmstat
  4d1d18:	53a00000 	movpl	r0, #0	; 0x0
  4d1d1c:	43a00001 	movmi	r0, #1	; 0x1
  4d1d20:	5a000003 	bpl	4d1d34 <_ZN8Airplane12UpdatePhysicEf+0xc9c>
  4d1d24:	edd27a46 	flds	s15, [r2, #280]
  4d1d28:	eef57ac0 	fcmpezs	s15
  4d1d2c:	eef1fa10 	fmstat
  4d1d30:	4a000324 	bmi	4d29c8 <_ZN8Airplane12UpdatePhysicEf+0x1930>
  4d1d34:	e2821050 	add	r1, r2, #80	; 0x50
  4d1d38:	edd17a0a 	flds	s15, [r1, #40]
  4d1d3c:	e1a0c001 	mov	ip, r1
  4d1d40:	eef57ac0 	fcmpezs	s15
  4d1d44:	eef1fa10 	fmstat
  4d1d48:	5a000006 	bpl	4d1d68 <_ZN8Airplane12UpdatePhysicEf+0xcd0>
  4d1d4c:	edd26a32 	flds	s13, [r2, #200]
  4d1d50:	eef56ac0 	fcmpezs	s13
  4d1d54:	eef1fa10 	fmstat
  4d1d58:	5a000002 	bpl	4d1d68 <_ZN8Airplane12UpdatePhysicEf+0xcd0>
  4d1d5c:	eeb57ac0 	fcmpezs	s14
  4d1d60:	eef1fa10 	fmstat
  4d1d64:	ca0003ec 	bgt	4d2d1c <_ZN8Airplane12UpdatePhysicEf+0x1c84>
  4d1d68:	e3500000 	cmp	r0, #0	; 0x0
  4d1d6c:	0a000010 	beq	4d1db4 <_ZN8Airplane12UpdatePhysicEf+0xd1c>
  4d1d70:	ed927a32 	flds	s14, [r2, #200]
  4d1d74:	eeb57ac0 	fcmpezs	s14
  4d1d78:	ed1f7add 	flds	s14, [pc, #-884]
  4d1d7c:	eef1fa10 	fmstat
  4d1d80:	5a00000a 	bpl	4d1db0 <_ZN8Airplane12UpdatePhysicEf+0xd18>
  4d1d84:	e28230f0 	add	r3, r2, #240	; 0xf0
  4d1d88:	edd36a0a 	flds	s13, [r3, #40]
  4d1d8c:	eef56ac0 	fcmpezs	s13
  4d1d90:	eef1fa10 	fmstat
  4d1d94:	da000005 	ble	4d1db0 <_ZN8Airplane12UpdatePhysicEf+0xd18>
  4d1d98:	eef57ac0 	fcmpezs	s15
  4d1d9c:	eef1fa10 	fmstat
  4d1da0:	da000003 	ble	4d1db4 <_ZN8Airplane12UpdatePhysicEf+0xd1c>
  4d1da4:	ed8c7a0c 	fsts	s14, [ip, #48]
  4d1da8:	ed837a0c 	fsts	s14, [r3, #48]
  4d1dac:	e59422e0 	ldr	r2, [r4, #736]
  4d1db0:	edd27a1e 	flds	s15, [r2, #120]
  4d1db4:	eef57ac0 	fcmpezs	s15
  4d1db8:	ed5f7aed 	flds	s15, [pc, #-948]
  4d1dbc:	eef1fa10 	fmstat
  4d1dc0:	5a000003 	bpl	4d1dd4 <_ZN8Airplane12UpdatePhysicEf+0xd3c>
  4d1dc4:	ed927a46 	flds	s14, [r2, #280]
  4d1dc8:	eeb47ae7 	fcmpes	s14, s15
  4d1dcc:	eef1fa10 	fmstat
  4d1dd0:	4a000292 	bmi	4d2820 <_ZN8Airplane12UpdatePhysicEf+0x1788>
  4d1dd4:	e28d5040 	add	r5, sp, #64	; 0x40
  4d1dd8:	e1a01004 	mov	r1, r4
  4d1ddc:	e1a00005 	mov	r0, r5
  4d1de0:	e5943000 	ldr	r3, [r4]
  4d1de4:	e594702c 	ldr	r7, [r4, #44]
  4d1de8:	e1a0e00f 	mov	lr, pc
  4d1dec:	e593f06c 	ldr	pc, [r3, #108]
  4d1df0:	e5943000 	ldr	r3, [r4]
  4d1df4:	e1a00004 	mov	r0, r4
  4d1df8:	e1a0e00f 	mov	lr, pc
  4d1dfc:	e593f0bc 	ldr	pc, [r3, #188]
  4d1e00:	e1a01005 	mov	r1, r5
  4d1e04:	ed9f8af0 	flds	s16, [pc, #960]
  4d1e08:	edd07a02 	flds	s15, [r0, #8]
  4d1e0c:	e1a03000 	mov	r3, r0
  4d1e10:	ed937a05 	flds	s14, [r3, #20]
  4d1e14:	ee777a67 	fsubs	s15, s14, s15
  4d1e18:	e3a03000 	mov	r3, #0	; 0x0
  4d1e1c:	e1a00007 	mov	r0, r7
  4d1e20:	ed8d8a00 	fsts	s16, [sp]
  4d1e24:	ee172a90 	fmrs	r2, s15
  4d1e28:	ebfc147c 	bl	3d7020 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif>
  4d1e2c:	e59432dc 	ldr	r3, [r4, #732]
  4d1e30:	e3530000 	cmp	r3, #0	; 0x0
  4d1e34:	e584019c 	str	r0, [r4, #412]
  4d1e38:	da000185 	ble	4d2454 <_ZN8Airplane12UpdatePhysicEf+0x13bc>
  4d1e3c:	e59f2398 	ldr	r2, [pc, #920]	; 4d21dc <_ZN8Airplane12UpdatePhysicEf+0x1144>
  4d1e40:	e3a07000 	mov	r7, #0	; 0x0
  4d1e44:	e59f3394 	ldr	r3, [pc, #916]	; 4d21e0 <_ZN8Airplane12UpdatePhysicEf+0x1148>
  4d1e48:	e3a0af9a 	mov	sl, #616	; 0x268
  4d1e4c:	e59fe390 	ldr	lr, [pc, #912]	; 4d21e4 <_ZN8Airplane12UpdatePhysicEf+0x114c>
  4d1e50:	e3a08001 	mov	r8, #1	; 0x1
  4d1e54:	e59f038c 	ldr	r0, [pc, #908]	; 4d21e8 <_ZN8Airplane12UpdatePhysicEf+0x1150>
  4d1e58:	eddf9adc 	flds	s19, [pc, #880]
  4d1e5c:	e59f1388 	ldr	r1, [pc, #904]	; 4d21ec <_ZN8Airplane12UpdatePhysicEf+0x1154>
  4d1e60:	eeb0aa48 	fcpys	s20, s16
  4d1e64:	e58d201c 	str	r2, [sp, #28]
  4d1e68:	eddfbad9 	flds	s23, [pc, #868]
  4d1e6c:	e58d3018 	str	r3, [sp, #24]
  4d1e70:	ed9f9ad8 	flds	s18, [pc, #864]
  4d1e74:	e58de014 	str	lr, [sp, #20]
  4d1e78:	e1a09006 	mov	r9, r6
  4d1e7c:	e58d0020 	str	r0, [sp, #32]
  4d1e80:	e58d7010 	str	r7, [sp, #16]
  4d1e84:	e58d1024 	str	r1, [sp, #36]
  4d1e88:	ea00007f 	b	4d208c <_ZN8Airplane12UpdatePhysicEf+0xff4>
  4d1e8c:	ee4d6a27 	fmacs	s13, s26, s15
  4d1e90:	edc56a05 	fsts	s13, [r5, #20]
  4d1e94:	e59412e0 	ldr	r1, [r4, #736]
  4d1e98:	e594002c 	ldr	r0, [r4, #44]
  4d1e9c:	e0811007 	add	r1, r1, r7
  4d1ea0:	e281100c 	add	r1, r1, #12	; 0xc
  4d1ea4:	ebfc158a 	bl	3d74d4 <_ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE>
  4d1ea8:	edd47ac8 	flds	s15, [r4, #800]
  4d1eac:	edd58a05 	flds	s17, [r5, #20]
  4d1eb0:	ee050a10 	fmsr	s10, r0
  4d1eb4:	ee757a27 	fadds	s15, s10, s15
  4d1eb8:	eef48ae7 	fcmpes	s17, s15
  4d1ebc:	eef1fa10 	fmstat
  4d1ec0:	5a0000cb 	bpl	4d21f4 <_ZN8Airplane12UpdatePhysicEf+0x115c>
  4d1ec4:	edc57a05 	fsts	s15, [r5, #20]
  4d1ec8:	e594302c 	ldr	r3, [r4, #44]
  4d1ecc:	e3530000 	cmp	r3, #0	; 0x0
  4d1ed0:	0a00000a 	beq	4d1f00 <_ZN8Airplane12UpdatePhysicEf+0xe68>
  4d1ed4:	e5933094 	ldr	r3, [r3, #148]
  4d1ed8:	edd47a52 	flds	s15, [r4, #328]
  4d1edc:	ed937a0b 	flds	s14, [r3, #44]
  4d1ee0:	ee677a67 	fnmuls	s15, s14, s15
  4d1ee4:	edd35a0a 	flds	s11, [r3, #40]
  4d1ee8:	ed946a51 	flds	s12, [r4, #324]
  4d1eec:	edd36a0c 	flds	s13, [r3, #48]
  4d1ef0:	ed947a53 	flds	s14, [r4, #332]
  4d1ef4:	ee457ac6 	fnmacs	s15, s11, s12
  4d1ef8:	ee467ac7 	fnmacs	s15, s13, s14
  4d1efc:	ee278a89 	fmuls	s16, s15, s18
  4d1f00:	ed858a0c 	fsts	s16, [r5, #48]
  4d1f04:	e594202c 	ldr	r2, [r4, #44]
  4d1f08:	e5943000 	ldr	r3, [r4]
  4d1f0c:	e28d0034 	add	r0, sp, #52	; 0x34
  4d1f10:	e1a01004 	mov	r1, r4
  4d1f14:	e5922094 	ldr	r2, [r2, #148]
  4d1f18:	ed92ba0c 	flds	s22, [r2, #48]
  4d1f1c:	edd2aa0a 	flds	s21, [r2, #40]
  4d1f20:	edd28a0b 	flds	s17, [r2, #44]
  4d1f24:	e1a0e00f 	mov	lr, pc
  4d1f28:	e593f06c 	ldr	pc, [r3, #108]
  4d1f2c:	e5d43961 	ldrb	r3, [r4, #2401]
  4d1f30:	e59d0014 	ldr	r0, [sp, #20]
  4d1f34:	e2841e5b 	add	r1, r4, #1456	; 0x5b0
  4d1f38:	e3530000 	cmp	r3, #0	; 0x0
  4d1f3c:	e2843d17 	add	r3, r4, #1472	; 0x5c0
  4d1f40:	e281100c 	add	r1, r1, #12	; 0xc
  4d1f44:	e2833004 	add	r3, r3, #4	; 0x4
  4d1f48:	e7992000 	ldr	r2, [r9, r0]
  4d1f4c:	ed9d6a0d 	flds	s12, [sp, #52]
  4d1f50:	edd24a00 	flds	s9, [r2]
  4d1f54:	ed9d5a0e 	flds	s10, [sp, #56]
  4d1f58:	e2842d17 	add	r2, r4, #1472	; 0x5c0
  4d1f5c:	ed9d7a0f 	flds	s14, [sp, #60]
  4d1f60:	edd16a00 	flds	s13, [r1]
  4d1f64:	edd25a00 	flds	s11, [r2]
  4d1f68:	edd37a00 	flds	s15, [r3]
  4d1f6c:	1a000034 	bne	4d2044 <_ZN8Airplane12UpdatePhysicEf+0xfac>
  4d1f70:	e59de010 	ldr	lr, [sp, #16]
  4d1f74:	e35e0000 	cmp	lr, #0	; 0x0
  4d1f78:	1a000031 	bne	4d2044 <_ZN8Airplane12UpdatePhysicEf+0xfac>
  4d1f7c:	eefc4ae4 	ftouizs	s9, s9
  4d1f80:	ed9f4a9a 	flds	s8, [pc, #616]
  4d1f84:	e59d0020 	ldr	r0, [sp, #32]
  4d1f88:	e7993000 	ldr	r3, [r9, r0]
  4d1f8c:	edd33a00 	flds	s7, [r3]
  4d1f90:	eeb73a00 	fconsts	s6, #112
  4d1f94:	eef84a64 	fuitos	s9, s9
  4d1f98:	eec34a24 	fdivs	s9, s6, s9
  4d1f9c:	ee755a65 	fsubs	s11, s10, s11
  4d1fa0:	ee655a84 	fmuls	s11, s11, s8
  4d1fa4:	ee766a66 	fsubs	s13, s12, s13
  4d1fa8:	ee655aa4 	fmuls	s11, s11, s9
  4d1fac:	ee666a84 	fmuls	s13, s13, s8
  4d1fb0:	ee377a67 	fsubs	s14, s14, s15
  4d1fb4:	ee666aa4 	fmuls	s13, s13, s9
  4d1fb8:	ee687aa5 	fmuls	s15, s17, s11
  4d1fbc:	ee277a04 	fmuls	s14, s14, s8
  4d1fc0:	ee4a7aa6 	fmacs	s15, s21, s13
  4d1fc4:	ee277a24 	fmuls	s14, s14, s9
  4d1fc8:	ee4b7a07 	fmacs	s15, s22, s14
  4d1fcc:	ee237aab 	fmuls	s14, s7, s23
  4d1fd0:	ee277a09 	fmuls	s14, s14, s18
  4d1fd4:	eef07ae7 	fabss	s15, s15
  4d1fd8:	eeb47ae7 	fcmpes	s14, s15
  4d1fdc:	eef1fa10 	fmstat
  4d1fe0:	8a000017 	bhi	4d2044 <_ZN8Airplane12UpdatePhysicEf+0xfac>
  4d1fe4:	e59d1024 	ldr	r1, [sp, #36]
  4d1fe8:	ee777ac7 	fsubs	s15, s15, s14
  4d1fec:	e594c000 	ldr	ip, [r4]
  4d1ff0:	e3e02000 	mvn	r2, #0	; 0x0
  4d1ff4:	e1a00004 	mov	r0, r4
  4d1ff8:	e7993001 	ldr	r3, [r9, r1]
  4d1ffc:	edd36a00 	flds	s13, [r3]
  4d2000:	e58d2000 	str	r2, [sp]
  4d2004:	e3a0200d 	mov	r2, #13	; 0xd
  4d2008:	e1a0300e 	mov	r3, lr
  4d200c:	e3a0e001 	mov	lr, #1	; 0x1
  4d2010:	e58de010 	str	lr, [sp, #16]
  4d2014:	ee266aab 	fmuls	s12, s13, s23
  4d2018:	eef06a47 	fcpys	s13, s14
  4d201c:	ee566a09 	fmscs	s13, s12, s18
  4d2020:	eec77aa6 	fdivs	s15, s15, s13
  4d2024:	ee677a89 	fmuls	s15, s15, s18
  4d2028:	eefd7ae7 	ftosizs	s15, s15
  4d202c:	ee17ea90 	fmrs	lr, s15
  4d2030:	e1ce1fce 	bic	r1, lr, lr, asr #31
  4d2034:	e3510064 	cmp	r1, #100	; 0x64
  4d2038:	a3a01064 	movge	r1, #100	; 0x64
  4d203c:	e1a0e00f 	mov	lr, pc
  4d2040:	e59cf0d0 	ldr	pc, [ip, #208]
  4d2044:	eef17a04 	fconsts	s15, #20
  4d2048:	edd56a09 	flds	s13, [r5, #36]
  4d204c:	ed957a05 	flds	s14, [r5, #20]
  4d2050:	e3a03000 	mov	r3, #0	; 0x0
  4d2054:	e5c53034 	strb	r3, [r5, #52]
  4d2058:	e2877050 	add	r7, r7, #80	; 0x50
  4d205c:	e2888001 	add	r8, r8, #1	; 0x1
  4d2060:	e28aaf9a 	add	sl, sl, #616	; 0x268
  4d2064:	ee767aa7 	fadds	s15, s13, s15
  4d2068:	eeb47ae7 	fcmpes	s14, s15
  4d206c:	edd57a0a 	flds	s15, [r5, #40]
  4d2070:	edc57a0b 	fsts	s15, [r5, #44]
  4d2074:	eef1fa10 	fmstat
  4d2078:	93a03001 	movls	r3, #1	; 0x1
  4d207c:	95c53034 	strbls	r3, [r5, #52]
  4d2080:	e59432dc 	ldr	r3, [r4, #732]
  4d2084:	e1560003 	cmp	r6, r3
  4d2088:	aa0000f1 	bge	4d2454 <_ZN8Airplane12UpdatePhysicEf+0x13bc>
  4d208c:	e59452e0 	ldr	r5, [r4, #736]
  4d2090:	e0855007 	add	r5, r5, r7
  4d2094:	e5d53034 	ldrb	r3, [r5, #52]
  4d2098:	e3530000 	cmp	r3, #0	; 0x0
  4d209c:	0a000038 	beq	4d2184 <_ZN8Airplane12UpdatePhysicEf+0x10ec>
  4d20a0:	e594b02c 	ldr	fp, [r4, #44]
  4d20a4:	e1a06008 	mov	r6, r8
  4d20a8:	e59b3094 	ldr	r3, [fp, #148]
  4d20ac:	e793300a 	ldr	r3, [r3, sl]
  4d20b0:	e3730001 	cmn	r3, #1	; 0x1
  4d20b4:	0a000034 	beq	4d218c <_ZN8Airplane12UpdatePhysicEf+0x10f4>
  4d20b8:	e285100c 	add	r1, r5, #12	; 0xc
  4d20bc:	e5943000 	ldr	r3, [r4]
  4d20c0:	e1a00004 	mov	r0, r4
  4d20c4:	e58d100c 	str	r1, [sp, #12]
  4d20c8:	e1a0e00f 	mov	lr, pc
  4d20cc:	e593f0bc 	ldr	pc, [r3, #188]
  4d20d0:	e59d100c 	ldr	r1, [sp, #12]
  4d20d4:	edd07a02 	flds	s15, [r0, #8]
  4d20d8:	e1a03000 	mov	r3, r0
  4d20dc:	ed937a05 	flds	s14, [r3, #20]
  4d20e0:	ee777a67 	fsubs	s15, s14, s15
  4d20e4:	e1a0000b 	mov	r0, fp
  4d20e8:	e1a03008 	mov	r3, r8
  4d20ec:	ed8daa00 	fsts	s20, [sp]
  4d20f0:	ee172a90 	fmrs	r2, s15
  4d20f4:	ebfc13c9 	bl	3d7020 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif>
  4d20f8:	ee070a90 	fmsr	s15, r0
  4d20fc:	edd56a05 	flds	s13, [r5, #20]
  4d2100:	ee377ae6 	fsubs	s14, s15, s13
  4d2104:	edc57a09 	fsts	s15, [r5, #36]
  4d2108:	e594302c 	ldr	r3, [r4, #44]
  4d210c:	e2842e47 	add	r2, r4, #1136	; 0x470
  4d2110:	e2822008 	add	r2, r2, #8	; 0x8
  4d2114:	e5933094 	ldr	r3, [r3, #148]
  4d2118:	e083300a 	add	r3, r3, sl
  4d211c:	edd37a0c 	flds	s15, [r3, #48]
  4d2120:	e2843e47 	add	r3, r4, #1136	; 0x470
  4d2124:	e283300c 	add	r3, r3, #12	; 0xc
  4d2128:	ee277a27 	fmuls	s14, s14, s15
  4d212c:	ed857a0a 	fsts	s14, [r5, #40]
  4d2130:	edd27a00 	flds	s15, [r2]
  4d2134:	eeb47ae7 	fcmpes	s14, s15
  4d2138:	ed936a00 	flds	s12, [r3]
  4d213c:	eef1fa10 	fmstat
  4d2140:	ca000003 	bgt	4d2154 <_ZN8Airplane12UpdatePhysicEf+0x10bc>
  4d2144:	eef17a46 	fnegs	s15, s12
  4d2148:	eeb47ae7 	fcmpes	s14, s15
  4d214c:	eef1fa10 	fmstat
  4d2150:	5ef07a47 	fcpyspl	s15, s14
  4d2154:	eef46ae9 	fcmpes	s13, s19
  4d2158:	edc57a0a 	fsts	s15, [r5, #40]
  4d215c:	eef1fa10 	fmstat
  4d2160:	4dd57a0c 	fldsmi	s15, [r5, #48]
  4d2164:	4affff48 	bmi	4d1e8c <_ZN8Airplane12UpdatePhysicEf+0xdf4>
  4d2168:	edd57a0c 	flds	s15, [r5, #48]
  4d216c:	eef57ac0 	fcmpezs	s15
  4d2170:	eef1fa10 	fmstat
  4d2174:	5dc59a05 	fstspl	s19, [r5, #20]
  4d2178:	5d85aa0c 	fstspl	s20, [r5, #48]
  4d217c:	5affff44 	bpl	4d1e94 <_ZN8Airplane12UpdatePhysicEf+0xdfc>
  4d2180:	eaffff41 	b	4d1e8c <_ZN8Airplane12UpdatePhysicEf+0xdf4>
  4d2184:	e594b02c 	ldr	fp, [r4, #44]
  4d2188:	e1a06008 	mov	r6, r8
  4d218c:	e5943000 	ldr	r3, [r4]
  4d2190:	e1a00004 	mov	r0, r4
  4d2194:	e1a0e00f 	mov	lr, pc
  4d2198:	e593f0bc 	ldr	pc, [r3, #188]
  4d219c:	e3a01000 	mov	r1, #0	; 0x0
  4d21a0:	e1a03000 	mov	r3, r0
  4d21a4:	edd37a02 	flds	s15, [r3, #8]
  4d21a8:	ed937a05 	flds	s14, [r3, #20]
  4d21ac:	ee777a67 	fsubs	s15, s14, s15
  4d21b0:	e1a0000b 	mov	r0, fp
  4d21b4:	e285300c 	add	r3, r5, #12	; 0xc
  4d21b8:	e58d8000 	str	r8, [sp]
  4d21bc:	ee172a90 	fmrs	r2, s15
  4d21c0:	ebfc1494 	bl	3d7418 <_ZN16PhysicAttributes13GetHeightFromEifRKN6glitch4core8vector3dIfEEi>
  4d21c4:	ee070a90 	fmsr	s15, r0
  4d21c8:	eaffffcb 	b	4d20fc <_ZN8Airplane12UpdatePhysicEf+0x1064>
  4d21cc:	00000000 	.word	0x00000000
  4d21d0:	469c4000 	.word	0x469c4000
  4d21d4:	3e8e38e4 	.word	0x3e8e38e4
  4d21d8:	42c80000 	.word	0x42c80000
  4d21dc:	00002b14 	.word	0x00002b14
  4d21e0:	00003528 	.word	0x00003528
  4d21e4:	00004500 	.word	0x00004500
  4d21e8:	00000e90 	.word	0x00000e90
  4d21ec:	00003684 	.word	0x00003684
  4d21f0:	447a0000 	.word	0x447a0000
  4d21f4:	edd57a09 	flds	s15, [r5, #36]
  4d21f8:	eef48ae7 	fcmpes	s17, s15
  4d21fc:	eef1fa10 	fmstat
  4d2200:	5a000055 	bpl	4d235c <_ZN8Airplane12UpdatePhysicEf+0x12c4>
  4d2204:	edc57a05 	fsts	s15, [r5, #20]
  4d2208:	e594302c 	ldr	r3, [r4, #44]
  4d220c:	e3530000 	cmp	r3, #0	; 0x0
  4d2210:	0a00000a 	beq	4d2240 <_ZN8Airplane12UpdatePhysicEf+0x11a8>
  4d2214:	e5933094 	ldr	r3, [r3, #148]
  4d2218:	edd47a52 	flds	s15, [r4, #328]
  4d221c:	ed937a0b 	flds	s14, [r3, #44]
  4d2220:	ee677a67 	fnmuls	s15, s14, s15
  4d2224:	edd35a0a 	flds	s11, [r3, #40]
  4d2228:	ed946a51 	flds	s12, [r4, #324]
  4d222c:	edd36a0c 	flds	s13, [r3, #48]
  4d2230:	ed947a53 	flds	s14, [r4, #332]
  4d2234:	ee457ac6 	fnmacs	s15, s11, s12
  4d2238:	ee467ac7 	fnmacs	s15, s13, s14
  4d223c:	ee278a89 	fmuls	s16, s15, s18
  4d2240:	ed858a0c 	fsts	s16, [r5, #48]
  4d2244:	e594302c 	ldr	r3, [r4, #44]
  4d2248:	e5942000 	ldr	r2, [r4]
  4d224c:	e28d0028 	add	r0, sp, #40	; 0x28
  4d2250:	e1a01004 	mov	r1, r4
  4d2254:	e5933094 	ldr	r3, [r3, #148]
  4d2258:	ed93ba0c 	flds	s22, [r3, #48]
  4d225c:	edd3aa0a 	flds	s21, [r3, #40]
  4d2260:	edd38a0b 	flds	s17, [r3, #44]
  4d2264:	e1a0e00f 	mov	lr, pc
  4d2268:	e592f06c 	ldr	pc, [r2, #108]
  4d226c:	e59d0010 	ldr	r0, [sp, #16]
  4d2270:	e59d1014 	ldr	r1, [sp, #20]
  4d2274:	e2842e5b 	add	r2, r4, #1456	; 0x5b0
  4d2278:	e3500000 	cmp	r0, #0	; 0x0
  4d227c:	e284ed17 	add	lr, r4, #1472	; 0x5c0
  4d2280:	e282200c 	add	r2, r2, #12	; 0xc
  4d2284:	e28ee004 	add	lr, lr, #4	; 0x4
  4d2288:	e7993001 	ldr	r3, [r9, r1]
  4d228c:	ed9d5a0a 	flds	s10, [sp, #40]
  4d2290:	ed937a00 	flds	s14, [r3]
  4d2294:	ed9d4a0b 	flds	s8, [sp, #44]
  4d2298:	e2843d17 	add	r3, r4, #1472	; 0x5c0
  4d229c:	ed9d6a0c 	flds	s12, [sp, #48]
  4d22a0:	edd25a00 	flds	s11, [r2]
  4d22a4:	edd34a00 	flds	s9, [r3]
  4d22a8:	edde7a00 	flds	s15, [lr]
  4d22ac:	1affff64 	bne	4d2044 <_ZN8Airplane12UpdatePhysicEf+0xfac>
  4d22b0:	eebc7ac7 	ftouizs	s14, s14
  4d22b4:	ed5f6a33 	flds	s13, [pc, #-204]
  4d22b8:	e59d0018 	ldr	r0, [sp, #24]
  4d22bc:	e7993000 	ldr	r3, [r9, r0]
  4d22c0:	edd33a00 	flds	s7, [r3]
  4d22c4:	eeb73a00 	fconsts	s6, #112
  4d22c8:	eeb87a47 	fuitos	s14, s14
  4d22cc:	ee837a07 	fdivs	s14, s6, s14
  4d22d0:	ee744a64 	fsubs	s9, s8, s9
  4d22d4:	ee644aa6 	fmuls	s9, s9, s13
  4d22d8:	ee755a65 	fsubs	s11, s10, s11
  4d22dc:	ee644a87 	fmuls	s9, s9, s14
  4d22e0:	ee655aa6 	fmuls	s11, s11, s13
  4d22e4:	ee366a67 	fsubs	s12, s12, s15
  4d22e8:	ee655a87 	fmuls	s11, s11, s14
  4d22ec:	ee687aa4 	fmuls	s15, s17, s9
  4d22f0:	ee666a26 	fmuls	s13, s12, s13
  4d22f4:	ee4a7aa5 	fmacs	s15, s21, s11
  4d22f8:	ee267a87 	fmuls	s14, s13, s14
  4d22fc:	ee4b7a07 	fmacs	s15, s22, s14
  4d2300:	ee237aab 	fmuls	s14, s7, s23
  4d2304:	ee277a09 	fmuls	s14, s14, s18
  4d2308:	eef07ae7 	fabss	s15, s15
  4d230c:	eeb47ae7 	fcmpes	s14, s15
  4d2310:	eef1fa10 	fmstat
  4d2314:	8affff4a 	bhi	4d2044 <_ZN8Airplane12UpdatePhysicEf+0xfac>
  4d2318:	e59d101c 	ldr	r1, [sp, #28]
  4d231c:	e3e02000 	mvn	r2, #0	; 0x0
  4d2320:	e594c000 	ldr	ip, [r4]
  4d2324:	e3a0e001 	mov	lr, #1	; 0x1
  4d2328:	e1a00004 	mov	r0, r4
  4d232c:	e7993001 	ldr	r3, [r9, r1]
  4d2330:	edd36a00 	flds	s13, [r3]
  4d2334:	ee666aab 	fmuls	s13, s13, s23
  4d2338:	e59d3010 	ldr	r3, [sp, #16]
  4d233c:	e58d2000 	str	r2, [sp]
  4d2340:	e3a0200d 	mov	r2, #13	; 0xd
  4d2344:	e58de010 	str	lr, [sp, #16]
  4d2348:	ee666a89 	fmuls	s13, s13, s18
  4d234c:	ee377a66 	fsubs	s14, s14, s13
  4d2350:	ee777ae6 	fsubs	s15, s15, s13
  4d2354:	eec77a87 	fdivs	s15, s15, s14
  4d2358:	eaffff31 	b	4d2024 <_ZN8Airplane12UpdatePhysicEf+0xf8c>
  4d235c:	e5943000 	ldr	r3, [r4]
  4d2360:	e1a00004 	mov	r0, r4
  4d2364:	e1a0e00f 	mov	lr, pc
  4d2368:	e593f0bc 	ldr	pc, [r3, #188]
  4d236c:	e594302c 	ldr	r3, [r4, #44]
  4d2370:	e5933094 	ldr	r3, [r3, #148]
  4d2374:	e083300a 	add	r3, r3, sl
  4d2378:	edd3aa95 	flds	s21, [r3, #596]
  4d237c:	edd07a02 	flds	s15, [r0, #8]
  4d2380:	ed907a05 	flds	s14, [r0, #20]
  4d2384:	ee777a67 	fsubs	s15, s14, s15
  4d2388:	ee788aa7 	fadds	s17, s17, s15
  4d238c:	eef48aea 	fcmpes	s17, s21
  4d2390:	eef1fa10 	fmstat
  4d2394:	daffff2a 	ble	4d2044 <_ZN8Airplane12UpdatePhysicEf+0xfac>
  4d2398:	e5943000 	ldr	r3, [r4]
  4d239c:	e1a00004 	mov	r0, r4
  4d23a0:	e1a0e00f 	mov	lr, pc
  4d23a4:	e593f0bc 	ldr	pc, [r3, #188]
  4d23a8:	e59d2018 	ldr	r2, [sp, #24]
  4d23ac:	ed956a0c 	flds	s12, [r5, #48]
  4d23b0:	e3a0e001 	mov	lr, #1	; 0x1
  4d23b4:	eeb06ac6 	fabss	s12, s12
  4d23b8:	e3a03000 	mov	r3, #0	; 0x0
  4d23bc:	e799c002 	ldr	ip, [r9, r2]
  4d23c0:	e3a0200d 	mov	r2, #13	; 0xd
  4d23c4:	eeb76ac6 	fcvtds	d6, s12
  4d23c8:	eeb16b46 	fnegd	d6, d6
  4d23cc:	ed907a05 	flds	s14, [r0, #20]
  4d23d0:	edd07a02 	flds	s15, [r0, #8]
  4d23d4:	ee777a67 	fsubs	s15, s14, s15
  4d23d8:	e59d001c 	ldr	r0, [sp, #28]
  4d23dc:	e58de010 	str	lr, [sp, #16]
  4d23e0:	e7991000 	ldr	r1, [r9, r0]
  4d23e4:	e1a00004 	mov	r0, r4
  4d23e8:	ee7aaae7 	fsubs	s21, s21, s15
  4d23ec:	edc5aa05 	fsts	s21, [r5, #20]
  4d23f0:	edd17a00 	flds	s15, [r1]
  4d23f4:	ee677aab 	fmuls	s15, s15, s23
  4d23f8:	ed9c7a00 	flds	s14, [ip]
  4d23fc:	e3e01000 	mvn	r1, #0	; 0x0
  4d2400:	e58d1000 	str	r1, [sp]
  4d2404:	e594c000 	ldr	ip, [r4]
  4d2408:	ee677a89 	fmuls	s15, s15, s18
  4d240c:	ee277a2b 	fmuls	s14, s14, s23
  4d2410:	eeb05a67 	fcpys	s10, s15
  4d2414:	ee175a09 	fmscs	s10, s14, s18
  4d2418:	eeb07a45 	fcpys	s14, s10
  4d241c:	eeb75ae7 	fcvtds	d5, s15
  4d2420:	ee366b45 	fsubd	d6, d6, d5
  4d2424:	eeb77ac7 	fcvtds	d7, s14
  4d2428:	ee866b07 	fdivd	d6, d6, d7
  4d242c:	ed9f7bf1 	vldr	d7, [pc, #964]	; 4d27f8 <_ZN8Airplane12UpdatePhysicEf+0x1760>
  4d2430:	ee267b07 	fmuld	d7, d6, d7
  4d2434:	eefd7bc7 	ftosizd	s15, d7
  4d2438:	ee17ea90 	fmrs	lr, s15
  4d243c:	e1ce1fce 	bic	r1, lr, lr, asr #31
  4d2440:	e3510064 	cmp	r1, #100	; 0x64
  4d2444:	a3a01064 	movge	r1, #100	; 0x64
  4d2448:	e1a0e00f 	mov	lr, pc
  4d244c:	e59cf0d0 	ldr	pc, [ip, #208]
  4d2450:	eafffefb 	b	4d2044 <_ZN8Airplane12UpdatePhysicEf+0xfac>
  4d2454:	ee1d1a10 	fmrs	r1, s26
  4d2458:	e1a00004 	mov	r0, r4
  4d245c:	eb052839 	bl	61c548 <_ZN7Vehicle12HandleLightsEf>
  4d2460:	e1a00004 	mov	r0, r4
  4d2464:	eb056f97 	bl	62e2c8 <_ZNK7Vehicle21shouldLeaveWheelTrailEv>
  4d2468:	e3500000 	cmp	r0, #0	; 0x0
  4d246c:	1a00000e 	bne	4d24ac <_ZN8Airplane12UpdatePhysicEf+0x1414>
  4d2470:	e59412dc 	ldr	r1, [r4, #732]
  4d2474:	e3510000 	cmp	r1, #0	; 0x0
  4d2478:	da00000b 	ble	4d24ac <_ZN8Airplane12UpdatePhysicEf+0x1414>
  4d247c:	e3a0c001 	mov	ip, #1	; 0x1
  4d2480:	e1a03000 	mov	r3, r0
  4d2484:	e59422e0 	ldr	r2, [r4, #736]
  4d2488:	e2833001 	add	r3, r3, #1	; 0x1
  4d248c:	e0822000 	add	r2, r2, r0
  4d2490:	e2800050 	add	r0, r0, #80	; 0x50
  4d2494:	e5922044 	ldr	r2, [r2, #68]
  4d2498:	e3520000 	cmp	r2, #0	; 0x0
  4d249c:	15c2c044 	strbne	ip, [r2, #68]
  4d24a0:	159412dc 	ldrne	r1, [r4, #732]
  4d24a4:	e1530001 	cmp	r3, r1
  4d24a8:	bafffff5 	blt	4d2484 <_ZN8Airplane12UpdatePhysicEf+0x13ec>
  4d24ac:	e2840e52 	add	r0, r4, #1312	; 0x520
  4d24b0:	e2800004 	add	r0, r0, #4	; 0x4
  4d24b4:	edd07a00 	flds	s15, [r0]
  4d24b8:	eef57a40 	fcmpzs	s15
  4d24bc:	eef1fa10 	fmstat
  4d24c0:	1a00000a 	bne	4d24f0 <_ZN8Airplane12UpdatePhysicEf+0x1458>
  4d24c4:	e2841e52 	add	r1, r4, #1312	; 0x520
  4d24c8:	e281100c 	add	r1, r1, #12	; 0xc
  4d24cc:	edd17a00 	flds	s15, [r1]
  4d24d0:	eef57a40 	fcmpzs	s15
  4d24d4:	eef1fa10 	fmstat
  4d24d8:	1a000004 	bne	4d24f0 <_ZN8Airplane12UpdatePhysicEf+0x1458>
  4d24dc:	e2842e51 	add	r2, r4, #1296	; 0x510
  4d24e0:	edd27a00 	flds	s15, [r2]
  4d24e4:	eef57a40 	fcmpzs	s15
  4d24e8:	eef1fa10 	fmstat
  4d24ec:	0a0001e0 	beq	4d2c74 <_ZN8Airplane12UpdatePhysicEf+0x1bdc>
  4d24f0:	e3a03000 	mov	r3, #0	; 0x0
  4d24f4:	e5c43544 	strb	r3, [r4, #1348]
  4d24f8:	e28ddf51 	add	sp, sp, #324	; 0x144
  4d24fc:	ecbd8b10 	vldmia	sp!, {d8-d15}
  4d2500:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4d2504:	eeb57ac0 	fcmpezs	s14
  4d2508:	eef1fa10 	fmstat
  4d250c:	cef01a66 	fcpysgt	s3, s13
  4d2510:	cafffc89 	bgt	4d173c <_ZN8Airplane12UpdatePhysicEf+0x6a4>
  4d2514:	eddf1ac0 	flds	s3, [pc, #768]
  4d2518:	eafffc87 	b	4d173c <_ZN8Airplane12UpdatePhysicEf+0x6a4>
  4d251c:	e594302c 	ldr	r3, [r4, #44]
  4d2520:	e5930094 	ldr	r0, [r3, #148]
  4d2524:	e0800007 	add	r0, r0, r7
  4d2528:	ebfbf5da 	bl	3cfc98 <_ZN10PhysicInfo19IsCurrentMaterialIDEi>
  4d252c:	e3500000 	cmp	r0, #0	; 0x0
  4d2530:	1afffd26 	bne	4d19d0 <_ZN8Airplane12UpdatePhysicEf+0x938>
  4d2534:	ee388ac8 	fsubs	s16, s17, s16
  4d2538:	e594302c 	ldr	r3, [r4, #44]
  4d253c:	e59422dc 	ldr	r2, [r4, #732]
  4d2540:	e28aa001 	add	sl, sl, #1	; 0x1
  4d2544:	e5933094 	ldr	r3, [r3, #148]
  4d2548:	e0833007 	add	r3, r3, r7
  4d254c:	edd36a0b 	flds	s13, [r3, #44]
  4d2550:	ed937a0a 	flds	s14, [r3, #40]
  4d2554:	eec87a2a 	fdivs	s15, s16, s21
  4d2558:	ee07aaa6 	fmacs	s20, s15, s13
  4d255c:	ee479a87 	fmacs	s19, s15, s14
  4d2560:	eafffd05 	b	4d197c <_ZN8Airplane12UpdatePhysicEf+0x8e4>
  4d2564:	ed9d5a4d 	flds	s10, [sp, #308]
  4d2568:	ee287a85 	fmuls	s14, s17, s10
  4d256c:	eddd5a4f 	flds	s11, [sp, #316]
  4d2570:	eddd6a4c 	flds	s13, [sp, #304]
  4d2574:	ed9d6a4e 	flds	s12, [sp, #312]
  4d2578:	ed943abc 	flds	s6, [r4, #752]
  4d257c:	eddf4aa4 	flds	s9, [pc, #656]
  4d2580:	e59487d0 	ldr	r8, [r4, #2000]
  4d2584:	ee687a25 	fmuls	s15, s16, s11
  4d2588:	ee067aa9 	fmacs	s14, s13, s19
  4d258c:	ee467a09 	fmacs	s15, s12, s18
  4d2590:	eebf4a08 	fconsts	s8, #248
  4d2594:	ee673a04 	fmuls	s7, s14, s8
  4d2598:	ee277a84 	fmuls	s14, s15, s8
  4d259c:	eef87a43 	fuitos	s15, s6
  4d25a0:	ee234aa7 	fmuls	s8, s7, s15
  4d25a4:	eafffbce 	b	4d14e4 <_ZN8Airplane12UpdatePhysicEf+0x44c>
  4d25a8:	e59437d0 	ldr	r3, [r4, #2000]
  4d25ac:	e3530000 	cmp	r3, #0	; 0x0
  4d25b0:	c59437dc 	ldrgt	r3, [r4, #2012]
  4d25b4:	c5930000 	ldrgt	r0, [r3]
  4d25b8:	eb0261d1 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4d25bc:	e3500000 	cmp	r0, #0	; 0x0
  4d25c0:	0afffbdc 	beq	4d1538 <_ZN8Airplane12UpdatePhysicEf+0x4a0>
  4d25c4:	edd45abc 	flds	s11, [r4, #752]
  4d25c8:	eef85a65 	fuitos	s11, s11
  4d25cc:	eddf7a8b 	flds	s15, [pc, #556]
  4d25d0:	eddd6a4d 	flds	s13, [sp, #308]
  4d25d4:	ed9d7a4c 	flds	s14, [sp, #304]
  4d25d8:	ed945a40 	flds	s10, [r4, #256]
  4d25dc:	ed943ac2 	flds	s6, [r4, #776]
  4d25e0:	ed944abd 	flds	s8, [r4, #756]
  4d25e4:	ee876aa5 	fdivs	s12, s15, s11
  4d25e8:	ee667aa6 	fmuls	s15, s13, s13
  4d25ec:	ee477a07 	fmacs	s15, s14, s14
  4d25f0:	ee667a27 	fmuls	s15, s12, s15
  4d25f4:	eeb55ac0 	fcmpezs	s10
  4d25f8:	ee664a27 	fmuls	s9, s12, s15
  4d25fc:	eef1fa10 	fmstat
  4d2600:	da0001ae 	ble	4d2cc0 <_ZN8Airplane12UpdatePhysicEf+0x1c28>
  4d2604:	ee7d7a05 	fadds	s15, s26, s10
  4d2608:	eeb76a00 	fconsts	s12, #112
  4d260c:	edc47a40 	fsts	s15, [r4, #256]
  4d2610:	eef47ac6 	fcmpes	s15, s12
  4d2614:	eef1fa10 	fmstat
  4d2618:	cd846a40 	fstsgt	s12, [r4, #256]
  4d261c:	cef07a46 	fcpysgt	s15, s12
  4d2620:	ed9f6a7a 	flds	s12, [pc, #488]
  4d2624:	edd43a40 	flds	s7, [r4, #256]
  4d2628:	ee655a86 	fmuls	s11, s11, s12
  4d262c:	ed9f6a73 	flds	s12, [pc, #460]
  4d2630:	ee855a86 	fdivs	s10, s11, s12
  4d2634:	eef75a00 	fconsts	s11, #112
  4d2638:	ee233a05 	fmuls	s6, s6, s10
  4d263c:	ee356ae3 	fsubs	s12, s11, s7
  4d2640:	ee755ae7 	fsubs	s11, s11, s15
  4d2644:	ee036a23 	fmacs	s12, s6, s7
  4d2648:	ee455a27 	fmacs	s11, s10, s15
  4d264c:	eddf7a6c 	flds	s15, [pc, #432]
  4d2650:	ee245a27 	fmuls	s10, s8, s15
  4d2654:	eddd7a4f 	flds	s15, [sp, #316]
  4d2658:	ee274aa5 	fmuls	s8, s15, s11
  4d265c:	ee667a86 	fmuls	s15, s13, s12
  4d2660:	eddd6a4e 	flds	s13, [sp, #312]
  4d2664:	ed8d4a4f 	fsts	s8, [sp, #316]
  4d2668:	ee666aa5 	fmuls	s13, s13, s11
  4d266c:	edcd7a4d 	fsts	s15, [sp, #308]
  4d2670:	ee677a06 	fmuls	s15, s14, s12
  4d2674:	edcd6a4e 	fsts	s13, [sp, #312]
  4d2678:	eef44ac5 	fcmpes	s9, s10
  4d267c:	edcd7a4c 	fsts	s15, [sp, #304]
  4d2680:	eef1fa10 	fmstat
  4d2684:	5afffbab 	bpl	4d1538 <_ZN8Airplane12UpdatePhysicEf+0x4a0>
  4d2688:	e59437d0 	ldr	r3, [r4, #2000]
  4d268c:	eddf7a62 	flds	s15, [pc, #392]
  4d2690:	edc47a40 	fsts	s15, [r4, #256]
  4d2694:	e3530000 	cmp	r3, #0	; 0x0
  4d2698:	d3a00000 	movle	r0, #0	; 0x0
  4d269c:	c59437dc 	ldrgt	r3, [r4, #2012]
  4d26a0:	c5930000 	ldrgt	r0, [r3]
  4d26a4:	e59f3160 	ldr	r3, [pc, #352]	; 4d280c <_ZN8Airplane12UpdatePhysicEf+0x1774>
  4d26a8:	e7963003 	ldr	r3, [r6, r3]
  4d26ac:	e5933000 	ldr	r3, [r3]
  4d26b0:	e1530000 	cmp	r3, r0
  4d26b4:	1afffb9f 	bne	4d1538 <_ZN8Airplane12UpdatePhysicEf+0x4a0>
  4d26b8:	ebff8c2c 	bl	4b5770 <_ZN6Player13driftFinishedEv>
  4d26bc:	eafffb9d 	b	4d1538 <_ZN8Airplane12UpdatePhysicEf+0x4a0>
  4d26c0:	e3530001 	cmp	r3, #1	; 0x1
  4d26c4:	0ddf7a4f 	fldseq	s15, [pc, #316]
  4d26c8:	02840e83 	addeq	r0, r4, #2096	; 0x830
  4d26cc:	e2842e52 	add	r2, r4, #1312	; 0x520
  4d26d0:	0280000c 	addeq	r0, r0, #12	; 0xc
  4d26d4:	0d907a00 	fldseq	s14, [r0]
  4d26d8:	0ec77a27 	fdivseq	s15, s14, s15
  4d26dc:	1ddf7a4e 	fldsne	s15, [pc, #312]
  4d26e0:	ed946a25 	flds	s12, [r4, #148]
  4d26e4:	e2841e51 	add	r1, r4, #1296	; 0x510
  4d26e8:	e2822004 	add	r2, r2, #4	; 0x4
  4d26ec:	edd16a00 	flds	s13, [r1]
  4d26f0:	ed927a00 	flds	s14, [r2]
  4d26f4:	ee266a27 	fmuls	s12, s12, s15
  4d26f8:	ee277a27 	fmuls	s14, s14, s15
  4d26fc:	ed846a25 	fsts	s12, [r4, #148]
  4d2700:	ee667aa7 	fmuls	s15, s13, s15
  4d2704:	ee173a10 	fmrs	r3, s14
  4d2708:	e5843524 	str	r3, [r4, #1316]
  4d270c:	ee17ea90 	fmrs	lr, s15
  4d2710:	e584e510 	str	lr, [r4, #1296]
  4d2714:	eafffb17 	b	4d1378 <_ZN8Airplane12UpdatePhysicEf+0x2e0>
  4d2718:	e59412e0 	ldr	r1, [r4, #736]
  4d271c:	eddf6a3d 	flds	s13, [pc, #244]
  4d2720:	edd35a11 	flds	s11, [r3, #68]
  4d2724:	edd39a16 	flds	s19, [r3, #88]
  4d2728:	e28120f0 	add	r2, r1, #240	; 0xf0
  4d272c:	e28110a0 	add	r1, r1, #160	; 0xa0
  4d2730:	ed927a03 	flds	s14, [r2, #12]
  4d2734:	ed915a03 	flds	s10, [r1, #12]
  4d2738:	ee355a07 	fadds	s10, s10, s14
  4d273c:	ed914a04 	flds	s8, [r1, #16]
  4d2740:	edd24a04 	flds	s9, [r2, #16]
  4d2744:	ed937a17 	flds	s14, [r3, #92]
  4d2748:	ed936a12 	flds	s12, [r3, #72]
  4d274c:	edd38a15 	flds	s17, [r3, #84]
  4d2750:	ee255a27 	fmuls	s10, s10, s15
  4d2754:	ee744a24 	fadds	s9, s8, s9
  4d2758:	ee855a26 	fdivs	s10, s10, s13
  4d275c:	ee647aa7 	fmuls	s15, s9, s15
  4d2760:	eec77aa6 	fdivs	s15, s15, s13
  4d2764:	ee756a65 	fsubs	s13, s10, s11
  4d2768:	ee479a26 	fmacs	s19, s14, s13
  4d276c:	ee777ac6 	fsubs	s15, s15, s12
  4d2770:	ee478a67 	fnmacs	s17, s14, s15
  4d2774:	ee697aa9 	fmuls	s15, s19, s19
  4d2778:	ee487aa8 	fmacs	s15, s17, s17
  4d277c:	eef17ae7 	fsqrts	s15, s15
  4d2780:	eef57a40 	fcmpzs	s15
  4d2784:	eef1fa10 	fmstat
  4d2788:	0afffbc3 	beq	4d169c <_ZN8Airplane12UpdatePhysicEf+0x604>
  4d278c:	ed947ac5 	flds	s14, [r4, #788]
  4d2790:	eec77a27 	fdivs	s15, s14, s15
  4d2794:	e1a00004 	mov	r0, r4
  4d2798:	ee699aa7 	fmuls	s19, s19, s15
  4d279c:	ee688aa7 	fmuls	s17, s17, s15
  4d27a0:	eb055a72 	bl	629170 <_ZNK7Vehicle10isAirborneEv>
  4d27a4:	e3500000 	cmp	r0, #0	; 0x0
  4d27a8:	0e788aa8 	faddseq	s17, s17, s17
  4d27ac:	0e799aa9 	faddseq	s19, s19, s19
  4d27b0:	eafffbb9 	b	4d169c <_ZN8Airplane12UpdatePhysicEf+0x604>
  4d27b4:	eeb47ae6 	fcmpes	s14, s13
  4d27b8:	eef1fa10 	fmstat
  4d27bc:	4afffba1 	bmi	4d1648 <_ZN8Airplane12UpdatePhysicEf+0x5b0>
  4d27c0:	bafffba2 	blt	4d1650 <_ZN8Airplane12UpdatePhysicEf+0x5b8>
  4d27c4:	eafffb88 	b	4d15ec <_ZN8Airplane12UpdatePhysicEf+0x554>
  4d27c8:	e5945184 	ldr	r5, [r4, #388]
  4d27cc:	eef57ac0 	fcmpezs	s15
  4d27d0:	edd56a16 	flds	s13, [r5, #88]
  4d27d4:	ed957a15 	flds	s14, [r5, #84]
  4d27d8:	e5953000 	ldr	r3, [r5]
  4d27dc:	eef1fa10 	fmstat
  4d27e0:	4ddf7a0d 	fldsmi	s15, [pc, #52]
  4d27e4:	e3530000 	cmp	r3, #0	; 0x0
  4d27e8:	eef09a67 	fcpys	s19, s15
  4d27ec:	0d956a17 	fldseq	s12, [r5, #92]
  4d27f0:	1afffc36 	bne	4d18d0 <_ZN8Airplane12UpdatePhysicEf+0x838>
  4d27f4:	eafffc4f 	b	4d1938 <_ZN8Airplane12UpdatePhysicEf+0x8a0>
  4d27f8:	00000000 	.word	0x00000000
  4d27fc:	40590000 	.word	0x40590000
  4d2800:	447a0000 	.word	0x447a0000
  4d2804:	466a6000 	.word	0x466a6000
  4d2808:	3cf5c28f 	.word	0x3cf5c28f
  4d280c:	00003748 	.word	0x00003748
  4d2810:	3e99999a 	.word	0x3e99999a
  4d2814:	3e19999a 	.word	0x3e19999a
  4d2818:	42c80000 	.word	0x42c80000
  4d281c:	00000000 	.word	0x00000000
  4d2820:	e28230a0 	add	r3, r2, #160	; 0xa0
  4d2824:	ed937a0a 	flds	s14, [r3, #40]
  4d2828:	eeb47ae7 	fcmpes	s14, s15
  4d282c:	eef1fa10 	fmstat
  4d2830:	dafffd67 	ble	4d1dd4 <_ZN8Airplane12UpdatePhysicEf+0xd3c>
  4d2834:	ed927a0a 	flds	s14, [r2, #40]
  4d2838:	eeb47ae7 	fcmpes	s14, s15
  4d283c:	eef1fa10 	fmstat
  4d2840:	cdc27a0c 	fstsgt	s15, [r2, #48]
  4d2844:	cdc37a0c 	fstsgt	s15, [r3, #48]
  4d2848:	eafffd61 	b	4d1dd4 <_ZN8Airplane12UpdatePhysicEf+0xd3c>
  4d284c:	e59405dc 	ldr	r0, [r4, #1500]
  4d2850:	ee070a10 	fmsr	s14, r0
  4d2854:	e59415d8 	ldr	r1, [r4, #1496]
  4d2858:	eeb87ac7 	fsitos	s14, s14
  4d285c:	ee071a90 	fmsr	s15, r1
  4d2860:	eef87ae7 	fsitos	s15, s15
  4d2864:	eec77a27 	fdivs	s15, s14, s15
  4d2868:	ed1f7a18 	flds	s14, [pc, #-96]
  4d286c:	eef47ac7 	fcmpes	s15, s14
  4d2870:	eef1fa10 	fmstat
  4d2874:	cdd4aa3d 	fldsgt	s21, [r4, #244]
  4d2878:	ca000006 	bgt	4d2898 <_ZN8Airplane12UpdatePhysicEf+0x1800>
  4d287c:	ed1f7a1c 	flds	s14, [pc, #-112]
  4d2880:	eef47ac7 	fcmpes	s15, s14
  4d2884:	eef1fa10 	fmstat
  4d2888:	4dd47a3d 	fldsmi	s15, [r4, #244]
  4d288c:	5d947a3d 	fldspl	s14, [r4, #244]
  4d2890:	ee67aa87 	fmuls	s21, s15, s14
  4d2894:	ee7aaaaa 	fadds	s21, s21, s21
  4d2898:	e3120201 	tst	r2, #268435456	; 0x10000000
  4d289c:	1a00017d 	bne	4d2e98 <_ZN8Airplane12UpdatePhysicEf+0x1e00>
  4d28a0:	e59432e0 	ldr	r3, [r4, #736]
  4d28a4:	eeb67a00 	fconsts	s14, #96
  4d28a8:	ed5f7a26 	flds	s15, [pc, #-152]
  4d28ac:	e594002c 	ldr	r0, [r4, #44]
  4d28b0:	e28320a0 	add	r2, r3, #160	; 0xa0
  4d28b4:	edd25a03 	flds	s11, [r2, #12]
  4d28b8:	ed925a04 	flds	s10, [r2, #16]
  4d28bc:	e28320f0 	add	r2, r3, #240	; 0xf0
  4d28c0:	edd26a03 	flds	s13, [r2, #12]
  4d28c4:	ed926a04 	flds	s12, [r2, #16]
  4d28c8:	e2832050 	add	r2, r3, #80	; 0x50
  4d28cc:	e3a01006 	mov	r1, #6	; 0x6
  4d28d0:	ee356a06 	fadds	s12, s10, s12
  4d28d4:	ee756aa6 	fadds	s13, s11, s13
  4d28d8:	ee266a07 	fmuls	s12, s12, s14
  4d28dc:	ee666a87 	fmuls	s13, s13, s14
  4d28e0:	ee866a27 	fdivs	s12, s12, s15
  4d28e4:	eec66aa7 	fdivs	s13, s13, s15
  4d28e8:	ed8d6a49 	fsts	s12, [sp, #292]
  4d28ec:	edcd6a48 	fsts	s13, [sp, #288]
  4d28f0:	ed936a03 	flds	s12, [r3, #12]
  4d28f4:	edd26a03 	flds	s13, [r2, #12]
  4d28f8:	edd35a04 	flds	s11, [r3, #16]
  4d28fc:	ee366a26 	fadds	s12, s12, s13
  4d2900:	edd26a04 	flds	s13, [r2, #16]
  4d2904:	e3a03000 	mov	r3, #0	; 0x0
  4d2908:	e5c434f4 	strb	r3, [r4, #1268]
  4d290c:	ee756aa6 	fadds	s13, s11, s13
  4d2910:	ee266a07 	fmuls	s12, s12, s14
  4d2914:	ee666a87 	fmuls	s13, s13, s14
  4d2918:	ee867a27 	fdivs	s14, s12, s15
  4d291c:	eec67aa7 	fdivs	s15, s13, s15
  4d2920:	ed8d7a46 	fsts	s14, [sp, #280]
  4d2924:	edcd7a47 	fsts	s15, [sp, #284]
  4d2928:	e5900094 	ldr	r0, [r0, #148]
  4d292c:	ebfbf4d9 	bl	3cfc98 <_ZN10PhysicInfo19IsCurrentMaterialIDEi>
  4d2930:	e3500000 	cmp	r0, #0	; 0x0
  4d2934:	1a00019c 	bne	4d2fac <_ZN8Airplane12UpdatePhysicEf+0x1f14>
  4d2938:	e594302c 	ldr	r3, [r4, #44]
  4d293c:	e3530000 	cmp	r3, #0	; 0x0
  4d2940:	0a0000fa 	beq	4d2d30 <_ZN8Airplane12UpdatePhysicEf+0x1c98>
  4d2944:	e5d3202c 	ldrb	r2, [r3, #44]
  4d2948:	e3520000 	cmp	r2, #0	; 0x0
  4d294c:	1a0000f7 	bne	4d2d30 <_ZN8Airplane12UpdatePhysicEf+0x1c98>
  4d2950:	e5943184 	ldr	r3, [r4, #388]
  4d2954:	edd37a16 	flds	s15, [r3, #88]
  4d2958:	ee27aaa7 	fmuls	s20, s15, s15
  4d295c:	e1a00004 	mov	r0, r4
  4d2960:	edd37a15 	flds	s15, [r3, #84]
  4d2964:	ee07aaa7 	fmacs	s20, s15, s15
  4d2968:	eb056a32 	bl	62d238 <_ZNK7Vehicle14getTargetSpeedEv>
  4d296c:	ee080a10 	fmsr	s16, r0
  4d2970:	e1a00004 	mov	r0, r4
  4d2974:	eb056a2f 	bl	62d238 <_ZNK7Vehicle14getTargetSpeedEv>
  4d2978:	ee050a10 	fmsr	s10, r0
  4d297c:	ee687a05 	fmuls	s15, s16, s10
  4d2980:	eef47aca 	fcmpes	s15, s20
  4d2984:	eef1fa10 	fmstat
  4d2988:	4a0001f2 	bmi	4d3158 <_ZN8Airplane12UpdatePhysicEf+0x20c0>
  4d298c:	eef47a4a 	fcmps	s15, s20
  4d2990:	eef1fa10 	fmstat
  4d2994:	028d7e12 	addeq	r7, sp, #288	; 0x120
  4d2998:	1a0001d4 	bne	4d30f0 <_ZN8Airplane12UpdatePhysicEf+0x2058>
  4d299c:	e1a01005 	mov	r1, r5
  4d29a0:	e1a02007 	mov	r2, r7
  4d29a4:	e5940184 	ldr	r0, [r4, #388]
  4d29a8:	ebff439a 	bl	4a3818 <_ZN6b2Body18ApplyLinearImpulseERK6b2Vec2S2_>
  4d29ac:	e5940184 	ldr	r0, [r4, #388]
  4d29b0:	e28d1f4e 	add	r1, sp, #312	; 0x138
  4d29b4:	e28d2f46 	add	r2, sp, #280	; 0x118
  4d29b8:	ebff4396 	bl	4a3818 <_ZN6b2Body18ApplyLinearImpulseERK6b2Vec2S2_>
  4d29bc:	e5d430fc 	ldrb	r3, [r4, #252]
  4d29c0:	e2033001 	and	r3, r3, #1	; 0x1
  4d29c4:	eafffb96 	b	4d1824 <_ZN8Airplane12UpdatePhysicEf+0x78c>
  4d29c8:	e2821050 	add	r1, r2, #80	; 0x50
  4d29cc:	edd17a0a 	flds	s15, [r1, #40]
  4d29d0:	eef57ac0 	fcmpezs	s15
  4d29d4:	e1a0c001 	mov	ip, r1
  4d29d8:	eef1fa10 	fmstat
  4d29dc:	dafffcd7 	ble	4d1d40 <_ZN8Airplane12UpdatePhysicEf+0xca8>
  4d29e0:	edd26a32 	flds	s13, [r2, #200]
  4d29e4:	eef56ac0 	fcmpezs	s13
  4d29e8:	eef1fa10 	fmstat
  4d29ec:	dafffcd3 	ble	4d1d40 <_ZN8Airplane12UpdatePhysicEf+0xca8>
  4d29f0:	e3530000 	cmp	r3, #0	; 0x0
  4d29f4:	da0001e3 	ble	4d3188 <_ZN8Airplane12UpdatePhysicEf+0x20f0>
  4d29f8:	e3a03000 	mov	r3, #0	; 0x0
  4d29fc:	ed5f7a7a 	flds	s15, [pc, #-488]
  4d2a00:	e1a01003 	mov	r1, r3
  4d2a04:	ea000000 	b	4d2a0c <_ZN8Airplane12UpdatePhysicEf+0x1974>
  4d2a08:	e59422e0 	ldr	r2, [r4, #736]
  4d2a0c:	e0822003 	add	r2, r2, r3
  4d2a10:	edc27a0c 	fsts	s15, [r2, #48]
  4d2a14:	e59422dc 	ldr	r2, [r4, #732]
  4d2a18:	e2811001 	add	r1, r1, #1	; 0x1
  4d2a1c:	e2833050 	add	r3, r3, #80	; 0x50
  4d2a20:	e1520001 	cmp	r2, r1
  4d2a24:	cafffff7 	bgt	4d2a08 <_ZN8Airplane12UpdatePhysicEf+0x1970>
  4d2a28:	e59422e0 	ldr	r2, [r4, #736]
  4d2a2c:	edd27a0a 	flds	s15, [r2, #40]
  4d2a30:	eef57ac0 	fcmpezs	s15
  4d2a34:	e282c050 	add	ip, r2, #80	; 0x50
  4d2a38:	eddc7a0a 	flds	s15, [ip, #40]
  4d2a3c:	eef1fa10 	fmstat
  4d2a40:	53a00000 	movpl	r0, #0	; 0x0
  4d2a44:	43a00001 	movmi	r0, #1	; 0x1
  4d2a48:	eafffcc6 	b	4d1d68 <_ZN8Airplane12UpdatePhysicEf+0xcd0>
  4d2a4c:	eeb17ae7 	fsqrts	s14, s15
  4d2a50:	eeb47a47 	fcmps	s14, s14
  4d2a54:	eef1fa10 	fmstat
  4d2a58:	0afffb6b 	beq	4d180c <_ZN8Airplane12UpdatePhysicEf+0x774>
  4d2a5c:	ee170a90 	fmrs	r0, s15
  4d2a60:	ebfa7770 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4d2a64:	eafffb68 	b	4d180c <_ZN8Airplane12UpdatePhysicEf+0x774>
  4d2a68:	e5943000 	ldr	r3, [r4]
  4d2a6c:	e28d007c 	add	r0, sp, #124	; 0x7c
  4d2a70:	e1a01004 	mov	r1, r4
  4d2a74:	e1a0e00f 	mov	lr, pc
  4d2a78:	e593f06c 	ldr	pc, [r3, #108]
  4d2a7c:	ed9d6a1f 	flds	s12, [sp, #124]
  4d2a80:	eeb06ac6 	fabss	s12, s12
  4d2a84:	ed9f7bf7 	vldr	d7, [pc, #988]	; 4d2e68 <_ZN8Airplane12UpdatePhysicEf+0x1dd0>
  4d2a88:	eeb76ac6 	fcvtds	d6, s12
  4d2a8c:	ee367b47 	fsubd	d7, d6, d7
  4d2a90:	eeb57bc0 	fcmpezd	d7
  4d2a94:	eef1fa10 	fmstat
  4d2a98:	5afffc05 	bpl	4d1ab4 <_ZN8Airplane12UpdatePhysicEf+0xa1c>
  4d2a9c:	e1a01004 	mov	r1, r4
  4d2aa0:	e28d0070 	add	r0, sp, #112	; 0x70
  4d2aa4:	e5943000 	ldr	r3, [r4]
  4d2aa8:	e1a0e00f 	mov	lr, pc
  4d2aac:	e593f06c 	ldr	pc, [r3, #108]
  4d2ab0:	eddd7a1d 	flds	s15, [sp, #116]
  4d2ab4:	eef17a67 	fnegs	s15, s15
  4d2ab8:	ed9d7a1e 	flds	s14, [sp, #120]
  4d2abc:	e28d0058 	add	r0, sp, #88	; 0x58
  4d2ac0:	eeb17a47 	fnegs	s14, s14
  4d2ac4:	edcd7a17 	fsts	s15, [sp, #92]
  4d2ac8:	eddd7a1c 	flds	s15, [sp, #112]
  4d2acc:	eef17a67 	fnegs	s15, s15
  4d2ad0:	ed8d7a18 	fsts	s14, [sp, #96]
  4d2ad4:	edcd7a16 	fsts	s15, [sp, #88]
  4d2ad8:	ebfc873e 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4d2adc:	eddd6a16 	flds	s13, [sp, #88]
  4d2ae0:	ed9d6a17 	flds	s12, [sp, #92]
  4d2ae4:	ee685a26 	fmuls	s11, s16, s13
  4d2ae8:	eddf7ae0 	flds	s15, [pc, #896]
  4d2aec:	e5940184 	ldr	r0, [r4, #388]
  4d2af0:	ed907a16 	flds	s14, [r0, #88]
  4d2af4:	edd06a15 	flds	s13, [r0, #84]
  4d2af8:	e28d10f0 	add	r1, sp, #240	; 0xf0
  4d2afc:	ee286a06 	fmuls	s12, s16, s12
  4d2b00:	ee866a27 	fdivs	s12, s12, s15
  4d2b04:	eec57aa7 	fdivs	s15, s11, s15
  4d2b08:	ee367a07 	fadds	s14, s12, s14
  4d2b0c:	ee777aa6 	fadds	s15, s15, s13
  4d2b10:	ed8d7a3d 	fsts	s14, [sp, #244]
  4d2b14:	edcd7a3c 	fsts	s15, [sp, #240]
  4d2b18:	ebfd3117 	bl	41ef7c <_ZN6b2Body17SetLinearVelocityERK6b2Vec2>
  4d2b1c:	eafffbea 	b	4d1acc <_ZN8Airplane12UpdatePhysicEf+0xa34>
  4d2b20:	e1a00004 	mov	r0, r4
  4d2b24:	eb055991 	bl	629170 <_ZNK7Vehicle10isAirborneEv>
  4d2b28:	e3500000 	cmp	r0, #0	; 0x0
  4d2b2c:	0afffaee 	beq	4d16ec <_ZN8Airplane12UpdatePhysicEf+0x654>
  4d2b30:	e3570000 	cmp	r7, #0	; 0x0
  4d2b34:	1afffaec 	bne	4d16ec <_ZN8Airplane12UpdatePhysicEf+0x654>
  4d2b38:	e59f3340 	ldr	r3, [pc, #832]	; 4d2e80 <_ZN8Airplane12UpdatePhysicEf+0x1de8>
  4d2b3c:	e7963003 	ldr	r3, [r6, r3]
  4d2b40:	edd37a00 	flds	s15, [r3]
  4d2b44:	e59f3338 	ldr	r3, [pc, #824]	; 4d2e84 <_ZN8Airplane12UpdatePhysicEf+0x1dec>
  4d2b48:	ee697a27 	fmuls	s15, s18, s15
  4d2b4c:	e7963003 	ldr	r3, [r6, r3]
  4d2b50:	ed937a00 	flds	s14, [r3]
  4d2b54:	ee67da49 	fnmuls	s27, s14, s18
  4d2b58:	eafffae5 	b	4d16f4 <_ZN8Airplane12UpdatePhysicEf+0x65c>
  4d2b5c:	e59437d0 	ldr	r3, [r4, #2000]
  4d2b60:	e3530000 	cmp	r3, #0	; 0x0
  4d2b64:	c59437dc 	ldrgt	r3, [r4, #2012]
  4d2b68:	c5930000 	ldrgt	r0, [r3]
  4d2b6c:	e59036d0 	ldr	r3, [r0, #1744]
  4d2b70:	e3530002 	cmp	r3, #2	; 0x2
  4d2b74:	1afffbe3 	bne	4d1b08 <_ZN8Airplane12UpdatePhysicEf+0xa70>
  4d2b78:	eddf7abd 	flds	s15, [pc, #756]
  4d2b7c:	ed947ac0 	flds	s14, [r4, #768]
  4d2b80:	ee277a27 	fmuls	s14, s14, s15
  4d2b84:	e5d4350c 	ldrb	r3, [r4, #1292]
  4d2b88:	e284ee49 	add	lr, r4, #1168	; 0x490
  4d2b8c:	e3530000 	cmp	r3, #0	; 0x0
  4d2b90:	e28ee008 	add	lr, lr, #8	; 0x8
  4d2b94:	edde7a00 	flds	s15, [lr]
  4d2b98:	ee676a08 	fmuls	s13, s14, s16
  4d2b9c:	eebf6a00 	fconsts	s12, #240
  4d2ba0:	eeb77a00 	fconsts	s14, #112
  4d2ba4:	0eb07a46 	fcpyseq	s14, s12
  4d2ba8:	ee267a87 	fmuls	s14, s13, s14
  4d2bac:	ee677a27 	fmuls	s15, s14, s15
  4d2bb0:	eef17a67 	fnegs	s15, s15
  4d2bb4:	edc47a66 	fsts	s15, [r4, #408]
  4d2bb8:	eafffbf4 	b	4d1b90 <_ZN8Airplane12UpdatePhysicEf+0xaf8>
  4d2bbc:	e5943000 	ldr	r3, [r4]
  4d2bc0:	e28d0064 	add	r0, sp, #100	; 0x64
  4d2bc4:	e1a01004 	mov	r1, r4
  4d2bc8:	e1a0e00f 	mov	lr, pc
  4d2bcc:	e593f06c 	ldr	pc, [r3, #108]
  4d2bd0:	ed9d6a1a 	flds	s12, [sp, #104]
  4d2bd4:	eeb06ac6 	fabss	s12, s12
  4d2bd8:	ed9f7ba2 	vldr	d7, [pc, #648]	; 4d2e68 <_ZN8Airplane12UpdatePhysicEf+0x1dd0>
  4d2bdc:	eeb76ac6 	fcvtds	d6, s12
  4d2be0:	ee367b47 	fsubd	d7, d6, d7
  4d2be4:	eeb57bc0 	fcmpezd	d7
  4d2be8:	eef1fa10 	fmstat
  4d2bec:	5afffbb6 	bpl	4d1acc <_ZN8Airplane12UpdatePhysicEf+0xa34>
  4d2bf0:	e1a01004 	mov	r1, r4
  4d2bf4:	e28d004c 	add	r0, sp, #76	; 0x4c
  4d2bf8:	e5943000 	ldr	r3, [r4]
  4d2bfc:	e1a0e00f 	mov	lr, pc
  4d2c00:	e593f06c 	ldr	pc, [r3, #108]
  4d2c04:	eddd7a14 	flds	s15, [sp, #80]
  4d2c08:	eef17a67 	fnegs	s15, s15
  4d2c0c:	ed9d7a15 	flds	s14, [sp, #84]
  4d2c10:	e28d0058 	add	r0, sp, #88	; 0x58
  4d2c14:	eeb17a47 	fnegs	s14, s14
  4d2c18:	edcd7a17 	fsts	s15, [sp, #92]
  4d2c1c:	eddd7a13 	flds	s15, [sp, #76]
  4d2c20:	eef17a67 	fnegs	s15, s15
  4d2c24:	ed8d7a18 	fsts	s14, [sp, #96]
  4d2c28:	edcd7a16 	fsts	s15, [sp, #88]
  4d2c2c:	ebfc86e9 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4d2c30:	eddd6a16 	flds	s13, [sp, #88]
  4d2c34:	ed9d6a17 	flds	s12, [sp, #92]
  4d2c38:	ee685a26 	fmuls	s11, s16, s13
  4d2c3c:	eddf7a8b 	flds	s15, [pc, #556]
  4d2c40:	e5940184 	ldr	r0, [r4, #388]
  4d2c44:	ed907a16 	flds	s14, [r0, #88]
  4d2c48:	edd06a15 	flds	s13, [r0, #84]
  4d2c4c:	e28d10e8 	add	r1, sp, #232	; 0xe8
  4d2c50:	ee286a06 	fmuls	s12, s16, s12
  4d2c54:	ee866a27 	fdivs	s12, s12, s15
  4d2c58:	eec57aa7 	fdivs	s15, s11, s15
  4d2c5c:	ee367a07 	fadds	s14, s12, s14
  4d2c60:	ee777aa6 	fadds	s15, s15, s13
  4d2c64:	ed8d7a3b 	fsts	s14, [sp, #236]
  4d2c68:	edcd7a3a 	fsts	s15, [sp, #232]
  4d2c6c:	ebfd30c2 	bl	41ef7c <_ZN6b2Body17SetLinearVelocityERK6b2Vec2>
  4d2c70:	eafffb95 	b	4d1acc <_ZN8Airplane12UpdatePhysicEf+0xa34>
  4d2c74:	e5945184 	ldr	r5, [r4, #388]
  4d2c78:	e30c3ccd 	movw	r3, #52429	; 0xcccd
  4d2c7c:	e1a00004 	mov	r0, r4
  4d2c80:	e3a02000 	mov	r2, #0	; 0x0
  4d2c84:	e3433e4c 	movt	r3, #15948	; 0x3e4c
  4d2c88:	e595105c 	ldr	r1, [r5, #92]
  4d2c8c:	ed8dda00 	fsts	s26, [sp]
  4d2c90:	eb055ed6 	bl	62a7f0 <_ZNK7Vehicle19_accelerateVelocityEffff>
  4d2c94:	e1a01000 	mov	r1, r0
  4d2c98:	e1a00005 	mov	r0, r5
  4d2c9c:	ebff4298 	bl	4a3704 <_ZN6b2Body18SetAngularVelocityEf>
  4d2ca0:	eafffe12 	b	4d24f0 <_ZN8Airplane12UpdatePhysicEf+0x1458>
  4d2ca4:	e5943000 	ldr	r3, [r4]
  4d2ca8:	e1a00004 	mov	r0, r4
  4d2cac:	e1a0e00f 	mov	lr, pc
  4d2cb0:	e593f0c4 	ldr	pc, [r3, #196]
  4d2cb4:	e3a03000 	mov	r3, #0	; 0x0
  4d2cb8:	e5c430fc 	strb	r3, [r4, #252]
  4d2cbc:	eafffb24 	b	4d1954 <_ZN8Airplane12UpdatePhysicEf+0x8bc>
  4d2cc0:	eddf7a6c 	flds	s15, [pc, #432]
  4d2cc4:	ee647a27 	fmuls	s15, s8, s15
  4d2cc8:	eef44ae7 	fcmpes	s9, s15
  4d2ccc:	eef1fa10 	fmstat
  4d2cd0:	ca0000f3 	bgt	4d30a4 <_ZN8Airplane12UpdatePhysicEf+0x200c>
  4d2cd4:	eddf7a68 	flds	s15, [pc, #416]
  4d2cd8:	ee647a27 	fmuls	s15, s8, s15
  4d2cdc:	eef44ae7 	fcmpes	s9, s15
  4d2ce0:	eef1fa10 	fmstat
  4d2ce4:	dafffa13 	ble	4d1538 <_ZN8Airplane12UpdatePhysicEf+0x4a0>
  4d2ce8:	e5943518 	ldr	r3, [r4, #1304]
  4d2cec:	e3130002 	tst	r3, #2	; 0x2
  4d2cf0:	0afffa10 	beq	4d1538 <_ZN8Airplane12UpdatePhysicEf+0x4a0>
  4d2cf4:	eef77a00 	fconsts	s15, #112
  4d2cf8:	edc47a40 	fsts	s15, [r4, #256]
  4d2cfc:	eafffa0d 	b	4d1538 <_ZN8Airplane12UpdatePhysicEf+0x4a0>
  4d2d00:	e2841e52 	add	r1, r4, #1312	; 0x520
  4d2d04:	e2811004 	add	r1, r1, #4	; 0x4
  4d2d08:	ed917a00 	flds	s14, [r1]
  4d2d0c:	eeb57a40 	fcmpzs	s14
  4d2d10:	eef1fa10 	fmstat
  4d2d14:	0afffa4d 	beq	4d1650 <_ZN8Airplane12UpdatePhysicEf+0x5b8>
  4d2d18:	eafffa37 	b	4d15fc <_ZN8Airplane12UpdatePhysicEf+0x564>
  4d2d1c:	ed927a46 	flds	s14, [r2, #280]
  4d2d20:	eeb57ac0 	fcmpezs	s14
  4d2d24:	eef1fa10 	fmstat
  4d2d28:	caffff30 	bgt	4d29f0 <_ZN8Airplane12UpdatePhysicEf+0x1958>
  4d2d2c:	eafffc0d 	b	4d1d68 <_ZN8Airplane12UpdatePhysicEf+0xcd0>
  4d2d30:	e5d424f4 	ldrb	r2, [r4, #1268]
  4d2d34:	e3520000 	cmp	r2, #0	; 0x0
  4d2d38:	1a0000d4 	bne	4d3090 <_ZN8Airplane12UpdatePhysicEf+0x1ff8>
  4d2d3c:	e5932094 	ldr	r2, [r3, #148]
  4d2d40:	edd27a96 	flds	s15, [r2, #600]
  4d2d44:	edcd7a16 	fsts	s15, [sp, #88]
  4d2d48:	edd27a97 	flds	s15, [r2, #604]
  4d2d4c:	edcd7a17 	fsts	s15, [sp, #92]
  4d2d50:	edd27a98 	flds	s15, [r2, #608]
  4d2d54:	eeb17a67 	fnegs	s14, s15
  4d2d58:	edcd7a18 	fsts	s15, [sp, #96]
  4d2d5c:	e5933094 	ldr	r3, [r3, #148]
  4d2d60:	edd37a0c 	flds	s15, [r3, #48]
  4d2d64:	eeb47ae7 	fcmpes	s14, s15
  4d2d68:	eef1fa10 	fmstat
  4d2d6c:	da000005 	ble	4d2d88 <_ZN8Airplane12UpdatePhysicEf+0x1cf0>
  4d2d70:	edd37a0a 	flds	s15, [r3, #40]
  4d2d74:	edcd7a16 	fsts	s15, [sp, #88]
  4d2d78:	edd37a0b 	flds	s15, [r3, #44]
  4d2d7c:	edcd7a17 	fsts	s15, [sp, #92]
  4d2d80:	edd37a0c 	flds	s15, [r3, #48]
  4d2d84:	edcd7a18 	fsts	s15, [sp, #96]
  4d2d88:	e28d0058 	add	r0, sp, #88	; 0x58
  4d2d8c:	e5943184 	ldr	r3, [r4, #388]
  4d2d90:	edd48a57 	flds	s17, [r4, #348]
  4d2d94:	edd49a58 	flds	s19, [r4, #352]
  4d2d98:	ed9f8a3b 	flds	s16, [pc, #236]
  4d2d9c:	ed93aa16 	flds	s20, [r3, #88]
  4d2da0:	edd3aa15 	flds	s21, [r3, #84]
  4d2da4:	ed8d8a18 	fsts	s16, [sp, #96]
  4d2da8:	ebfc868a 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4d2dac:	ed9d6a17 	flds	s12, [sp, #92]
  4d2db0:	ee697a86 	fmuls	s15, s19, s12
  4d2db4:	eddd6a16 	flds	s13, [sp, #88]
  4d2db8:	ed9d7a18 	flds	s14, [sp, #96]
  4d2dbc:	ee487aa6 	fmacs	s15, s17, s13
  4d2dc0:	ee277a08 	fmuls	s14, s14, s16
  4d2dc4:	ee777a87 	fadds	s15, s15, s14
  4d2dc8:	eef47ac8 	fcmpes	s15, s16
  4d2dcc:	eef1fa10 	fmstat
  4d2dd0:	5a0000b9 	bpl	4d30bc <_ZN8Airplane12UpdatePhysicEf+0x2024>
  4d2dd4:	e5940184 	ldr	r0, [r4, #388]
  4d2dd8:	e3a05000 	mov	r5, #0	; 0x0
  4d2ddc:	e28d1c01 	add	r1, sp, #256	; 0x100
  4d2de0:	e58d5100 	str	r5, [sp, #256]
  4d2de4:	e58d5104 	str	r5, [sp, #260]
  4d2de8:	ebfd3063 	bl	41ef7c <_ZN6b2Body17SetLinearVelocityERK6b2Vec2>
  4d2dec:	e5940184 	ldr	r0, [r4, #388]
  4d2df0:	e1a01005 	mov	r1, r5
  4d2df4:	ebff4242 	bl	4a3704 <_ZN6b2Body18SetAngularVelocityEf>
  4d2df8:	e59432dc 	ldr	r3, [r4, #732]
  4d2dfc:	e3530000 	cmp	r3, #0	; 0x0
  4d2e00:	da00000a 	ble	4d2e30 <_ZN8Airplane12UpdatePhysicEf+0x1d98>
  4d2e04:	e3a03000 	mov	r3, #0	; 0x0
  4d2e08:	ee075a90 	fmsr	s15, r5
  4d2e0c:	e1a02003 	mov	r2, r3
  4d2e10:	e59412e0 	ldr	r1, [r4, #736]
  4d2e14:	e2822001 	add	r2, r2, #1	; 0x1
  4d2e18:	e0811003 	add	r1, r1, r3
  4d2e1c:	edc17a0c 	fsts	s15, [r1, #48]
  4d2e20:	e59412dc 	ldr	r1, [r4, #732]
  4d2e24:	e2833050 	add	r3, r3, #80	; 0x50
  4d2e28:	e1510002 	cmp	r1, r2
  4d2e2c:	cafffff7 	bgt	4d2e10 <_ZN8Airplane12UpdatePhysicEf+0x1d78>
  4d2e30:	eddf7a15 	flds	s15, [pc, #84]
  4d2e34:	edc47a50 	fsts	s15, [r4, #320]
  4d2e38:	edc47a51 	fsts	s15, [r4, #324]
  4d2e3c:	edc47a52 	fsts	s15, [r4, #328]
  4d2e40:	edc47a53 	fsts	s15, [r4, #332]
  4d2e44:	edc47a4e 	fsts	s15, [r4, #312]
  4d2e48:	edc47a4f 	fsts	s15, [r4, #316]
  4d2e4c:	e594302c 	ldr	r3, [r4, #44]
  4d2e50:	e3a02000 	mov	r2, #0	; 0x0
  4d2e54:	e5c3202c 	strb	r2, [r3, #44]
  4d2e58:	e5d430fc 	ldrb	r3, [r4, #252]
  4d2e5c:	e2033001 	and	r3, r3, #1	; 0x1
  4d2e60:	eafffa6f 	b	4d1824 <_ZN8Airplane12UpdatePhysicEf+0x78c>
  4d2e64:	e320f000 	nop	{0}
  4d2e68:	00000000 	.word	0x00000000
  4d2e6c:	40f7ed00 	.word	0x40f7ed00
  4d2e70:	447a0000 	.word	0x447a0000
  4d2e74:	3c8efa35 	.word	0x3c8efa35
  4d2e78:	469c4000 	.word	0x469c4000
  4d2e7c:	459c4000 	.word	0x459c4000
  4d2e80:	00000864 	.word	0x00000864
  4d2e84:	00000d7c 	.word	0x00000d7c
  4d2e88:	00003748 	.word	0x00003748
  4d2e8c:	00000000 	.word	0x00000000
  4d2e90:	ed1f5a03 	flds	s10, [pc, #-12]
  4d2e94:	eafffb24 	b	4d1b2c <_ZN8Airplane12UpdatePhysicEf+0xa94>
  4d2e98:	e51f3018 	ldr	r3, [pc, #-24]	; 4d2e88 <_ZN8Airplane12UpdatePhysicEf+0x1df0>
  4d2e9c:	e7968003 	ldr	r8, [r6, r3]
  4d2ea0:	e5983000 	ldr	r3, [r8]
  4d2ea4:	e1a00003 	mov	r0, r3
  4d2ea8:	e5933000 	ldr	r3, [r3]
  4d2eac:	e1a0e00f 	mov	lr, pc
  4d2eb0:	e593f140 	ldr	pc, [r3, #320]
  4d2eb4:	e3500000 	cmp	r0, #0	; 0x0
  4d2eb8:	0afffe78 	beq	4d28a0 <_ZN8Airplane12UpdatePhysicEf+0x1808>
  4d2ebc:	eeb77b00 	fconstd	d7, #112
  4d2ec0:	e2842e51 	add	r2, r4, #1296	; 0x510
  4d2ec4:	ed925a00 	flds	s10, [r2]
  4d2ec8:	ed9f6bb2 	vldr	d6, [pc, #712]	; 4d3198 <_ZN8Airplane12UpdatePhysicEf+0x2100>
  4d2ecc:	e5983000 	ldr	r3, [r8]
  4d2ed0:	e28da0c4 	add	sl, sp, #196	; 0xc4
  4d2ed4:	e28d80b8 	add	r8, sp, #184	; 0xb8
  4d2ed8:	e1a00003 	mov	r0, r3
  4d2edc:	e5933000 	ldr	r3, [r3]
  4d2ee0:	eeb75ac5 	fcvtds	d5, s10
  4d2ee4:	ee057b06 	fmacd	d7, d5, d6
  4d2ee8:	eeb76aea 	fcvtds	d6, s21
  4d2eec:	ee267b07 	fmuld	d7, d6, d7
  4d2ef0:	eef7abc7 	fcvtsd	s21, d7
  4d2ef4:	e1a0e00f 	mov	lr, pc
  4d2ef8:	e593f140 	ldr	pc, [r3, #320]
  4d2efc:	e1a03000 	mov	r3, r0
  4d2f00:	e1a0000a 	mov	r0, sl
  4d2f04:	e1a01003 	mov	r1, r3
  4d2f08:	e5933000 	ldr	r3, [r3]
  4d2f0c:	e1a0e00f 	mov	lr, pc
  4d2f10:	e593f06c 	ldr	pc, [r3, #108]
  4d2f14:	e5943000 	ldr	r3, [r4]
  4d2f18:	e1a00008 	mov	r0, r8
  4d2f1c:	e1a01004 	mov	r1, r4
  4d2f20:	e1a0e00f 	mov	lr, pc
  4d2f24:	e593f06c 	ldr	pc, [r3, #108]
  4d2f28:	e1a0100a 	mov	r1, sl
  4d2f2c:	e1a02008 	mov	r2, r8
  4d2f30:	e28d0058 	add	r0, sp, #88	; 0x58
  4d2f34:	ebfc864d 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  4d2f38:	e5943000 	ldr	r3, [r4]
  4d2f3c:	e28d00ac 	add	r0, sp, #172	; 0xac
  4d2f40:	e1a01004 	mov	r1, r4
  4d2f44:	e1a0e00f 	mov	lr, pc
  4d2f48:	e593f078 	ldr	pc, [r3, #120]
  4d2f4c:	eddd6a2c 	flds	s13, [sp, #176]
  4d2f50:	eddd7a17 	flds	s15, [sp, #92]
  4d2f54:	ee667aa7 	fmuls	s15, s13, s15
  4d2f58:	ed9d6a2b 	flds	s12, [sp, #172]
  4d2f5c:	eddd6a16 	flds	s13, [sp, #88]
  4d2f60:	ee467a26 	fmacs	s15, s12, s13
  4d2f64:	eddd6a18 	flds	s13, [sp, #96]
  4d2f68:	ed9d6a2d 	flds	s12, [sp, #180]
  4d2f6c:	ee467a26 	fmacs	s15, s12, s13
  4d2f70:	eddf6a8a 	flds	s13, [pc, #552]
  4d2f74:	eec77aa6 	fdivs	s15, s15, s13
  4d2f78:	eeb77a00 	fconsts	s14, #112
  4d2f7c:	eef47ac7 	fcmpes	s15, s14
  4d2f80:	eef1fa10 	fmstat
  4d2f84:	cef07a47 	fcpysgt	s15, s14
  4d2f88:	ca000003 	bgt	4d2f9c <_ZN8Airplane12UpdatePhysicEf+0x1f04>
  4d2f8c:	eebf7a00 	fconsts	s14, #240
  4d2f90:	eef47a47 	fcmps	s15, s14
  4d2f94:	eef1fa10 	fmstat
  4d2f98:	4ef07a47 	fcpysmi	s15, s14
  4d2f9c:	ee2a7aa7 	fmuls	s14, s21, s15
  4d2fa0:	eddf7a7f 	flds	s15, [pc, #508]
  4d2fa4:	ee47aa27 	fmacs	s21, s14, s15
  4d2fa8:	eafffe3c 	b	4d28a0 <_ZN8Airplane12UpdatePhysicEf+0x1808>
  4d2fac:	e5943000 	ldr	r3, [r4]
  4d2fb0:	e28d00a0 	add	r0, sp, #160	; 0xa0
  4d2fb4:	e1a01004 	mov	r1, r4
  4d2fb8:	e1a0e00f 	mov	lr, pc
  4d2fbc:	e593f06c 	ldr	pc, [r3, #108]
  4d2fc0:	e3570000 	cmp	r7, #0	; 0x0
  4d2fc4:	eddd7a2a 	flds	s15, [sp, #168]
  4d2fc8:	0afffe5a 	beq	4d2938 <_ZN8Airplane12UpdatePhysicEf+0x18a0>
  4d2fcc:	e5942050 	ldr	r2, [r4, #80]
  4d2fd0:	e300311e 	movw	r3, #286	; 0x11e
  4d2fd4:	e1520003 	cmp	r2, r3
  4d2fd8:	1afffe56 	bne	4d2938 <_ZN8Airplane12UpdatePhysicEf+0x18a0>
  4d2fdc:	ee37aaca 	fsubs	s20, s15, s20
  4d2fe0:	e1a00004 	mov	r0, r4
  4d2fe4:	eb055861 	bl	629170 <_ZNK7Vehicle10isAirborneEv>
  4d2fe8:	eddf7a6e 	flds	s15, [pc, #440]
  4d2fec:	eeb4aae7 	fcmpes	s20, s15
  4d2ff0:	eef1fa10 	fmstat
  4d2ff4:	4a000002 	bmi	4d3004 <_ZN8Airplane12UpdatePhysicEf+0x1f6c>
  4d2ff8:	e3500000 	cmp	r0, #0	; 0x0
  4d2ffc:	0e8a8a27 	fdivseq	s16, s20, s15
  4d3000:	0a000002 	beq	4d3010 <_ZN8Airplane12UpdatePhysicEf+0x1f78>
  4d3004:	eeb78a00 	fconsts	s16, #112
  4d3008:	e3a03001 	mov	r3, #1	; 0x1
  4d300c:	e5c434f4 	strb	r3, [r4, #1268]
  4d3010:	e28d0f4a 	add	r0, sp, #296	; 0x128
  4d3014:	e5941184 	ldr	r1, [r4, #388]
  4d3018:	e28d2e12 	add	r2, sp, #288	; 0x120
  4d301c:	ebff41c8 	bl	4a3744 <_ZNK6b2Body31GetLinearVelocityFromWorldPointERK6b2Vec2>
  4d3020:	eddd9a4b 	flds	s19, [sp, #300]
  4d3024:	ee697aa9 	fmuls	s15, s19, s19
  4d3028:	eddd8a4a 	flds	s17, [sp, #296]
  4d302c:	ee487aa8 	fmacs	s15, s17, s17
  4d3030:	eef17ae7 	fsqrts	s15, s15
  4d3034:	eef57ac0 	fcmpezs	s15
  4d3038:	eef1fa10 	fmstat
  4d303c:	da000006 	ble	4d305c <_ZN8Airplane12UpdatePhysicEf+0x1fc4>
  4d3040:	ed947ac5 	flds	s14, [r4, #788]
  4d3044:	ee686a07 	fmuls	s13, s16, s14
  4d3048:	eeb17a04 	fconsts	s14, #20
  4d304c:	ee267a87 	fmuls	s14, s13, s14
  4d3050:	eec77a27 	fdivs	s15, s14, s15
  4d3054:	ee699aa7 	fmuls	s19, s19, s15
  4d3058:	ee688aa7 	fmuls	s17, s17, s15
  4d305c:	eef77a00 	fconsts	s15, #112
  4d3060:	ee378ac8 	fsubs	s16, s15, s16
  4d3064:	ee6aaa88 	fmuls	s21, s21, s16
  4d3068:	eafffe32 	b	4d2938 <_ZN8Airplane12UpdatePhysicEf+0x18a0>
  4d306c:	e1a00005 	mov	r0, r5
  4d3070:	eb012774 	bl	51ce48 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x1f8c>
  4d3074:	eafffa7a 	b	4d1a64 <_ZN8Airplane12UpdatePhysicEf+0x9cc>
  4d3078:	e1a00005 	mov	r0, r5
  4d307c:	eb012771 	bl	51ce48 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x1f8c>
  4d3080:	eafffa19 	b	4d18ec <_ZN8Airplane12UpdatePhysicEf+0x854>
  4d3084:	e1a00005 	mov	r0, r5
  4d3088:	eb01276e 	bl	51ce48 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x1f8c>
  4d308c:	eafffa24 	b	4d1924 <_ZN8Airplane12UpdatePhysicEf+0x88c>
  4d3090:	e5941050 	ldr	r1, [r4, #80]
  4d3094:	e300211e 	movw	r2, #286	; 0x11e
  4d3098:	e1510002 	cmp	r1, r2
  4d309c:	1affff26 	bne	4d2d3c <_ZN8Airplane12UpdatePhysicEf+0x1ca4>
  4d30a0:	eaffff6c 	b	4d2e58 <_ZN8Airplane12UpdatePhysicEf+0x1dc0>
  4d30a4:	e5943518 	ldr	r3, [r4, #1304]
  4d30a8:	e3130002 	tst	r3, #2	; 0x2
  4d30ac:	0ef67a00 	fconstseq	s15, #96
  4d30b0:	1affff0f 	bne	4d2cf4 <_ZN8Airplane12UpdatePhysicEf+0x1c5c>
  4d30b4:	edc47a40 	fsts	s15, [r4, #256]
  4d30b8:	eafff91e 	b	4d1538 <_ZN8Airplane12UpdatePhysicEf+0x4a0>
  4d30bc:	ee667a0a 	fmuls	s15, s12, s20
  4d30c0:	ee4a7aa6 	fmacs	s15, s21, s13
  4d30c4:	ee777a27 	fadds	s15, s14, s15
  4d30c8:	eef47ac8 	fcmpes	s15, s16
  4d30cc:	eef1fa10 	fmstat
  4d30d0:	4affff3f 	bmi	4d2dd4 <_ZN8Airplane12UpdatePhysicEf+0x1d3c>
  4d30d4:	e5940184 	ldr	r0, [r4, #388]
  4d30d8:	e28d10f8 	add	r1, sp, #248	; 0xf8
  4d30dc:	e28d2e12 	add	r2, sp, #288	; 0x120
  4d30e0:	edcd8a3e 	fsts	s17, [sp, #248]
  4d30e4:	edcd9a3f 	fsts	s19, [sp, #252]
  4d30e8:	ebff41a3 	bl	4a377c <_ZN6b2Body10ApplyForceERK6b2Vec2S2_>
  4d30ec:	eaffff56 	b	4d2e4c <_ZN8Airplane12UpdatePhysicEf+0x1db4>
  4d30f0:	edd47a26 	flds	s15, [r4, #152]
  4d30f4:	eef47aea 	fcmpes	s15, s21
  4d30f8:	e28d7e12 	add	r7, sp, #288	; 0x120
  4d30fc:	e5940184 	ldr	r0, [r4, #388]
  4d3100:	e28d1f42 	add	r1, sp, #264	; 0x108
  4d3104:	e1a02007 	mov	r2, r7
  4d3108:	eef1fa10 	fmstat
  4d310c:	5ddf7a26 	fldspl	s15, [pc, #152]
  4d3110:	5eb07a67 	fcpyspl	s14, s15
  4d3114:	4d947a58 	fldsmi	s14, [r4, #352]
  4d3118:	4dd47a57 	fldsmi	s15, [r4, #348]
  4d311c:	ee779a69 	fsubs	s19, s14, s19
  4d3120:	ee777ae8 	fsubs	s15, s15, s17
  4d3124:	edcd9a43 	fsts	s19, [sp, #268]
  4d3128:	edcd7a42 	fsts	s15, [sp, #264]
  4d312c:	ebff4192 	bl	4a377c <_ZN6b2Body10ApplyForceERK6b2Vec2S2_>
  4d3130:	eafffe19 	b	4d299c <_ZN8Airplane12UpdatePhysicEf+0x1904>
  4d3134:	eeb76ae7 	fcvtds	d6, s15
  4d3138:	e30e3377 	movw	r3, #58231	; 0xe377
  4d313c:	e3a0220a 	mov	r2, #-1610612736	; 0xa0000000
  4d3140:	e3433ff9 	movt	r3, #16377	; 0x3ff9
  4d3144:	ec510b16 	vmov	r0, r1, d6
  4d3148:	ebfa77e4 	bl	3710e0 <_ZN3glf11GlobalsBaseD1Ev-0x468>
  4d314c:	ec410b17 	vmov	d7, r0, r1
  4d3150:	eeb75bc7 	fcvtsd	s10, d7
  4d3154:	eafffa74 	b	4d1b2c <_ZN8Airplane12UpdatePhysicEf+0xa94>
  4d3158:	eec77a8a 	fdivs	s15, s15, s20
  4d315c:	e5940184 	ldr	r0, [r4, #388]
  4d3160:	edd06a16 	flds	s13, [r0, #88]
  4d3164:	ed907a15 	flds	s14, [r0, #84]
  4d3168:	e28d1e11 	add	r1, sp, #272	; 0x110
  4d316c:	e28d7e12 	add	r7, sp, #288	; 0x120
  4d3170:	ee277a87 	fmuls	s14, s15, s14
  4d3174:	ee677aa6 	fmuls	s15, s15, s13
  4d3178:	ed8d7a44 	fsts	s14, [sp, #272]
  4d317c:	edcd7a45 	fsts	s15, [sp, #276]
  4d3180:	ebfd2f7d 	bl	41ef7c <_ZN6b2Body17SetLinearVelocityERK6b2Vec2>
  4d3184:	eafffe04 	b	4d299c <_ZN8Airplane12UpdatePhysicEf+0x1904>
  4d3188:	e1a0c001 	mov	ip, r1
  4d318c:	edd17a0a 	flds	s15, [r1, #40]
  4d3190:	eafffaf4 	b	4d1d68 <_ZN8Airplane12UpdatePhysicEf+0xcd0>
  4d3194:	e320f000 	nop	{0}
  4d3198:	66666666 	.word	0x66666666
  4d319c:	bfe66666 	.word	0xbfe66666
  4d31a0:	44bb8000 	.word	0x44bb8000
  4d31a4:	3f4ccccd 	.word	0x3f4ccccd
  4d31a8:	c3160000 	.word	0xc3160000
  4d31ac:	00000000 	.word	0x00000000

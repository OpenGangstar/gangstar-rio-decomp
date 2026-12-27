/* _ZN4MotoC2Eb
 * Moto::Moto(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31125
 * Address: 0x004f11fc  Size: 0x1b8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 31125
 * Status: analysis listing
 */

004f11fc <_ZN4MotoC2Eb>:
  4f11fc:	e92d4070 	push	{r4, r5, r6, lr}
  4f1200:	ed2d8b02 	vstmdb	sp!, {d8}
  4f1204:	e59f619c 	ldr	r6, [pc, #412]	; 4f13a8 <_ZN4MotoC2Eb+0x1ac>
  4f1208:	ed9f8a65 	flds	s16, [pc, #404]
  4f120c:	e1a04000 	mov	r4, r0
  4f1210:	eb04a2ed 	bl	619dcc <_ZN7VehicleC2Eb>
  4f1214:	e59f2190 	ldr	r2, [pc, #400]	; 4f13ac <_ZN4MotoC2Eb+0x1b0>
  4f1218:	e08f6006 	add	r6, pc, r6
  4f121c:	e59f118c 	ldr	r1, [pc, #396]	; 4f13b0 <_ZN4MotoC2Eb+0x1b4>
  4f1220:	e3a05000 	mov	r5, #0	; 0x0
  4f1224:	e3a03002 	mov	r3, #2	; 0x2
  4f1228:	e5c45834 	strb	r5, [r4, #2100]
  4f122c:	e7962002 	ldr	r2, [r6, r2]
  4f1230:	e08f1001 	add	r1, pc, r1
  4f1234:	e58432dc 	str	r3, [r4, #732]
  4f1238:	e2820f7a 	add	r0, r2, #488	; 0x1e8
  4f123c:	e2822008 	add	r2, r2, #8	; 0x8
  4f1240:	e5840004 	str	r0, [r4, #4]
  4f1244:	ee180a10 	fmrs	r0, s16
  4f1248:	e5842000 	str	r2, [r4]
  4f124c:	e3a0203d 	mov	r2, #61	; 0x3d
  4f1250:	e584081c 	str	r0, [r4, #2076]
  4f1254:	e5840820 	str	r0, [r4, #2080]
  4f1258:	e3a000a0 	mov	r0, #160	; 0xa0
  4f125c:	ebfa6c12 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4f1260:	e2803050 	add	r3, r0, #80	; 0x50
  4f1264:	ed808a03 	fsts	s16, [r0, #12]
  4f1268:	e5805000 	str	r5, [r0]
  4f126c:	ed808a04 	fsts	s16, [r0, #16]
  4f1270:	e5805004 	str	r5, [r0, #4]
  4f1274:	ed808a05 	fsts	s16, [r0, #20]
  4f1278:	e5c05008 	strb	r5, [r0, #8]
  4f127c:	ed808a06 	fsts	s16, [r0, #24]
  4f1280:	ed808a07 	fsts	s16, [r0, #28]
  4f1284:	ed808a08 	fsts	s16, [r0, #32]
  4f1288:	ed808a09 	fsts	s16, [r0, #36]
  4f128c:	ed808a0a 	fsts	s16, [r0, #40]
  4f1290:	ed808a0b 	fsts	s16, [r0, #44]
  4f1294:	ed808a0c 	fsts	s16, [r0, #48]
  4f1298:	e5c05034 	strb	r5, [r0, #52]
  4f129c:	ed808a0e 	fsts	s16, [r0, #56]
  4f12a0:	ed808a0f 	fsts	s16, [r0, #60]
  4f12a4:	ed808a10 	fsts	s16, [r0, #64]
  4f12a8:	e5805044 	str	r5, [r0, #68]
  4f12ac:	ed808a13 	fsts	s16, [r0, #76]
  4f12b0:	e5c05048 	strb	r5, [r0, #72]
  4f12b4:	e5805050 	str	r5, [r0, #80]
  4f12b8:	ed838a03 	fsts	s16, [r3, #12]
  4f12bc:	e5835004 	str	r5, [r3, #4]
  4f12c0:	ed838a04 	fsts	s16, [r3, #16]
  4f12c4:	e5c35008 	strb	r5, [r3, #8]
  4f12c8:	ed838a05 	fsts	s16, [r3, #20]
  4f12cc:	ed838a06 	fsts	s16, [r3, #24]
  4f12d0:	ed838a07 	fsts	s16, [r3, #28]
  4f12d4:	ed838a08 	fsts	s16, [r3, #32]
  4f12d8:	ed838a09 	fsts	s16, [r3, #36]
  4f12dc:	ed838a0a 	fsts	s16, [r3, #40]
  4f12e0:	ed838a0b 	fsts	s16, [r3, #44]
  4f12e4:	ed838a0c 	fsts	s16, [r3, #48]
  4f12e8:	e5c35034 	strb	r5, [r3, #52]
  4f12ec:	ed838a13 	fsts	s16, [r3, #76]
  4f12f0:	ed838a0e 	fsts	s16, [r3, #56]
  4f12f4:	ed838a0f 	fsts	s16, [r3, #60]
  4f12f8:	ed838a10 	fsts	s16, [r3, #64]
  4f12fc:	e5835044 	str	r5, [r3, #68]
  4f1300:	e5c35048 	strb	r5, [r3, #72]
  4f1304:	e59432dc 	ldr	r3, [r4, #732]
  4f1308:	e58402e0 	str	r0, [r4, #736]
  4f130c:	e1530005 	cmp	r3, r5
  4f1310:	da00001d 	ble	4f138c <_ZN4MotoC2Eb+0x190>
  4f1314:	e1a01005 	mov	r1, r5
  4f1318:	e1a02005 	mov	r2, r5
  4f131c:	ea000000 	b	4f1324 <_ZN4MotoC2Eb+0x128>
  4f1320:	e59402e0 	ldr	r0, [r4, #736]
  4f1324:	e0803005 	add	r3, r0, r5
  4f1328:	e7802005 	str	r2, [r0, r5]
  4f132c:	ed838a13 	fsts	s16, [r3, #76]
  4f1330:	ed838a03 	fsts	s16, [r3, #12]
  4f1334:	e5832004 	str	r2, [r3, #4]
  4f1338:	ed838a04 	fsts	s16, [r3, #16]
  4f133c:	e5c32008 	strb	r2, [r3, #8]
  4f1340:	ed838a05 	fsts	s16, [r3, #20]
  4f1344:	ed838a06 	fsts	s16, [r3, #24]
  4f1348:	ed838a07 	fsts	s16, [r3, #28]
  4f134c:	ed838a08 	fsts	s16, [r3, #32]
  4f1350:	ed838a09 	fsts	s16, [r3, #36]
  4f1354:	ed838a0a 	fsts	s16, [r3, #40]
  4f1358:	ed838a0b 	fsts	s16, [r3, #44]
  4f135c:	ed838a0c 	fsts	s16, [r3, #48]
  4f1360:	e5c32034 	strb	r2, [r3, #52]
  4f1364:	ed838a10 	fsts	s16, [r3, #64]
  4f1368:	ed838a0f 	fsts	s16, [r3, #60]
  4f136c:	ed838a0e 	fsts	s16, [r3, #56]
  4f1370:	e5832044 	str	r2, [r3, #68]
  4f1374:	e5c32048 	strb	r2, [r3, #72]
  4f1378:	e2811001 	add	r1, r1, #1	; 0x1
  4f137c:	e59432dc 	ldr	r3, [r4, #732]
  4f1380:	e2855050 	add	r5, r5, #80	; 0x50
  4f1384:	e1530001 	cmp	r3, r1
  4f1388:	caffffe4 	bgt	4f1320 <_ZN4MotoC2Eb+0x124>
  4f138c:	eddf7a04 	flds	s15, [pc, #16]
  4f1390:	e1a00004 	mov	r0, r4
  4f1394:	ee173a90 	fmrs	r3, s15
  4f1398:	e584383c 	str	r3, [r4, #2108]
  4f139c:	ecbd8b02 	vldmia	sp!, {d8}
  4f13a0:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f13a4:	00000000 	.word	0x00000000
  4f13a8:	0099428c 	.word	0x0099428c
  4f13ac:	00003560 	.word	0x00003560
  4f13b0:	00852960 	.word	0x00852960

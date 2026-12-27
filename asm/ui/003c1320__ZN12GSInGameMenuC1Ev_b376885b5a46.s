/* _ZN12GSInGameMenuC1Ev
 * GSInGameMenu::GSInGameMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19873
 * Address: 0x003c1320  Size: 0x198
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19873
 * Status: analysis listing
 */

003c1320 <_ZN12GSInGameMenuC1Ev>:
  3c1320:	eeb67a08 	fconsts	s14, #104
  3c1324:	e59f3174 	ldr	r3, [pc, #372]	; 3c14a0 <_ZN12GSInGameMenuC1Ev+0x180>
  3c1328:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3c132c:	e59f5170 	ldr	r5, [pc, #368]	; 3c14a4 <_ZN12GSInGameMenuC1Ev+0x184>
  3c1330:	e59f1170 	ldr	r1, [pc, #368]	; 3c14a8 <_ZN12GSInGameMenuC1Ev+0x188>
  3c1334:	e3a02000 	mov	r2, #0	; 0x0
  3c1338:	e08f5005 	add	r5, pc, r5
  3c133c:	e5802018 	str	r2, [r0, #24]
  3c1340:	e3e06000 	mvn	r6, #0	; 0x0
  3c1344:	e580201c 	str	r2, [r0, #28]
  3c1348:	e7953003 	ldr	r3, [r5, r3]
  3c134c:	e3e07000 	mvn	r7, #0	; 0x0
  3c1350:	e7951001 	ldr	r1, [r5, r1]
  3c1354:	e1a04000 	mov	r4, r0
  3c1358:	e1c061f0 	strd	r6, [r0, #16]
  3c135c:	e2833008 	add	r3, r3, #8	; 0x8
  3c1360:	e2811008 	add	r1, r1, #8	; 0x8
  3c1364:	e5803000 	str	r3, [r0]
  3c1368:	eef77a00 	fconsts	s15, #112
  3c136c:	e5801008 	str	r1, [r0, #8]
  3c1370:	e5802020 	str	r2, [r0, #32]
  3c1374:	e3a03c02 	mov	r3, #512	; 0x200
  3c1378:	e5802024 	str	r2, [r0, #36]
  3c137c:	e5802028 	str	r2, [r0, #40]
  3c1380:	e5802030 	str	r2, [r0, #48]
  3c1384:	e5802034 	str	r2, [r0, #52]
  3c1388:	e5802038 	str	r2, [r0, #56]
  3c138c:	e580203c 	str	r2, [r0, #60]
  3c1390:	e5802048 	str	r2, [r0, #72]
  3c1394:	e580204c 	str	r2, [r0, #76]
  3c1398:	e5802050 	str	r2, [r0, #80]
  3c139c:	e5802054 	str	r2, [r0, #84]
  3c13a0:	e5802058 	str	r2, [r0, #88]
  3c13a4:	e580205c 	str	r2, [r0, #92]
  3c13a8:	e5802068 	str	r2, [r0, #104]
  3c13ac:	e580206c 	str	r2, [r0, #108]
  3c13b0:	e5802070 	str	r2, [r0, #112]
  3c13b4:	e5802074 	str	r2, [r0, #116]
  3c13b8:	e5c02078 	strb	r2, [r0, #120]
  3c13bc:	e5c02079 	strb	r2, [r0, #121]
  3c13c0:	e5c0207a 	strb	r2, [r0, #122]
  3c13c4:	e5c0207b 	strb	r2, [r0, #123]
  3c13c8:	e5c0207c 	strb	r2, [r0, #124]
  3c13cc:	e5c0207d 	strb	r2, [r0, #125]
  3c13d0:	e5c0207e 	strb	r2, [r0, #126]
  3c13d4:	e5c0207f 	strb	r2, [r0, #127]
  3c13d8:	e5c02080 	strb	r2, [r0, #128]
  3c13dc:	ed807a27 	fsts	s14, [r0, #156]
  3c13e0:	eeb77a08 	fconsts	s14, #120
  3c13e4:	e58030a8 	str	r3, [r0, #168]
  3c13e8:	edc07a26 	fsts	s15, [r0, #152]
  3c13ec:	edc07a25 	fsts	s15, [r0, #148]
  3c13f0:	e5c02081 	strb	r2, [r0, #129]
  3c13f4:	e5802090 	str	r2, [r0, #144]
  3c13f8:	e5c02083 	strb	r2, [r0, #131]
  3c13fc:	e5c02084 	strb	r2, [r0, #132]
  3c1400:	e5c02085 	strb	r2, [r0, #133]
  3c1404:	ed807a28 	fsts	s14, [r0, #160]
  3c1408:	ed9f7a23 	flds	s14, [pc, #140]
  3c140c:	ed807a29 	fsts	s14, [r0, #164]
  3c1410:	ebff25b8 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c1414:	eb0187bd 	bl	423310 <_ZN11CHudManager30replaceWeaponSelectorByDefaultEv>
  3c1418:	ebff3d7b 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c141c:	e5903018 	ldr	r3, [r0, #24]
  3c1420:	e1a06000 	mov	r6, r0
  3c1424:	e3530000 	cmp	r3, #0	; 0x0
  3c1428:	0a000011 	beq	3c1474 <_ZN12GSInGameMenuC1Ev+0x154>
  3c142c:	e5960004 	ldr	r0, [r6, #4]
  3c1430:	e3500000 	cmp	r0, #0	; 0x0
  3c1434:	0a000000 	beq	3c143c <_ZN12GSInGameMenuC1Ev+0x11c>
  3c1438:	eb07f6b2 	bl	5bef08 <_ZN16InGameTextLayout5pauseEv>
  3c143c:	e59f3068 	ldr	r3, [pc, #104]	; 3c14ac <_ZN12GSInGameMenuC1Ev+0x18c>
  3c1440:	e3a02001 	mov	r2, #1	; 0x1
  3c1444:	e3a00000 	mov	r0, #0	; 0x0
  3c1448:	e7953003 	ldr	r3, [r5, r3]
  3c144c:	e5c32000 	strb	r2, [r3]
  3c1450:	eb16e726 	bl	97b0f0 <_ZN7gameswf23clearGlyphTextureCachesEPNS_13PlayerContextE>
  3c1454:	e59f3054 	ldr	r3, [pc, #84]	; 3c14b0 <_ZN12GSInGameMenuC1Ev+0x190>
  3c1458:	e7953003 	ldr	r3, [r5, r3]
  3c145c:	e5d33000 	ldrb	r3, [r3]
  3c1460:	e3530000 	cmp	r3, #0	; 0x0
  3c1464:	0a000000 	beq	3c146c <_ZN12GSInGameMenuC1Ev+0x14c>
  3c1468:	ebffb0c6 	bl	3ad788 <_ZN9GS3DStuff4drawEv>
  3c146c:	e1a00004 	mov	r0, r4
  3c1470:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3c1474:	e59f1038 	ldr	r1, [pc, #56]	; 3c14b4 <_ZN12GSInGameMenuC1Ev+0x194>
  3c1478:	e300246a 	movw	r2, #1130	; 0x46a
  3c147c:	e3a03001 	mov	r3, #1	; 0x1
  3c1480:	e3a00014 	mov	r0, #20	; 0x14
  3c1484:	e08f1001 	add	r1, pc, r1
  3c1488:	ebff2b87 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3c148c:	e1a07000 	mov	r7, r0
  3c1490:	eb080421 	bl	5c251c <_ZN16InGameMenuLayoutC1Ev>
  3c1494:	e5867018 	str	r7, [r6, #24]
  3c1498:	eaffffe3 	b	3c142c <_ZN12GSInGameMenuC1Ev+0x10c>
  3c149c:	368637be 	.word	0x368637be
  3c14a0:	00004394 	.word	0x00004394
  3c14a4:	00ac416c 	.word	0x00ac416c
  3c14a8:	00002e28 	.word	0x00002e28
  3c14ac:	00003ec8 	.word	0x00003ec8
  3c14b0:	0000245c 	.word	0x0000245c
  3c14b4:	0096bebc 	.word	0x0096bebc

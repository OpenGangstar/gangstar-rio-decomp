/* _ZN12GSInGameMenuC2Ev
 * GSInGameMenu::GSInGameMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31545
 * Address: 0x003c1188  Size: 0x198
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31545
 * Status: analysis listing
 */

003c1188 <_ZN12GSInGameMenuC2Ev>:
  3c1188:	eeb67a08 	fconsts	s14, #104
  3c118c:	e59f3174 	ldr	r3, [pc, #372]	; 3c1308 <_ZN12GSInGameMenuC2Ev+0x180>
  3c1190:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3c1194:	e59f5170 	ldr	r5, [pc, #368]	; 3c130c <_ZN12GSInGameMenuC2Ev+0x184>
  3c1198:	e59f1170 	ldr	r1, [pc, #368]	; 3c1310 <_ZN12GSInGameMenuC2Ev+0x188>
  3c119c:	e3a02000 	mov	r2, #0	; 0x0
  3c11a0:	e08f5005 	add	r5, pc, r5
  3c11a4:	e5802018 	str	r2, [r0, #24]
  3c11a8:	e3e06000 	mvn	r6, #0	; 0x0
  3c11ac:	e580201c 	str	r2, [r0, #28]
  3c11b0:	e7953003 	ldr	r3, [r5, r3]
  3c11b4:	e3e07000 	mvn	r7, #0	; 0x0
  3c11b8:	e7951001 	ldr	r1, [r5, r1]
  3c11bc:	e1a04000 	mov	r4, r0
  3c11c0:	e1c061f0 	strd	r6, [r0, #16]
  3c11c4:	e2833008 	add	r3, r3, #8	; 0x8
  3c11c8:	e2811008 	add	r1, r1, #8	; 0x8
  3c11cc:	e5803000 	str	r3, [r0]
  3c11d0:	eef77a00 	fconsts	s15, #112
  3c11d4:	e5801008 	str	r1, [r0, #8]
  3c11d8:	e5802020 	str	r2, [r0, #32]
  3c11dc:	e3a03c02 	mov	r3, #512	; 0x200
  3c11e0:	e5802024 	str	r2, [r0, #36]
  3c11e4:	e5802028 	str	r2, [r0, #40]
  3c11e8:	e5802030 	str	r2, [r0, #48]
  3c11ec:	e5802034 	str	r2, [r0, #52]
  3c11f0:	e5802038 	str	r2, [r0, #56]
  3c11f4:	e580203c 	str	r2, [r0, #60]
  3c11f8:	e5802048 	str	r2, [r0, #72]
  3c11fc:	e580204c 	str	r2, [r0, #76]
  3c1200:	e5802050 	str	r2, [r0, #80]
  3c1204:	e5802054 	str	r2, [r0, #84]
  3c1208:	e5802058 	str	r2, [r0, #88]
  3c120c:	e580205c 	str	r2, [r0, #92]
  3c1210:	e5802068 	str	r2, [r0, #104]
  3c1214:	e580206c 	str	r2, [r0, #108]
  3c1218:	e5802070 	str	r2, [r0, #112]
  3c121c:	e5802074 	str	r2, [r0, #116]
  3c1220:	e5c02078 	strb	r2, [r0, #120]
  3c1224:	e5c02079 	strb	r2, [r0, #121]
  3c1228:	e5c0207a 	strb	r2, [r0, #122]
  3c122c:	e5c0207b 	strb	r2, [r0, #123]
  3c1230:	e5c0207c 	strb	r2, [r0, #124]
  3c1234:	e5c0207d 	strb	r2, [r0, #125]
  3c1238:	e5c0207e 	strb	r2, [r0, #126]
  3c123c:	e5c0207f 	strb	r2, [r0, #127]
  3c1240:	e5c02080 	strb	r2, [r0, #128]
  3c1244:	ed807a27 	fsts	s14, [r0, #156]
  3c1248:	eeb77a08 	fconsts	s14, #120
  3c124c:	e58030a8 	str	r3, [r0, #168]
  3c1250:	edc07a26 	fsts	s15, [r0, #152]
  3c1254:	edc07a25 	fsts	s15, [r0, #148]
  3c1258:	e5c02081 	strb	r2, [r0, #129]
  3c125c:	e5802090 	str	r2, [r0, #144]
  3c1260:	e5c02083 	strb	r2, [r0, #131]
  3c1264:	e5c02084 	strb	r2, [r0, #132]
  3c1268:	e5c02085 	strb	r2, [r0, #133]
  3c126c:	ed807a28 	fsts	s14, [r0, #160]
  3c1270:	ed9f7a23 	flds	s14, [pc, #140]
  3c1274:	ed807a29 	fsts	s14, [r0, #164]
  3c1278:	ebff261e 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c127c:	eb018823 	bl	423310 <_ZN11CHudManager30replaceWeaponSelectorByDefaultEv>
  3c1280:	ebff3de1 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c1284:	e5903018 	ldr	r3, [r0, #24]
  3c1288:	e1a06000 	mov	r6, r0
  3c128c:	e3530000 	cmp	r3, #0	; 0x0
  3c1290:	0a000011 	beq	3c12dc <_ZN12GSInGameMenuC2Ev+0x154>
  3c1294:	e5960004 	ldr	r0, [r6, #4]
  3c1298:	e3500000 	cmp	r0, #0	; 0x0
  3c129c:	0a000000 	beq	3c12a4 <_ZN12GSInGameMenuC2Ev+0x11c>
  3c12a0:	eb07f718 	bl	5bef08 <_ZN16InGameTextLayout5pauseEv>
  3c12a4:	e59f3068 	ldr	r3, [pc, #104]	; 3c1314 <_ZN12GSInGameMenuC2Ev+0x18c>
  3c12a8:	e3a02001 	mov	r2, #1	; 0x1
  3c12ac:	e3a00000 	mov	r0, #0	; 0x0
  3c12b0:	e7953003 	ldr	r3, [r5, r3]
  3c12b4:	e5c32000 	strb	r2, [r3]
  3c12b8:	eb16e78c 	bl	97b0f0 <_ZN7gameswf23clearGlyphTextureCachesEPNS_13PlayerContextE>
  3c12bc:	e59f3054 	ldr	r3, [pc, #84]	; 3c1318 <_ZN12GSInGameMenuC2Ev+0x190>
  3c12c0:	e7953003 	ldr	r3, [r5, r3]
  3c12c4:	e5d33000 	ldrb	r3, [r3]
  3c12c8:	e3530000 	cmp	r3, #0	; 0x0
  3c12cc:	0a000000 	beq	3c12d4 <_ZN12GSInGameMenuC2Ev+0x14c>
  3c12d0:	ebffb12c 	bl	3ad788 <_ZN9GS3DStuff4drawEv>
  3c12d4:	e1a00004 	mov	r0, r4
  3c12d8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3c12dc:	e59f1038 	ldr	r1, [pc, #56]	; 3c131c <_ZN12GSInGameMenuC2Ev+0x194>
  3c12e0:	e300246a 	movw	r2, #1130	; 0x46a
  3c12e4:	e3a03001 	mov	r3, #1	; 0x1
  3c12e8:	e3a00014 	mov	r0, #20	; 0x14
  3c12ec:	e08f1001 	add	r1, pc, r1
  3c12f0:	ebff2bed 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3c12f4:	e1a07000 	mov	r7, r0
  3c12f8:	eb080487 	bl	5c251c <_ZN16InGameMenuLayoutC1Ev>
  3c12fc:	e5867018 	str	r7, [r6, #24]
  3c1300:	eaffffe3 	b	3c1294 <_ZN12GSInGameMenuC2Ev+0x10c>
  3c1304:	368637be 	.word	0x368637be
  3c1308:	00004394 	.word	0x00004394
  3c130c:	00ac4304 	.word	0x00ac4304
  3c1310:	00002e28 	.word	0x00002e28
  3c1314:	00003ec8 	.word	0x00003ec8
  3c1318:	0000245c 	.word	0x0000245c
  3c131c:	0096c054 	.word	0x0096c054

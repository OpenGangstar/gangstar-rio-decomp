/* _ZN13ScriptManager20rewindRunningScriptsEi
 * ScriptManager::rewindRunningScripts(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21229
 * Address: 0x005571f8  Size: 0x34c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 21229
 * Status: analysis listing
 */

005571f8 <_ZN13ScriptManager20rewindRunningScriptsEi>:
  5571f8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5571fc:	e24dd00c 	sub	sp, sp, #12	; 0xc
  557200:	e1a0b001 	mov	fp, r1
  557204:	e1a05000 	mov	r5, r0
  557208:	ebfc2723 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  55720c:	e59f8318 	ldr	r8, [pc, #792]	; 55752c <_ZN13ScriptManager20rewindRunningScriptsEi+0x334>
  557210:	e08f8008 	add	r8, pc, r8
  557214:	e5900004 	ldr	r0, [r0, #4]
  557218:	eb01d445 	bl	5cc334 <_ZN7Mission4idleEv>
  55721c:	e59f230c 	ldr	r2, [pc, #780]	; 557530 <_ZN13ScriptManager20rewindRunningScriptsEi+0x338>
  557220:	e30f3c19 	movw	r3, #64537	; 0xfc19
  557224:	e34f3fff 	movt	r3, #65535	; 0xffff
  557228:	e7981002 	ldr	r1, [r8, r2]
  55722c:	e59f2300 	ldr	r2, [pc, #768]	; 557534 <_ZN13ScriptManager20rewindRunningScriptsEi+0x33c>
  557230:	e5813000 	str	r3, [r1]
  557234:	e7982002 	ldr	r2, [r8, r2]
  557238:	e5823000 	str	r3, [r2]
  55723c:	e59504ac 	ldr	r0, [r5, #1196]
  557240:	e3500000 	cmp	r0, #0	; 0x0
  557244:	0a000016 	beq	5572a4 <_ZN13ScriptManager20rewindRunningScriptsEi+0xac>
  557248:	e3e01000 	mvn	r1, #0	; 0x0
  55724c:	ebf9d0eb 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  557250:	e59504ac 	ldr	r0, [r5, #1196]
  557254:	e3a01000 	mov	r1, #0	; 0x0
  557258:	e3a02001 	mov	r2, #1	; 0x1
  55725c:	ebfb24a9 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  557260:	ebf8e5e9 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  557264:	e59574ac 	ldr	r7, [r5, #1196]
  557268:	e1a06000 	mov	r6, r0
  55726c:	e5b6a0fc 	ldr	sl, [r6, #252]!
  557270:	e15a0006 	cmp	sl, r6
  557274:	0a000006 	beq	557294 <_ZN13ScriptManager20rewindRunningScriptsEi+0x9c>
  557278:	e59a3008 	ldr	r3, [sl, #8]
  55727c:	e59a4000 	ldr	r4, [sl]
  557280:	e1570003 	cmp	r7, r3
  557284:	0a000058 	beq	5573ec <_ZN13ScriptManager20rewindRunningScriptsEi+0x1f4>
  557288:	e1560004 	cmp	r6, r4
  55728c:	e1a0a004 	mov	sl, r4
  557290:	1afffff8 	bne	557278 <_ZN13ScriptManager20rewindRunningScriptsEi+0x80>
  557294:	e3a03000 	mov	r3, #0	; 0x0
  557298:	e1a00005 	mov	r0, r5
  55729c:	e58534ac 	str	r3, [r5, #1196]
  5572a0:	ebffff91 	bl	5570ec <_ZN13ScriptManager13resumeScriptsEv>
  5572a4:	e59f328c 	ldr	r3, [pc, #652]	; 557538 <_ZN13ScriptManager20rewindRunningScriptsEi+0x340>
  5572a8:	e7983003 	ldr	r3, [r8, r3]
  5572ac:	e5d32011 	ldrb	r2, [r3, #17]
  5572b0:	e3520000 	cmp	r2, #0	; 0x0
  5572b4:	1a000052 	bne	557404 <_ZN13ScriptManager20rewindRunningScriptsEi+0x20c>
  5572b8:	e59f927c 	ldr	r9, [pc, #636]	; 55753c <_ZN13ScriptManager20rewindRunningScriptsEi+0x344>
  5572bc:	e5952470 	ldr	r2, [r5, #1136]
  5572c0:	e7983009 	ldr	r3, [r8, r9]
  5572c4:	e3520000 	cmp	r2, #0	; 0x0
  5572c8:	e5933000 	ldr	r3, [r3]
  5572cc:	e5937c14 	ldr	r7, [r3, #3092]
  5572d0:	da00001f 	ble	557354 <_ZN13ScriptManager20rewindRunningScriptsEi+0x15c>
  5572d4:	e3a04000 	mov	r4, #0	; 0x0
  5572d8:	ea000002 	b	5572e8 <_ZN13ScriptManager20rewindRunningScriptsEi+0xf0>
  5572dc:	e2844001 	add	r4, r4, #1	; 0x1
  5572e0:	e1540002 	cmp	r4, r2
  5572e4:	aa000018 	bge	55734c <_ZN13ScriptManager20rewindRunningScriptsEi+0x154>
  5572e8:	e5953458 	ldr	r3, [r5, #1112]
  5572ec:	e1a06104 	lsl	r6, r4, #2
  5572f0:	e7930104 	ldr	r0, [r3, r4, lsl #2]
  5572f4:	e5903024 	ldr	r3, [r0, #36]
  5572f8:	e1530007 	cmp	r3, r7
  5572fc:	1afffff6 	bne	5572dc <_ZN13ScriptManager20rewindRunningScriptsEi+0xe4>
  557300:	e590a01c 	ldr	sl, [r0, #28]
  557304:	e35a0002 	cmp	sl, #2	; 0x2
  557308:	0a000026 	beq	5573a8 <_ZN13ScriptManager20rewindRunningScriptsEi+0x1b0>
  55730c:	e35a0003 	cmp	sl, #3	; 0x3
  557310:	0a000001 	beq	55731c <_ZN13ScriptManager20rewindRunningScriptsEi+0x124>
  557314:	e35a0001 	cmp	sl, #1	; 0x1
  557318:	1affffef 	bne	5572dc <_ZN13ScriptManager20rewindRunningScriptsEi+0xe4>
  55731c:	e1a0100b 	mov	r1, fp
  557320:	e3a02000 	mov	r2, #0	; 0x0
  557324:	ebfcaf6d 	bl	4830e0 <_ZN6Script6rewindEib>
  557328:	e5953458 	ldr	r3, [r5, #1112]
  55732c:	e3a01002 	mov	r1, #2	; 0x2
  557330:	e3e02000 	mvn	r2, #0	; 0x0
  557334:	e7930006 	ldr	r0, [r3, r6]
  557338:	ebfcb06c 	bl	4834f0 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  55733c:	e5952470 	ldr	r2, [r5, #1136]
  557340:	e2844001 	add	r4, r4, #1	; 0x1
  557344:	e1540002 	cmp	r4, r2
  557348:	baffffe6 	blt	5572e8 <_ZN13ScriptManager20rewindRunningScriptsEi+0xf0>
  55734c:	e7983009 	ldr	r3, [r8, r9]
  557350:	e5933000 	ldr	r3, [r3]
  557354:	e5932884 	ldr	r2, [r3, #2180]
  557358:	e3520000 	cmp	r2, #0	; 0x0
  55735c:	0a000007 	beq	557380 <_ZN13ScriptManager20rewindRunningScriptsEi+0x188>
  557360:	e30028b8 	movw	r2, #2232	; 0x8b8
  557364:	e3a00c01 	mov	r0, #256	; 0x100
  557368:	e3a01000 	mov	r1, #0	; 0x0
  55736c:	e18360d2 	ldrd	r6, [r3, r2]
  557370:	e0064000 	and	r4, r6, r0
  557374:	e0075001 	and	r5, r7, r1
  557378:	e3540c01 	cmp	r4, #256	; 0x100
  55737c:	0a000025 	beq	557418 <_ZN13ScriptManager20rewindRunningScriptsEi+0x220>
  557380:	ebfea887 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  557384:	e798c009 	ldr	ip, [r8, r9]
  557388:	e3a02000 	mov	r2, #0	; 0x0
  55738c:	e3a03000 	mov	r3, #0	; 0x0
  557390:	e1a01002 	mov	r1, r2
  557394:	e58d2000 	str	r2, [sp]
  557398:	e59c2000 	ldr	r2, [ip]
  55739c:	ebfeabc7 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  5573a0:	e28dd00c 	add	sp, sp, #12	; 0xc
  5573a4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5573a8:	e1a0100b 	mov	r1, fp
  5573ac:	e3a02000 	mov	r2, #0	; 0x0
  5573b0:	ebfcaf4a 	bl	4830e0 <_ZN6Script6rewindEib>
  5573b4:	e5953458 	ldr	r3, [r5, #1112]
  5573b8:	e3a01000 	mov	r1, #0	; 0x0
  5573bc:	e3e02000 	mvn	r2, #0	; 0x0
  5573c0:	e7933006 	ldr	r3, [r3, r6]
  5573c4:	e1a00003 	mov	r0, r3
  5573c8:	e593c020 	ldr	ip, [r3, #32]
  5573cc:	e15c0001 	cmp	ip, r1
  5573d0:	1affffd8 	bne	557338 <_ZN13ScriptManager20rewindRunningScriptsEi+0x140>
  5573d4:	e3e02000 	mvn	r2, #0	; 0x0
  5573d8:	e1a00003 	mov	r0, r3
  5573dc:	e1a0100a 	mov	r1, sl
  5573e0:	ebfcb042 	bl	4834f0 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  5573e4:	e5952470 	ldr	r2, [r5, #1136]
  5573e8:	eaffffbb 	b	5572dc <_ZN13ScriptManager20rewindRunningScriptsEi+0xe4>
  5573ec:	e1a0000a 	mov	r0, sl
  5573f0:	eb1b9010 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  5573f4:	e1a0000a 	mov	r0, sl
  5573f8:	e3a01000 	mov	r1, #0	; 0x0
  5573fc:	ebf8d3df 	bl	38c380 <_Z10CustomFreePvi>
  557400:	eaffffa0 	b	557288 <_ZN13ScriptManager20rewindRunningScriptsEi+0x90>
  557404:	e3a02000 	mov	r2, #0	; 0x0
  557408:	e1a00005 	mov	r0, r5
  55740c:	e5c32011 	strb	r2, [r3, #17]
  557410:	ebffff35 	bl	5570ec <_ZN13ScriptManager13resumeScriptsEv>
  557414:	eaffffa7 	b	5572b8 <_ZN13ScriptManager20rewindRunningScriptsEi+0xc0>
  557418:	e3550000 	cmp	r5, #0	; 0x0
  55741c:	1affffd7 	bne	557380 <_ZN13ScriptManager20rewindRunningScriptsEi+0x188>
  557420:	e1a00003 	mov	r0, r3
  557424:	e5933000 	ldr	r3, [r3]
  557428:	e1a0e00f 	mov	lr, pc
  55742c:	e593f140 	ldr	pc, [r3, #320]
  557430:	e59f3108 	ldr	r3, [pc, #264]	; 557540 <_ZN13ScriptManager20rewindRunningScriptsEi+0x348>
  557434:	e7983003 	ldr	r3, [r8, r3]
  557438:	e5933010 	ldr	r3, [r3, #16]
  55743c:	e5902050 	ldr	r2, [r0, #80]
  557440:	e1a01302 	lsl	r1, r2, #6
  557444:	e0412182 	sub	r2, r1, r2, lsl #3
  557448:	e0833002 	add	r3, r3, r2
  55744c:	e5933010 	ldr	r3, [r3, #16]
  557450:	e3530007 	cmp	r3, #7	; 0x7
  557454:	0a000025 	beq	5574f0 <_ZN13ScriptManager20rewindRunningScriptsEi+0x2f8>
  557458:	e7987009 	ldr	r7, [r8, r9]
  55745c:	e5973000 	ldr	r3, [r7]
  557460:	e1a00003 	mov	r0, r3
  557464:	e5933000 	ldr	r3, [r3]
  557468:	e1a0e00f 	mov	lr, pc
  55746c:	e593f140 	ldr	pc, [r3, #320]
  557470:	e5900050 	ldr	r0, [r0, #80]
  557474:	eb020d62 	bl	5daa04 <_ZN17GameObjectManager9isJetpackEi>
  557478:	e2506000 	subs	r6, r0, #0	; 0x0
  55747c:	0a00000d 	beq	5574b8 <_ZN13ScriptManager20rewindRunningScriptsEi+0x2c0>
  557480:	ebfea847 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  557484:	e5973000 	ldr	r3, [r7]
  557488:	e1a06000 	mov	r6, r0
  55748c:	e1a00003 	mov	r0, r3
  557490:	e5933000 	ldr	r3, [r3]
  557494:	e1a0e00f 	mov	lr, pc
  557498:	e593f140 	ldr	pc, [r3, #320]
  55749c:	e3a01007 	mov	r1, #7	; 0x7
  5574a0:	e3a03000 	mov	r3, #0	; 0x0
  5574a4:	e58d5000 	str	r5, [sp]
  5574a8:	e1a02000 	mov	r2, r0
  5574ac:	e1a00006 	mov	r0, r6
  5574b0:	ebfeab82 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  5574b4:	eaffffb9 	b	5573a0 <_ZN13ScriptManager20rewindRunningScriptsEi+0x1a8>
  5574b8:	ebfea839 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5574bc:	e5973000 	ldr	r3, [r7]
  5574c0:	e1a04000 	mov	r4, r0
  5574c4:	e1a00003 	mov	r0, r3
  5574c8:	e5933000 	ldr	r3, [r3]
  5574cc:	e1a0e00f 	mov	lr, pc
  5574d0:	e593f140 	ldr	pc, [r3, #320]
  5574d4:	e3a01001 	mov	r1, #1	; 0x1
  5574d8:	e3a03000 	mov	r3, #0	; 0x0
  5574dc:	e58d6000 	str	r6, [sp]
  5574e0:	e1a02000 	mov	r2, r0
  5574e4:	e1a00004 	mov	r0, r4
  5574e8:	ebfeab74 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  5574ec:	eaffffab 	b	5573a0 <_ZN13ScriptManager20rewindRunningScriptsEi+0x1a8>
  5574f0:	ebfea82b 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5574f4:	e7983009 	ldr	r3, [r8, r9]
  5574f8:	e5933000 	ldr	r3, [r3]
  5574fc:	e1a06000 	mov	r6, r0
  557500:	e1a00003 	mov	r0, r3
  557504:	e5933000 	ldr	r3, [r3]
  557508:	e1a0e00f 	mov	lr, pc
  55750c:	e593f140 	ldr	pc, [r3, #320]
  557510:	e3a01002 	mov	r1, #2	; 0x2
  557514:	e3a03000 	mov	r3, #0	; 0x0
  557518:	e58d5000 	str	r5, [sp]
  55751c:	e1a02000 	mov	r2, r0
  557520:	e1a00006 	mov	r0, r6
  557524:	ebfeab65 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  557528:	eaffff9c 	b	5573a0 <_ZN13ScriptManager20rewindRunningScriptsEi+0x1a8>
  55752c:	0092e294 	.word	0x0092e294
  557530:	00000db4 	.word	0x00000db4
  557534:	000015a4 	.word	0x000015a4
  557538:	000038a8 	.word	0x000038a8
  55753c:	00003748 	.word	0x00003748
  557540:	00003600 	.word	0x00003600

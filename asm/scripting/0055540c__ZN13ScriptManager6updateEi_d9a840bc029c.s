/* _ZN13ScriptManager6updateEi
 * ScriptManager::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8146
 * Address: 0x0055540c  Size: 0x1180
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 8146
 * Status: analysis listing
 */

0055540c <_ZN13ScriptManager6updateEi>:
  55540c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  555410:	e5d03020 	ldrb	r3, [r0, #32]
  555414:	e59f5900 	ldr	r5, [pc, #2304]	; 555d1c <_ZN13ScriptManager6updateEi+0x910>
  555418:	e24dd054 	sub	sp, sp, #84	; 0x54
  55541c:	e3530000 	cmp	r3, #0	; 0x0
  555420:	e1a04000 	mov	r4, r0
  555424:	e08f5005 	add	r5, pc, r5
  555428:	e1a07001 	mov	r7, r1
  55542c:	1a0000e4 	bne	5557c4 <_ZN13ScriptManager6updateEi+0x3b8>
  555430:	e5d0653c 	ldrb	r6, [r0, #1340]
  555434:	e5908548 	ldr	r8, [r0, #1352]
  555438:	e3560000 	cmp	r6, #0	; 0x0
  55543c:	1a0000f6 	bne	55581c <_ZN13ScriptManager6updateEi+0x410>
  555440:	e59084ac 	ldr	r8, [r0, #1196]
  555444:	e3580000 	cmp	r8, #0	; 0x0
  555448:	0a00000c 	beq	555480 <_ZN13ScriptManager6updateEi+0x74>
  55544c:	e5903014 	ldr	r3, [r0, #20]
  555450:	e3530000 	cmp	r3, #0	; 0x0
  555454:	0a0000dc 	beq	5557cc <_ZN13ScriptManager6updateEi+0x3c0>
  555458:	e5d33029 	ldrb	r3, [r3, #41]
  55545c:	e3530000 	cmp	r3, #0	; 0x0
  555460:	0a0000d9 	beq	5557cc <_ZN13ScriptManager6updateEi+0x3c0>
  555464:	ebf8eded 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  555468:	e59414ac 	ldr	r1, [r4, #1196]
  55546c:	eb000abf 	bl	557f70 <_ZN13ScriptManager17returnedToVehicleER7Vehicle>
  555470:	ebf8edea 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  555474:	eb00071c 	bl	5570ec <_ZN13ScriptManager13resumeScriptsEv>
  555478:	e5943014 	ldr	r3, [r4, #20]
  55547c:	e5c36029 	strb	r6, [r3, #41]
  555480:	e5d43577 	ldrb	r3, [r4, #1399]
  555484:	e3530000 	cmp	r3, #0	; 0x0
  555488:	0a000027 	beq	55552c <_ZN13ScriptManager6updateEi+0x120>
  55548c:	e5940014 	ldr	r0, [r4, #20]
  555490:	e3500000 	cmp	r0, #0	; 0x0
  555494:	0a000002 	beq	5554a4 <_ZN13ScriptManager6updateEi+0x98>
  555498:	e3a01000 	mov	r1, #0	; 0x0
  55549c:	e3e02000 	mvn	r2, #0	; 0x0
  5554a0:	ebfcb812 	bl	4834f0 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  5554a4:	ebfc2e7c 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5554a8:	ebfc31e1 	bl	461c34 <_ZN12StoryManager20startMissionSkippingEv>
  5554ac:	ebfc2e7a 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5554b0:	ebfc3215 	bl	461d0c <_ZN12StoryManager19clearFailConditionsEv>
  5554b4:	ebfc2e78 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5554b8:	ebfc31e5 	bl	461c54 <_ZN12StoryManager15setInvulnerableEv>
  5554bc:	ebfc2e76 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5554c0:	ebfc31f4 	bl	461c98 <_ZN12StoryManager13setArrestableEv>
  5554c4:	e59f3898 	ldr	r3, [pc, #2200]	; 555d64 <_ZN13ScriptManager6updateEi+0x958>
  5554c8:	e7953003 	ldr	r3, [r5, r3]
  5554cc:	e5930000 	ldr	r0, [r3]
  5554d0:	e5903884 	ldr	r3, [r0, #2180]
  5554d4:	e3530000 	cmp	r3, #0	; 0x0
  5554d8:	0a000007 	beq	5554fc <_ZN13ScriptManager6updateEi+0xf0>
  5554dc:	e30038b8 	movw	r3, #2232	; 0x8b8
  5554e0:	e3a08c01 	mov	r8, #256	; 0x100
  5554e4:	e3a09000 	mov	r9, #0	; 0x0
  5554e8:	e180a0d3 	ldrd	sl, [r0, r3]
  5554ec:	e00a2008 	and	r2, sl, r8
  5554f0:	e00b3009 	and	r3, fp, r9
  5554f4:	e3520c01 	cmp	r2, #256	; 0x100
  5554f8:	0a00024a 	beq	555e28 <_ZN13ScriptManager6updateEi+0xa1c>
  5554fc:	ebf8edc7 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  555500:	e59f1818 	ldr	r1, [pc, #2072]	; 555d20 <_ZN13ScriptManager6updateEi+0x914>
  555504:	e3a02000 	mov	r2, #0	; 0x0
  555508:	e08f1001 	add	r1, pc, r1
  55550c:	eb000488 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  555510:	e1a06000 	mov	r6, r0
  555514:	ebfcb85c 	bl	48368c <_ZN6Script3runEv>
  555518:	e1a00006 	mov	r0, r6
  55551c:	e3a01000 	mov	r1, #0	; 0x0
  555520:	ebfcb743 	bl	483234 <_ZN6Script6updateEi>
  555524:	e3a03000 	mov	r3, #0	; 0x0
  555528:	e5c43577 	strb	r3, [r4, #1399]
  55552c:	e5d434b0 	ldrb	r3, [r4, #1200]
  555530:	e3570046 	cmp	r7, #70	; 0x46
  555534:	a3a07046 	movge	r7, #70	; 0x46
  555538:	e3530000 	cmp	r3, #0	; 0x0
  55553c:	1a000004 	bne	555554 <_ZN13ScriptManager6updateEi+0x148>
  555540:	e59f67dc 	ldr	r6, [pc, #2012]	; 555d24 <_ZN13ScriptManager6updateEi+0x918>
  555544:	e7958006 	ldr	r8, [r5, r6]
  555548:	e5d83011 	ldrb	r3, [r8, #17]
  55554c:	e3530000 	cmp	r3, #0	; 0x0
  555550:	1a00010d 	bne	55598c <_ZN13ScriptManager6updateEi+0x580>
  555554:	e1a00004 	mov	r0, r4
  555558:	eb0004eb 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  55555c:	e3500000 	cmp	r0, #0	; 0x0
  555560:	0a00000f 	beq	5555a4 <_ZN13ScriptManager6updateEi+0x198>
  555564:	e59f37bc 	ldr	r3, [pc, #1980]	; 555d28 <_ZN13ScriptManager6updateEi+0x91c>
  555568:	e7953003 	ldr	r3, [r5, r3]
  55556c:	e5d33000 	ldrb	r3, [r3]
  555570:	e3530000 	cmp	r3, #0	; 0x0
  555574:	1a00000a 	bne	5555a4 <_ZN13ScriptManager6updateEi+0x198>
  555578:	ebf8ed23 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  55557c:	e5903008 	ldr	r3, [r0, #8]
  555580:	e3530000 	cmp	r3, #0	; 0x0
  555584:	0a000006 	beq	5555a4 <_ZN13ScriptManager6updateEi+0x198>
  555588:	ebf8ed1f 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  55558c:	e1a01007 	mov	r1, r7
  555590:	e5903008 	ldr	r3, [r0, #8]
  555594:	e1a00003 	mov	r0, r3
  555598:	e5933000 	ldr	r3, [r3]
  55559c:	e1a0e00f 	mov	lr, pc
  5555a0:	e593f008 	ldr	pc, [r3, #8]
  5555a4:	e5943720 	ldr	r3, [r4, #1824]
  5555a8:	e3730001 	cmn	r3, #1	; 0x1
  5555ac:	0a0001a6 	beq	555c4c <_ZN13ScriptManager6updateEi+0x840>
  5555b0:	e0843103 	add	r3, r4, r3, lsl #2
  5555b4:	e5942824 	ldr	r2, [r4, #2084]
  5555b8:	e59335ac 	ldr	r3, [r3, #1452]
  5555bc:	e1520003 	cmp	r2, r3
  5555c0:	0a00000e 	beq	555600 <_ZN13ScriptManager6updateEi+0x1f4>
  5555c4:	e2846e72 	add	r6, r4, #1824	; 0x720
  5555c8:	e1a02003 	mov	r2, r3
  5555cc:	e2866004 	add	r6, r6, #4	; 0x4
  5555d0:	e5843824 	str	r3, [r4, #2084]
  5555d4:	e594171c 	ldr	r1, [r4, #1820]
  5555d8:	e1a00006 	mov	r0, r6
  5555dc:	ebf86f0a 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  5555e0:	ebf8ed09 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5555e4:	e5903004 	ldr	r3, [r0, #4]
  5555e8:	e3530000 	cmp	r3, #0	; 0x0
  5555ec:	0a000003 	beq	555600 <_ZN13ScriptManager6updateEi+0x1f4>
  5555f0:	ebf8ed05 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5555f4:	e1a01006 	mov	r1, r6
  5555f8:	e5900004 	ldr	r0, [r0, #4]
  5555fc:	eb01a0e5 	bl	5bd998 <_ZN16InGameTextLayout15setRacePositionEPKc>
  555600:	e594600c 	ldr	r6, [r4, #12]
  555604:	e3560001 	cmp	r6, #1	; 0x1
  555608:	0a0001ea 	beq	555db8 <_ZN13ScriptManager6updateEi+0x9ac>
  55560c:	e3560003 	cmp	r6, #3	; 0x3
  555610:	0a000214 	beq	555e68 <_ZN13ScriptManager6updateEi+0xa5c>
  555614:	e3560004 	cmp	r6, #4	; 0x4
  555618:	0a0002fe 	beq	556218 <_ZN13ScriptManager6updateEi+0xe0c>
  55561c:	e3560006 	cmp	r6, #6	; 0x6
  555620:	0a000300 	beq	556228 <_ZN13ScriptManager6updateEi+0xe1c>
  555624:	ebf8d533 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  555628:	e59f86fc 	ldr	r8, [pc, #1788]	; 555d2c <_ZN13ScriptManager6updateEi+0x920>
  55562c:	ebfc2e1a 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  555630:	e7953008 	ldr	r3, [r5, r8]
  555634:	e5933000 	ldr	r3, [r3]
  555638:	e3530000 	cmp	r3, #0	; 0x0
  55563c:	e5906004 	ldr	r6, [r0, #4]
  555640:	1a000004 	bne	555658 <_ZN13ScriptManager6updateEi+0x24c>
  555644:	e59f26e4 	ldr	r2, [pc, #1764]	; 555d30 <_ZN13ScriptManager6updateEi+0x924>
  555648:	e7952002 	ldr	r2, [r5, r2]
  55564c:	e5d22000 	ldrb	r2, [r2]
  555650:	e3520000 	cmp	r2, #0	; 0x0
  555654:	0a000087 	beq	555878 <_ZN13ScriptManager6updateEi+0x46c>
  555658:	e59f26d4 	ldr	r2, [pc, #1748]	; 555d34 <_ZN13ScriptManager6updateEi+0x928>
  55565c:	e7952002 	ldr	r2, [r5, r2]
  555660:	e5921000 	ldr	r1, [r2]
  555664:	e3510000 	cmp	r1, #0	; 0x0
  555668:	ba000190 	blt	555cb0 <_ZN13ScriptManager6updateEi+0x8a4>
  55566c:	e59f36c4 	ldr	r3, [pc, #1732]	; 555d38 <_ZN13ScriptManager6updateEi+0x92c>
  555670:	e7959003 	ldr	r9, [r5, r3]
  555674:	e599a000 	ldr	sl, [r9]
  555678:	e35a0000 	cmp	sl, #0	; 0x0
  55567c:	0a000300 	beq	556284 <_ZN13ScriptManager6updateEi+0xe78>
  555680:	e59a301c 	ldr	r3, [sl, #28]
  555684:	e3530002 	cmp	r3, #2	; 0x2
  555688:	0a0000e5 	beq	555a24 <_ZN13ScriptManager6updateEi+0x618>
  55568c:	e3e03000 	mvn	r3, #0	; 0x0
  555690:	e5823000 	str	r3, [r2]
  555694:	e3a03000 	mov	r3, #0	; 0x0
  555698:	e5893000 	str	r3, [r9]
  55569c:	ebf8ee0e 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5556a0:	e59f1694 	ldr	r1, [pc, #1684]	; 555d3c <_ZN13ScriptManager6updateEi+0x930>
  5556a4:	e3a03001 	mov	r3, #1	; 0x1
  5556a8:	e3a0205f 	mov	r2, #95	; 0x5f
  5556ac:	e08f1001 	add	r1, pc, r1
  5556b0:	e1a0a000 	mov	sl, r0
  5556b4:	e3a00018 	mov	r0, #24	; 0x18
  5556b8:	ebf8dafb 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5556bc:	e1a09000 	mov	r9, r0
  5556c0:	ebf9ab2b 	bl	3c0374 <_ZN9GSFailureC1Ev>
  5556c4:	e1a0000a 	mov	r0, sl
  5556c8:	e1a01009 	mov	r1, r9
  5556cc:	ebf942cc 	bl	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  5556d0:	e7953008 	ldr	r3, [r5, r8]
  5556d4:	e5933000 	ldr	r3, [r3]
  5556d8:	e3530000 	cmp	r3, #0	; 0x0
  5556dc:	0a000124 	beq	555b74 <_ZN13ScriptManager6updateEi+0x768>
  5556e0:	e5943028 	ldr	r3, [r4, #40]
  5556e4:	e3530000 	cmp	r3, #0	; 0x0
  5556e8:	da000004 	ble	555700 <_ZN13ScriptManager6updateEi+0x2f4>
  5556ec:	e0673003 	rsb	r3, r7, r3
  5556f0:	e5843028 	str	r3, [r4, #40]
  5556f4:	e3530000 	cmp	r3, #0	; 0x0
  5556f8:	b3a03000 	movlt	r3, #0	; 0x0
  5556fc:	b5843028 	strlt	r3, [r4, #40]
  555700:	e59f8638 	ldr	r8, [pc, #1592]	; 555d40 <_ZN13ScriptManager6updateEi+0x934>
  555704:	e795a008 	ldr	sl, [r5, r8]
  555708:	e1a0000a 	mov	r0, sl
  55570c:	ebfc2a09 	bl	45ff38 <_ZN18AchievementManager27hasNewCompletedAchievementsEv>
  555710:	e3500000 	cmp	r0, #0	; 0x0
  555714:	1a00012b 	bne	555bc8 <_ZN13ScriptManager6updateEi+0x7bc>
  555718:	e594302c 	ldr	r3, [r4, #44]
  55571c:	e3530000 	cmp	r3, #0	; 0x0
  555720:	da000004 	ble	555738 <_ZN13ScriptManager6updateEi+0x32c>
  555724:	e0677003 	rsb	r7, r7, r3
  555728:	e584702c 	str	r7, [r4, #44]
  55572c:	e3570000 	cmp	r7, #0	; 0x0
  555730:	b3a03000 	movlt	r3, #0	; 0x0
  555734:	b584302c 	strlt	r3, [r4, #44]
  555738:	e7950008 	ldr	r0, [r5, r8]
  55573c:	ebfc29fd 	bl	45ff38 <_ZN18AchievementManager27hasNewCompletedAchievementsEv>
  555740:	e3500000 	cmp	r0, #0	; 0x0
  555744:	1a000002 	bne	555754 <_ZN13ScriptManager6updateEi+0x348>
  555748:	e5943028 	ldr	r3, [r4, #40]
  55574c:	e3530000 	cmp	r3, #0	; 0x0
  555750:	0a00018c 	beq	555d88 <_ZN13ScriptManager6updateEi+0x97c>
  555754:	ebfc2dd0 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  555758:	e5903000 	ldr	r3, [r0]
  55575c:	e3130001 	tst	r3, #1	; 0x1
  555760:	1a0000b5 	bne	555a3c <_ZN13ScriptManager6updateEi+0x630>
  555764:	e5943540 	ldr	r3, [r4, #1344]
  555768:	e3530000 	cmp	r3, #0	; 0x0
  55576c:	0a00000b 	beq	5557a0 <_ZN13ScriptManager6updateEi+0x394>
  555770:	e5d43576 	ldrb	r3, [r4, #1398]
  555774:	e3530000 	cmp	r3, #0	; 0x0
  555778:	0a000002 	beq	555788 <_ZN13ScriptManager6updateEi+0x37c>
  55577c:	e5d43021 	ldrb	r3, [r4, #33]
  555780:	e3530000 	cmp	r3, #0	; 0x0
  555784:	0a000160 	beq	555d0c <_ZN13ScriptManager6updateEi+0x900>
  555788:	e1a00004 	mov	r0, r4
  55578c:	eb00159a 	bl	55adfc <_ZN13ScriptManager15updateCinematicEv>
  555790:	e5d43576 	ldrb	r3, [r4, #1398]
  555794:	e3530000 	cmp	r3, #0	; 0x0
  555798:	13a03000 	movne	r3, #0	; 0x0
  55579c:	15c43021 	strbne	r3, [r4, #33]
  5557a0:	e1a00004 	mov	r0, r4
  5557a4:	e3a01001 	mov	r1, #1	; 0x1
  5557a8:	eb000949 	bl	557cd4 <_ZN13ScriptManager16setCanSkipDialogEb>
  5557ac:	e5963014 	ldr	r3, [r6, #20]
  5557b0:	e3730001 	cmn	r3, #1	; 0x1
  5557b4:	1a000002 	bne	5557c4 <_ZN13ScriptManager6updateEi+0x3b8>
  5557b8:	ebf8ef8a 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  5557bc:	e3500000 	cmp	r0, #0	; 0x0
  5557c0:	1a000210 	bne	556008 <_ZN13ScriptManager6updateEi+0xbfc>
  5557c4:	e28dd054 	add	sp, sp, #84	; 0x54
  5557c8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5557cc:	e59fa590 	ldr	sl, [pc, #1424]	; 555d64 <_ZN13ScriptManager6updateEi+0x958>
  5557d0:	e795600a 	ldr	r6, [r5, sl]
  5557d4:	e5963000 	ldr	r3, [r6]
  5557d8:	e1a00003 	mov	r0, r3
  5557dc:	e5933000 	ldr	r3, [r3]
  5557e0:	e1a0e00f 	mov	lr, pc
  5557e4:	e593f140 	ldr	pc, [r3, #320]
  5557e8:	e1580000 	cmp	r8, r0
  5557ec:	0a0001c5 	beq	555f08 <_ZN13ScriptManager6updateEi+0xafc>
  5557f0:	e5d434b0 	ldrb	r3, [r4, #1200]
  5557f4:	e3530000 	cmp	r3, #0	; 0x0
  5557f8:	1affff20 	bne	555480 <_ZN13ScriptManager6updateEi+0x74>
  5557fc:	e3a03001 	mov	r3, #1	; 0x1
  555800:	e5c434b0 	strb	r3, [r4, #1200]
  555804:	ebf8ed05 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  555808:	e59414ac 	ldr	r1, [r4, #1196]
  55580c:	eb00093a 	bl	557cfc <_ZN13ScriptManager15returnToVehicleER7Vehicle>
  555810:	ebf8ed02 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  555814:	eb000620 	bl	55709c <_ZN13ScriptManager14suspendScriptsEv>
  555818:	eaffff18 	b	555480 <_ZN13ScriptManager6updateEi+0x74>
  55581c:	ebf9499c 	bl	3a7e94 <_ZN9GS3DStuff18IsAllStreamingDoneEv>
  555820:	e2203001 	eor	r3, r0, #1	; 0x1
  555824:	e6ef3073 	uxtb	r3, r3
  555828:	e5c4353c 	strb	r3, [r4, #1340]
  55582c:	e3530000 	cmp	r3, #0	; 0x0
  555830:	1a000116 	bne	555c90 <_ZN13ScriptManager6updateEi+0x884>
  555834:	e59f2508 	ldr	r2, [pc, #1288]	; 555d44 <_ZN13ScriptManager6updateEi+0x938>
  555838:	e30f3c19 	movw	r3, #64537	; 0xfc19
  55583c:	e34f3fff 	movt	r3, #65535	; 0xffff
  555840:	e7952002 	ldr	r2, [r5, r2]
  555844:	e5922000 	ldr	r2, [r2]
  555848:	e1520003 	cmp	r2, r3
  55584c:	1affffdc 	bne	5557c4 <_ZN13ScriptManager6updateEi+0x3b8>
  555850:	e3580000 	cmp	r8, #0	; 0x0
  555854:	0a000004 	beq	55586c <_ZN13ScriptManager6updateEi+0x460>
  555858:	e1a00008 	mov	r0, r8
  55585c:	e5983000 	ldr	r3, [r8]
  555860:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  555864:	e1a0e00f 	mov	lr, pc
  555868:	e593f04c 	ldr	pc, [r3, #76]
  55586c:	e1a00004 	mov	r0, r4
  555870:	eb00044e 	bl	5569b0 <_ZN13ScriptManager11hideLoadingEv>
  555874:	eaffffd2 	b	5557c4 <_ZN13ScriptManager6updateEi+0x3b8>
  555878:	e59fa4e4 	ldr	sl, [pc, #1252]	; 555d64 <_ZN13ScriptManager6updateEi+0x958>
  55587c:	e30028b8 	movw	r2, #2232	; 0x8b8
  555880:	e795300a 	ldr	r3, [r5, sl]
  555884:	e593c000 	ldr	ip, [r3]
  555888:	e3a03000 	mov	r3, #0	; 0x0
  55588c:	e18c00d2 	ldrd	r0, [ip, r2]
  555890:	e3a02102 	mov	r2, #-2147483648	; 0x80000000
  555894:	e1cd00f0 	strd	r0, [sp]
  555898:	e0000002 	and	r0, r0, r2
  55589c:	e3500102 	cmp	r0, #-2147483648	; 0x80000000
  5558a0:	e0011003 	and	r1, r1, r3
  5558a4:	e1cd00f8 	strd	r0, [sp, #8]
  5558a8:	0a000262 	beq	556238 <_ZN13ScriptManager6updateEi+0xe2c>
  5558ac:	e1cd00d0 	ldrd	r0, [sp]
  5558b0:	e3a02000 	mov	r2, #0	; 0x0
  5558b4:	e3a03001 	mov	r3, #1	; 0x1
  5558b8:	e0000002 	and	r0, r0, r2
  5558bc:	e0011003 	and	r1, r1, r3
  5558c0:	e3500000 	cmp	r0, #0	; 0x0
  5558c4:	e1cd00f8 	strd	r0, [sp, #8]
  5558c8:	0a00018b 	beq	555efc <_ZN13ScriptManager6updateEi+0xaf0>
  5558cc:	e1cd00d0 	ldrd	r0, [sp]
  5558d0:	e3a02a02 	mov	r2, #8192	; 0x2000
  5558d4:	e3a03000 	mov	r3, #0	; 0x0
  5558d8:	e0000002 	and	r0, r0, r2
  5558dc:	e0011003 	and	r1, r1, r3
  5558e0:	e3500a02 	cmp	r0, #8192	; 0x2000
  5558e4:	e1cd00f8 	strd	r0, [sp, #8]
  5558e8:	0a000080 	beq	555af0 <_ZN13ScriptManager6updateEi+0x6e4>
  5558ec:	e1a00006 	mov	r0, r6
  5558f0:	eb01dd68 	bl	5cce98 <_ZNK7Mission8getStateEv>
  5558f4:	e3500007 	cmp	r0, #7	; 0x7
  5558f8:	0a000217 	beq	55615c <_ZN13ScriptManager6updateEi+0xd50>
  5558fc:	e795b00a 	ldr	fp, [r5, sl]
  555900:	e59b3000 	ldr	r3, [fp]
  555904:	e5d32af2 	ldrb	r2, [r3, #2802]
  555908:	e3520000 	cmp	r2, #0	; 0x0
  55590c:	0a000282 	beq	55631c <_ZN13ScriptManager6updateEi+0xf10>
  555910:	e7953008 	ldr	r3, [r5, r8]
  555914:	e5932000 	ldr	r2, [r3]
  555918:	e3822020 	orr	r2, r2, #32	; 0x20
  55591c:	e5832000 	str	r2, [r3]
  555920:	ebfc2d5d 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  555924:	ebfc32c0 	bl	46242c <_ZN12StoryManager16clearProtectListEv>
  555928:	ebf8ecbc 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  55592c:	e3a01000 	mov	r1, #0	; 0x0
  555930:	eb000439 	bl	556a1c <_ZN13ScriptManager8setStateENS_5StateE>
  555934:	e3a00000 	mov	r0, #0	; 0x0
  555938:	ebfc9cd9 	bl	47cca4 <_ZN18SideMissionManager4stopEb>
  55593c:	e795300a 	ldr	r3, [r5, sl]
  555940:	e59f2400 	ldr	r2, [pc, #1024]	; 555d48 <_ZN13ScriptManager6updateEi+0x93c>
  555944:	eddf7af3 	flds	s15, [pc, #972]
  555948:	e5933000 	ldr	r3, [r3]
  55594c:	e7952002 	ldr	r2, [r5, r2]
  555950:	edc27a00 	fsts	s15, [r2]
  555954:	e1a00003 	mov	r0, r3
  555958:	e5933000 	ldr	r3, [r3]
  55595c:	e1a0e00f 	mov	lr, pc
  555960:	e593f184 	ldr	pc, [r3, #388]
  555964:	e3500000 	cmp	r0, #0	; 0x0
  555968:	1a000297 	bne	5563cc <_ZN13ScriptManager6updateEi+0xfc0>
  55596c:	e59f33c0 	ldr	r3, [pc, #960]	; 555d34 <_ZN13ScriptManager6updateEi+0x928>
  555970:	e7953003 	ldr	r3, [r5, r3]
  555974:	e5933000 	ldr	r3, [r3]
  555978:	e3530000 	cmp	r3, #0	; 0x0
  55597c:	ba0002a9 	blt	556428 <_ZN13ScriptManager6updateEi+0x101c>
  555980:	e7953008 	ldr	r3, [r5, r8]
  555984:	e5933000 	ldr	r3, [r3]
  555988:	eaffff52 	b	5556d8 <_ZN13ScriptManager6updateEi+0x2cc>
  55598c:	ebf8ed74 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  555990:	e5983000 	ldr	r3, [r8]
  555994:	e5902004 	ldr	r2, [r0, #4]
  555998:	e1530002 	cmp	r3, r2
  55599c:	ca00017d 	bgt	555f98 <_ZN13ScriptManager6updateEi+0xb8c>
  5559a0:	e7952006 	ldr	r2, [r5, r6]
  5559a4:	e5921004 	ldr	r1, [r2, #4]
  5559a8:	e1530001 	cmp	r3, r1
  5559ac:	ca000002 	bgt	5559bc <_ZN13ScriptManager6updateEi+0x5b0>
  5559b0:	e5d23012 	ldrb	r3, [r2, #18]
  5559b4:	e3530000 	cmp	r3, #0	; 0x0
  5559b8:	0a000221 	beq	556244 <_ZN13ScriptManager6updateEi+0xe38>
  5559bc:	ebf8ed68 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  5559c0:	e7953006 	ldr	r3, [r5, r6]
  5559c4:	e5932000 	ldr	r2, [r3]
  5559c8:	e5901004 	ldr	r1, [r0, #4]
  5559cc:	e1520001 	cmp	r2, r1
  5559d0:	ca00021b 	bgt	556244 <_ZN13ScriptManager6updateEi+0xe38>
  5559d4:	e5d33012 	ldrb	r3, [r3, #18]
  5559d8:	e3530000 	cmp	r3, #0	; 0x0
  5559dc:	0a000003 	beq	5559f0 <_ZN13ScriptManager6updateEi+0x5e4>
  5559e0:	ebfc2d2d 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5559e4:	e5900004 	ldr	r0, [r0, #4]
  5559e8:	eb01d7fe 	bl	5cb9e8 <_ZNK7Mission20getLastObjectiveTextEv>
  5559ec:	e5840004 	str	r0, [r4, #4]
  5559f0:	ebf8ed5b 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  5559f4:	e3a01001 	mov	r1, #1	; 0x1
  5559f8:	ebfbf070 	bl	451bc0 <_ZN18WantedLevelManager17setWantedLevelMinEi>
  5559fc:	e7953006 	ldr	r3, [r5, r6]
  555a00:	e593200c 	ldr	r2, [r3, #12]
  555a04:	e5832008 	str	r2, [r3, #8]
  555a08:	e7956006 	ldr	r6, [r5, r6]
  555a0c:	e3a03000 	mov	r3, #0	; 0x0
  555a10:	e5c63012 	strb	r3, [r6, #18]
  555a14:	ebf8ed52 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  555a18:	e5903004 	ldr	r3, [r0, #4]
  555a1c:	e5863004 	str	r3, [r6, #4]
  555a20:	eafffecb 	b	555554 <_ZN13ScriptManager6updateEi+0x148>
  555a24:	e1a0000a 	mov	r0, sl
  555a28:	e1a01007 	mov	r1, r7
  555a2c:	ebfcb600 	bl	483234 <_ZN6Script6updateEi>
  555a30:	e7953008 	ldr	r3, [r5, r8]
  555a34:	e5933000 	ldr	r3, [r3]
  555a38:	eaffff26 	b	5556d8 <_ZN13ScriptManager6updateEi+0x2cc>
  555a3c:	e1a00004 	mov	r0, r4
  555a40:	eb0003b1 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  555a44:	e3500000 	cmp	r0, #0	; 0x0
  555a48:	1affff45 	bne	555764 <_ZN13ScriptManager6updateEi+0x358>
  555a4c:	e1a00006 	mov	r0, r6
  555a50:	eb01dd10 	bl	5cce98 <_ZNK7Mission8getStateEv>
  555a54:	e3500000 	cmp	r0, #0	; 0x0
  555a58:	1a00022a 	bne	556308 <_ZN13ScriptManager6updateEi+0xefc>
  555a5c:	e59f82e8 	ldr	r8, [pc, #744]	; 555d4c <_ZN13ScriptManager6updateEi+0x940>
  555a60:	e7953008 	ldr	r3, [r5, r8]
  555a64:	e5d37000 	ldrb	r7, [r3]
  555a68:	e3570000 	cmp	r7, #0	; 0x0
  555a6c:	1affff3c 	bne	555764 <_ZN13ScriptManager6updateEi+0x358>
  555a70:	ebf8eceb 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  555a74:	e59f32e8 	ldr	r3, [pc, #744]	; 555d64 <_ZN13ScriptManager6updateEi+0x958>
  555a78:	e7953003 	ldr	r3, [r5, r3]
  555a7c:	e5933000 	ldr	r3, [r3]
  555a80:	e5931700 	ldr	r1, [r3, #1792]
  555a84:	ebfbd68b 	bl	44b4b8 <_ZN13WeaponManager18showWeaponSelectorER11WeaponInfos>
  555a88:	e3500000 	cmp	r0, #0	; 0x0
  555a8c:	0affff34 	beq	555764 <_ZN13ScriptManager6updateEi+0x358>
  555a90:	ebf8ebdd 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  555a94:	e5903004 	ldr	r3, [r0, #4]
  555a98:	e3530000 	cmp	r3, #0	; 0x0
  555a9c:	0a00000c 	beq	555ad4 <_ZN13ScriptManager6updateEi+0x6c8>
  555aa0:	e59f32d8 	ldr	r3, [pc, #728]	; 555d80 <_ZN13ScriptManager6updateEi+0x974>
  555aa4:	e7953003 	ldr	r3, [r5, r3]
  555aa8:	e5930000 	ldr	r0, [r3]
  555aac:	ebf8ef9f 	bl	391930 <_ZN11Application18getPowerAConnectedEv>
  555ab0:	e3500000 	cmp	r0, #0	; 0x0
  555ab4:	1a00020a 	bne	5562e4 <_ZN13ScriptManager6updateEi+0xed8>
  555ab8:	e59f72b8 	ldr	r7, [pc, #696]	; 555d78 <_ZN13ScriptManager6updateEi+0x96c>
  555abc:	e7953007 	ldr	r3, [r5, r7]
  555ac0:	e5d3a000 	ldrb	sl, [r3]
  555ac4:	e35a0000 	cmp	sl, #0	; 0x0
  555ac8:	0a0001f9 	beq	5562b4 <_ZN13ScriptManager6updateEi+0xea8>
  555acc:	e3a02000 	mov	r2, #0	; 0x0
  555ad0:	e5c32000 	strb	r2, [r3]
  555ad4:	ebf8d407 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  555ad8:	e3a01006 	mov	r1, #6	; 0x6
  555adc:	ebfb3a25 	bl	424378 <_ZN11CHudManager5blinkEi>
  555ae0:	e7953008 	ldr	r3, [r5, r8]
  555ae4:	e3a02001 	mov	r2, #1	; 0x1
  555ae8:	e5c32000 	strb	r2, [r3]
  555aec:	eaffff1c 	b	555764 <_ZN13ScriptManager6updateEi+0x358>
  555af0:	e3510000 	cmp	r1, #0	; 0x0
  555af4:	1affff7c 	bne	5558ec <_ZN13ScriptManager6updateEi+0x4e0>
  555af8:	e1cd00d0 	ldrd	r0, [sp]
  555afc:	e3a02a01 	mov	r2, #4096	; 0x1000
  555b00:	e3a03000 	mov	r3, #0	; 0x0
  555b04:	e0000002 	and	r0, r0, r2
  555b08:	e0011003 	and	r1, r1, r3
  555b0c:	e3500a01 	cmp	r0, #4096	; 0x1000
  555b10:	e1cd00f8 	strd	r0, [sp, #8]
  555b14:	0a000236 	beq	5563f4 <_ZN13ScriptManager6updateEi+0xfe8>
  555b18:	e1a0000c 	mov	r0, ip
  555b1c:	e59c3000 	ldr	r3, [ip]
  555b20:	e1a0e00f 	mov	lr, pc
  555b24:	e593f184 	ldr	pc, [r3, #388]
  555b28:	e3500000 	cmp	r0, #0	; 0x0
  555b2c:	1affff6e 	bne	5558ec <_ZN13ScriptManager6updateEi+0x4e0>
  555b30:	e7959008 	ldr	r9, [r5, r8]
  555b34:	e5993000 	ldr	r3, [r9]
  555b38:	e3833005 	orr	r3, r3, #5	; 0x5
  555b3c:	e5893000 	str	r3, [r9]
  555b40:	ebfc2cd5 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  555b44:	e3a01001 	mov	r1, #1	; 0x1
  555b48:	ebfc3244 	bl	462460 <_ZN12StoryManager13setFailurableEb>
  555b4c:	e5961014 	ldr	r1, [r6, #20]
  555b50:	e1a00006 	mov	r0, r6
  555b54:	eb01d64b 	bl	5cb488 <_ZNK7Mission7missionEi>
  555b58:	e1a0b000 	mov	fp, r0
  555b5c:	ebfc2cce 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  555b60:	e1a0100b 	mov	r1, fp
  555b64:	ebfc3241 	bl	462470 <_ZN12StoryManager21setXtraMissionCurrentEPN7Structs7MissionE>
  555b68:	e5993000 	ldr	r3, [r9]
  555b6c:	e3530000 	cmp	r3, #0	; 0x0
  555b70:	1affff6a 	bne	555920 <_ZN13ScriptManager6updateEi+0x514>
  555b74:	ebfc2cc8 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  555b78:	e1a01007 	mov	r1, r7
  555b7c:	e5900004 	ldr	r0, [r0, #4]
  555b80:	eb01da84 	bl	5cc598 <_ZN7Mission6updateEi>
  555b84:	e5942470 	ldr	r2, [r4, #1136]
  555b88:	e3520000 	cmp	r2, #0	; 0x0
  555b8c:	dafffed3 	ble	5556e0 <_ZN13ScriptManager6updateEi+0x2d4>
  555b90:	e3a08000 	mov	r8, #0	; 0x0
  555b94:	ea000001 	b	555ba0 <_ZN13ScriptManager6updateEi+0x794>
  555b98:	e1580002 	cmp	r8, r2
  555b9c:	aafffecf 	bge	5556e0 <_ZN13ScriptManager6updateEi+0x2d4>
  555ba0:	e5943458 	ldr	r3, [r4, #1112]
  555ba4:	e7930108 	ldr	r0, [r3, r8, lsl #2]
  555ba8:	e2888001 	add	r8, r8, #1	; 0x1
  555bac:	e590301c 	ldr	r3, [r0, #28]
  555bb0:	e3530002 	cmp	r3, #2	; 0x2
  555bb4:	1afffff7 	bne	555b98 <_ZN13ScriptManager6updateEi+0x78c>
  555bb8:	e1a01007 	mov	r1, r7
  555bbc:	ebfcb59c 	bl	483234 <_ZN6Script6updateEi>
  555bc0:	e5942470 	ldr	r2, [r4, #1136]
  555bc4:	eafffff3 	b	555b98 <_ZN13ScriptManager6updateEi+0x78c>
  555bc8:	e1a00004 	mov	r0, r4
  555bcc:	eb00034e 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  555bd0:	e3500000 	cmp	r0, #0	; 0x0
  555bd4:	1afffecf 	bne	555718 <_ZN13ScriptManager6updateEi+0x30c>
  555bd8:	e5943028 	ldr	r3, [r4, #40]
  555bdc:	e3530000 	cmp	r3, #0	; 0x0
  555be0:	cafffecc 	bgt	555718 <_ZN13ScriptManager6updateEi+0x30c>
  555be4:	e3013388 	movw	r3, #5000	; 0x1388
  555be8:	e1a0000a 	mov	r0, sl
  555bec:	e5843028 	str	r3, [r4, #40]
  555bf0:	ebfc28e2 	bl	45ff80 <_ZN18AchievementManager23popCompletedAchievementEv>
  555bf4:	e59fa154 	ldr	sl, [pc, #340]	; 555d50 <_ZN13ScriptManager6updateEi+0x944>
  555bf8:	e08fa00a 	add	sl, pc, sl
  555bfc:	e58a0000 	str	r0, [sl]
  555c00:	ebf8eb81 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  555c04:	e5903004 	ldr	r3, [r0, #4]
  555c08:	e3530000 	cmp	r3, #0	; 0x0
  555c0c:	0a000003 	beq	555c20 <_ZN13ScriptManager6updateEi+0x814>
  555c10:	ebf8eb7d 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  555c14:	e59a1000 	ldr	r1, [sl]
  555c18:	e5900004 	ldr	r0, [r0, #4]
  555c1c:	eb01a32e 	bl	5be8dc <_ZN16InGameTextLayout24showAchievementCompletedEPKN18AchievementManager11AchievementE>
  555c20:	ebf8ec42 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  555c24:	e59f2128 	ldr	r2, [pc, #296]	; 555d54 <_ZN13ScriptManager6updateEi+0x948>
  555c28:	e28da010 	add	sl, sp, #16	; 0x10
  555c2c:	e3a03000 	mov	r3, #0	; 0x0
  555c30:	e08f2002 	add	r2, pc, r2
  555c34:	e1a01000 	mov	r1, r0
  555c38:	e1a0000a 	mov	r0, sl
  555c3c:	eb001782 	bl	55ba4c <_ZNSt6vectorI15CineMeshMapping13GameAllocatorIS0_EED1Ev+0x170>
  555c40:	e1a0000a 	mov	r0, sl
  555c44:	eb0f0aeb 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  555c48:	eafffeb2 	b	555718 <_ZN13ScriptManager6updateEi+0x30c>
  555c4c:	e5943824 	ldr	r3, [r4, #2084]
  555c50:	e3730001 	cmn	r3, #1	; 0x1
  555c54:	0afffe69 	beq	555600 <_ZN13ScriptManager6updateEi+0x1f4>
  555c58:	e3a03000 	mov	r3, #0	; 0x0
  555c5c:	e584371c 	str	r3, [r4, #1820]
  555c60:	ebf8eb69 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  555c64:	e5903004 	ldr	r3, [r0, #4]
  555c68:	e3530000 	cmp	r3, #0	; 0x0
  555c6c:	0a000004 	beq	555c84 <_ZN13ScriptManager6updateEi+0x878>
  555c70:	ebf8eb65 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  555c74:	e59f10dc 	ldr	r1, [pc, #220]	; 555d58 <_ZN13ScriptManager6updateEi+0x94c>
  555c78:	e08f1001 	add	r1, pc, r1
  555c7c:	e5900004 	ldr	r0, [r0, #4]
  555c80:	eb019f44 	bl	5bd998 <_ZN16InGameTextLayout15setRacePositionEPKc>
  555c84:	e3e03000 	mvn	r3, #0	; 0x0
  555c88:	e5843824 	str	r3, [r4, #2084]
  555c8c:	eafffe5b 	b	555600 <_ZN13ScriptManager6updateEi+0x1f4>
  555c90:	e3580000 	cmp	r8, #0	; 0x0
  555c94:	0afffeca 	beq	5557c4 <_ZN13ScriptManager6updateEi+0x3b8>
  555c98:	e1a00008 	mov	r0, r8
  555c9c:	e5983000 	ldr	r3, [r8]
  555ca0:	e3a01000 	mov	r1, #0	; 0x0
  555ca4:	e1a0e00f 	mov	lr, pc
  555ca8:	e593f04c 	ldr	pc, [r3, #76]
  555cac:	eafffec4 	b	5557c4 <_ZN13ScriptManager6updateEi+0x3b8>
  555cb0:	e3130002 	tst	r3, #2	; 0x2
  555cb4:	1afffe89 	bne	5556e0 <_ZN13ScriptManager6updateEi+0x2d4>
  555cb8:	e59f30a4 	ldr	r3, [pc, #164]	; 555d64 <_ZN13ScriptManager6updateEi+0x958>
  555cbc:	e1a00004 	mov	r0, r4
  555cc0:	e3a010c1 	mov	r1, #193	; 0xc1
  555cc4:	e7953003 	ldr	r3, [r5, r3]
  555cc8:	e593a000 	ldr	sl, [r3]
  555ccc:	eb000549 	bl	5571f8 <_ZN13ScriptManager20rewindRunningScriptsEi>
  555cd0:	e59f3084 	ldr	r3, [pc, #132]	; 555d5c <_ZN13ScriptManager6updateEi+0x950>
  555cd4:	e7953003 	ldr	r3, [r5, r3]
  555cd8:	e5933000 	ldr	r3, [r3]
  555cdc:	e15a0003 	cmp	sl, r3
  555ce0:	0a000005 	beq	555cfc <_ZN13ScriptManager6updateEi+0x8f0>
  555ce4:	e1a0000a 	mov	r0, sl
  555ce8:	ebfd7811 	bl	4b3d34 <_ZN6Player12switchPlayerEPS_>
  555cec:	e7953008 	ldr	r3, [r5, r8]
  555cf0:	e1a00004 	mov	r0, r4
  555cf4:	e5931000 	ldr	r1, [r3]
  555cf8:	eb000955 	bl	558254 <_ZN13ScriptManager17handleMissionFailEi>
  555cfc:	e7953008 	ldr	r3, [r5, r8]
  555d00:	e3a02000 	mov	r2, #0	; 0x0
  555d04:	e5832000 	str	r2, [r3]
  555d08:	eaffff99 	b	555b74 <_ZN13ScriptManager6updateEi+0x768>
  555d0c:	e1a00004 	mov	r0, r4
  555d10:	eb000ab8 	bl	5587f8 <_ZN13ScriptManager14cleanCinematicEv>
  555d14:	eafffe9d 	b	555790 <_ZN13ScriptManager6updateEi+0x384>
  555d18:	00000000 	.word	0x00000000
  555d1c:	00930080 	.word	0x00930080
  555d20:	007f36d8 	.word	0x007f36d8
  555d24:	000038a8 	.word	0x000038a8
  555d28:	00000e50 	.word	0x00000e50
  555d2c:	0000336c 	.word	0x0000336c
  555d30:	00003ec8 	.word	0x00003ec8
  555d34:	00003ea0 	.word	0x00003ea0
  555d38:	00001d98 	.word	0x00001d98
  555d3c:	007d4da4 	.word	0x007d4da4
  555d40:	00001670 	.word	0x00001670
  555d44:	000015a4 	.word	0x000015a4
  555d48:	00003b3c 	.word	0x00003b3c
  555d4c:	000038b0 	.word	0x000038b0
  555d50:	00ada4a0 	.word	0x00ada4a0
  555d54:	007f61f8 	.word	0x007f61f8
  555d58:	0081e86c 	.word	0x0081e86c
  555d5c:	0000460c 	.word	0x0000460c
  555d60:	007f2d80 	.word	0x007f2d80
  555d64:	00003748 	.word	0x00003748
  555d68:	000005b8 	.word	0x000005b8
  555d6c:	00001660 	.word	0x00001660
  555d70:	0000469c 	.word	0x0000469c
  555d74:	000029b0 	.word	0x000029b0
  555d78:	00000d60 	.word	0x00000d60
  555d7c:	00003194 	.word	0x00003194
  555d80:	000047e0 	.word	0x000047e0
  555d84:	007d4008 	.word	0x007d4008
  555d88:	e51f302c 	ldr	r3, [pc, #-44]	; 555d64 <_ZN13ScriptManager6updateEi+0x958>
  555d8c:	e7957003 	ldr	r7, [r5, r3]
  555d90:	e5970000 	ldr	r0, [r7]
  555d94:	ebfd8572 	bl	4b7364 <_ZNK6Player20hasNewLvlupAnimationEv>
  555d98:	e3500000 	cmp	r0, #0	; 0x0
  555d9c:	0afffe6c 	beq	555754 <_ZN13ScriptManager6updateEi+0x348>
  555da0:	ebf98e05 	bl	3b95bc <_ZN9GS3DStuff8isInGameEv>
  555da4:	e3500000 	cmp	r0, #0	; 0x0
  555da8:	0afffe69 	beq	555754 <_ZN13ScriptManager6updateEi+0x348>
  555dac:	e5970000 	ldr	r0, [r7]
  555db0:	ebfd8593 	bl	4b7404 <_ZN6Player25showCurrentLvlupAnimationEv>
  555db4:	eafffe66 	b	555754 <_ZN13ScriptManager6updateEi+0x348>
  555db8:	e51fa05c 	ldr	sl, [pc, #-92]	; 555d64 <_ZN13ScriptManager6updateEi+0x958>
  555dbc:	e795300a 	ldr	r3, [r5, sl]
  555dc0:	e5933000 	ldr	r3, [r3]
  555dc4:	e1a00003 	mov	r0, r3
  555dc8:	e5933000 	ldr	r3, [r3]
  555dcc:	e1a0e00f 	mov	lr, pc
  555dd0:	e593f184 	ldr	pc, [r3, #388]
  555dd4:	e3500000 	cmp	r0, #0	; 0x0
  555dd8:	1a00007e 	bne	555fd8 <_ZN13ScriptManager6updateEi+0xbcc>
  555ddc:	e1a00004 	mov	r0, r4
  555de0:	e3a01002 	mov	r1, #2	; 0x2
  555de4:	eb00030c 	bl	556a1c <_ZN13ScriptManager8setStateENS_5StateE>
  555de8:	e795300a 	ldr	r3, [r5, sl]
  555dec:	e5933000 	ldr	r3, [r3]
  555df0:	e1a00003 	mov	r0, r3
  555df4:	e5933000 	ldr	r3, [r3]
  555df8:	e1a0e00f 	mov	lr, pc
  555dfc:	e593f140 	ldr	pc, [r3, #320]
  555e00:	e3500000 	cmp	r0, #0	; 0x0
  555e04:	0afffe06 	beq	555624 <_ZN13ScriptManager6updateEi+0x218>
  555e08:	ebf8d33a 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  555e0c:	e59030a4 	ldr	r3, [r0, #164]
  555e10:	e59330c0 	ldr	r3, [r3, #192]
  555e14:	e3130001 	tst	r3, #1	; 0x1
  555e18:	1afffe01 	bne	555624 <_ZN13ScriptManager6updateEi+0x218>
  555e1c:	ebf8ebc3 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  555e20:	ebffb620 	bl	5436a8 <_ZN12SoundManager9stopRadioEv>
  555e24:	eafffdfe 	b	555624 <_ZN13ScriptManager6updateEi+0x218>
  555e28:	e3530000 	cmp	r3, #0	; 0x0
  555e2c:	1afffdb2 	bne	5554fc <_ZN13ScriptManager6updateEi+0xf0>
  555e30:	eb00f125 	bl	5922cc <_ZNK9Character10isInTurretEv>
  555e34:	e2506000 	subs	r6, r0, #0	; 0x0
  555e38:	1afffdaf 	bne	5554fc <_ZN13ScriptManager6updateEi+0xf0>
  555e3c:	ebf8eb77 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  555e40:	e51f10e8 	ldr	r1, [pc, #-232]	; 555d60 <_ZN13ScriptManager6updateEi+0x954>
  555e44:	e1a02006 	mov	r2, r6
  555e48:	e08f1001 	add	r1, pc, r1
  555e4c:	eb000238 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  555e50:	e1a08000 	mov	r8, r0
  555e54:	ebfcb60c 	bl	48368c <_ZN6Script3runEv>
  555e58:	e1a00008 	mov	r0, r8
  555e5c:	e1a01006 	mov	r1, r6
  555e60:	ebfcb4f3 	bl	483234 <_ZN6Script6updateEi>
  555e64:	eafffdae 	b	555524 <_ZN13ScriptManager6updateEi+0x118>
  555e68:	e1a00004 	mov	r0, r4
  555e6c:	e3a01000 	mov	r1, #0	; 0x0
  555e70:	eb0002e9 	bl	556a1c <_ZN13ScriptManager8setStateENS_5StateE>
  555e74:	e51f3118 	ldr	r3, [pc, #-280]	; 555d64 <_ZN13ScriptManager6updateEi+0x958>
  555e78:	e7956003 	ldr	r6, [r5, r3]
  555e7c:	e5963000 	ldr	r3, [r6]
  555e80:	e5932884 	ldr	r2, [r3, #2180]
  555e84:	e3520000 	cmp	r2, #0	; 0x0
  555e88:	0afffde5 	beq	555624 <_ZN13ScriptManager6updateEi+0x218>
  555e8c:	e30028b8 	movw	r2, #2232	; 0x8b8
  555e90:	e3a00c01 	mov	r0, #256	; 0x100
  555e94:	e3a01000 	mov	r1, #0	; 0x0
  555e98:	e18380d2 	ldrd	r8, [r3, r2]
  555e9c:	e0082000 	and	r2, r8, r0
  555ea0:	e0093001 	and	r3, r9, r1
  555ea4:	e3520c01 	cmp	r2, #256	; 0x100
  555ea8:	1afffddd 	bne	555624 <_ZN13ScriptManager6updateEi+0x218>
  555eac:	e3530000 	cmp	r3, #0	; 0x0
  555eb0:	1afffddb 	bne	555624 <_ZN13ScriptManager6updateEi+0x218>
  555eb4:	ebf8d30f 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  555eb8:	e59030a4 	ldr	r3, [r0, #164]
  555ebc:	e59330c0 	ldr	r3, [r3, #192]
  555ec0:	e3130001 	tst	r3, #1	; 0x1
  555ec4:	1afffdd6 	bne	555624 <_ZN13ScriptManager6updateEi+0x218>
  555ec8:	ebf8eb98 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  555ecc:	e3e01000 	mvn	r1, #0	; 0x0
  555ed0:	ebffb5b9 	bl	5435bc <_ZN12SoundManager9playRadioEi>
  555ed4:	e5963000 	ldr	r3, [r6]
  555ed8:	e1a00003 	mov	r0, r3
  555edc:	e5933000 	ldr	r3, [r3]
  555ee0:	e1a0e00f 	mov	lr, pc
  555ee4:	e593f140 	ldr	pc, [r3, #320]
  555ee8:	e51f3188 	ldr	r3, [pc, #-392]	; 555d68 <_ZN13ScriptManager6updateEi+0x95c>
  555eec:	e3a02001 	mov	r2, #1	; 0x1
  555ef0:	e7953003 	ldr	r3, [r5, r3]
  555ef4:	e5c32000 	strb	r2, [r3]
  555ef8:	eafffdc9 	b	555624 <_ZN13ScriptManager6updateEi+0x218>
  555efc:	e3510001 	cmp	r1, #1	; 0x1
  555f00:	1afffe71 	bne	5558cc <_ZN13ScriptManager6updateEi+0x4c0>
  555f04:	eaffff1a 	b	555b74 <_ZN13ScriptManager6updateEi+0x768>
  555f08:	e5963000 	ldr	r3, [r6]
  555f0c:	e30028b8 	movw	r2, #2232	; 0x8b8
  555f10:	e3a08101 	mov	r8, #1073741824	; 0x40000000
  555f14:	e3a09000 	mov	r9, #0	; 0x0
  555f18:	e18300d2 	ldrd	r0, [r3, r2]
  555f1c:	e1cd00f8 	strd	r0, [sp, #8]
  555f20:	e0000008 	and	r0, r0, r8
  555f24:	e3500101 	cmp	r0, #1073741824	; 0x40000000
  555f28:	e0011009 	and	r1, r1, r9
  555f2c:	0a000110 	beq	556374 <_ZN13ScriptManager6updateEi+0xf68>
  555f30:	e1a00003 	mov	r0, r3
  555f34:	e3a0108d 	mov	r1, #141	; 0x8d
  555f38:	e5933000 	ldr	r3, [r3]
  555f3c:	e1a0e00f 	mov	lr, pc
  555f40:	e593f024 	ldr	pc, [r3, #36]
  555f44:	e3500000 	cmp	r0, #0	; 0x0
  555f48:	1afffe28 	bne	5557f0 <_ZN13ScriptManager6updateEi+0x3e4>
  555f4c:	e795300a 	ldr	r3, [r5, sl]
  555f50:	e3a0108b 	mov	r1, #139	; 0x8b
  555f54:	e5933000 	ldr	r3, [r3]
  555f58:	e1a00003 	mov	r0, r3
  555f5c:	e5933000 	ldr	r3, [r3]
  555f60:	e1a0e00f 	mov	lr, pc
  555f64:	e593f024 	ldr	pc, [r3, #36]
  555f68:	e2506000 	subs	r6, r0, #0	; 0x0
  555f6c:	1afffe1f 	bne	5557f0 <_ZN13ScriptManager6updateEi+0x3e4>
  555f70:	e5d434b0 	ldrb	r3, [r4, #1200]
  555f74:	e3530000 	cmp	r3, #0	; 0x0
  555f78:	0afffd40 	beq	555480 <_ZN13ScriptManager6updateEi+0x74>
  555f7c:	ebf8eb27 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  555f80:	e59414ac 	ldr	r1, [r4, #1196]
  555f84:	eb0007f9 	bl	557f70 <_ZN13ScriptManager17returnedToVehicleER7Vehicle>
  555f88:	ebf8eb24 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  555f8c:	eb000456 	bl	5570ec <_ZN13ScriptManager13resumeScriptsEv>
  555f90:	e5c464b0 	strb	r6, [r4, #1200]
  555f94:	eafffd39 	b	555480 <_ZN13ScriptManager6updateEi+0x74>
  555f98:	e5d8a010 	ldrb	sl, [r8, #16]
  555f9c:	e35a0000 	cmp	sl, #0	; 0x0
  555fa0:	1afffe7e 	bne	5559a0 <_ZN13ScriptManager6updateEi+0x594>
  555fa4:	e3a03001 	mov	r3, #1	; 0x1
  555fa8:	e5c83010 	strb	r3, [r8, #16]
  555fac:	ebfc2bba 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  555fb0:	e5900004 	ldr	r0, [r0, #4]
  555fb4:	eb01d68b 	bl	5cb9e8 <_ZNK7Mission20getLastObjectiveTextEv>
  555fb8:	e5840004 	str	r0, [r4, #4]
  555fbc:	ebfc2bb6 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  555fc0:	e1a0200a 	mov	r2, sl
  555fc4:	e303101a 	movw	r1, #12314	; 0x301a
  555fc8:	ebfc2f43 	bl	461cdc <_ZN12StoryManager16missionObjectiveEib>
  555fcc:	ebf8eb13 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  555fd0:	eb000431 	bl	55709c <_ZN13ScriptManager14suspendScriptsEv>
  555fd4:	eafffe8b 	b	555a08 <_ZN13ScriptManager6updateEi+0x5fc>
  555fd8:	e51f1260 	ldr	r1, [pc, #-608]	; 555d80 <_ZN13ScriptManager6updateEi+0x974>
  555fdc:	e3073af4 	movw	r3, #31476	; 0x7af4
  555fe0:	e3403001 	movt	r3, #1	; 0x1
  555fe4:	e1a02006 	mov	r2, r6
  555fe8:	e7950001 	ldr	r0, [r5, r1]
  555fec:	e51f1288 	ldr	r1, [pc, #-648]	; 555d6c <_ZN13ScriptManager6updateEi+0x960>
  555ff0:	e5900000 	ldr	r0, [r0]
  555ff4:	e7951001 	ldr	r1, [r5, r1]
  555ff8:	e7900003 	ldr	r0, [r0, r3]
  555ffc:	e5d11000 	ldrb	r1, [r1]
  556000:	ebfba0b7 	bl	43e2e4 <_ZN15CControlManager11exitSnipingEbb>
  556004:	eaffff74 	b	555ddc <_ZN13ScriptManager6updateEi+0x9d0>
  556008:	ebf98d6b 	bl	3b95bc <_ZN9GS3DStuff8isInGameEv>
  55600c:	e3500000 	cmp	r0, #0	; 0x0
  556010:	0afffdeb 	beq	5557c4 <_ZN13ScriptManager6updateEi+0x3b8>
  556014:	e51f32ac 	ldr	r3, [pc, #-684]	; 555d70 <_ZN13ScriptManager6updateEi+0x964>
  556018:	e7953003 	ldr	r3, [r5, r3]
  55601c:	e5d33000 	ldrb	r3, [r3]
  556020:	e3530000 	cmp	r3, #0	; 0x0
  556024:	1afffde6 	bne	5557c4 <_ZN13ScriptManager6updateEi+0x3b8>
  556028:	e51f32bc 	ldr	r3, [pc, #-700]	; 555d74 <_ZN13ScriptManager6updateEi+0x968>
  55602c:	e7953003 	ldr	r3, [r5, r3]
  556030:	e5d35000 	ldrb	r5, [r3]
  556034:	e3550000 	cmp	r5, #0	; 0x0
  556038:	1afffde1 	bne	5557c4 <_ZN13ScriptManager6updateEi+0x3b8>
  55603c:	e5942470 	ldr	r2, [r4, #1136]
  556040:	e58d5044 	str	r5, [sp, #68]
  556044:	e3520000 	cmp	r2, #0	; 0x0
  556048:	e58d5048 	str	r5, [sp, #72]
  55604c:	e58d504c 	str	r5, [sp, #76]
  556050:	e58d5038 	str	r5, [sp, #56]
  556054:	e58d503c 	str	r5, [sp, #60]
  556058:	e58d5040 	str	r5, [sp, #64]
  55605c:	da00002f 	ble	556120 <_ZN13ScriptManager6updateEi+0xd14>
  556060:	e28d3038 	add	r3, sp, #56	; 0x38
  556064:	e28d9044 	add	r9, sp, #68	; 0x44
  556068:	e300b105 	movw	fp, #261	; 0x105
  55606c:	e58d3008 	str	r3, [sp, #8]
  556070:	ea000002 	b	556080 <_ZN13ScriptManager6updateEi+0xc74>
  556074:	e2855001 	add	r5, r5, #1	; 0x1
  556078:	e1550002 	cmp	r5, r2
  55607c:	aa000026 	bge	55611c <_ZN13ScriptManager6updateEi+0xd10>
  556080:	e5943458 	ldr	r3, [r4, #1112]
  556084:	e1a07105 	lsl	r7, r5, #2
  556088:	e7930105 	ldr	r0, [r3, r5, lsl #2]
  55608c:	e590301c 	ldr	r3, [r0, #28]
  556090:	e3530002 	cmp	r3, #2	; 0x2
  556094:	1afffff6 	bne	556074 <_ZN13ScriptManager6updateEi+0xc68>
  556098:	ebfcb57e 	bl	483698 <_ZNK6Script12getMissionIDEv>
  55609c:	e1a08000 	mov	r8, r0
  5560a0:	e1a00006 	mov	r0, r6
  5560a4:	e1a01008 	mov	r1, r8
  5560a8:	eb01dbda 	bl	5cd018 <_ZNK7Mission17getMissionChapterEi>
  5560ac:	e3780001 	cmn	r8, #1	; 0x1
  5560b0:	e1a0a000 	mov	sl, r0
  5560b4:	0a000014 	beq	55610c <_ZN13ScriptManager6updateEi+0xd00>
  5560b8:	e5943458 	ldr	r3, [r4, #1112]
  5560bc:	e3a01000 	mov	r1, #0	; 0x0
  5560c0:	e7930007 	ldr	r0, [r3, r7]
  5560c4:	ebfcb544 	bl	4835dc <_ZNK6Script11peekCommandEi>
  5560c8:	e2503000 	subs	r3, r0, #0	; 0x0
  5560cc:	0a00000e 	beq	55610c <_ZN13ScriptManager6updateEi+0xd00>
  5560d0:	e5933000 	ldr	r3, [r3]
  5560d4:	e1a0e00f 	mov	lr, pc
  5560d8:	e593f020 	ldr	pc, [r3, #32]
  5560dc:	e35000cf 	cmp	r0, #207	; 0xcf
  5560e0:	135000be 	cmpne	r0, #190	; 0xbe
  5560e4:	0a000033 	beq	5561b8 <_ZN13ScriptManager6updateEi+0xdac>
  5560e8:	e35000d4 	cmp	r0, #212	; 0xd4
  5560ec:	0a000031 	beq	5561b8 <_ZN13ScriptManager6updateEi+0xdac>
  5560f0:	e35a0005 	cmp	sl, #5	; 0x5
  5560f4:	d150000b 	cmple	r0, fp
  5560f8:	1a000003 	bne	55610c <_ZN13ScriptManager6updateEi+0xd00>
  5560fc:	e5941458 	ldr	r1, [r4, #1112]
  556100:	e59d0008 	ldr	r0, [sp, #8]
  556104:	e0811007 	add	r1, r1, r7
  556108:	eb00149d 	bl	55b384 <_ZNSt6vectorIP6Script13GameAllocatorIS1_EE9push_backERKS1_>
  55610c:	e5942470 	ldr	r2, [r4, #1136]
  556110:	e2855001 	add	r5, r5, #1	; 0x1
  556114:	e1550002 	cmp	r5, r2
  556118:	baffffd8 	blt	556080 <_ZN13ScriptManager6updateEi+0xc74>
  55611c:	e59d5044 	ldr	r5, [sp, #68]
  556120:	ebf8eabe 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  556124:	e5903680 	ldr	r3, [r0, #1664]
  556128:	e3530000 	cmp	r3, #0	; 0x0
  55612c:	0a00000f 	beq	556170 <_ZN13ScriptManager6updateEi+0xd64>
  556130:	e59d0038 	ldr	r0, [sp, #56]
  556134:	e3500000 	cmp	r0, #0	; 0x0
  556138:	0a000001 	beq	556144 <_ZN13ScriptManager6updateEi+0xd38>
  55613c:	e3a01000 	mov	r1, #0	; 0x0
  556140:	ebf8d88e 	bl	38c380 <_Z10CustomFreePvi>
  556144:	e59d0044 	ldr	r0, [sp, #68]
  556148:	e3500000 	cmp	r0, #0	; 0x0
  55614c:	0afffd9c 	beq	5557c4 <_ZN13ScriptManager6updateEi+0x3b8>
  556150:	e3a01000 	mov	r1, #0	; 0x0
  556154:	ebf8d889 	bl	38c380 <_Z10CustomFreePvi>
  556158:	eafffd99 	b	5557c4 <_ZN13ScriptManager6updateEi+0x3b8>
  55615c:	e7953008 	ldr	r3, [r5, r8]
  556160:	e5932000 	ldr	r2, [r3]
  556164:	e3822001 	orr	r2, r2, #1	; 0x1
  556168:	e5832000 	str	r2, [r3]
  55616c:	eafffdeb 	b	555920 <_ZN13ScriptManager6updateEi+0x514>
  556170:	e59d3048 	ldr	r3, [sp, #72]
  556174:	e1550003 	cmp	r5, r3
  556178:	0a000014 	beq	5561d0 <_ZN13ScriptManager6updateEi+0xdc4>
  55617c:	e4950004 	ldr	r0, [r5], #4
  556180:	ebfcb544 	bl	483698 <_ZNK6Script12getMissionIDEv>
  556184:	e1a04000 	mov	r4, r0
  556188:	e1a00006 	mov	r0, r6
  55618c:	e1a01004 	mov	r1, r4
  556190:	eb01d4bc 	bl	5cb488 <_ZNK7Mission7missionEi>
  556194:	e1a01004 	mov	r1, r4
  556198:	e3500000 	cmp	r0, #0	; 0x0
  55619c:	e1a00006 	mov	r0, r6
  5561a0:	0affffe2 	beq	556130 <_ZN13ScriptManager6updateEi+0xd24>
  5561a4:	eb01d4b7 	bl	5cb488 <_ZNK7Mission7missionEi>
  5561a8:	e5903004 	ldr	r3, [r0, #4]
  5561ac:	e3530005 	cmp	r3, #5	; 0x5
  5561b0:	caffffee 	bgt	556170 <_ZN13ScriptManager6updateEi+0xd64>
  5561b4:	eaffffdd 	b	556130 <_ZN13ScriptManager6updateEi+0xd24>
  5561b8:	e5941458 	ldr	r1, [r4, #1112]
  5561bc:	e1a00009 	mov	r0, r9
  5561c0:	e0811007 	add	r1, r1, r7
  5561c4:	eb00146e 	bl	55b384 <_ZNSt6vectorIP6Script13GameAllocatorIS1_EE9push_backERKS1_>
  5561c8:	e5942470 	ldr	r2, [r4, #1136]
  5561cc:	eaffffa8 	b	556074 <_ZN13ScriptManager6updateEi+0xc68>
  5561d0:	e59d0038 	ldr	r0, [sp, #56]
  5561d4:	e59d303c 	ldr	r3, [sp, #60]
  5561d8:	e1500003 	cmp	r0, r3
  5561dc:	0affffd4 	beq	556134 <_ZN13ScriptManager6updateEi+0xd28>
  5561e0:	e5902000 	ldr	r2, [r0]
  5561e4:	e5923008 	ldr	r3, [r2, #8]
  5561e8:	e3530000 	cmp	r3, #0	; 0x0
  5561ec:	baffffd0 	blt	556134 <_ZN13ScriptManager6updateEi+0xd28>
  5561f0:	e5921004 	ldr	r1, [r2, #4]
  5561f4:	e1530001 	cmp	r3, r1
  5561f8:	aaffffcd 	bge	556134 <_ZN13ScriptManager6updateEi+0xd28>
  5561fc:	e5922014 	ldr	r2, [r2, #20]
  556200:	e7923103 	ldr	r3, [r2, r3, lsl #2]
  556204:	e3530000 	cmp	r3, #0	; 0x0
  556208:	0affffc9 	beq	556134 <_ZN13ScriptManager6updateEi+0xd28>
  55620c:	e1a00003 	mov	r0, r3
  556210:	eb02fefc 	bl	615e08 <_ZN14ScriptCommands7VarWait13setVariableIdEv>
  556214:	eaffffc5 	b	556130 <_ZN13ScriptManager6updateEi+0xd24>
  556218:	e1a00004 	mov	r0, r4
  55621c:	e3a01005 	mov	r1, #5	; 0x5
  556220:	eb0001fd 	bl	556a1c <_ZN13ScriptManager8setStateENS_5StateE>
  556224:	eafffcfe 	b	555624 <_ZN13ScriptManager6updateEi+0x218>
  556228:	e1a00004 	mov	r0, r4
  55622c:	e3a01000 	mov	r1, #0	; 0x0
  556230:	eb0001f9 	bl	556a1c <_ZN13ScriptManager8setStateENS_5StateE>
  556234:	eafffcfa 	b	555624 <_ZN13ScriptManager6updateEi+0x218>
  556238:	e3510000 	cmp	r1, #0	; 0x0
  55623c:	0afffe4c 	beq	555b74 <_ZN13ScriptManager6updateEi+0x768>
  556240:	eafffd99 	b	5558ac <_ZN13ScriptManager6updateEi+0x4a0>
  556244:	e7958006 	ldr	r8, [r5, r6]
  556248:	e5983008 	ldr	r3, [r8, #8]
  55624c:	e3530000 	cmp	r3, #0	; 0x0
  556250:	dafffdec 	ble	555a08 <_ZN13ScriptManager6updateEi+0x5fc>
  556254:	e598200c 	ldr	r2, [r8, #12]
  556258:	e1530002 	cmp	r3, r2
  55625c:	0a000067 	beq	556400 <_ZN13ScriptManager6updateEi+0xff4>
  556260:	e0673003 	rsb	r3, r7, r3
  556264:	e7952006 	ldr	r2, [r5, r6]
  556268:	e3530000 	cmp	r3, #0	; 0x0
  55626c:	e5823008 	str	r3, [r2, #8]
  556270:	cafffde4 	bgt	555a08 <_ZN13ScriptManager6updateEi+0x5fc>
  556274:	ebf8eb3a 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  556278:	e3a01000 	mov	r1, #0	; 0x0
  55627c:	ebfbee4f 	bl	451bc0 <_ZN18WantedLevelManager17setWantedLevelMinEi>
  556280:	eafffde0 	b	555a08 <_ZN13ScriptManager6updateEi+0x5fc>
  556284:	e1a0200a 	mov	r2, sl
  556288:	e1a00004 	mov	r0, r4
  55628c:	eb00011b 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  556290:	e1a0b000 	mov	fp, r0
  556294:	e5890000 	str	r0, [r9]
  556298:	ebfcb4fb 	bl	48368c <_ZN6Script3runEv>
  55629c:	e1a0000b 	mov	r0, fp
  5562a0:	e1a0100a 	mov	r1, sl
  5562a4:	ebfcb3e2 	bl	483234 <_ZN6Script6updateEi>
  5562a8:	e7953008 	ldr	r3, [r5, r8]
  5562ac:	e5933000 	ldr	r3, [r3]
  5562b0:	eafffd08 	b	5556d8 <_ZN13ScriptManager6updateEi+0x2cc>
  5562b4:	ebf87c20 	bl	37533c <_ZN3glf3App11GetInstanceEv>
  5562b8:	ebf87c4f 	bl	3753fc <_ZNK3glf3App8isXperiaEv>
  5562bc:	e2509000 	subs	r9, r0, #0	; 0x0
  5562c0:	0a000039 	beq	5563ac <_ZN13ScriptManager6updateEi+0xfa0>
  5562c4:	ebf8e9d0 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5562c8:	e1a0300a 	mov	r3, sl
  5562cc:	e3031118 	movw	r1, #12568	; 0x3118
  5562d0:	e303225f 	movw	r2, #12895	; 0x325f
  5562d4:	e5900004 	ldr	r0, [r0, #4]
  5562d8:	eb019ff0 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  5562dc:	e7953007 	ldr	r3, [r5, r7]
  5562e0:	eafffdf9 	b	555acc <_ZN13ScriptManager6updateEi+0x6c0>
  5562e4:	ebf8e9c8 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5562e8:	e1a03007 	mov	r3, r7
  5562ec:	e51f757c 	ldr	r7, [pc, #-1404]	; 555d78 <_ZN13ScriptManager6updateEi+0x96c>
  5562f0:	e3031118 	movw	r1, #12568	; 0x3118
  5562f4:	e303227b 	movw	r2, #12923	; 0x327b
  5562f8:	e5900004 	ldr	r0, [r0, #4]
  5562fc:	eb019fe7 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  556300:	e7953007 	ldr	r3, [r5, r7]
  556304:	eafffdf0 	b	555acc <_ZN13ScriptManager6updateEi+0x6c0>
  556308:	e1a00006 	mov	r0, r6
  55630c:	eb01dae1 	bl	5cce98 <_ZNK7Mission8getStateEv>
  556310:	e3500005 	cmp	r0, #5	; 0x5
  556314:	1afffd12 	bne	555764 <_ZN13ScriptManager6updateEi+0x358>
  556318:	eafffdcf 	b	555a5c <_ZN13ScriptManager6updateEi+0x650>
  55631c:	e5d328fa 	ldrb	r2, [r3, #2298]
  556320:	e3520000 	cmp	r2, #0	; 0x0
  556324:	0a000015 	beq	556380 <_ZN13ScriptManager6updateEi+0xf74>
  556328:	e5d33af0 	ldrb	r3, [r3, #2800]
  55632c:	e3530000 	cmp	r3, #0	; 0x0
  556330:	0a000012 	beq	556380 <_ZN13ScriptManager6updateEi+0xf74>
  556334:	e51f35c0 	ldr	r3, [pc, #-1472]	; 555d7c <_ZN13ScriptManager6updateEi+0x970>
  556338:	e7953003 	ldr	r3, [r5, r3]
  55633c:	e5d32000 	ldrb	r2, [r3]
  556340:	e3520000 	cmp	r2, #0	; 0x0
  556344:	1a00000d 	bne	556380 <_ZN13ScriptManager6updateEi+0xf74>
  556348:	e7959008 	ldr	r9, [r5, r8]
  55634c:	e2822001 	add	r2, r2, #1	; 0x1
  556350:	e5c32000 	strb	r2, [r3]
  556354:	e5993000 	ldr	r3, [r9]
  556358:	e3833002 	orr	r3, r3, #2	; 0x2
  55635c:	e5893000 	str	r3, [r9]
  556360:	ebf8eaaf 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  556364:	e59b1000 	ldr	r1, [fp]
  556368:	ebfbd7c3 	bl	44c27c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostEP6Player>
  55636c:	e5993000 	ldr	r3, [r9]
  556370:	eafffdfd 	b	555b6c <_ZN13ScriptManager6updateEi+0x760>
  556374:	e3510000 	cmp	r1, #0	; 0x0
  556378:	0afffd1c 	beq	5557f0 <_ZN13ScriptManager6updateEi+0x3e4>
  55637c:	eafffeeb 	b	555f30 <_ZN13ScriptManager6updateEi+0xb24>
  556380:	e1a00006 	mov	r0, r6
  556384:	eb01dac3 	bl	5cce98 <_ZNK7Mission8getStateEv>
  556388:	e3500005 	cmp	r0, #5	; 0x5
  55638c:	0a00006c 	beq	556544 <_ZN13ScriptManager6updateEi+0x1138>
  556390:	e1a00006 	mov	r0, r6
  556394:	eb01dabf 	bl	5cce98 <_ZNK7Mission8getStateEv>
  556398:	e3500005 	cmp	r0, #5	; 0x5
  55639c:	0a000071 	beq	556568 <_ZN13ScriptManager6updateEi+0x115c>
  5563a0:	e7953008 	ldr	r3, [r5, r8]
  5563a4:	e5933000 	ldr	r3, [r3]
  5563a8:	eafffdef 	b	555b6c <_ZN13ScriptManager6updateEi+0x760>
  5563ac:	ebf8e996 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5563b0:	e1a03009 	mov	r3, r9
  5563b4:	e3031118 	movw	r1, #12568	; 0x3118
  5563b8:	e3032119 	movw	r2, #12569	; 0x3119
  5563bc:	e5900004 	ldr	r0, [r0, #4]
  5563c0:	eb019fb6 	bl	5be2a0 <_ZN16InGameTextLayout12showTutorialEiii>
  5563c4:	e7953007 	ldr	r3, [r5, r7]
  5563c8:	eafffdbf 	b	555acc <_ZN13ScriptManager6updateEi+0x6c0>
  5563cc:	e51f0654 	ldr	r0, [pc, #-1620]	; 555d80 <_ZN13ScriptManager6updateEi+0x974>
  5563d0:	e3073af4 	movw	r3, #31476	; 0x7af4
  5563d4:	e3403001 	movt	r3, #1	; 0x1
  5563d8:	e3a01000 	mov	r1, #0	; 0x0
  5563dc:	e3a02001 	mov	r2, #1	; 0x1
  5563e0:	e7950000 	ldr	r0, [r5, r0]
  5563e4:	e5900000 	ldr	r0, [r0]
  5563e8:	e7900003 	ldr	r0, [r0, r3]
  5563ec:	ebfb9fbc 	bl	43e2e4 <_ZN15CControlManager11exitSnipingEbb>
  5563f0:	eafffd5d 	b	55596c <_ZN13ScriptManager6updateEi+0x560>
  5563f4:	e3510000 	cmp	r1, #0	; 0x0
  5563f8:	0afffd3b 	beq	5558ec <_ZN13ScriptManager6updateEi+0x4e0>
  5563fc:	eafffdc5 	b	555b18 <_ZN13ScriptManager6updateEi+0x70c>
  556400:	ebfc2aa5 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  556404:	e5941004 	ldr	r1, [r4, #4]
  556408:	e3a02000 	mov	r2, #0	; 0x0
  55640c:	ebfc2e32 	bl	461cdc <_ZN12StoryManager16missionObjectiveEib>
  556410:	e3a03000 	mov	r3, #0	; 0x0
  556414:	e5c83010 	strb	r3, [r8, #16]
  556418:	ebf8ea00 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  55641c:	eb000332 	bl	5570ec <_ZN13ScriptManager13resumeScriptsEv>
  556420:	e5983008 	ldr	r3, [r8, #8]
  556424:	eaffff8d 	b	556260 <_ZN13ScriptManager6updateEi+0xe54>
  556428:	ebfc2a9b 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  55642c:	ebfc300d 	bl	462468 <_ZN12StoryManager12isFailurableEv>
  556430:	e3500000 	cmp	r0, #0	; 0x0
  556434:	0a00003c 	beq	55652c <_ZN13ScriptManager6updateEi+0x1120>
  556438:	ebf8eaa7 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  55643c:	e51f16c0 	ldr	r1, [pc, #-1728]	; 555d84 <_ZN13ScriptManager6updateEi+0x978>
  556440:	e3a0205f 	mov	r2, #95	; 0x5f
  556444:	e3a03001 	mov	r3, #1	; 0x1
  556448:	e08f1001 	add	r1, pc, r1
  55644c:	e1a0a000 	mov	sl, r0
  556450:	e3a00018 	mov	r0, #24	; 0x18
  556454:	ebf8d794 	bl	38c2ac <_Z11CustomAllocjPKcii>
  556458:	e1a09000 	mov	r9, r0
  55645c:	ebf9a7c4 	bl	3c0374 <_ZN9GSFailureC1Ev>
  556460:	e1a01009 	mov	r1, r9
  556464:	e1a0000a 	mov	r0, sl
  556468:	ebf93f65 	bl	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  55646c:	ebfc2a8a 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  556470:	e5900004 	ldr	r0, [r0, #4]
  556474:	e5901014 	ldr	r1, [r0, #20]
  556478:	eb01d402 	bl	5cb488 <_ZNK7Mission7missionEi>
  55647c:	e3500000 	cmp	r0, #0	; 0x0
  556480:	0afffd3e 	beq	555980 <_ZN13ScriptManager6updateEi+0x574>
  556484:	e5903018 	ldr	r3, [r0, #24]
  556488:	e353000a 	cmp	r3, #10	; 0xa
  55648c:	1afffd3b 	bne	555980 <_ZN13ScriptManager6updateEi+0x574>
  556490:	e5903004 	ldr	r3, [r0, #4]
  556494:	e3530007 	cmp	r3, #7	; 0x7
  556498:	1afffd38 	bne	555980 <_ZN13ScriptManager6updateEi+0x574>
  55649c:	ebfc2a7e 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5564a0:	e3a01000 	mov	r1, #0	; 0x0
  5564a4:	ebfc2fed 	bl	462460 <_ZN12StoryManager13setFailurableEb>
  5564a8:	ebf8e9dc 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5564ac:	e5909708 	ldr	r9, [r0, #1800]
  5564b0:	ebfc2a79 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5564b4:	e2499001 	sub	r9, r9, #1	; 0x1
  5564b8:	e1a01009 	mov	r1, r9
  5564bc:	ebfc2fed 	bl	462478 <_ZN12StoryManager20setMaxWavesSucceededEi>
  5564c0:	ebfc2a75 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5564c4:	ebfc2ff5 	bl	4624a0 <_ZNK12StoryManager20getBestWavesSurvivedEv>
  5564c8:	e1590000 	cmp	r9, r0
  5564cc:	da00000b 	ble	556500 <_ZN13ScriptManager6updateEi+0x10f4>
  5564d0:	e28da044 	add	sl, sp, #68	; 0x44
  5564d4:	ebfc2a70 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5564d8:	e1a01009 	mov	r1, r9
  5564dc:	ebfc2fe7 	bl	462480 <_ZN12StoryManager20setBestWavesSurvivedEi>
  5564e0:	e1a0000a 	mov	r0, sl
  5564e4:	ebfc0405 	bl	457500 <_ZN8SaveGameC1Ev>
  5564e8:	ebfc17b7 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  5564ec:	e1a01000 	mov	r1, r0
  5564f0:	e1a0000a 	mov	r0, sl
  5564f4:	ebfc045b 	bl	457668 <_ZN8SaveGame13SampleAndSaveEPKc>
  5564f8:	e1a0000a 	mov	r0, sl
  5564fc:	ebfc041a 	bl	45756c <_ZN8SaveGameD1Ev>
  556500:	ebf8e941 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  556504:	e590a004 	ldr	sl, [r0, #4]
  556508:	ebfc2a63 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  55650c:	ebfc2fdd 	bl	462488 <_ZN12StoryManager21getXtraMissionCurrentEv>
  556510:	e3a01001 	mov	r1, #1	; 0x1
  556514:	e1a02000 	mov	r2, r0
  556518:	e1a0000a 	mov	r0, sl
  55651c:	eb019842 	bl	5bc62c <_ZN16InGameTextLayout23showXtraMissionCompleteEbPKN7Structs7MissionE>
  556520:	e7953008 	ldr	r3, [r5, r8]
  556524:	e5933000 	ldr	r3, [r3]
  556528:	eafffc6a 	b	5556d8 <_ZN13ScriptManager6updateEi+0x2cc>
  55652c:	ebf8e936 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  556530:	e5900004 	ldr	r0, [r0, #4]
  556534:	eb01999c 	bl	5bcbac <_ZN16InGameTextLayout30setXtraMissionCompleteSurvivalEv>
  556538:	e7953008 	ldr	r3, [r5, r8]
  55653c:	e5933000 	ldr	r3, [r3]
  556540:	eafffc64 	b	5556d8 <_ZN13ScriptManager6updateEi+0x2cc>
  556544:	ebfc2a54 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  556548:	ebfc2fa1 	bl	4623d4 <_ZN12StoryManager13protectFailedEv>
  55654c:	e3500000 	cmp	r0, #0	; 0x0
  556550:	0affff8e 	beq	556390 <_ZN13ScriptManager6updateEi+0xf84>
  556554:	e7953008 	ldr	r3, [r5, r8]
  556558:	e5932000 	ldr	r2, [r3]
  55655c:	e3822008 	orr	r2, r2, #8	; 0x8
  556560:	e5832000 	str	r2, [r3]
  556564:	eafffced 	b	555920 <_ZN13ScriptManager6updateEi+0x514>
  556568:	ebfc2a4b 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  55656c:	ebfc2fb7 	bl	462450 <_ZNK12StoryManager10isDetectedEv>
  556570:	e3500000 	cmp	r0, #0	; 0x0
  556574:	0affff89 	beq	5563a0 <_ZN13ScriptManager6updateEi+0xf94>
  556578:	e7953008 	ldr	r3, [r5, r8]
  55657c:	e5932000 	ldr	r2, [r3]
  556580:	e3822010 	orr	r2, r2, #16	; 0x10
  556584:	e5832000 	str	r2, [r3]
  556588:	eafffce4 	b	555920 <_ZN13ScriptManager6updateEi+0x514>

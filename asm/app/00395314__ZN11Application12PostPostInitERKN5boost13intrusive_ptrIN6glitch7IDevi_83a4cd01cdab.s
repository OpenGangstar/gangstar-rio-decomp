/* _ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE
 * Application::PostPostInit(boost::intrusive_ptr<glitch::IDevice> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16663
 * Address: 0x00395314  Size: 0x720
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 16663
 * Status: analysis listing
 */

00395314 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE>:
  395314:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  395318:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  39531c:	e28d6044 	add	r6, sp, #68	; 0x44
  395320:	e1a04000 	mov	r4, r0
  395324:	e1a00006 	mov	r0, r6
  395328:	e3075ae8 	movw	r5, #31464	; 0x7ae8
  39532c:	eb06c399 	bl	546198 <_Z21GetPreferredLanguagesv>
  395330:	e3a01000 	mov	r1, #0	; 0x0
  395334:	e1a00006 	mov	r0, r6
  395338:	e3405001 	movt	r5, #1	; 0x1
  39533c:	eb063b2c 	bl	523ff4 <_ZN13StringManager17GetLanguagePackIdERKSbIcSt11char_traitsIcE13GameAllocatorIcEEb>
  395340:	e3078abc 	movw	r8, #31420	; 0x7abc
  395344:	e3408001 	movt	r8, #1	; 0x1
  395348:	e1a06000 	mov	r6, r0
  39534c:	ebff739b 	bl	3721c0 <_ZN3glf20AndroidgetLangIngameEi>
  395350:	e1a01006 	mov	r1, r6
  395354:	e7940005 	ldr	r0, [r4, r5]
  395358:	eb063a8c 	bl	523d90 <_ZN13StringManager8loadPackEj>
  39535c:	e1a01006 	mov	r1, r6
  395360:	e7940005 	ldr	r0, [r4, r5]
  395364:	eb063b1f 	bl	523fe8 <_ZN13StringManager10switchPackEj>
  395368:	e7943008 	ldr	r3, [r4, r8]
  39536c:	e59f5654 	ldr	r5, [pc, #1620]	; 3959c8 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x6b4>
  395370:	e593602c 	ldr	r6, [r3, #44]
  395374:	eb06c700 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  395378:	e59f164c 	ldr	r1, [pc, #1612]	; 3959cc <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x6b8>
  39537c:	e08f5005 	add	r5, pc, r5
  395380:	e08f1001 	add	r1, pc, r1
  395384:	ebff6dab 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  395388:	e2503000 	subs	r3, r0, #0	; 0x0
  39538c:	1a0000fe 	bne	39578c <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x478>
  395390:	e7941008 	ldr	r1, [r4, r8]
  395394:	e3a02001 	mov	r2, #1	; 0x1
  395398:	e591c02c 	ldr	ip, [r1, #44]
  39539c:	e59f162c 	ldr	r1, [pc, #1580]	; 3959d0 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x6bc>
  3953a0:	e1a0000c 	mov	r0, ip
  3953a4:	e08f1001 	add	r1, pc, r1
  3953a8:	e59cc000 	ldr	ip, [ip]
  3953ac:	e1a0e00f 	mov	lr, pc
  3953b0:	e59cf020 	ldr	pc, [ip, #32]
  3953b4:	e1a00006 	mov	r0, r6
  3953b8:	eb034766 	bl	467158 <_Z18AddZipFileArchivesPN6glitch2io11IFileSystemE>
  3953bc:	ebffd5cd 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3953c0:	eb022d87 	bl	4209e4 <_ZN11CHudManager4loadEv>
  3953c4:	ebffee15 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3953c8:	eb06f85c 	bl	553540 <_ZN13ScriptManager5setupEv>
  3953cc:	ebffedb6 	bl	390aac <_ZN12EventManager11getInstanceEv>
  3953d0:	e1a01000 	mov	r1, r0
  3953d4:	e1a00004 	mov	r0, r4
  3953d8:	eb000be6 	bl	398378 <_ZN11Application17RegisterForUpdateEP10IUpdatable>
  3953dc:	ebffd5c5 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3953e0:	e1a01000 	mov	r1, r0
  3953e4:	e1a00004 	mov	r0, r4
  3953e8:	eb000be2 	bl	398378 <_ZN11Application17RegisterForUpdateEP10IUpdatable>
  3953ec:	e3073ae4 	movw	r3, #31460	; 0x7ae4
  3953f0:	e3403001 	movt	r3, #1	; 0x1
  3953f4:	e1a00004 	mov	r0, r4
  3953f8:	e7941003 	ldr	r1, [r4, r3]
  3953fc:	e3510000 	cmp	r1, #0	; 0x0
  395400:	12811004 	addne	r1, r1, #4	; 0x4
  395404:	eb000c1d 	bl	398480 <_ZN11Application25RegisterForDrawingInSceneEP9IDrawable>
  395408:	e3073abc 	movw	r3, #31420	; 0x7abc
  39540c:	e3403001 	movt	r3, #1	; 0x1
  395410:	e7943003 	ldr	r3, [r4, r3]
  395414:	e593301c 	ldr	r3, [r3, #28]
  395418:	e1a00003 	mov	r0, r3
  39541c:	e5933000 	ldr	r3, [r3]
  395420:	e1a0e00f 	mov	lr, pc
  395424:	e593f00c 	ldr	pc, [r3, #12]
  395428:	e3073b08 	movw	r3, #31496	; 0x7b08
  39542c:	e3403001 	movt	r3, #1	; 0x1
  395430:	e7840003 	str	r0, [r4, r3]
  395434:	ebff6f08 	bl	37105c <_ZN3glf11GlobalsBaseD1Ev-0x4ec>
  395438:	e59f2594 	ldr	r2, [pc, #1428]	; 3959d4 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x6c0>
  39543c:	e3073b04 	movw	r3, #31492	; 0x7b04
  395440:	e59f1590 	ldr	r1, [pc, #1424]	; 3959d8 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x6c4>
  395444:	e3403001 	movt	r3, #1	; 0x1
  395448:	e7956002 	ldr	r6, [r5, r2]
  39544c:	e08f1001 	add	r1, pc, r1
  395450:	e3a02014 	mov	r2, #20	; 0x14
  395454:	e7842003 	str	r2, [r4, r3]
  395458:	e1a00006 	mov	r0, r6
  39545c:	eb0321c0 	bl	45db64 <_ZN18AchievementManager4loadEPKc>
  395460:	e1a00006 	mov	r0, r6
  395464:	eb0322c1 	bl	45df70 <_ZN18AchievementManager4initEv>
  395468:	ebffedec 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  39546c:	eb070bc2 	bl	55837c <_ZN13ScriptManager27loadChapterStartupScriptIDsEv>
  395470:	eb032e8e 	bl	460eb0 <_ZN12StoryManager5setupEv>
  395474:	ebfff053 	bl	3915c8 <_Z14GetVideoDriverv>
  395478:	e59f355c 	ldr	r3, [pc, #1372]	; 3959dc <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x6c8>
  39547c:	e7953003 	ldr	r3, [r5, r3]
  395480:	e5933000 	ldr	r3, [r3]
  395484:	e5d3310e 	ldrb	r3, [r3, #270]
  395488:	e3530000 	cmp	r3, #0	; 0x0
  39548c:	0a000011 	beq	3954d8 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1c4>
  395490:	e5903080 	ldr	r3, [r0, #128]
  395494:	e3130001 	tst	r3, #1	; 0x1
  395498:	0a00000e 	beq	3954d8 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1c4>
  39549c:	e1a00004 	mov	r0, r4
  3954a0:	eb000163 	bl	395a34 <_ZN11Application16InitRenderTargetEv>
  3954a4:	e59f6534 	ldr	r6, [pc, #1332]	; 3959e0 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x6cc>
  3954a8:	e7953006 	ldr	r3, [r5, r6]
  3954ac:	e5933000 	ldr	r3, [r3]
  3954b0:	e3530000 	cmp	r3, #0	; 0x0
  3954b4:	0a00002f 	beq	395578 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x264>
  3954b8:	e59f3524 	ldr	r3, [pc, #1316]	; 3959e4 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x6d0>
  3954bc:	e59d4044 	ldr	r4, [sp, #68]
  3954c0:	e7953003 	ldr	r3, [r5, r3]
  3954c4:	e244400c 	sub	r4, r4, #12	; 0xc
  3954c8:	e1540003 	cmp	r4, r3
  3954cc:	1a000132 	bne	39599c <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x688>
  3954d0:	e28dd04c 	add	sp, sp, #76	; 0x4c
  3954d4:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  3954d8:	e59f3508 	ldr	r3, [pc, #1288]	; 3959e8 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x6d4>
  3954dc:	e28d0048 	add	r0, sp, #72	; 0x48
  3954e0:	e3a06000 	mov	r6, #0	; 0x0
  3954e4:	e59f7500 	ldr	r7, [pc, #1280]	; 3959ec <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x6d8>
  3954e8:	e7958003 	ldr	r8, [r5, r3]
  3954ec:	e5983000 	ldr	r3, [r8]
  3954f0:	e5886000 	str	r6, [r8]
  3954f4:	e5203024 	str	r3, [r0, #-36]!
  3954f8:	eb017d2b 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  3954fc:	e5983004 	ldr	r3, [r8, #4]
  395500:	e28d0048 	add	r0, sp, #72	; 0x48
  395504:	e5886004 	str	r6, [r8, #4]
  395508:	e5203028 	str	r3, [r0, #-40]!
  39550c:	eb017d26 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  395510:	e59f34d8 	ldr	r3, [pc, #1240]	; 3959f0 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x6dc>
  395514:	e1a01006 	mov	r1, r6
  395518:	e7958003 	ldr	r8, [r5, r3]
  39551c:	e1a00008 	mov	r0, r8
  395520:	eb018260 	bl	3f5ea8 <_ZN5boost13intrusive_ptrIN6glitch5video13IRenderTargetEEaSEPS3_>
  395524:	e2880004 	add	r0, r8, #4	; 0x4
  395528:	e1a01006 	mov	r1, r6
  39552c:	eb01825d 	bl	3f5ea8 <_ZN5boost13intrusive_ptrIN6glitch5video13IRenderTargetEEaSEPS3_>
  395530:	e7953007 	ldr	r3, [r5, r7]
  395534:	e5930000 	ldr	r0, [r3]
  395538:	e5836000 	str	r6, [r3]
  39553c:	e1500006 	cmp	r0, r6
  395540:	0a000001 	beq	39554c <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x238>
  395544:	ebffd024 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  395548:	e7953007 	ldr	r3, [r5, r7]
  39554c:	e5930004 	ldr	r0, [r3, #4]
  395550:	e3a02000 	mov	r2, #0	; 0x0
  395554:	e5832004 	str	r2, [r3, #4]
  395558:	e1500002 	cmp	r0, r2
  39555c:	0affffd0 	beq	3954a4 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x190>
  395560:	e59f6478 	ldr	r6, [pc, #1144]	; 3959e0 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x6cc>
  395564:	ebffd01c 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  395568:	e7953006 	ldr	r3, [r5, r6]
  39556c:	e5933000 	ldr	r3, [r3]
  395570:	e3530000 	cmp	r3, #0	; 0x0
  395574:	1affffcf 	bne	3954b8 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1a4>
  395578:	ebfff012 	bl	3915c8 <_Z14GetVideoDriverv>
  39557c:	e3500000 	cmp	r0, #0	; 0x0
  395580:	e58d0040 	str	r0, [sp, #64]
  395584:	0a000001 	beq	395590 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x27c>
  395588:	e2800004 	add	r0, r0, #4	; 0x4
  39558c:	ebffd009 	bl	3895b8 <_ZN6glitch21intrusive_ptr_add_refEPKNS_21IReferenceCountedBaseE>
  395590:	e3073abc 	movw	r3, #31420	; 0x7abc
  395594:	e3403001 	movt	r3, #1	; 0x1
  395598:	e7943003 	ldr	r3, [r4, r3]
  39559c:	e593002c 	ldr	r0, [r3, #44]
  3955a0:	e3500000 	cmp	r0, #0	; 0x0
  3955a4:	e58d003c 	str	r0, [sp, #60]
  3955a8:	0a000001 	beq	3955b4 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x2a0>
  3955ac:	e2800004 	add	r0, r0, #4	; 0x4
  3955b0:	ebffd000 	bl	3895b8 <_ZN6glitch21intrusive_ptr_add_refEPKNS_21IReferenceCountedBaseE>
  3955b4:	e3073abc 	movw	r3, #31420	; 0x7abc
  3955b8:	e3403001 	movt	r3, #1	; 0x1
  3955bc:	e7943003 	ldr	r3, [r4, r3]
  3955c0:	e5930020 	ldr	r0, [r3, #32]
  3955c4:	e3500000 	cmp	r0, #0	; 0x0
  3955c8:	e58d0038 	str	r0, [sp, #56]
  3955cc:	0a000001 	beq	3955d8 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x2c4>
  3955d0:	e2800004 	add	r0, r0, #4	; 0x4
  3955d4:	ebffcff7 	bl	3895b8 <_ZN6glitch21intrusive_ptr_add_refEPKNS_21IReferenceCountedBaseE>
  3955d8:	e3073abc 	movw	r3, #31420	; 0x7abc
  3955dc:	e3a02000 	mov	r2, #0	; 0x0
  3955e0:	e3403001 	movt	r3, #1	; 0x1
  3955e4:	e58d2034 	str	r2, [sp, #52]
  3955e8:	e7943003 	ldr	r3, [r4, r3]
  3955ec:	e5930010 	ldr	r0, [r3, #16]
  3955f0:	e1500002 	cmp	r0, r2
  3955f4:	e58d0030 	str	r0, [sp, #48]
  3955f8:	0a000001 	beq	395604 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x2f0>
  3955fc:	e2800004 	add	r0, r0, #4	; 0x4
  395600:	ebffcfec 	bl	3895b8 <_ZN6glitch21intrusive_ptr_add_refEPKNS_21IReferenceCountedBaseE>
  395604:	e59f13e8 	ldr	r1, [pc, #1000]	; 3959f4 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x6e0>
  395608:	e30027ab 	movw	r2, #1963	; 0x7ab
  39560c:	e3a03001 	mov	r3, #1	; 0x1
  395610:	e3a00f5e 	mov	r0, #376	; 0x178
  395614:	e08f1001 	add	r1, pc, r1
  395618:	ebffdb23 	bl	38c2ac <_Z11CustomAllocjPKcii>
  39561c:	e28d3038 	add	r3, sp, #56	; 0x38
  395620:	e28d1040 	add	r1, sp, #64	; 0x40
  395624:	e28d203c 	add	r2, sp, #60	; 0x3c
  395628:	e28dc034 	add	ip, sp, #52	; 0x34
  39562c:	e58dc000 	str	ip, [sp]
  395630:	e28dc030 	add	ip, sp, #48	; 0x30
  395634:	e58dc004 	str	ip, [sp, #4]
  395638:	e1a04000 	mov	r4, r0
  39563c:	eb0353a9 	bl	46a4e8 <_ZN19CCustomSceneManagerC1ERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INS2_5scene10IMeshCacheEEERKNS1_INSD_15IGUIEnvironmentEEE>
  395640:	e59d0030 	ldr	r0, [sp, #48]
  395644:	e7953006 	ldr	r3, [r5, r6]
  395648:	e3500000 	cmp	r0, #0	; 0x0
  39564c:	e5834000 	str	r4, [r3]
  395650:	0a000000 	beq	395658 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x344>
  395654:	ebffcfe0 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  395658:	e59d0034 	ldr	r0, [sp, #52]
  39565c:	e3500000 	cmp	r0, #0	; 0x0
  395660:	0a000000 	beq	395668 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x354>
  395664:	ebffcfdc 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  395668:	e59d0038 	ldr	r0, [sp, #56]
  39566c:	e3500000 	cmp	r0, #0	; 0x0
  395670:	0a000000 	beq	395678 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x364>
  395674:	ebffcfd8 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  395678:	e59d003c 	ldr	r0, [sp, #60]
  39567c:	e3500000 	cmp	r0, #0	; 0x0
  395680:	0a000000 	beq	395688 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x374>
  395684:	ebffcfd4 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  395688:	e59d0040 	ldr	r0, [sp, #64]
  39568c:	e3500000 	cmp	r0, #0	; 0x0
  395690:	0a000000 	beq	395698 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x384>
  395694:	ebffcfd0 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  395698:	e59f1358 	ldr	r1, [pc, #856]	; 3959f8 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x6e4>
  39569c:	e30027ac 	movw	r2, #1964	; 0x7ac
  3956a0:	e3a03001 	mov	r3, #1	; 0x1
  3956a4:	e3a00fda 	mov	r0, #872	; 0x368
  3956a8:	e08f1001 	add	r1, pc, r1
  3956ac:	eddf7ac3 	flds	s15, [pc, #780]
  3956b0:	ed9f7ac3 	flds	s14, [pc, #780]
  3956b4:	edcd7a03 	fsts	s15, [sp, #12]
  3956b8:	ed8d7a04 	fsts	s14, [sp, #16]
  3956bc:	edcd7a05 	fsts	s15, [sp, #20]
  3956c0:	edcd7a06 	fsts	s15, [sp, #24]
  3956c4:	edcd7a07 	fsts	s15, [sp, #28]
  3956c8:	edcd7a02 	fsts	s15, [sp, #8]
  3956cc:	ebffdaf6 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3956d0:	e3a0c000 	mov	ip, #0	; 0x0
  3956d4:	e28d2014 	add	r2, sp, #20	; 0x14
  3956d8:	e1a0100c 	mov	r1, ip
  3956dc:	e28d3008 	add	r3, sp, #8	; 0x8
  3956e0:	e58dc000 	str	ip, [sp]
  3956e4:	e28d402c 	add	r4, sp, #44	; 0x2c
  3956e8:	e1a07000 	mov	r7, r0
  3956ec:	eb0bada9 	bl	680d98 <_ZN6glitch5scene16CCameraSceneNodeC1EiRKNS_4core8vector3dIfEES6_b>
  3956f0:	e59f3304 	ldr	r3, [pc, #772]	; 3959fc <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x6e8>
  3956f4:	e7958006 	ldr	r8, [r5, r6]
  3956f8:	e7956003 	ldr	r6, [r5, r3]
  3956fc:	e5980000 	ldr	r0, [r8]
  395700:	e5867000 	str	r7, [r6]
  395704:	e2800004 	add	r0, r0, #4	; 0x4
  395708:	eb017d5a 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  39570c:	e5961000 	ldr	r1, [r6]
  395710:	e1a07000 	mov	r7, r0
  395714:	e1a00004 	mov	r0, r4
  395718:	e5973000 	ldr	r3, [r7]
  39571c:	e593a070 	ldr	sl, [r3, #112]
  395720:	eb0211a0 	bl	419da8 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1590>
  395724:	e1a01004 	mov	r1, r4
  395728:	e1a00007 	mov	r0, r7
  39572c:	e12fff3a 	blx	sl
  395730:	e1a00004 	mov	r0, r4
  395734:	eb017d61 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  395738:	e5963000 	ldr	r3, [r6]
  39573c:	e5984000 	ldr	r4, [r8]
  395740:	e3530000 	cmp	r3, #0	; 0x0
  395744:	e58d3028 	str	r3, [sp, #40]
  395748:	0a000004 	beq	395760 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x44c>
  39574c:	e5932000 	ldr	r2, [r3]
  395750:	e512000c 	ldr	r0, [r2, #-12]
  395754:	e2800004 	add	r0, r0, #4	; 0x4
  395758:	e0830000 	add	r0, r3, r0
  39575c:	ebffcf95 	bl	3895b8 <_ZN6glitch21intrusive_ptr_add_refEPKNS_21IReferenceCountedBaseE>
  395760:	e1a00004 	mov	r0, r4
  395764:	e28d1028 	add	r1, sp, #40	; 0x28
  395768:	eb0b5ea1 	bl	66d1f4 <_ZN6glitch5scene13CSceneManager15setActiveCameraERKN5boost13intrusive_ptrINS0_16ICameraSceneNodeEEE>
  39576c:	e59d3028 	ldr	r3, [sp, #40]
  395770:	e3530000 	cmp	r3, #0	; 0x0
  395774:	0affff4f 	beq	3954b8 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1a4>
  395778:	e5932000 	ldr	r2, [r3]
  39577c:	e512000c 	ldr	r0, [r2, #-12]
  395780:	e0830000 	add	r0, r3, r0
  395784:	ebffcf94 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  395788:	eaffff4a 	b	3954b8 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1a4>
  39578c:	eb038c68 	bl	478934 <_ZN21CStreamTextureManager3GetEv>
  395790:	e59030d0 	ldr	r3, [r0, #208]
  395794:	e3530003 	cmp	r3, #3	; 0x3
  395798:	0a000019 	beq	395804 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x4f0>
  39579c:	eb038c64 	bl	478934 <_ZN21CStreamTextureManager3GetEv>
  3957a0:	e590a0d0 	ldr	sl, [r0, #208]
  3957a4:	e35a0001 	cmp	sl, #1	; 0x1
  3957a8:	1affff01 	bne	3953b4 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xa0>
  3957ac:	eb06c654 	bl	547104 <_Z27AndroidGetPhoneManufacturerv>
  3957b0:	e59f1248 	ldr	r1, [pc, #584]	; 395a00 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x6ec>
  3957b4:	e08f1001 	add	r1, pc, r1
  3957b8:	e1a07000 	mov	r7, r0
  3957bc:	ebff6c9d 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  3957c0:	e2503000 	subs	r3, r0, #0	; 0x0
  3957c4:	1a00003e 	bne	3958c4 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x5b0>
  3957c8:	e59f2234 	ldr	r2, [pc, #564]	; 395a04 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x6f0>
  3957cc:	e7952002 	ldr	r2, [r5, r2]
  3957d0:	e5d27000 	ldrb	r7, [r2]
  3957d4:	e3570000 	cmp	r7, #0	; 0x0
  3957d8:	0a000049 	beq	395904 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x5f0>
  3957dc:	e7941008 	ldr	r1, [r4, r8]
  3957e0:	e1a0200a 	mov	r2, sl
  3957e4:	e591c02c 	ldr	ip, [r1, #44]
  3957e8:	e59f1218 	ldr	r1, [pc, #536]	; 395a08 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x6f4>
  3957ec:	e1a0000c 	mov	r0, ip
  3957f0:	e08f1001 	add	r1, pc, r1
  3957f4:	e59cc000 	ldr	ip, [ip]
  3957f8:	e1a0e00f 	mov	lr, pc
  3957fc:	e59cf020 	ldr	pc, [ip, #32]
  395800:	eafffeeb 	b	3953b4 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xa0>
  395804:	e59f31f8 	ldr	r3, [pc, #504]	; 395a04 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x6f0>
  395808:	e7957003 	ldr	r7, [r5, r3]
  39580c:	e5d73000 	ldrb	r3, [r7]
  395810:	e3530000 	cmp	r3, #0	; 0x0
  395814:	1a000012 	bne	395864 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x550>
  395818:	eb06c5d7 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  39581c:	e59f11e8 	ldr	r1, [pc, #488]	; 395a0c <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x6f8>
  395820:	e08f1001 	add	r1, pc, r1
  395824:	ebff6eb4 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  395828:	e3500000 	cmp	r0, #0	; 0x0
  39582c:	0a000017 	beq	395890 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x57c>
  395830:	e3070abc 	movw	r0, #31420	; 0x7abc
  395834:	e59f11d4 	ldr	r1, [pc, #468]	; 395a10 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x6fc>
  395838:	e3400001 	movt	r0, #1	; 0x1
  39583c:	e3a02001 	mov	r2, #1	; 0x1
  395840:	e08f1001 	add	r1, pc, r1
  395844:	e3a03000 	mov	r3, #0	; 0x0
  395848:	e7940000 	ldr	r0, [r4, r0]
  39584c:	e590c02c 	ldr	ip, [r0, #44]
  395850:	e1a0000c 	mov	r0, ip
  395854:	e59cc000 	ldr	ip, [ip]
  395858:	e1a0e00f 	mov	lr, pc
  39585c:	e59cf020 	ldr	pc, [ip, #32]
  395860:	eafffed3 	b	3953b4 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xa0>
  395864:	e7941008 	ldr	r1, [r4, r8]
  395868:	e3a02001 	mov	r2, #1	; 0x1
  39586c:	e3a03000 	mov	r3, #0	; 0x0
  395870:	e591c02c 	ldr	ip, [r1, #44]
  395874:	e59f1198 	ldr	r1, [pc, #408]	; 395a14 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x700>
  395878:	e1a0000c 	mov	r0, ip
  39587c:	e08f1001 	add	r1, pc, r1
  395880:	e59cc000 	ldr	ip, [ip]
  395884:	e1a0e00f 	mov	lr, pc
  395888:	e59cf020 	ldr	pc, [ip, #32]
  39588c:	eafffec8 	b	3953b4 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xa0>
  395890:	e5d73000 	ldrb	r3, [r7]
  395894:	e3530000 	cmp	r3, #0	; 0x0
  395898:	1affffe4 	bne	395830 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x51c>
  39589c:	e7941008 	ldr	r1, [r4, r8]
  3958a0:	e3a02001 	mov	r2, #1	; 0x1
  3958a4:	e591c02c 	ldr	ip, [r1, #44]
  3958a8:	e59f1168 	ldr	r1, [pc, #360]	; 395a18 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x704>
  3958ac:	e1a0000c 	mov	r0, ip
  3958b0:	e08f1001 	add	r1, pc, r1
  3958b4:	e59cc000 	ldr	ip, [ip]
  3958b8:	e1a0e00f 	mov	lr, pc
  3958bc:	e59cf020 	ldr	pc, [ip, #32]
  3958c0:	eafffebb 	b	3953b4 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xa0>
  3958c4:	e59f1150 	ldr	r1, [pc, #336]	; 395a1c <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x708>
  3958c8:	e1a00007 	mov	r0, r7
  3958cc:	e08f1001 	add	r1, pc, r1
  3958d0:	ebff6c58 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  3958d4:	e2503000 	subs	r3, r0, #0	; 0x0
  3958d8:	1a00001a 	bne	395948 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x634>
  3958dc:	e7941008 	ldr	r1, [r4, r8]
  3958e0:	e1a0200a 	mov	r2, sl
  3958e4:	e591c02c 	ldr	ip, [r1, #44]
  3958e8:	e59f1130 	ldr	r1, [pc, #304]	; 395a20 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x70c>
  3958ec:	e1a0000c 	mov	r0, ip
  3958f0:	e08f1001 	add	r1, pc, r1
  3958f4:	e59cc000 	ldr	ip, [ip]
  3958f8:	e1a0e00f 	mov	lr, pc
  3958fc:	e59cf020 	ldr	pc, [ip, #32]
  395900:	eafffeab 	b	3953b4 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xa0>
  395904:	eb06c59c 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  395908:	e59f1114 	ldr	r1, [pc, #276]	; 395a24 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x710>
  39590c:	e08f1001 	add	r1, pc, r1
  395910:	ebff6e79 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  395914:	e2503000 	subs	r3, r0, #0	; 0x0
  395918:	0a000015 	beq	395974 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x660>
  39591c:	e7941008 	ldr	r1, [r4, r8]
  395920:	e1a0200a 	mov	r2, sl
  395924:	e1a03007 	mov	r3, r7
  395928:	e591c02c 	ldr	ip, [r1, #44]
  39592c:	e59f10f4 	ldr	r1, [pc, #244]	; 395a28 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x714>
  395930:	e1a0000c 	mov	r0, ip
  395934:	e08f1001 	add	r1, pc, r1
  395938:	e59cc000 	ldr	ip, [ip]
  39593c:	e1a0e00f 	mov	lr, pc
  395940:	e59cf020 	ldr	pc, [ip, #32]
  395944:	eafffe9a 	b	3953b4 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xa0>
  395948:	e7941008 	ldr	r1, [r4, r8]
  39594c:	e1a0200a 	mov	r2, sl
  395950:	e3a03000 	mov	r3, #0	; 0x0
  395954:	e591c02c 	ldr	ip, [r1, #44]
  395958:	e59f10cc 	ldr	r1, [pc, #204]	; 395a2c <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x718>
  39595c:	e1a0000c 	mov	r0, ip
  395960:	e08f1001 	add	r1, pc, r1
  395964:	e59cc000 	ldr	ip, [ip]
  395968:	e1a0e00f 	mov	lr, pc
  39596c:	e59cf020 	ldr	pc, [ip, #32]
  395970:	eafffe8f 	b	3953b4 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xa0>
  395974:	e7941008 	ldr	r1, [r4, r8]
  395978:	e1a0200a 	mov	r2, sl
  39597c:	e591c02c 	ldr	ip, [r1, #44]
  395980:	e59f10a8 	ldr	r1, [pc, #168]	; 395a30 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x71c>
  395984:	e1a0000c 	mov	r0, ip
  395988:	e08f1001 	add	r1, pc, r1
  39598c:	e59cc000 	ldr	ip, [ip]
  395990:	e1a0e00f 	mov	lr, pc
  395994:	e59cf020 	ldr	pc, [ip, #32]
  395998:	eafffe85 	b	3953b4 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xa0>
  39599c:	e2840008 	add	r0, r4, #8	; 0x8
  3959a0:	e3e01000 	mvn	r1, #0	; 0x0
  3959a4:	eb23b94d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3959a8:	e3500000 	cmp	r0, #0	; 0x0
  3959ac:	cafffec7 	bgt	3954d0 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1bc>
  3959b0:	e1a00004 	mov	r0, r4
  3959b4:	e3a01000 	mov	r1, #0	; 0x0
  3959b8:	ebffda70 	bl	38c380 <_Z10CustomFreePvi>
  3959bc:	eafffec3 	b	3954d0 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1bc>
  3959c0:	00000000 	.word	0x00000000
  3959c4:	42c80000 	.word	0x42c80000
  3959c8:	00af0128 	.word	0x00af0128
  3959cc:	00995118 	.word	0x00995118
  3959d0:	009950dc 	.word	0x009950dc
  3959d4:	00001670 	.word	0x00001670
  3959d8:	00995150 	.word	0x00995150
  3959dc:	000019f8 	.word	0x000019f8
  3959e0:	00000618 	.word	0x00000618
  3959e4:	000041b8 	.word	0x000041b8
  3959e8:	00000848 	.word	0x00000848
  3959ec:	00000ab0 	.word	0x00000ab0
  3959f0:	000028e4 	.word	0x000028e4
  3959f4:	00994dd0 	.word	0x00994dd0
  3959f8:	00994d3c 	.word	0x00994d3c
  3959fc:	00001f5c 	.word	0x00001f5c
  395a00:	00994d2c 	.word	0x00994d2c
  395a04:	0000296c 	.word	0x0000296c
  395a08:	00994cf8 	.word	0x00994cf8
  395a0c:	00994cb8 	.word	0x00994cb8
  395a10:	00994c80 	.word	0x00994c80
  395a14:	00994c24 	.word	0x00994c24
  395a18:	00994d00 	.word	0x00994d00
  395a1c:	00994c88 	.word	0x00994c88
  395a20:	00994c70 	.word	0x00994c70
  395a24:	00994bfc 	.word	0x00994bfc
  395a28:	00994be0 	.word	0x00994be0
  395a2c:	00994c20 	.word	0x00994c20
  395a30:	00994bac 	.word	0x00994bac

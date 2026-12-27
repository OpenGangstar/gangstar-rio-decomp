/* _ZN19CCustomSceneManagerC1ERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INS2_5scene10IMeshCacheEEERKNS1_INSD_15IGUIEnvironmentEEE
 * CCustomSceneManager::CCustomSceneManager(boost::intrusive_ptr<glitch::video::IVideoDriver> const&, boost::intrusive_ptr<glitch::io::IFileSystem> const&, boost::intrusive_ptr<glitch::gui::ICursorControl> const&, boost::intrusive_ptr<glitch::scene::IMeshCache> const&, boost::intrusive_ptr<glitch::gui::IGUIEnvironment> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21574
 * Address: 0x0046a4e8  Size: 0x15c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomSceneManager; source candidate from embedded path
 * Source file candidate: CCustomSceneManager.cpp
 * Section: .text
 * Alias symbol indices: 21574
 * Status: analysis listing
 */

0046a4e8 <_ZN19CCustomSceneManagerC1ERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INS2_5scene10IMeshCacheEEERKNS1_INSD_15IGUIEnvironmentEEE>:
  46a4e8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  46a4ec:	e59f513c 	ldr	r5, [pc, #316]	; 46a630 <_ZN19CCustomSceneManagerC1ERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INS2_5scene10IMeshCacheEEERKNS1_INSD_15IGUIEnvironmentEEE+0x148>
  46a4f0:	e59f613c 	ldr	r6, [pc, #316]	; 46a634 <_ZN19CCustomSceneManagerC1ERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INS2_5scene10IMeshCacheEEERKNS1_INSD_15IGUIEnvironmentEEE+0x14c>
  46a4f4:	e1a04000 	mov	r4, r0
  46a4f8:	e08f5005 	add	r5, pc, r5
  46a4fc:	e280ce17 	add	ip, r0, #368	; 0x170
  46a500:	e59f0130 	ldr	r0, [pc, #304]	; 46a638 <_ZN19CCustomSceneManagerC1ERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INS2_5scene10IMeshCacheEEERKNS1_INSD_15IGUIEnvironmentEEE+0x150>
  46a504:	e3a0e000 	mov	lr, #0	; 0x0
  46a508:	e7958006 	ldr	r8, [r5, r6]
  46a50c:	e1a07001 	mov	r7, r1
  46a510:	e58ce004 	str	lr, [ip, #4]
  46a514:	e284ef5b 	add	lr, r4, #364	; 0x16c
  46a518:	e7950000 	ldr	r0, [r5, r0]
  46a51c:	e24dd018 	sub	sp, sp, #24	; 0x18
  46a520:	e598c018 	ldr	ip, [r8, #24]
  46a524:	e1a0a002 	mov	sl, r2
  46a528:	e598901c 	ldr	r9, [r8, #28]
  46a52c:	e2800008 	add	r0, r0, #8	; 0x8
  46a530:	e5840170 	str	r0, [r4, #368]
  46a534:	e3002115 	movw	r2, #277	; 0x115
  46a538:	e584c16c 	str	ip, [r4, #364]
  46a53c:	e1a08003 	mov	r8, r3
  46a540:	e51cc00c 	ldr	ip, [ip, #-12]
  46a544:	e3a03001 	mov	r3, #1	; 0x1
  46a548:	e59f10ec 	ldr	r1, [pc, #236]	; 46a63c <_ZN19CCustomSceneManagerC1ERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INS2_5scene10IMeshCacheEEERKNS1_INSD_15IGUIEnvironmentEEE+0x154>
  46a54c:	e3a00064 	mov	r0, #100	; 0x64
  46a550:	e78e900c 	str	r9, [lr, ip]
  46a554:	e08f1001 	add	r1, pc, r1
  46a558:	ebfc8753 	bl	38c2ac <_Z11CustomAllocjPKcii>
  46a55c:	e1a09000 	mov	r9, r0
  46a560:	ebffeedf 	bl	4660e4 <_ZN13CCustomCullerC1Ev>
  46a564:	e3590000 	cmp	r9, #0	; 0x0
  46a568:	e58d9014 	str	r9, [sp, #20]
  46a56c:	0a000002 	beq	46a57c <_ZN19CCustomSceneManagerC1ERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INS2_5scene10IMeshCacheEEERKNS1_INSD_15IGUIEnvironmentEEE+0x94>
  46a570:	e2890004 	add	r0, r9, #4	; 0x4
  46a574:	e3a01001 	mov	r1, #1	; 0x1
  46a578:	ebfc71b0 	bl	386c40 <__aeabi_uwrite8+0x610>
  46a57c:	e59dc038 	ldr	ip, [sp, #56]
  46a580:	e1a02007 	mov	r2, r7
  46a584:	e7951006 	ldr	r1, [r5, r6]
  46a588:	e1a0300a 	mov	r3, sl
  46a58c:	e1a00004 	mov	r0, r4
  46a590:	e98d1100 	stmib	sp, {r8, ip}
  46a594:	e2811004 	add	r1, r1, #4	; 0x4
  46a598:	e59dc03c 	ldr	ip, [sp, #60]
  46a59c:	e58dc00c 	str	ip, [sp, #12]
  46a5a0:	e28dc014 	add	ip, sp, #20	; 0x14
  46a5a4:	e58dc000 	str	ip, [sp]
  46a5a8:	eb0804c4 	bl	66b8c0 <_ZN6glitch5scene13CSceneManagerC2ERKN5boost13intrusive_ptrINS_5video12IVideoDriverEEERKNS3_INS_2io11IFileSystemEEERKNS3_INS0_7ICullerEEERKNS3_INS_3gui14ICursorControlEEERKNS3_INS0_10IMeshCacheEEERKNS3_INSI_15IGUIEnvironmentEEE>
  46a5ac:	e59d0014 	ldr	r0, [sp, #20]
  46a5b0:	e3500000 	cmp	r0, #0	; 0x0
  46a5b4:	0a000000 	beq	46a5bc <_ZN19CCustomSceneManagerC1ERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INS2_5scene10IMeshCacheEEERKNS1_INSD_15IGUIEnvironmentEEE+0xd4>
  46a5b8:	ebfc7c07 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46a5bc:	e3a02f59 	mov	r2, #356	; 0x164
  46a5c0:	e59f3078 	ldr	r3, [pc, #120]	; 46a640 <_ZN19CCustomSceneManagerC1ERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INS2_5scene10IMeshCacheEEERKNS1_INSD_15IGUIEnvironmentEEE+0x158>
  46a5c4:	e3e01000 	mvn	r1, #0	; 0x0
  46a5c8:	eddf7a17 	flds	s15, [pc, #92]
  46a5cc:	e18410b2 	strh	r1, [r4, r2]
  46a5d0:	e3002166 	movw	r2, #358	; 0x166
  46a5d4:	e7953003 	ldr	r3, [r5, r3]
  46a5d8:	e1a00004 	mov	r0, r4
  46a5dc:	e18410b2 	strh	r1, [r4, r2]
  46a5e0:	e3a02f5a 	mov	r2, #360	; 0x168
  46a5e4:	e18410b2 	strh	r1, [r4, r2]
  46a5e8:	e3a02000 	mov	r2, #0	; 0x0
  46a5ec:	e28310bc 	add	r1, r3, #188	; 0xbc
  46a5f0:	e5842154 	str	r2, [r4, #340]
  46a5f4:	e5842140 	str	r2, [r4, #320]
  46a5f8:	edc47a58 	fsts	s15, [r4, #352]
  46a5fc:	e5842144 	str	r2, [r4, #324]
  46a600:	edc47a56 	fsts	s15, [r4, #344]
  46a604:	e5842148 	str	r2, [r4, #328]
  46a608:	edc47a57 	fsts	s15, [r4, #348]
  46a60c:	e584214c 	str	r2, [r4, #332]
  46a610:	e2832010 	add	r2, r3, #16	; 0x10
  46a614:	e5841170 	str	r1, [r4, #368]
  46a618:	e283309c 	add	r3, r3, #156	; 0x9c
  46a61c:	e5842000 	str	r2, [r4]
  46a620:	e584316c 	str	r3, [r4, #364]
  46a624:	e28dd018 	add	sp, sp, #24	; 0x18
  46a628:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  46a62c:	00000000 	.word	0x00000000
  46a630:	00a1afac 	.word	0x00a1afac
  46a634:	000036ec 	.word	0x000036ec
  46a638:	00002b58 	.word	0x00002b58
  46a63c:	008cd82c 	.word	0x008cd82c
  46a640:	00003ddc 	.word	0x00003ddc

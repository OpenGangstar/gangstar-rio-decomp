/* _ZN19CCustomSceneManagerC2ERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INS2_5scene10IMeshCacheEEERKNS1_INSD_15IGUIEnvironmentEEE
 * CCustomSceneManager::CCustomSceneManager(boost::intrusive_ptr<glitch::video::IVideoDriver> const&, boost::intrusive_ptr<glitch::io::IFileSystem> const&, boost::intrusive_ptr<glitch::gui::ICursorControl> const&, boost::intrusive_ptr<glitch::scene::IMeshCache> const&, boost::intrusive_ptr<glitch::gui::IGUIEnvironment> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11078
 * Address: 0x0046a3d4  Size: 0x114
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomSceneManager; source candidate from embedded path
 * Source file candidate: CCustomSceneManager.cpp
 * Section: .text
 * Alias symbol indices: 11078
 * Status: analysis listing
 */

0046a3d4 <_ZN19CCustomSceneManagerC2ERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INS2_5scene10IMeshCacheEEERKNS1_INSD_15IGUIEnvironmentEEE>:
  46a3d4:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  46a3d8:	e1a05001 	mov	r5, r1
  46a3dc:	e59f1100 	ldr	r1, [pc, #256]	; 46a4e4 <_ZN19CCustomSceneManagerC2ERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INS2_5scene10IMeshCacheEEERKNS1_INSD_15IGUIEnvironmentEEE+0x110>
  46a3e0:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  46a3e4:	e1a04000 	mov	r4, r0
  46a3e8:	e1a06002 	mov	r6, r2
  46a3ec:	e08f1001 	add	r1, pc, r1
  46a3f0:	e3002115 	movw	r2, #277	; 0x115
  46a3f4:	e1a08003 	mov	r8, r3
  46a3f8:	e3a00064 	mov	r0, #100	; 0x64
  46a3fc:	e3a03001 	mov	r3, #1	; 0x1
  46a400:	e2857004 	add	r7, r5, #4	; 0x4
  46a404:	ebfc87a8 	bl	38c2ac <_Z11CustomAllocjPKcii>
  46a408:	e1a0a000 	mov	sl, r0
  46a40c:	ebffef34 	bl	4660e4 <_ZN13CCustomCullerC1Ev>
  46a410:	e35a0000 	cmp	sl, #0	; 0x0
  46a414:	e58da014 	str	sl, [sp, #20]
  46a418:	0a000002 	beq	46a428 <_ZN19CCustomSceneManagerC2ERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INS2_5scene10IMeshCacheEEERKNS1_INSD_15IGUIEnvironmentEEE+0x54>
  46a41c:	e28a0004 	add	r0, sl, #4	; 0x4
  46a420:	e3a01001 	mov	r1, #1	; 0x1
  46a424:	ebfc7205 	bl	386c40 <__aeabi_uwrite8+0x610>
  46a428:	e59dc038 	ldr	ip, [sp, #56]
  46a42c:	e1a01007 	mov	r1, r7
  46a430:	e1a02006 	mov	r2, r6
  46a434:	e1a03008 	mov	r3, r8
  46a438:	e1a00004 	mov	r0, r4
  46a43c:	e58dc004 	str	ip, [sp, #4]
  46a440:	e59dc03c 	ldr	ip, [sp, #60]
  46a444:	e58dc008 	str	ip, [sp, #8]
  46a448:	e28dc014 	add	ip, sp, #20	; 0x14
  46a44c:	e58dc000 	str	ip, [sp]
  46a450:	e59dc040 	ldr	ip, [sp, #64]
  46a454:	e58dc00c 	str	ip, [sp, #12]
  46a458:	eb080518 	bl	66b8c0 <_ZN6glitch5scene13CSceneManagerC2ERKN5boost13intrusive_ptrINS_5video12IVideoDriverEEERKNS3_INS_2io11IFileSystemEEERKNS3_INS0_7ICullerEEERKNS3_INS_3gui14ICursorControlEEERKNS3_INS0_10IMeshCacheEEERKNS3_INSI_15IGUIEnvironmentEEE>
  46a45c:	e59d0014 	ldr	r0, [sp, #20]
  46a460:	e3500000 	cmp	r0, #0	; 0x0
  46a464:	0a000000 	beq	46a46c <_ZN19CCustomSceneManagerC2ERKN5boost13intrusive_ptrIN6glitch5video12IVideoDriverEEERKNS1_INS2_2io11IFileSystemEEERKNS1_INS2_3gui14ICursorControlEEERKNS1_INS2_5scene10IMeshCacheEEERKNS1_INSD_15IGUIEnvironmentEEE+0x98>
  46a468:	ebfc7c5b 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46a46c:	e5952000 	ldr	r2, [r5]
  46a470:	eddf7a1a 	flds	s15, [pc, #104]
  46a474:	e3a03000 	mov	r3, #0	; 0x0
  46a478:	e1a00004 	mov	r0, r4
  46a47c:	e5842000 	str	r2, [r4]
  46a480:	e512200c 	ldr	r2, [r2, #-12]
  46a484:	e5951010 	ldr	r1, [r5, #16]
  46a488:	e7841002 	str	r1, [r4, r2]
  46a48c:	e5942000 	ldr	r2, [r4]
  46a490:	e5951014 	ldr	r1, [r5, #20]
  46a494:	e5122010 	ldr	r2, [r2, #-16]
  46a498:	e7841002 	str	r1, [r4, r2]
  46a49c:	e3a02f59 	mov	r2, #356	; 0x164
  46a4a0:	edc47a58 	fsts	s15, [r4, #352]
  46a4a4:	e3e01000 	mvn	r1, #0	; 0x0
  46a4a8:	e18410b2 	strh	r1, [r4, r2]
  46a4ac:	e3002166 	movw	r2, #358	; 0x166
  46a4b0:	e18410b2 	strh	r1, [r4, r2]
  46a4b4:	e3a02f5a 	mov	r2, #360	; 0x168
  46a4b8:	e18410b2 	strh	r1, [r4, r2]
  46a4bc:	edc47a56 	fsts	s15, [r4, #344]
  46a4c0:	e5843154 	str	r3, [r4, #340]
  46a4c4:	edc47a57 	fsts	s15, [r4, #348]
  46a4c8:	e5843140 	str	r3, [r4, #320]
  46a4cc:	e5843144 	str	r3, [r4, #324]
  46a4d0:	e5843148 	str	r3, [r4, #328]
  46a4d4:	e584314c 	str	r3, [r4, #332]
  46a4d8:	e28dd01c 	add	sp, sp, #28	; 0x1c
  46a4dc:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  46a4e0:	00000000 	.word	0x00000000
  46a4e4:	008cd994 	.word	0x008cd994

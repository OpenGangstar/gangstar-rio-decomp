/* _ZN14ScriptCommands10CamDefault4skipEv
 * ScriptCommands::CamDefault::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35300
 * Address: 0x0060433c  Size: 0x158
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35300
 * Status: analysis listing
 */

0060433c <_ZN14ScriptCommands10CamDefault4skipEv>:
  60433c:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  604340:	e24dd00c 	sub	sp, sp, #12	; 0xc
  604344:	e1a0a000 	mov	sl, r0
  604348:	ebfbf495 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  60434c:	e59f6134 	ldr	r6, [pc, #308]	; 604488 <_ZN14ScriptCommands10CamDefault4skipEv+0x14c>
  604350:	e3a03000 	mov	r3, #0	; 0x0
  604354:	e59f7130 	ldr	r7, [pc, #304]	; 60448c <_ZN14ScriptCommands10CamDefault4skipEv+0x150>
  604358:	e08f6006 	add	r6, pc, r6
  60435c:	e7964007 	ldr	r4, [r6, r7]
  604360:	e5803028 	str	r3, [r0, #40]
  604364:	e5943000 	ldr	r3, [r4]
  604368:	e1a00003 	mov	r0, r3
  60436c:	e5933000 	ldr	r3, [r3]
  604370:	e1a0e00f 	mov	lr, pc
  604374:	e593f140 	ldr	pc, [r3, #320]
  604378:	e2508000 	subs	r8, r0, #0	; 0x0
  60437c:	0a00000e 	beq	6043bc <_ZN14ScriptCommands10CamDefault4skipEv+0x80>
  604380:	ebf71f9b 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  604384:	e3500000 	cmp	r0, #0	; 0x0
  604388:	0a00000b 	beq	6043bc <_ZN14ScriptCommands10CamDefault4skipEv+0x80>
  60438c:	e5943000 	ldr	r3, [r4]
  604390:	e5932884 	ldr	r2, [r3, #2180]
  604394:	e3520000 	cmp	r2, #0	; 0x0
  604398:	0a000007 	beq	6043bc <_ZN14ScriptCommands10CamDefault4skipEv+0x80>
  60439c:	e30028b8 	movw	r2, #2232	; 0x8b8
  6043a0:	e18300d2 	ldrd	r0, [r3, r2]
  6043a4:	e3a02c01 	mov	r2, #256	; 0x100
  6043a8:	e3a03000 	mov	r3, #0	; 0x0
  6043ac:	e0004002 	and	r4, r0, r2
  6043b0:	e0015003 	and	r5, r1, r3
  6043b4:	e3540c01 	cmp	r4, #256	; 0x100
  6043b8:	0a000009 	beq	6043e4 <_ZN14ScriptCommands10CamDefault4skipEv+0xa8>
  6043bc:	ebfbf478 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  6043c0:	e796c007 	ldr	ip, [r6, r7]
  6043c4:	e3a02000 	mov	r2, #0	; 0x0
  6043c8:	e3a03000 	mov	r3, #0	; 0x0
  6043cc:	e1a01002 	mov	r1, r2
  6043d0:	e58d2000 	str	r2, [sp]
  6043d4:	e59c2000 	ldr	r2, [ip]
  6043d8:	ebfbf7b8 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  6043dc:	e28dd00c 	add	sp, sp, #12	; 0xc
  6043e0:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  6043e4:	e3550000 	cmp	r5, #0	; 0x0
  6043e8:	1afffff3 	bne	6043bc <_ZN14ScriptCommands10CamDefault4skipEv+0x80>
  6043ec:	e59f309c 	ldr	r3, [pc, #156]	; 604490 <_ZN14ScriptCommands10CamDefault4skipEv+0x154>
  6043f0:	e5980050 	ldr	r0, [r8, #80]
  6043f4:	e7962003 	ldr	r2, [r6, r3]
  6043f8:	e1a03300 	lsl	r3, r0, #6
  6043fc:	e5922010 	ldr	r2, [r2, #16]
  604400:	e0433180 	sub	r3, r3, r0, lsl #3
  604404:	e0823003 	add	r3, r2, r3
  604408:	e5933010 	ldr	r3, [r3, #16]
  60440c:	e3530007 	cmp	r3, #7	; 0x7
  604410:	0a000014 	beq	604468 <_ZN14ScriptCommands10CamDefault4skipEv+0x12c>
  604414:	ebff597a 	bl	5daa04 <_ZN17GameObjectManager9isJetpackEi>
  604418:	e2506000 	subs	r6, r0, #0	; 0x0
  60441c:	0a00000a 	beq	60444c <_ZN14ScriptCommands10CamDefault4skipEv+0x110>
  604420:	ebfbf45f 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  604424:	ed9a7a04 	flds	s14, [sl, #16]
  604428:	eeb87ac7 	fsitos	s14, s14
  60442c:	eddf7a14 	flds	s15, [pc, #80]
  604430:	e1a02008 	mov	r2, r8
  604434:	e3a01007 	mov	r1, #7	; 0x7
  604438:	e58d5000 	str	r5, [sp]
  60443c:	eec76a27 	fdivs	s13, s14, s15
  604440:	ee163a90 	fmrs	r3, s13
  604444:	ebfbf79d 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  604448:	eaffffe3 	b	6043dc <_ZN14ScriptCommands10CamDefault4skipEv+0xa0>
  60444c:	ebfbf454 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  604450:	e1a02008 	mov	r2, r8
  604454:	e3a01001 	mov	r1, #1	; 0x1
  604458:	e3a03000 	mov	r3, #0	; 0x0
  60445c:	e58d6000 	str	r6, [sp]
  604460:	ebfbf796 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  604464:	eaffffdc 	b	6043dc <_ZN14ScriptCommands10CamDefault4skipEv+0xa0>
  604468:	ebfbf44d 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  60446c:	e1a02008 	mov	r2, r8
  604470:	e3a01002 	mov	r1, #2	; 0x2
  604474:	e3a03000 	mov	r3, #0	; 0x0
  604478:	e58d5000 	str	r5, [sp]
  60447c:	ebfbf78f 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  604480:	eaffffd5 	b	6043dc <_ZN14ScriptCommands10CamDefault4skipEv+0xa0>
  604484:	447a0000 	.word	0x447a0000
  604488:	0088114c 	.word	0x0088114c
  60448c:	00003748 	.word	0x00003748
  604490:	00003600 	.word	0x00003600

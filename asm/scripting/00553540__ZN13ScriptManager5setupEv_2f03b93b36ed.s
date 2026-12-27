/* _ZN13ScriptManager5setupEv
 * ScriptManager::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21673
 * Address: 0x00553540  Size: 0x144
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 21673
 * Status: analysis listing
 */

00553540 <_ZN13ScriptManager5setupEv>:
  553540:	e59f1118 	ldr	r1, [pc, #280]	; 553660 <_ZN13ScriptManager5setupEv+0x120>
  553544:	e3a03001 	mov	r3, #1	; 0x1
  553548:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  55354c:	e300227f 	movw	r2, #639	; 0x27f
  553550:	e1a05000 	mov	r5, r0
  553554:	e08f1001 	add	r1, pc, r1
  553558:	e3a0002c 	mov	r0, #44	; 0x2c
  55355c:	e59f4100 	ldr	r4, [pc, #256]	; 553664 <_ZN13ScriptManager5setupEv+0x124>
  553560:	ebf8e351 	bl	38c2ac <_Z11CustomAllocjPKcii>
  553564:	e08f4004 	add	r4, pc, r4
  553568:	e1a06000 	mov	r6, r0
  55356c:	eb024f59 	bl	5e72d8 <_ZN10AnimObjectC1Ev>
  553570:	e59f30f0 	ldr	r3, [pc, #240]	; 553668 <_ZN13ScriptManager5setupEv+0x128>
  553574:	e585601c 	str	r6, [r5, #28]
  553578:	e7948003 	ldr	r8, [r4, r3]
  55357c:	e5983000 	ldr	r3, [r8]
  553580:	e3130001 	tst	r3, #1	; 0x1
  553584:	0a000024 	beq	55361c <_ZN13ScriptManager5setupEv+0xdc>
  553588:	e59f70dc 	ldr	r7, [pc, #220]	; 55366c <_ZN13ScriptManager5setupEv+0x12c>
  55358c:	e7943007 	ldr	r3, [r4, r7]
  553590:	e3a01000 	mov	r1, #0	; 0x0
  553594:	e1a02001 	mov	r2, r1
  553598:	e5930034 	ldr	r0, [r3, #52]
  55359c:	e1a03001 	mov	r3, r1
  5535a0:	e5860028 	str	r0, [r6, #40]
  5535a4:	e595001c 	ldr	r0, [r5, #28]
  5535a8:	eb024f87 	bl	5e73cc <_ZN10AnimObject11SetPositionEfff>
  5535ac:	e59f30bc 	ldr	r3, [pc, #188]	; 553670 <_ZN13ScriptManager5setupEv+0x130>
  5535b0:	e7947003 	ldr	r7, [r4, r3]
  5535b4:	e5973000 	ldr	r3, [r7]
  5535b8:	e3130001 	tst	r3, #1	; 0x1
  5535bc:	0a000005 	beq	5535d8 <_ZN13ScriptManager5setupEv+0x98>
  5535c0:	e59f60ac 	ldr	r6, [pc, #172]	; 553674 <_ZN13ScriptManager5setupEv+0x134>
  5535c4:	e7940006 	ldr	r0, [r4, r6]
  5535c8:	e1a02005 	mov	r2, r5
  5535cc:	e3a0100d 	mov	r1, #13	; 0xd
  5535d0:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  5535d4:	ea01d611 	b	5c8e20 <_ZN12EventManager6attachEiP14IEventReceiver>
  5535d8:	e1a00007 	mov	r0, r7
  5535dc:	ebf87635 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5535e0:	e3500000 	cmp	r0, #0	; 0x0
  5535e4:	0afffff5 	beq	5535c0 <_ZN13ScriptManager5setupEv+0x80>
  5535e8:	e59f6084 	ldr	r6, [pc, #132]	; 553674 <_ZN13ScriptManager5setupEv+0x134>
  5535ec:	e7948006 	ldr	r8, [r4, r6]
  5535f0:	e1a00008 	mov	r0, r8
  5535f4:	eb01d2de 	bl	5c8174 <_ZN12EventManagerC1Ev>
  5535f8:	e1a00007 	mov	r0, r7
  5535fc:	ebf876db 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  553600:	e59f3070 	ldr	r3, [pc, #112]	; 553678 <_ZN13ScriptManager5setupEv+0x138>
  553604:	e1a00008 	mov	r0, r8
  553608:	e7941003 	ldr	r1, [r4, r3]
  55360c:	e59f3068 	ldr	r3, [pc, #104]	; 55367c <_ZN13ScriptManager5setupEv+0x13c>
  553610:	e7942003 	ldr	r2, [r4, r3]
  553614:	ebf87501 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  553618:	eaffffe9 	b	5535c4 <_ZN13ScriptManager5setupEv+0x84>
  55361c:	e1a00008 	mov	r0, r8
  553620:	ebf87624 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  553624:	e3500000 	cmp	r0, #0	; 0x0
  553628:	0affffd6 	beq	553588 <_ZN13ScriptManager5setupEv+0x48>
  55362c:	e59f7038 	ldr	r7, [pc, #56]	; 55366c <_ZN13ScriptManager5setupEv+0x12c>
  553630:	e794a007 	ldr	sl, [r4, r7]
  553634:	e1a0000a 	mov	r0, sl
  553638:	ebfb332e 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  55363c:	e1a00008 	mov	r0, r8
  553640:	ebf876ca 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  553644:	e59f3034 	ldr	r3, [pc, #52]	; 553680 <_ZN13ScriptManager5setupEv+0x140>
  553648:	e1a0000a 	mov	r0, sl
  55364c:	e7941003 	ldr	r1, [r4, r3]
  553650:	e59f3024 	ldr	r3, [pc, #36]	; 55367c <_ZN13ScriptManager5setupEv+0x13c>
  553654:	e7942003 	ldr	r2, [r4, r3]
  553658:	ebf874f0 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  55365c:	eaffffca 	b	55358c <_ZN13ScriptManager5setupEv+0x4c>
  553660:	007f8648 	.word	0x007f8648
  553664:	00931f40 	.word	0x00931f40
  553668:	00002200 	.word	0x00002200
  55366c:	00002558 	.word	0x00002558
  553670:	000045cc 	.word	0x000045cc
  553674:	000007b0 	.word	0x000007b0
  553678:	000039e0 	.word	0x000039e0
  55367c:	00001838 	.word	0x00001838
  553680:	00002714 	.word	0x00002714

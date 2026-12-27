/* _ZN13ScriptManager8tearDownEv
 * ScriptManager::tearDown()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25498
 * Address: 0x00553770  Size: 0x148
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 25498
 * Status: analysis listing
 */

00553770 <_ZN13ScriptManager8tearDownEv>:
  553770:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  553774:	e1a05000 	mov	r5, r0
  553778:	e24dd004 	sub	sp, sp, #4	; 0x4
  55377c:	e59f4120 	ldr	r4, [pc, #288]	; 5538a4 <_ZN13ScriptManager8tearDownEv+0x134>
  553780:	ebffffbf 	bl	553684 <_ZN13ScriptManager6unloadEv>
  553784:	e595601c 	ldr	r6, [r5, #28]
  553788:	e08f4004 	add	r4, pc, r4
  55378c:	e3560000 	cmp	r6, #0	; 0x0
  553790:	0a000003 	beq	5537a4 <_ZN13ScriptManager8tearDownEv+0x34>
  553794:	e1a00006 	mov	r0, r6
  553798:	eb024efe 	bl	5e7398 <_ZN10AnimObjectD1Ev>
  55379c:	e1a00006 	mov	r0, r6
  5537a0:	ebf8e3af 	bl	38c664 <_ZdlPv>
  5537a4:	e3a03000 	mov	r3, #0	; 0x0
  5537a8:	e2858e45 	add	r8, r5, #1104	; 0x450
  5537ac:	e1a0b003 	mov	fp, r3
  5537b0:	e2888008 	add	r8, r8, #8	; 0x8
  5537b4:	e1a09003 	mov	r9, r3
  5537b8:	e585301c 	str	r3, [r5, #28]
  5537bc:	e4980004 	ldr	r0, [r8], #4
  5537c0:	e3500000 	cmp	r0, #0	; 0x0
  5537c4:	0a000016 	beq	553824 <_ZN13ScriptManager8tearDownEv+0xb4>
  5537c8:	e5983014 	ldr	r3, [r8, #20]
  5537cc:	e3530000 	cmp	r3, #0	; 0x0
  5537d0:	da000011 	ble	55381c <_ZN13ScriptManager8tearDownEv+0xac>
  5537d4:	e3a06000 	mov	r6, #0	; 0x0
  5537d8:	ea000000 	b	5537e0 <_ZN13ScriptManager8tearDownEv+0x70>
  5537dc:	e5180004 	ldr	r0, [r8, #-4]
  5537e0:	e7907106 	ldr	r7, [r0, r6, lsl #2]
  5537e4:	e080a106 	add	sl, r0, r6, lsl #2
  5537e8:	e2866001 	add	r6, r6, #1	; 0x1
  5537ec:	e2570000 	subs	r0, r7, #0	; 0x0
  5537f0:	0a000002 	beq	553800 <_ZN13ScriptManager8tearDownEv+0x90>
  5537f4:	ebfcbc87 	bl	482a18 <_ZN6ScriptD1Ev>
  5537f8:	e1a00007 	mov	r0, r7
  5537fc:	ebf8e398 	bl	38c664 <_ZdlPv>
  553800:	e58a9000 	str	r9, [sl]
  553804:	e5983014 	ldr	r3, [r8, #20]
  553808:	e1530006 	cmp	r3, r6
  55380c:	cafffff2 	bgt	5537dc <_ZN13ScriptManager8tearDownEv+0x6c>
  553810:	e5180004 	ldr	r0, [r8, #-4]
  553814:	e3500000 	cmp	r0, #0	; 0x0
  553818:	0a000000 	beq	553820 <_ZN13ScriptManager8tearDownEv+0xb0>
  55381c:	ebf8e392 	bl	38c66c <_ZdaPv>
  553820:	e5089004 	str	r9, [r8, #-4]
  553824:	e28bb001 	add	fp, fp, #1	; 0x1
  553828:	e35b0003 	cmp	fp, #3	; 0x3
  55382c:	1affffe2 	bne	5537bc <_ZN13ScriptManager8tearDownEv+0x4c>
  553830:	e59f3070 	ldr	r3, [pc, #112]	; 5538a8 <_ZN13ScriptManager8tearDownEv+0x138>
  553834:	e7947003 	ldr	r7, [r4, r3]
  553838:	e5973000 	ldr	r3, [r7]
  55383c:	e3130001 	tst	r3, #1	; 0x1
  553840:	0a000006 	beq	553860 <_ZN13ScriptManager8tearDownEv+0xf0>
  553844:	e59f6060 	ldr	r6, [pc, #96]	; 5538ac <_ZN13ScriptManager8tearDownEv+0x13c>
  553848:	e7940006 	ldr	r0, [r4, r6]
  55384c:	e1a02005 	mov	r2, r5
  553850:	e3a0100d 	mov	r1, #13	; 0xd
  553854:	e28dd004 	add	sp, sp, #4	; 0x4
  553858:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  55385c:	ea01d57e 	b	5c8e5c <_ZN12EventManager6detachEiP14IEventReceiver>
  553860:	e1a00007 	mov	r0, r7
  553864:	ebf87593 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  553868:	e3500000 	cmp	r0, #0	; 0x0
  55386c:	0afffff4 	beq	553844 <_ZN13ScriptManager8tearDownEv+0xd4>
  553870:	e59f6034 	ldr	r6, [pc, #52]	; 5538ac <_ZN13ScriptManager8tearDownEv+0x13c>
  553874:	e7948006 	ldr	r8, [r4, r6]
  553878:	e1a00008 	mov	r0, r8
  55387c:	eb01d23c 	bl	5c8174 <_ZN12EventManagerC1Ev>
  553880:	e1a00007 	mov	r0, r7
  553884:	ebf87639 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  553888:	e59f3020 	ldr	r3, [pc, #32]	; 5538b0 <_ZN13ScriptManager8tearDownEv+0x140>
  55388c:	e1a00008 	mov	r0, r8
  553890:	e7941003 	ldr	r1, [r4, r3]
  553894:	e59f3018 	ldr	r3, [pc, #24]	; 5538b4 <_ZN13ScriptManager8tearDownEv+0x144>
  553898:	e7942003 	ldr	r2, [r4, r3]
  55389c:	ebf8745f 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5538a0:	eaffffe8 	b	553848 <_ZN13ScriptManager8tearDownEv+0xd8>
  5538a4:	00931d1c 	.word	0x00931d1c
  5538a8:	000045cc 	.word	0x000045cc
  5538ac:	000007b0 	.word	0x000007b0
  5538b0:	000039e0 	.word	0x000039e0
  5538b4:	00001838 	.word	0x00001838

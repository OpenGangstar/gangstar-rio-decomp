/* _ZN13ScriptManager27hideLevelObjectForCinematicEP11LevelObject
 * ScriptManager::hideLevelObjectForCinematic(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15163
 * Address: 0x005595c8  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 15163
 * Status: analysis listing
 */

005595c8 <_ZN13ScriptManager27hideLevelObjectForCinematicEP11LevelObject>:
  5595c8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5595cc:	e3a01001 	mov	r1, #1	; 0x1
  5595d0:	e5903000 	ldr	r3, [r0]
  5595d4:	e1a05000 	mov	r5, r0
  5595d8:	e59f4084 	ldr	r4, [pc, #132]	; 559664 <_ZN13ScriptManager27hideLevelObjectForCinematicEP11LevelObject+0x9c>
  5595dc:	e1a0e00f 	mov	lr, pc
  5595e0:	e593f0dc 	ldr	pc, [r3, #220]
  5595e4:	e59f307c 	ldr	r3, [pc, #124]	; 559668 <_ZN13ScriptManager27hideLevelObjectForCinematicEP11LevelObject+0xa0>
  5595e8:	e08f4004 	add	r4, pc, r4
  5595ec:	e7947003 	ldr	r7, [r4, r3]
  5595f0:	e5973000 	ldr	r3, [r7]
  5595f4:	e3130001 	tst	r3, #1	; 0x1
  5595f8:	0a000008 	beq	559620 <_ZN13ScriptManager27hideLevelObjectForCinematicEP11LevelObject+0x58>
  5595fc:	e59f6068 	ldr	r6, [pc, #104]	; 55966c <_ZN13ScriptManager27hideLevelObjectForCinematicEP11LevelObject+0xa4>
  559600:	e3a0000c 	mov	r0, #12	; 0xc
  559604:	ebf8cc14 	bl	38c65c <_Znwj>
  559608:	e7941006 	ldr	r1, [r4, r6]
  55960c:	e2811e5a 	add	r1, r1, #1440	; 0x5a0
  559610:	e3700008 	cmn	r0, #8	; 0x8
  559614:	15805008 	strne	r5, [r0, #8]
  559618:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  55961c:	ea1b877f 	b	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  559620:	e1a00007 	mov	r0, r7
  559624:	ebf85e23 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  559628:	e3500000 	cmp	r0, #0	; 0x0
  55962c:	0afffff2 	beq	5595fc <_ZN13ScriptManager27hideLevelObjectForCinematicEP11LevelObject+0x34>
  559630:	e59f6034 	ldr	r6, [pc, #52]	; 55966c <_ZN13ScriptManager27hideLevelObjectForCinematicEP11LevelObject+0xa4>
  559634:	e7948006 	ldr	r8, [r4, r6]
  559638:	e1a00008 	mov	r0, r8
  55963c:	ebffdee7 	bl	5511e0 <_ZN13ScriptManagerC1Ev>
  559640:	e1a00007 	mov	r0, r7
  559644:	ebf85ec9 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  559648:	e59f3020 	ldr	r3, [pc, #32]	; 559670 <_ZN13ScriptManager27hideLevelObjectForCinematicEP11LevelObject+0xa8>
  55964c:	e1a00008 	mov	r0, r8
  559650:	e7941003 	ldr	r1, [r4, r3]
  559654:	e59f3018 	ldr	r3, [pc, #24]	; 559674 <_ZN13ScriptManager27hideLevelObjectForCinematicEP11LevelObject+0xac>
  559658:	e7942003 	ldr	r2, [r4, r3]
  55965c:	ebf85cef 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  559660:	eaffffe6 	b	559600 <_ZN13ScriptManager27hideLevelObjectForCinematicEP11LevelObject+0x38>
  559664:	0092bebc 	.word	0x0092bebc
  559668:	00001684 	.word	0x00001684
  55966c:	00000e9c 	.word	0x00000e9c
  559670:	00004830 	.word	0x00004830
  559674:	00001838 	.word	0x00001838

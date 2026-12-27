/* _ZN11Application4QuitEv
 * Application::Quit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1085
 * Address: 0x0039261c  Size: 0xe0
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 1085
 * Status: analysis listing
 */

0039261c <_ZN11Application4QuitEv>:
  39261c:	e92d4070 	push	{r4, r5, r6, lr}
  392620:	e24dd018 	sub	sp, sp, #24	; 0x18
  392624:	e28d4010 	add	r4, sp, #16	; 0x10
  392628:	e1a05000 	mov	r5, r0
  39262c:	e1a00004 	mov	r0, r4
  392630:	eb030cfa 	bl	455a20 <_ZN11PreferencesC1Ev>
  392634:	eb031323 	bl	4572c8 <_ZN11Preferences18GetDefaultFilenameEv>
  392638:	e1a01000 	mov	r1, r0
  39263c:	e1a00004 	mov	r0, r4
  392640:	eb030d24 	bl	455ad8 <_ZN11Preferences13SampleAndSaveEPKc>
  392644:	ebfffbe7 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  392648:	e3500000 	cmp	r0, #0	; 0x0
  39264c:	1a000015 	bne	3926a8 <_ZN11Application4QuitEv+0x8c>
  392650:	ebfff949 	bl	390b7c <_ZN8Tracking11getInstanceEv>
  392654:	e1a0600d 	mov	r6, sp
  392658:	eb032af9 	bl	45d244 <_ZN8Tracking13sampleAndSaveEv>
  39265c:	eb07259f 	bl	55bce0 <_ZN11TrackingLog11GetInstanceEv>
  392660:	eb072e9e 	bl	55e0e0 <_ZN11TrackingLog7SaveLogEv>
  392664:	e3073abc 	movw	r3, #31420	; 0x7abc
  392668:	e3403001 	movt	r3, #1	; 0x1
  39266c:	e7953003 	ldr	r3, [r5, r3]
  392670:	e593301c 	ldr	r3, [r3, #28]
  392674:	e1a00003 	mov	r0, r3
  392678:	e5933000 	ldr	r3, [r3]
  39267c:	e1a0e00f 	mov	lr, pc
  392680:	e593f00c 	ldr	pc, [r3, #12]
  392684:	e1a0000d 	mov	r0, sp
  392688:	eb03139c 	bl	457500 <_ZN8SaveGameC1Ev>
  39268c:	eb06d360 	bl	547414 <_Z9CloseGamev>
  392690:	e1a0000d 	mov	r0, sp
  392694:	eb0313b4 	bl	45756c <_ZN8SaveGameD1Ev>
  392698:	e1a00004 	mov	r0, r4
  39269c:	eb030cf9 	bl	455a88 <_ZN11PreferencesD1Ev>
  3926a0:	e28dd018 	add	sp, sp, #24	; 0x18
  3926a4:	e8bd8070 	pop	{r4, r5, r6, pc}
  3926a8:	eb0339fb 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3926ac:	e5900004 	ldr	r0, [r0, #4]
  3926b0:	eb08e9f8 	bl	5cce98 <_ZNK7Mission8getStateEv>
  3926b4:	e3500005 	cmp	r0, #5	; 0x5
  3926b8:	0affffe4 	beq	392650 <_ZN11Application4QuitEv+0x34>
  3926bc:	e59f3034 	ldr	r3, [pc, #52]	; 3926f8 <_ZN11Application4QuitEv+0xdc>
  3926c0:	e79f3003 	ldr	r3, [pc, r3]
  3926c4:	e5d33000 	ldrb	r3, [r3]
  3926c8:	e3530000 	cmp	r3, #0	; 0x0
  3926cc:	1affffdf 	bne	392650 <_ZN11Application4QuitEv+0x34>
  3926d0:	e28d6008 	add	r6, sp, #8	; 0x8
  3926d4:	e1a00006 	mov	r0, r6
  3926d8:	eb031388 	bl	457500 <_ZN8SaveGameC1Ev>
  3926dc:	eb03273a 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  3926e0:	e1a01000 	mov	r1, r0
  3926e4:	e1a00006 	mov	r0, r6
  3926e8:	eb0313de 	bl	457668 <_ZN8SaveGame13SampleAndSaveEPKc>
  3926ec:	e1a00006 	mov	r0, r6
  3926f0:	eb03139d 	bl	45756c <_ZN8SaveGameD1Ev>
  3926f4:	eaffffd5 	b	392650 <_ZN11Application4QuitEv+0x34>
  3926f8:	00af7480 	.word	0x00af7480

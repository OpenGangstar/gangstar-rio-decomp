/* _ZN12GSInGameMenuD1Ev
 * GSInGameMenu::~GSInGameMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25686
 * Address: 0x003c1544  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25686
 * Status: analysis listing
 */

003c1544 <_ZN12GSInGameMenuD1Ev>:
  3c1544:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3c1548:	e59f4074 	ldr	r4, [pc, #116]	; 3c15c4 <_ZN12GSInGameMenuD1Ev+0x80>
  3c154c:	e59f3074 	ldr	r3, [pc, #116]	; 3c15c8 <_ZN12GSInGameMenuD1Ev+0x84>
  3c1550:	e1a05000 	mov	r5, r0
  3c1554:	e08f4004 	add	r4, pc, r4
  3c1558:	e7943003 	ldr	r3, [r4, r3]
  3c155c:	e2833008 	add	r3, r3, #8	; 0x8
  3c1560:	e5803000 	str	r3, [r0]
  3c1564:	ebff3d28 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c1568:	e1a06000 	mov	r6, r0
  3c156c:	e5900004 	ldr	r0, [r0, #4]
  3c1570:	e3500000 	cmp	r0, #0	; 0x0
  3c1574:	0a000000 	beq	3c157c <_ZN12GSInGameMenuD1Ev+0x38>
  3c1578:	eb07f665 	bl	5bef14 <_ZN16InGameTextLayout6resumeEv>
  3c157c:	e5963018 	ldr	r3, [r6, #24]
  3c1580:	e3530000 	cmp	r3, #0	; 0x0
  3c1584:	0a000003 	beq	3c1598 <_ZN12GSInGameMenuD1Ev+0x54>
  3c1588:	e1a00003 	mov	r0, r3
  3c158c:	e5933000 	ldr	r3, [r3]
  3c1590:	e1a0e00f 	mov	lr, pc
  3c1594:	e593f004 	ldr	pc, [r3, #4]
  3c1598:	e3a07000 	mov	r7, #0	; 0x0
  3c159c:	e5867018 	str	r7, [r6, #24]
  3c15a0:	ebff3d19 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c15a4:	eb07e4f1 	bl	5ba970 <_ZN7MenuMgr19RemoveUnusedTextureEv>
  3c15a8:	e59f301c 	ldr	r3, [pc, #28]	; 3c15cc <_ZN12GSInGameMenuD1Ev+0x88>
  3c15ac:	e2850008 	add	r0, r5, #8	; 0x8
  3c15b0:	e7943003 	ldr	r3, [r4, r3]
  3c15b4:	e5c37000 	strb	r7, [r3]
  3c15b8:	eb155c8e 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  3c15bc:	e1a00005 	mov	r0, r5
  3c15c0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3c15c4:	00ac3f50 	.word	0x00ac3f50
  3c15c8:	00004394 	.word	0x00004394
  3c15cc:	00003ec8 	.word	0x00003ec8

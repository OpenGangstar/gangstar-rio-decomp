/* _ZN12GSInGameMenuD2Ev
 * GSInGameMenu::~GSInGameMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14593
 * Address: 0x003c14b8  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14593
 * Status: analysis listing
 */

003c14b8 <_ZN12GSInGameMenuD2Ev>:
  3c14b8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3c14bc:	e59f4074 	ldr	r4, [pc, #116]	; 3c1538 <_ZN12GSInGameMenuD2Ev+0x80>
  3c14c0:	e59f3074 	ldr	r3, [pc, #116]	; 3c153c <_ZN12GSInGameMenuD2Ev+0x84>
  3c14c4:	e1a05000 	mov	r5, r0
  3c14c8:	e08f4004 	add	r4, pc, r4
  3c14cc:	e7943003 	ldr	r3, [r4, r3]
  3c14d0:	e2833008 	add	r3, r3, #8	; 0x8
  3c14d4:	e5803000 	str	r3, [r0]
  3c14d8:	ebff3d4b 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c14dc:	e1a06000 	mov	r6, r0
  3c14e0:	e5900004 	ldr	r0, [r0, #4]
  3c14e4:	e3500000 	cmp	r0, #0	; 0x0
  3c14e8:	0a000000 	beq	3c14f0 <_ZN12GSInGameMenuD2Ev+0x38>
  3c14ec:	eb07f688 	bl	5bef14 <_ZN16InGameTextLayout6resumeEv>
  3c14f0:	e5963018 	ldr	r3, [r6, #24]
  3c14f4:	e3530000 	cmp	r3, #0	; 0x0
  3c14f8:	0a000003 	beq	3c150c <_ZN12GSInGameMenuD2Ev+0x54>
  3c14fc:	e1a00003 	mov	r0, r3
  3c1500:	e5933000 	ldr	r3, [r3]
  3c1504:	e1a0e00f 	mov	lr, pc
  3c1508:	e593f004 	ldr	pc, [r3, #4]
  3c150c:	e3a07000 	mov	r7, #0	; 0x0
  3c1510:	e5867018 	str	r7, [r6, #24]
  3c1514:	ebff3d3c 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3c1518:	eb07e514 	bl	5ba970 <_ZN7MenuMgr19RemoveUnusedTextureEv>
  3c151c:	e59f301c 	ldr	r3, [pc, #28]	; 3c1540 <_ZN12GSInGameMenuD2Ev+0x88>
  3c1520:	e2850008 	add	r0, r5, #8	; 0x8
  3c1524:	e7943003 	ldr	r3, [r4, r3]
  3c1528:	e5c37000 	strb	r7, [r3]
  3c152c:	eb155cb1 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  3c1530:	e1a00005 	mov	r0, r5
  3c1534:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3c1538:	00ac3fdc 	.word	0x00ac3fdc
  3c153c:	00004394 	.word	0x00004394
  3c1540:	00003ec8 	.word	0x00003ec8

/* _ZN6GSMain8MainMenuD1Ev
 * GSMain::MainMenu::~MainMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12148
 * Address: 0x003c72a4  Size: 0x138
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMain
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12148
 * Status: analysis listing
 */

003c72a4 <_ZN6GSMain8MainMenuD1Ev>:
  3c72a4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  3c72a8:	e59f4108 	ldr	r4, [pc, #264]	; 3c73b8 <_ZN6GSMain8MainMenuD1Ev+0x114>
  3c72ac:	e59f3108 	ldr	r3, [pc, #264]	; 3c73bc <_ZN6GSMain8MainMenuD1Ev+0x118>
  3c72b0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  3c72b4:	e08f4004 	add	r4, pc, r4
  3c72b8:	e1a06000 	mov	r6, r0
  3c72bc:	e3a05000 	mov	r5, #0	; 0x0
  3c72c0:	e7943003 	ldr	r3, [r4, r3]
  3c72c4:	e2833008 	add	r3, r3, #8	; 0x8
  3c72c8:	e5803000 	str	r3, [r0]
  3c72cc:	eb04e8b4 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3c72d0:	e59f20e8 	ldr	r2, [pc, #232]	; 3c73c0 <_ZN6GSMain8MainMenuD1Ev+0x11c>
  3c72d4:	e3a03000 	mov	r3, #0	; 0x0
  3c72d8:	e1a01005 	mov	r1, r5
  3c72dc:	e58d5000 	str	r5, [sp]
  3c72e0:	e7942002 	ldr	r2, [r4, r2]
  3c72e4:	e5922000 	ldr	r2, [r2]
  3c72e8:	eb04ebf4 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  3c72ec:	e59f30d0 	ldr	r3, [pc, #208]	; 3c73c4 <_ZN6GSMain8MainMenuD1Ev+0x120>
  3c72f0:	e1a01005 	mov	r1, r5
  3c72f4:	e7947003 	ldr	r7, [r4, r3]
  3c72f8:	e5970000 	ldr	r0, [r7]
  3c72fc:	ebff4715 	bl	398f58 <_ZN11Application10SetDrawAllEb>
  3c7300:	e3a01001 	mov	r1, #1	; 0x1
  3c7304:	e5970000 	ldr	r0, [r7]
  3c7308:	ebff4712 	bl	398f58 <_ZN11Application10SetDrawAllEb>
  3c730c:	e59f30b4 	ldr	r3, [pc, #180]	; 3c73c8 <_ZN6GSMain8MainMenuD1Ev+0x124>
  3c7310:	e7943003 	ldr	r3, [r4, r3]
  3c7314:	e5930000 	ldr	r0, [r3]
  3c7318:	eb05a09e 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3c731c:	ebff263f 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c7320:	e3e02000 	mvn	r2, #0	; 0x0
  3c7324:	e1a03002 	mov	r3, r2
  3c7328:	e1a01005 	mov	r1, r5
  3c732c:	eb063f17 	bl	556f90 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi>
  3c7330:	e59f3094 	ldr	r3, [pc, #148]	; 3c73cc <_ZN6GSMain8MainMenuD1Ev+0x128>
  3c7334:	e7943003 	ldr	r3, [r4, r3]
  3c7338:	e5c35000 	strb	r5, [r3]
  3c733c:	ebff2637 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c7340:	eb063f37 	bl	557024 <_ZN13ScriptManager19unlockFrozenScriptsEv>
  3c7344:	e59f2084 	ldr	r2, [pc, #132]	; 3c73d0 <_ZN6GSMain8MainMenuD1Ev+0x12c>
  3c7348:	e30f3c19 	movw	r3, #64537	; 0xfc19
  3c734c:	e34f3fff 	movt	r3, #65535	; 0xffff
  3c7350:	e7941002 	ldr	r1, [r4, r2]
  3c7354:	e59f2078 	ldr	r2, [pc, #120]	; 3c73d4 <_ZN6GSMain8MainMenuD1Ev+0x130>
  3c7358:	e5813000 	str	r3, [r1]
  3c735c:	e7942002 	ldr	r2, [r4, r2]
  3c7360:	e5823000 	str	r3, [r2]
  3c7364:	eb0266cc 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3c7368:	eb026a63 	bl	461cfc <_ZN12StoryManager20missionResumeFadeOutEv>
  3c736c:	e59f3064 	ldr	r3, [pc, #100]	; 3c73d8 <_ZN6GSMain8MainMenuD1Ev+0x134>
  3c7370:	e7943003 	ldr	r3, [r4, r3]
  3c7374:	e5c35000 	strb	r5, [r3]
  3c7378:	ebff0dde 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c737c:	eb016eba 	bl	422e6c <_ZN11CHudManager6unlockEv>
  3c7380:	ebff0ddc 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c7384:	eb016d8e 	bl	4229c4 <_ZN11CHudManager4showEv>
  3c7388:	ebffc374 	bl	3b8160 <_ZN9GS3DStuff13streamingInitEv>
  3c738c:	eb04e884 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3c7390:	e3a03001 	mov	r3, #1	; 0x1
  3c7394:	e5c03037 	strb	r3, [r0, #55]
  3c7398:	e5960010 	ldr	r0, [r6, #16]
  3c739c:	e1500005 	cmp	r0, r5
  3c73a0:	0a000001 	beq	3c73ac <_ZN6GSMain8MainMenuD1Ev+0x108>
  3c73a4:	e1a01005 	mov	r1, r5
  3c73a8:	ebff13f4 	bl	38c380 <_Z10CustomFreePvi>
  3c73ac:	e1a00006 	mov	r0, r6
  3c73b0:	e28dd00c 	add	sp, sp, #12	; 0xc
  3c73b4:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  3c73b8:	00abe1f0 	.word	0x00abe1f0
  3c73bc:	00003910 	.word	0x00003910
  3c73c0:	00003748 	.word	0x00003748
  3c73c4:	000047e0 	.word	0x000047e0
  3c73c8:	00000654 	.word	0x00000654
  3c73cc:	00000e50 	.word	0x00000e50
  3c73d0:	00000db4 	.word	0x00000db4
  3c73d4:	000015a4 	.word	0x000015a4
  3c73d8:	0000469c 	.word	0x0000469c

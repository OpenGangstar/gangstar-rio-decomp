/* _ZN6GSMain8MainMenuD2Ev
 * GSMain::MainMenu::~MainMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5853
 * Address: 0x003c716c  Size: 0x138
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMain
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5853
 * Status: analysis listing
 */

003c716c <_ZN6GSMain8MainMenuD2Ev>:
  3c716c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  3c7170:	e59f4108 	ldr	r4, [pc, #264]	; 3c7280 <_ZN6GSMain8MainMenuD2Ev+0x114>
  3c7174:	e59f3108 	ldr	r3, [pc, #264]	; 3c7284 <_ZN6GSMain8MainMenuD2Ev+0x118>
  3c7178:	e24dd00c 	sub	sp, sp, #12	; 0xc
  3c717c:	e08f4004 	add	r4, pc, r4
  3c7180:	e1a06000 	mov	r6, r0
  3c7184:	e3a05000 	mov	r5, #0	; 0x0
  3c7188:	e7943003 	ldr	r3, [r4, r3]
  3c718c:	e2833008 	add	r3, r3, #8	; 0x8
  3c7190:	e5803000 	str	r3, [r0]
  3c7194:	eb04e902 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3c7198:	e59f20e8 	ldr	r2, [pc, #232]	; 3c7288 <_ZN6GSMain8MainMenuD2Ev+0x11c>
  3c719c:	e3a03000 	mov	r3, #0	; 0x0
  3c71a0:	e1a01005 	mov	r1, r5
  3c71a4:	e58d5000 	str	r5, [sp]
  3c71a8:	e7942002 	ldr	r2, [r4, r2]
  3c71ac:	e5922000 	ldr	r2, [r2]
  3c71b0:	eb04ec42 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  3c71b4:	e59f30d0 	ldr	r3, [pc, #208]	; 3c728c <_ZN6GSMain8MainMenuD2Ev+0x120>
  3c71b8:	e1a01005 	mov	r1, r5
  3c71bc:	e7947003 	ldr	r7, [r4, r3]
  3c71c0:	e5970000 	ldr	r0, [r7]
  3c71c4:	ebff4763 	bl	398f58 <_ZN11Application10SetDrawAllEb>
  3c71c8:	e3a01001 	mov	r1, #1	; 0x1
  3c71cc:	e5970000 	ldr	r0, [r7]
  3c71d0:	ebff4760 	bl	398f58 <_ZN11Application10SetDrawAllEb>
  3c71d4:	e59f30b4 	ldr	r3, [pc, #180]	; 3c7290 <_ZN6GSMain8MainMenuD2Ev+0x124>
  3c71d8:	e7943003 	ldr	r3, [r4, r3]
  3c71dc:	e5930000 	ldr	r0, [r3]
  3c71e0:	eb05a0ec 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3c71e4:	ebff268d 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c71e8:	e3e02000 	mvn	r2, #0	; 0x0
  3c71ec:	e1a03002 	mov	r3, r2
  3c71f0:	e1a01005 	mov	r1, r5
  3c71f4:	eb063f65 	bl	556f90 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi>
  3c71f8:	e59f3094 	ldr	r3, [pc, #148]	; 3c7294 <_ZN6GSMain8MainMenuD2Ev+0x128>
  3c71fc:	e7943003 	ldr	r3, [r4, r3]
  3c7200:	e5c35000 	strb	r5, [r3]
  3c7204:	ebff2685 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c7208:	eb063f85 	bl	557024 <_ZN13ScriptManager19unlockFrozenScriptsEv>
  3c720c:	e59f2084 	ldr	r2, [pc, #132]	; 3c7298 <_ZN6GSMain8MainMenuD2Ev+0x12c>
  3c7210:	e30f3c19 	movw	r3, #64537	; 0xfc19
  3c7214:	e34f3fff 	movt	r3, #65535	; 0xffff
  3c7218:	e7941002 	ldr	r1, [r4, r2]
  3c721c:	e59f2078 	ldr	r2, [pc, #120]	; 3c729c <_ZN6GSMain8MainMenuD2Ev+0x130>
  3c7220:	e5813000 	str	r3, [r1]
  3c7224:	e7942002 	ldr	r2, [r4, r2]
  3c7228:	e5823000 	str	r3, [r2]
  3c722c:	eb02671a 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3c7230:	eb026ab1 	bl	461cfc <_ZN12StoryManager20missionResumeFadeOutEv>
  3c7234:	e59f3064 	ldr	r3, [pc, #100]	; 3c72a0 <_ZN6GSMain8MainMenuD2Ev+0x134>
  3c7238:	e7943003 	ldr	r3, [r4, r3]
  3c723c:	e5c35000 	strb	r5, [r3]
  3c7240:	ebff0e2c 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c7244:	eb016f08 	bl	422e6c <_ZN11CHudManager6unlockEv>
  3c7248:	ebff0e2a 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c724c:	eb016ddc 	bl	4229c4 <_ZN11CHudManager4showEv>
  3c7250:	ebffc3c2 	bl	3b8160 <_ZN9GS3DStuff13streamingInitEv>
  3c7254:	eb04e8d2 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3c7258:	e3a03001 	mov	r3, #1	; 0x1
  3c725c:	e5c03037 	strb	r3, [r0, #55]
  3c7260:	e5960010 	ldr	r0, [r6, #16]
  3c7264:	e1500005 	cmp	r0, r5
  3c7268:	0a000001 	beq	3c7274 <_ZN6GSMain8MainMenuD2Ev+0x108>
  3c726c:	e1a01005 	mov	r1, r5
  3c7270:	ebff1442 	bl	38c380 <_Z10CustomFreePvi>
  3c7274:	e1a00006 	mov	r0, r6
  3c7278:	e28dd00c 	add	sp, sp, #12	; 0xc
  3c727c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  3c7280:	00abe328 	.word	0x00abe328
  3c7284:	00003910 	.word	0x00003910
  3c7288:	00003748 	.word	0x00003748
  3c728c:	000047e0 	.word	0x000047e0
  3c7290:	00000654 	.word	0x00000654
  3c7294:	00000e50 	.word	0x00000e50
  3c7298:	00000db4 	.word	0x00000db4
  3c729c:	000015a4 	.word	0x000015a4
  3c72a0:	0000469c 	.word	0x0000469c

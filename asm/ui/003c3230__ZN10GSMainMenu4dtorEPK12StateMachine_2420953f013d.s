/* _ZN10GSMainMenu4dtorEPK12StateMachine
 * GSMainMenu::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1607
 * Address: 0x003c3230  Size: 0xf8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMainMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1607
 * Status: analysis listing
 */

003c3230 <_ZN10GSMainMenu4dtorEPK12StateMachine>:
  3c3230:	e92d4070 	push	{r4, r5, r6, lr}
  3c3234:	e59f40cc 	ldr	r4, [pc, #204]	; 3c3308 <_ZN10GSMainMenu4dtorEPK12StateMachine+0xd8>
  3c3238:	eb04f8f7 	bl	50161c <_ZN13CameraManager5cleanEv>
  3c323c:	eb04f8d8 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3c3240:	e59f30c4 	ldr	r3, [pc, #196]	; 3c330c <_ZN10GSMainMenu4dtorEPK12StateMachine+0xdc>
  3c3244:	e08f4004 	add	r4, pc, r4
  3c3248:	e3a05000 	mov	r5, #0	; 0x0
  3c324c:	e7943003 	ldr	r3, [r4, r3]
  3c3250:	e5931000 	ldr	r1, [r3]
  3c3254:	eb04fb13 	bl	501ea8 <_ZN13CameraManager9setTargetEP11LevelObject>
  3c3258:	e59f30b0 	ldr	r3, [pc, #176]	; 3c3310 <_ZN10GSMainMenu4dtorEPK12StateMachine+0xe0>
  3c325c:	e1a01005 	mov	r1, r5
  3c3260:	e7946003 	ldr	r6, [r4, r3]
  3c3264:	e5960000 	ldr	r0, [r6]
  3c3268:	ebff573a 	bl	398f58 <_ZN11Application10SetDrawAllEb>
  3c326c:	e3a01001 	mov	r1, #1	; 0x1
  3c3270:	e5960000 	ldr	r0, [r6]
  3c3274:	ebff5737 	bl	398f58 <_ZN11Application10SetDrawAllEb>
  3c3278:	e59f3094 	ldr	r3, [pc, #148]	; 3c3314 <_ZN10GSMainMenu4dtorEPK12StateMachine+0xe4>
  3c327c:	e7943003 	ldr	r3, [r4, r3]
  3c3280:	e5930000 	ldr	r0, [r3]
  3c3284:	eb05b0c3 	bl	52f598 <_ZN15TouchScreenBase5clearEv>
  3c3288:	ebff3664 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c328c:	e3e02000 	mvn	r2, #0	; 0x0
  3c3290:	e1a03002 	mov	r3, r2
  3c3294:	e1a01005 	mov	r1, r5
  3c3298:	eb064f3c 	bl	556f90 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi>
  3c329c:	e59f3074 	ldr	r3, [pc, #116]	; 3c3318 <_ZN10GSMainMenu4dtorEPK12StateMachine+0xe8>
  3c32a0:	e7943003 	ldr	r3, [r4, r3]
  3c32a4:	e5c35000 	strb	r5, [r3]
  3c32a8:	ebff365c 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3c32ac:	eb064f5c 	bl	557024 <_ZN13ScriptManager19unlockFrozenScriptsEv>
  3c32b0:	e59f2064 	ldr	r2, [pc, #100]	; 3c331c <_ZN10GSMainMenu4dtorEPK12StateMachine+0xec>
  3c32b4:	e30f3c19 	movw	r3, #64537	; 0xfc19
  3c32b8:	e34f3fff 	movt	r3, #65535	; 0xffff
  3c32bc:	e7941002 	ldr	r1, [r4, r2]
  3c32c0:	e59f2058 	ldr	r2, [pc, #88]	; 3c3320 <_ZN10GSMainMenu4dtorEPK12StateMachine+0xf0>
  3c32c4:	e5813000 	str	r3, [r1]
  3c32c8:	e7942002 	ldr	r2, [r4, r2]
  3c32cc:	e5823000 	str	r3, [r2]
  3c32d0:	eb0276f1 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3c32d4:	eb027a88 	bl	461cfc <_ZN12StoryManager20missionResumeFadeOutEv>
  3c32d8:	ebff1e06 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c32dc:	eb017ee2 	bl	422e6c <_ZN11CHudManager6unlockEv>
  3c32e0:	ebff1e04 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3c32e4:	eb017db6 	bl	4229c4 <_ZN11CHudManager4showEv>
  3c32e8:	e59f3034 	ldr	r3, [pc, #52]	; 3c3324 <_ZN10GSMainMenu4dtorEPK12StateMachine+0xf4>
  3c32ec:	e7943003 	ldr	r3, [r4, r3]
  3c32f0:	e5c35000 	strb	r5, [r3]
  3c32f4:	ebffd399 	bl	3b8160 <_ZN9GS3DStuff13streamingInitEv>
  3c32f8:	eb04f8a9 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3c32fc:	e3a03001 	mov	r3, #1	; 0x1
  3c3300:	e5c03037 	strb	r3, [r0, #55]
  3c3304:	e8bd8070 	pop	{r4, r5, r6, pc}
  3c3308:	00ac2260 	.word	0x00ac2260
  3c330c:	00003748 	.word	0x00003748
  3c3310:	000047e0 	.word	0x000047e0
  3c3314:	00000654 	.word	0x00000654
  3c3318:	00000e50 	.word	0x00000e50
  3c331c:	00000db4 	.word	0x00000db4
  3c3320:	000015a4 	.word	0x000015a4
  3c3324:	0000469c 	.word	0x0000469c

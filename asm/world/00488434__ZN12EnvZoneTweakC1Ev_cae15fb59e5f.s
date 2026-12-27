/* _ZN12EnvZoneTweakC1Ev
 * EnvZoneTweak::EnvZoneTweak()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31077
 * Address: 0x00488434  Size: 0x16c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZoneTweak
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31077
 * Status: analysis listing
 */

00488434 <_ZN12EnvZoneTweakC1Ev>:
  488434:	e92d4070 	push	{r4, r5, r6, lr}
  488438:	e59f4110 	ldr	r4, [pc, #272]	; 488550 <_ZN12EnvZoneTweakC1Ev+0x11c>
  48843c:	e59f2110 	ldr	r2, [pc, #272]	; 488554 <_ZN12EnvZoneTweakC1Ev+0x120>
  488440:	e3073abc 	movw	r3, #31420	; 0x7abc
  488444:	e08f4004 	add	r4, pc, r4
  488448:	e3403001 	movt	r3, #1	; 0x1
  48844c:	e1a05000 	mov	r5, r0
  488450:	e7942002 	ldr	r2, [r4, r2]
  488454:	e5922000 	ldr	r2, [r2]
  488458:	e7926003 	ldr	r6, [r2, r3]
  48845c:	eb121954 	bl	90e9b4 <_ZN3glf8debugger9TweakableC2Ev>
  488460:	e59f30f0 	ldr	r3, [pc, #240]	; 488558 <_ZN12EnvZoneTweakC1Ev+0x124>
  488464:	e1a00005 	mov	r0, r5
  488468:	e59f10ec 	ldr	r1, [pc, #236]	; 48855c <_ZN12EnvZoneTweakC1Ev+0x128>
  48846c:	e3a02007 	mov	r2, #7	; 0x7
  488470:	e5856054 	str	r6, [r5, #84]
  488474:	e7943003 	ldr	r3, [r4, r3]
  488478:	e08f1001 	add	r1, pc, r1
  48847c:	e2833008 	add	r3, r3, #8	; 0x8
  488480:	e4803040 	str	r3, [r0], #64
  488484:	eb1f9e3f 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  488488:	e59f30d0 	ldr	r3, [pc, #208]	; 488560 <_ZN12EnvZoneTweakC1Ev+0x12c>
  48848c:	e59f10d0 	ldr	r1, [pc, #208]	; 488564 <_ZN12EnvZoneTweakC1Ev+0x130>
  488490:	e1a00005 	mov	r0, r5
  488494:	e7942003 	ldr	r2, [r4, r3]
  488498:	e08f1001 	add	r1, pc, r1
  48849c:	ebfc0ca3 	bl	38b730 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  4884a0:	e59f30c0 	ldr	r3, [pc, #192]	; 488568 <_ZN12EnvZoneTweakC1Ev+0x134>
  4884a4:	e59f10c0 	ldr	r1, [pc, #192]	; 48856c <_ZN12EnvZoneTweakC1Ev+0x138>
  4884a8:	e1a00005 	mov	r0, r5
  4884ac:	e7942003 	ldr	r2, [r4, r3]
  4884b0:	e08f1001 	add	r1, pc, r1
  4884b4:	ebfc0cd0 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  4884b8:	e59f30b0 	ldr	r3, [pc, #176]	; 488570 <_ZN12EnvZoneTweakC1Ev+0x13c>
  4884bc:	e59f10b0 	ldr	r1, [pc, #176]	; 488574 <_ZN12EnvZoneTweakC1Ev+0x140>
  4884c0:	e1a00005 	mov	r0, r5
  4884c4:	e7942003 	ldr	r2, [r4, r3]
  4884c8:	e08f1001 	add	r1, pc, r1
  4884cc:	ebfc0cca 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  4884d0:	e59f30a0 	ldr	r3, [pc, #160]	; 488578 <_ZN12EnvZoneTweakC1Ev+0x144>
  4884d4:	e59f10a0 	ldr	r1, [pc, #160]	; 48857c <_ZN12EnvZoneTweakC1Ev+0x148>
  4884d8:	e1a00005 	mov	r0, r5
  4884dc:	e7942003 	ldr	r2, [r4, r3]
  4884e0:	e08f1001 	add	r1, pc, r1
  4884e4:	ebfc0d2a 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  4884e8:	e59f3090 	ldr	r3, [pc, #144]	; 488580 <_ZN12EnvZoneTweakC1Ev+0x14c>
  4884ec:	e59f1090 	ldr	r1, [pc, #144]	; 488584 <_ZN12EnvZoneTweakC1Ev+0x150>
  4884f0:	e1a00005 	mov	r0, r5
  4884f4:	e7942003 	ldr	r2, [r4, r3]
  4884f8:	e08f1001 	add	r1, pc, r1
  4884fc:	ebfc0cbe 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  488500:	e59f3080 	ldr	r3, [pc, #128]	; 488588 <_ZN12EnvZoneTweakC1Ev+0x154>
  488504:	e59f1080 	ldr	r1, [pc, #128]	; 48858c <_ZN12EnvZoneTweakC1Ev+0x158>
  488508:	e1a00005 	mov	r0, r5
  48850c:	e7942003 	ldr	r2, [r4, r3]
  488510:	e08f1001 	add	r1, pc, r1
  488514:	ebfc0d51 	bl	38ba60 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRNS_5video6SColorE>
  488518:	e59f3070 	ldr	r3, [pc, #112]	; 488590 <_ZN12EnvZoneTweakC1Ev+0x15c>
  48851c:	e59f1070 	ldr	r1, [pc, #112]	; 488594 <_ZN12EnvZoneTweakC1Ev+0x160>
  488520:	e1a00005 	mov	r0, r5
  488524:	e7942003 	ldr	r2, [r4, r3]
  488528:	e08f1001 	add	r1, pc, r1
  48852c:	ebfc0d4b 	bl	38ba60 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRNS_5video6SColorE>
  488530:	e59f3060 	ldr	r3, [pc, #96]	; 488598 <_ZN12EnvZoneTweakC1Ev+0x164>
  488534:	e59f1060 	ldr	r1, [pc, #96]	; 48859c <_ZN12EnvZoneTweakC1Ev+0x168>
  488538:	e1a00005 	mov	r0, r5
  48853c:	e7942003 	ldr	r2, [r4, r3]
  488540:	e08f1001 	add	r1, pc, r1
  488544:	ebfc0d45 	bl	38ba60 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRNS_5video6SColorE>
  488548:	e1a00005 	mov	r0, r5
  48854c:	e8bd8070 	pop	{r4, r5, r6, pc}
  488550:	009fd060 	.word	0x009fd060
  488554:	000047e0 	.word	0x000047e0
  488558:	00003530 	.word	0x00003530
  48855c:	008b0a84 	.word	0x008b0a84
  488560:	00001200 	.word	0x00001200
  488564:	008b0a6c 	.word	0x008b0a6c
  488568:	00003158 	.word	0x00003158
  48856c:	008b0a68 	.word	0x008b0a68
  488570:	00003b98 	.word	0x00003b98
  488574:	008b0a5c 	.word	0x008b0a5c
  488578:	00003710 	.word	0x00003710
  48857c:	008b0a50 	.word	0x008b0a50
  488580:	000035e0 	.word	0x000035e0
  488584:	008b0a48 	.word	0x008b0a48
  488588:	00004978 	.word	0x00004978
  48858c:	008d8ea4 	.word	0x008d8ea4
  488590:	00002980 	.word	0x00002980
  488594:	008b0a28 	.word	0x008b0a28
  488598:	00003ac8 	.word	0x00003ac8
  48859c:	008b0a18 	.word	0x008b0a18

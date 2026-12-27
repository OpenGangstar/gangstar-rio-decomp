/* _ZN14ScriptCommands19StoryWaitCheckpoint10skipInGameEv
 * ScriptCommands::StoryWaitCheckpoint::skipInGame()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1693
 * Address: 0x006103c0  Size: 0xd4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1693
 * Status: analysis listing
 */

006103c0 <_ZN14ScriptCommands19StoryWaitCheckpoint10skipInGameEv>:
  6103c0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  6103c4:	e2801010 	add	r1, r0, #16	; 0x10
  6103c8:	e24dd014 	sub	sp, sp, #20	; 0x14
  6103cc:	e5900004 	ldr	r0, [r0, #4]
  6103d0:	ebf9c9a9 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6103d4:	e1a04000 	mov	r4, r0
  6103d8:	ebf6ef85 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  6103dc:	e3500000 	cmp	r0, #0	; 0x0
  6103e0:	0a000004 	beq	6103f8 <_ZN14ScriptCommands19StoryWaitCheckpoint10skipInGameEv+0x38>
  6103e4:	e59f30a4 	ldr	r3, [pc, #164]	; 610490 <_ZN14ScriptCommands19StoryWaitCheckpoint10skipInGameEv+0xd0>
  6103e8:	e1a01004 	mov	r1, r4
  6103ec:	e3a02000 	mov	r2, #0	; 0x0
  6103f0:	e79f0003 	ldr	r0, [pc, r3]
  6103f4:	ebff3b0e 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  6103f8:	ebf60208 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  6103fc:	e3e03000 	mvn	r3, #0	; 0x0
  610400:	e3a01000 	mov	r1, #0	; 0x0
  610404:	e3a02001 	mov	r2, #1	; 0x1
  610408:	e5803004 	str	r3, [r0, #4]
  61040c:	e1a00004 	mov	r0, r4
  610410:	ebf8403c 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  610414:	ebf6017c 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  610418:	e1a06000 	mov	r6, r0
  61041c:	e5b670fc 	ldr	r7, [r6, #252]!
  610420:	e1570006 	cmp	r7, r6
  610424:	0a000006 	beq	610444 <_ZN14ScriptCommands19StoryWaitCheckpoint10skipInGameEv+0x84>
  610428:	e5973008 	ldr	r3, [r7, #8]
  61042c:	e5975000 	ldr	r5, [r7]
  610430:	e1540003 	cmp	r4, r3
  610434:	0a00000f 	beq	610478 <_ZN14ScriptCommands19StoryWaitCheckpoint10skipInGameEv+0xb8>
  610438:	e1560005 	cmp	r6, r5
  61043c:	e1a07005 	mov	r7, r5
  610440:	1afffff8 	bne	610428 <_ZN14ScriptCommands19StoryWaitCheckpoint10skipInGameEv+0x68>
  610444:	ebf8839e 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  610448:	e28d5004 	add	r5, sp, #4	; 0x4
  61044c:	e1a01004 	mov	r1, r4
  610450:	e5943000 	ldr	r3, [r4]
  610454:	e1a06000 	mov	r6, r0
  610458:	e1a00005 	mov	r0, r5
  61045c:	e1a0e00f 	mov	lr, pc
  610460:	e593f06c 	ldr	pc, [r3, #108]
  610464:	e1a00006 	mov	r0, r6
  610468:	e1a01005 	mov	r1, r5
  61046c:	ebf883dd 	bl	4313e8 <_ZN10GPSManager23unsetMissionDestinationERKN6glitch4core8vector3dIfEE>
  610470:	e28dd014 	add	sp, sp, #20	; 0x14
  610474:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  610478:	e1a00007 	mov	r0, r7
  61047c:	eb18abed 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  610480:	e1a00007 	mov	r0, r7
  610484:	e3a01000 	mov	r1, #0	; 0x0
  610488:	ebf5efbc 	bl	38c380 <_Z10CustomFreePvi>
  61048c:	eaffffe9 	b	610438 <_ZN14ScriptCommands19StoryWaitCheckpoint10skipInGameEv+0x78>
  610490:	008786b4 	.word	0x008786b4

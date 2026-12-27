/* _ZN14ScriptCommands19StoryWaitCheckpoint6revertEv
 * ScriptCommands::StoryWaitCheckpoint::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30246
 * Address: 0x00610494  Size: 0xe4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 30246
 * Status: analysis listing
 */

00610494 <_ZN14ScriptCommands19StoryWaitCheckpoint6revertEv>:
  610494:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  610498:	e2805010 	add	r5, r0, #16	; 0x10
  61049c:	e24dd014 	sub	sp, sp, #20	; 0x14
  6104a0:	e1a04000 	mov	r4, r0
  6104a4:	e1a01005 	mov	r1, r5
  6104a8:	e5900004 	ldr	r0, [r0, #4]
  6104ac:	ebf9c972 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6104b0:	e590304c 	ldr	r3, [r0, #76]
  6104b4:	e5933010 	ldr	r3, [r3, #16]
  6104b8:	e3530016 	cmp	r3, #22	; 0x16
  6104bc:	0a000024 	beq	610554 <_ZN14ScriptCommands19StoryWaitCheckpoint6revertEv+0xc0>
  6104c0:	e1a01005 	mov	r1, r5
  6104c4:	e5940004 	ldr	r0, [r4, #4]
  6104c8:	ebf9c96b 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6104cc:	e59f30a0 	ldr	r3, [pc, #160]	; 610574 <_ZN14ScriptCommands19StoryWaitCheckpoint6revertEv+0xe0>
  6104d0:	e3a02000 	mov	r2, #0	; 0x0
  6104d4:	e1a01000 	mov	r1, r0
  6104d8:	e1a04000 	mov	r4, r0
  6104dc:	e79f0003 	ldr	r0, [pc, r3]
  6104e0:	ebff3ad3 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  6104e4:	ebf5e983 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  6104e8:	e1a00004 	mov	r0, r4
  6104ec:	e3a01000 	mov	r1, #0	; 0x0
  6104f0:	e3a02001 	mov	r2, #1	; 0x1
  6104f4:	ebf84003 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  6104f8:	ebf60143 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  6104fc:	e1a06000 	mov	r6, r0
  610500:	e5b670fc 	ldr	r7, [r6, #252]!
  610504:	e1570006 	cmp	r7, r6
  610508:	0a000006 	beq	610528 <_ZN14ScriptCommands19StoryWaitCheckpoint6revertEv+0x94>
  61050c:	e5973008 	ldr	r3, [r7, #8]
  610510:	e5975000 	ldr	r5, [r7]
  610514:	e1540003 	cmp	r4, r3
  610518:	0a00000f 	beq	61055c <_ZN14ScriptCommands19StoryWaitCheckpoint6revertEv+0xc8>
  61051c:	e1560005 	cmp	r6, r5
  610520:	e1a07005 	mov	r7, r5
  610524:	1afffff8 	bne	61050c <_ZN14ScriptCommands19StoryWaitCheckpoint6revertEv+0x78>
  610528:	ebf88365 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  61052c:	e28d5004 	add	r5, sp, #4	; 0x4
  610530:	e1a01004 	mov	r1, r4
  610534:	e5943000 	ldr	r3, [r4]
  610538:	e1a06000 	mov	r6, r0
  61053c:	e1a00005 	mov	r0, r5
  610540:	e1a0e00f 	mov	lr, pc
  610544:	e593f06c 	ldr	pc, [r3, #108]
  610548:	e1a00006 	mov	r0, r6
  61054c:	e1a01005 	mov	r1, r5
  610550:	ebf883a4 	bl	4313e8 <_ZN10GPSManager23unsetMissionDestinationERKN6glitch4core8vector3dIfEE>
  610554:	e28dd014 	add	sp, sp, #20	; 0x14
  610558:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  61055c:	e1a00007 	mov	r0, r7
  610560:	eb18abb4 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  610564:	e1a00007 	mov	r0, r7
  610568:	e3a01000 	mov	r1, #0	; 0x0
  61056c:	ebf5ef83 	bl	38c380 <_Z10CustomFreePvi>
  610570:	eaffffe9 	b	61051c <_ZN14ScriptCommands19StoryWaitCheckpoint6revertEv+0x88>
  610574:	008785c8 	.word	0x008785c8

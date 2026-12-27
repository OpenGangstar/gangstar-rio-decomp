/* _ZN14ScriptCommands19StoryWaitCheckpoint4skipEv
 * ScriptCommands::StoryWaitCheckpoint::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10490
 * Address: 0x006102cc  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 10490
 * Status: analysis listing
 */

006102cc <_ZN14ScriptCommands19StoryWaitCheckpoint4skipEv>:
  6102cc:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  6102d0:	e5903004 	ldr	r3, [r0, #4]
  6102d4:	e24dd014 	sub	sp, sp, #20	; 0x14
  6102d8:	e5934018 	ldr	r4, [r3, #24]
  6102dc:	e1a00004 	mov	r0, r4
  6102e0:	ebf6efc3 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  6102e4:	e3500000 	cmp	r0, #0	; 0x0
  6102e8:	0a000004 	beq	610300 <_ZN14ScriptCommands19StoryWaitCheckpoint4skipEv+0x34>
  6102ec:	e59f30c4 	ldr	r3, [pc, #196]	; 6103b8 <_ZN14ScriptCommands19StoryWaitCheckpoint4skipEv+0xec>
  6102f0:	e1a01004 	mov	r1, r4
  6102f4:	e3a02000 	mov	r2, #0	; 0x0
  6102f8:	e79f0003 	ldr	r0, [pc, r3]
  6102fc:	ebff3b4c 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  610300:	e59f30b4 	ldr	r3, [pc, #180]	; 6103bc <_ZN14ScriptCommands19StoryWaitCheckpoint4skipEv+0xf0>
  610304:	e1a01004 	mov	r1, r4
  610308:	e79f3003 	ldr	r3, [pc, r3]
  61030c:	e5933000 	ldr	r3, [r3]
  610310:	e1a00003 	mov	r0, r3
  610314:	e5933000 	ldr	r3, [r3]
  610318:	e1a0e00f 	mov	lr, pc
  61031c:	e593f088 	ldr	pc, [r3, #136]
  610320:	ebf6023e 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  610324:	e3e03000 	mvn	r3, #0	; 0x0
  610328:	e3a01000 	mov	r1, #0	; 0x0
  61032c:	e3a02001 	mov	r2, #1	; 0x1
  610330:	e5803004 	str	r3, [r0, #4]
  610334:	e1a00004 	mov	r0, r4
  610338:	ebf84072 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  61033c:	ebf601b2 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  610340:	e1a06000 	mov	r6, r0
  610344:	e5b670fc 	ldr	r7, [r6, #252]!
  610348:	e1570006 	cmp	r7, r6
  61034c:	0a000006 	beq	61036c <_ZN14ScriptCommands19StoryWaitCheckpoint4skipEv+0xa0>
  610350:	e5973008 	ldr	r3, [r7, #8]
  610354:	e5975000 	ldr	r5, [r7]
  610358:	e1540003 	cmp	r4, r3
  61035c:	0a00000f 	beq	6103a0 <_ZN14ScriptCommands19StoryWaitCheckpoint4skipEv+0xd4>
  610360:	e1560005 	cmp	r6, r5
  610364:	e1a07005 	mov	r7, r5
  610368:	1afffff8 	bne	610350 <_ZN14ScriptCommands19StoryWaitCheckpoint4skipEv+0x84>
  61036c:	ebf883d4 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  610370:	e28d5004 	add	r5, sp, #4	; 0x4
  610374:	e1a01004 	mov	r1, r4
  610378:	e5943000 	ldr	r3, [r4]
  61037c:	e1a06000 	mov	r6, r0
  610380:	e1a00005 	mov	r0, r5
  610384:	e1a0e00f 	mov	lr, pc
  610388:	e593f06c 	ldr	pc, [r3, #108]
  61038c:	e1a00006 	mov	r0, r6
  610390:	e1a01005 	mov	r1, r5
  610394:	ebf88413 	bl	4313e8 <_ZN10GPSManager23unsetMissionDestinationERKN6glitch4core8vector3dIfEE>
  610398:	e28dd014 	add	sp, sp, #20	; 0x14
  61039c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  6103a0:	e1a00007 	mov	r0, r7
  6103a4:	eb18ac23 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  6103a8:	e1a00007 	mov	r0, r7
  6103ac:	e3a01000 	mov	r1, #0	; 0x0
  6103b0:	ebf5eff2 	bl	38c380 <_Z10CustomFreePvi>
  6103b4:	eaffffe9 	b	610360 <_ZN14ScriptCommands19StoryWaitCheckpoint4skipEv+0x94>
  6103b8:	008787ac 	.word	0x008787ac
  6103bc:	008788e4 	.word	0x008788e4

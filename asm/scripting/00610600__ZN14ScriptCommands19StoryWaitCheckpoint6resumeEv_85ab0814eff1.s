/* _ZN14ScriptCommands19StoryWaitCheckpoint6resumeEv
 * ScriptCommands::StoryWaitCheckpoint::resume()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4936
 * Address: 0x00610600  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 4936
 * Status: analysis listing
 */

00610600 <_ZN14ScriptCommands19StoryWaitCheckpoint6resumeEv>:
  610600:	e92d4070 	push	{r4, r5, r6, lr}
  610604:	e5d0301c 	ldrb	r3, [r0, #28]
  610608:	e24dd010 	sub	sp, sp, #16	; 0x10
  61060c:	e3530000 	cmp	r3, #0	; 0x0
  610610:	0a000002 	beq	610620 <_ZN14ScriptCommands19StoryWaitCheckpoint6resumeEv+0x20>
  610614:	e5d0301d 	ldrb	r3, [r0, #29]
  610618:	e3530000 	cmp	r3, #0	; 0x0
  61061c:	1a000001 	bne	610628 <_ZN14ScriptCommands19StoryWaitCheckpoint6resumeEv+0x28>
  610620:	e28dd010 	add	sp, sp, #16	; 0x10
  610624:	e8bd8070 	pop	{r4, r5, r6, pc}
  610628:	e2801010 	add	r1, r0, #16	; 0x10
  61062c:	e5900004 	ldr	r0, [r0, #4]
  610630:	ebf9c911 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  610634:	e3a01001 	mov	r1, #1	; 0x1
  610638:	e1a02001 	mov	r2, r1
  61063c:	e28d5004 	add	r5, sp, #4	; 0x4
  610640:	e1a04000 	mov	r4, r0
  610644:	ebf83faf 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  610648:	ebf600ef 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  61064c:	e1a01004 	mov	r1, r4
  610650:	ebf914ab 	bl	455904 <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject>
  610654:	e59f3034 	ldr	r3, [pc, #52]	; 610690 <_ZN14ScriptCommands19StoryWaitCheckpoint6resumeEv+0x90>
  610658:	e1a01004 	mov	r1, r4
  61065c:	e79f0003 	ldr	r0, [pc, r3]
  610660:	ebff3a4a 	bl	5def90 <_ZN17GameObjectManager6enableEP11LevelObject>
  610664:	ebf88316 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  610668:	e1a01004 	mov	r1, r4
  61066c:	e5943000 	ldr	r3, [r4]
  610670:	e1a06000 	mov	r6, r0
  610674:	e1a00005 	mov	r0, r5
  610678:	e1a0e00f 	mov	lr, pc
  61067c:	e593f06c 	ldr	pc, [r3, #108]
  610680:	e1a00006 	mov	r0, r6
  610684:	e1a01005 	mov	r1, r5
  610688:	ebf8833d 	bl	431384 <_ZN10GPSManager21setMissionDestinationERKN6glitch4core8vector3dIfEE>
  61068c:	eaffffe3 	b	610620 <_ZN14ScriptCommands19StoryWaitCheckpoint6resumeEv+0x20>
  610690:	00878448 	.word	0x00878448

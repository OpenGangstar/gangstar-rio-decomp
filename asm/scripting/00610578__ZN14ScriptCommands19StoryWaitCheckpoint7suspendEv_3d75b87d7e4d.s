/* _ZN14ScriptCommands19StoryWaitCheckpoint7suspendEv
 * ScriptCommands::StoryWaitCheckpoint::suspend()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14874
 * Address: 0x00610578  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 14874
 * Status: analysis listing
 */

00610578 <_ZN14ScriptCommands19StoryWaitCheckpoint7suspendEv>:
  610578:	e92d4070 	push	{r4, r5, r6, lr}
  61057c:	e5d0301c 	ldrb	r3, [r0, #28]
  610580:	e24dd010 	sub	sp, sp, #16	; 0x10
  610584:	e3530000 	cmp	r3, #0	; 0x0
  610588:	0a000019 	beq	6105f4 <_ZN14ScriptCommands19StoryWaitCheckpoint7suspendEv+0x7c>
  61058c:	e2801010 	add	r1, r0, #16	; 0x10
  610590:	e5900004 	ldr	r0, [r0, #4]
  610594:	ebf9c938 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  610598:	e3a02001 	mov	r2, #1	; 0x1
  61059c:	e3a01000 	mov	r1, #0	; 0x0
  6105a0:	e28d5004 	add	r5, sp, #4	; 0x4
  6105a4:	e1a04000 	mov	r4, r0
  6105a8:	ebf83fd6 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  6105ac:	ebf60116 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  6105b0:	e1a01004 	mov	r1, r4
  6105b4:	ebf914f8 	bl	45599c <_ZN7MenuMgr19ReleaseTrackingSpotEP11LevelObject>
  6105b8:	e59f303c 	ldr	r3, [pc, #60]	; 6105fc <_ZN14ScriptCommands19StoryWaitCheckpoint7suspendEv+0x84>
  6105bc:	e1a01004 	mov	r1, r4
  6105c0:	e3a02000 	mov	r2, #0	; 0x0
  6105c4:	e79f0003 	ldr	r0, [pc, r3]
  6105c8:	ebff3a99 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  6105cc:	ebf8833c 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  6105d0:	e1a01004 	mov	r1, r4
  6105d4:	e5943000 	ldr	r3, [r4]
  6105d8:	e1a06000 	mov	r6, r0
  6105dc:	e1a00005 	mov	r0, r5
  6105e0:	e1a0e00f 	mov	lr, pc
  6105e4:	e593f06c 	ldr	pc, [r3, #108]
  6105e8:	e1a00006 	mov	r0, r6
  6105ec:	e1a01005 	mov	r1, r5
  6105f0:	ebf8837c 	bl	4313e8 <_ZN10GPSManager23unsetMissionDestinationERKN6glitch4core8vector3dIfEE>
  6105f4:	e28dd010 	add	sp, sp, #16	; 0x10
  6105f8:	e8bd8070 	pop	{r4, r5, r6, pc}
  6105fc:	008784e0 	.word	0x008784e0

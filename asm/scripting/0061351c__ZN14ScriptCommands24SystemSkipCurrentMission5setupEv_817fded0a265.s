/* _ZN14ScriptCommands24SystemSkipCurrentMission5setupEv
 * ScriptCommands::SystemSkipCurrentMission::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29874
 * Address: 0x0061351c  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 29874
 * Status: analysis listing
 */

0061351c <_ZN14ScriptCommands24SystemSkipCurrentMission5setupEv>:
  61351c:	e92d4010 	push	{r4, lr}
  613520:	e24dd028 	sub	sp, sp, #40	; 0x28
  613524:	e5900004 	ldr	r0, [r0, #4]
  613528:	ebf9c044 	bl	483640 <_ZN6Script4lockEv>
  61352c:	ebf9365a 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  613530:	e5900004 	ldr	r0, [r0, #4]
  613534:	e3500000 	cmp	r0, #0	; 0x0
  613538:	0a00000f 	beq	61357c <_ZN14ScriptCommands24SystemSkipCurrentMission5setupEv+0x60>
  61353c:	e5901014 	ldr	r1, [r0, #20]
  613540:	ebfedfd0 	bl	5cb488 <_ZNK7Mission7missionEi>
  613544:	e3500000 	cmp	r0, #0	; 0x0
  613548:	0a00000b 	beq	61357c <_ZN14ScriptCommands24SystemSkipCurrentMission5setupEv+0x60>
  61354c:	ebf5f5f7 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  613550:	e59f204c 	ldr	r2, [pc, #76]	; 6135a4 <_ZN14ScriptCommands24SystemSkipCurrentMission5setupEv+0x88>
  613554:	e3a03000 	mov	r3, #0	; 0x0
  613558:	e1a0400d 	mov	r4, sp
  61355c:	e08f2002 	add	r2, pc, r2
  613560:	e1a01000 	mov	r1, r0
  613564:	e1a0000d 	mov	r0, sp
  613568:	eb00122e 	bl	617e28 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x278>
  61356c:	e1a0000d 	mov	r0, sp
  613570:	eb0c14a0 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  613574:	ebf93648 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  613578:	ebf9398a 	bl	461ba8 <_ZN12StoryManager11missionSkipEv>
  61357c:	e59f3024 	ldr	r3, [pc, #36]	; 6135a8 <_ZN14ScriptCommands24SystemSkipCurrentMission5setupEv+0x8c>
  613580:	e3001182 	movw	r1, #386	; 0x182
  613584:	e79f3003 	ldr	r3, [pc, r3]
  613588:	e5930000 	ldr	r0, [r3]
  61358c:	ebfa8613 	bl	4b4de0 <_ZN6Player6MoveToEi>
  613590:	ebf5f5a2 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  613594:	e3a01001 	mov	r1, #1	; 0x1
  613598:	ebfd1494 	bl	5587f0 <_ZN13ScriptManager16WaitForStreamingEb>
  61359c:	e28dd028 	add	sp, sp, #40	; 0x28
  6135a0:	e8bd8010 	pop	{r4, pc}
  6135a4:	00719da8 	.word	0x00719da8
  6135a8:	00875668 	.word	0x00875668

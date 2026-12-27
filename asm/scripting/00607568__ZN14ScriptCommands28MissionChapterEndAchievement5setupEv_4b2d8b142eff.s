/* _ZN14ScriptCommands28MissionChapterEndAchievement5setupEv
 * ScriptCommands::MissionChapterEndAchievement::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2402
 * Address: 0x00607568  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2402
 * Status: analysis listing
 */

00607568 <_ZN14ScriptCommands28MissionChapterEndAchievement5setupEv>:
  607568:	e59f3040 	ldr	r3, [pc, #64]	; 6075b0 <_ZN14ScriptCommands28MissionChapterEndAchievement5setupEv+0x48>
  60756c:	e92d4010 	push	{r4, lr}
  607570:	e79f3003 	ldr	r3, [pc, r3]
  607574:	e1a04000 	mov	r4, r0
  607578:	e5d33000 	ldrb	r3, [r3]
  60757c:	e3530000 	cmp	r3, #0	; 0x0
  607580:	0a000003 	beq	607594 <_ZN14ScriptCommands28MissionChapterEndAchievement5setupEv+0x2c>
  607584:	e1a01000 	mov	r1, r0
  607588:	e59f0024 	ldr	r0, [pc, #36]	; 6075b4 <_ZN14ScriptCommands28MissionChapterEndAchievement5setupEv+0x4c>
  60758c:	e08f0000 	add	r0, pc, r0
  607590:	eb0bf65c 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  607594:	e1a00004 	mov	r0, r4
  607598:	eb000007 	bl	6075bc <_ZN14ScriptCommands28MissionChapterEndAchievement12getChapterIDEv>
  60759c:	e59f3014 	ldr	r3, [pc, #20]	; 6075b8 <_ZN14ScriptCommands28MissionChapterEndAchievement5setupEv+0x50>
  6075a0:	e1a01000 	mov	r1, r0
  6075a4:	e79f0003 	ldr	r0, [pc, r3]
  6075a8:	e8bd4010 	pop	{r4, lr}
  6075ac:	eaf963b6 	b	46048c <_ZN18AchievementManager16recordEndChapterEi>
  6075b0:	00882418 	.word	0x00882418
  6075b4:	0074cd10 	.word	0x0074cd10
  6075b8:	0087f570 	.word	0x0087f570

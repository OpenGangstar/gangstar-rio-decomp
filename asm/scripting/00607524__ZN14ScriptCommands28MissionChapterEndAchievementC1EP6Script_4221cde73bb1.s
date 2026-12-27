/* _ZN14ScriptCommands28MissionChapterEndAchievementC1EP6Script
 * ScriptCommands::MissionChapterEndAchievement::MissionChapterEndAchievement(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31597
 * Address: 0x00607524  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 31597
 * Status: analysis listing
 */

00607524 <_ZN14ScriptCommands28MissionChapterEndAchievementC1EP6Script>:
  607524:	e59fc034 	ldr	ip, [pc, #52]	; 607560 <_ZN14ScriptCommands28MissionChapterEndAchievementC1EP6Script+0x3c>
  607528:	e59f2034 	ldr	r2, [pc, #52]	; 607564 <_ZN14ScriptCommands28MissionChapterEndAchievementC1EP6Script+0x40>
  60752c:	e08fc00c 	add	ip, pc, ip
  607530:	e5801004 	str	r1, [r0, #4]
  607534:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  607538:	e79c2002 	ldr	r2, [ip, r2]
  60753c:	e3a04000 	mov	r4, #0	; 0x0
  607540:	e5804010 	str	r4, [r0, #16]
  607544:	e2821040 	add	r1, r2, #64	; 0x40
  607548:	e580400c 	str	r4, [r0, #12]
  60754c:	e2822008 	add	r2, r2, #8	; 0x8
  607550:	e5801008 	str	r1, [r0, #8]
  607554:	e5802000 	str	r2, [r0]
  607558:	e8bd0010 	pop	{r4}
  60755c:	e12fff1e 	bx	lr
  607560:	0087df78 	.word	0x0087df78
  607564:	00000fec 	.word	0x00000fec

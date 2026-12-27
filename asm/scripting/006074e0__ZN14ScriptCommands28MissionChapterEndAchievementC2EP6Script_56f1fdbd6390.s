/* _ZN14ScriptCommands28MissionChapterEndAchievementC2EP6Script
 * ScriptCommands::MissionChapterEndAchievement::MissionChapterEndAchievement(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3646
 * Address: 0x006074e0  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3646
 * Status: analysis listing
 */

006074e0 <_ZN14ScriptCommands28MissionChapterEndAchievementC2EP6Script>:
  6074e0:	e59fc034 	ldr	ip, [pc, #52]	; 60751c <_ZN14ScriptCommands28MissionChapterEndAchievementC2EP6Script+0x3c>
  6074e4:	e59f2034 	ldr	r2, [pc, #52]	; 607520 <_ZN14ScriptCommands28MissionChapterEndAchievementC2EP6Script+0x40>
  6074e8:	e08fc00c 	add	ip, pc, ip
  6074ec:	e5801004 	str	r1, [r0, #4]
  6074f0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6074f4:	e79c2002 	ldr	r2, [ip, r2]
  6074f8:	e3a04000 	mov	r4, #0	; 0x0
  6074fc:	e5804010 	str	r4, [r0, #16]
  607500:	e2821040 	add	r1, r2, #64	; 0x40
  607504:	e580400c 	str	r4, [r0, #12]
  607508:	e2822008 	add	r2, r2, #8	; 0x8
  60750c:	e5801008 	str	r1, [r0, #8]
  607510:	e5802000 	str	r2, [r0]
  607514:	e8bd0010 	pop	{r4}
  607518:	e12fff1e 	bx	lr
  60751c:	0087dfbc 	.word	0x0087dfbc
  607520:	00000fec 	.word	0x00000fec

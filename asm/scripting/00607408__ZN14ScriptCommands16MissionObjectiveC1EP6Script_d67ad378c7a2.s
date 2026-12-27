/* _ZN14ScriptCommands16MissionObjectiveC1EP6Script
 * ScriptCommands::MissionObjective::MissionObjective(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17257
 * Address: 0x00607408  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 17257
 * Status: analysis listing
 */

00607408 <_ZN14ScriptCommands16MissionObjectiveC1EP6Script>:
  607408:	e59fc034 	ldr	ip, [pc, #52]	; 607444 <_ZN14ScriptCommands16MissionObjectiveC1EP6Script+0x3c>
  60740c:	e59f2034 	ldr	r2, [pc, #52]	; 607448 <_ZN14ScriptCommands16MissionObjectiveC1EP6Script+0x40>
  607410:	e08fc00c 	add	ip, pc, ip
  607414:	e5801004 	str	r1, [r0, #4]
  607418:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60741c:	e79c2002 	ldr	r2, [ip, r2]
  607420:	e3a04000 	mov	r4, #0	; 0x0
  607424:	e5804010 	str	r4, [r0, #16]
  607428:	e2821040 	add	r1, r2, #64	; 0x40
  60742c:	e580400c 	str	r4, [r0, #12]
  607430:	e2822008 	add	r2, r2, #8	; 0x8
  607434:	e5801008 	str	r1, [r0, #8]
  607438:	e5802000 	str	r2, [r0]
  60743c:	e8bd0010 	pop	{r4}
  607440:	e12fff1e 	bx	lr
  607444:	0087e094 	.word	0x0087e094
  607448:	00001570 	.word	0x00001570

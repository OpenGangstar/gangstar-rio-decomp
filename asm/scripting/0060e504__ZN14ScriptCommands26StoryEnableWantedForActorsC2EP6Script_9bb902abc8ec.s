/* _ZN14ScriptCommands26StoryEnableWantedForActorsC2EP6Script
 * ScriptCommands::StoryEnableWantedForActors::StoryEnableWantedForActors(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29888
 * Address: 0x0060e504  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 29888
 * Status: analysis listing
 */

0060e504 <_ZN14ScriptCommands26StoryEnableWantedForActorsC2EP6Script>:
  60e504:	e59fc034 	ldr	ip, [pc, #52]	; 60e540 <_ZN14ScriptCommands26StoryEnableWantedForActorsC2EP6Script+0x3c>
  60e508:	e59f2034 	ldr	r2, [pc, #52]	; 60e544 <_ZN14ScriptCommands26StoryEnableWantedForActorsC2EP6Script+0x40>
  60e50c:	e08fc00c 	add	ip, pc, ip
  60e510:	e5801004 	str	r1, [r0, #4]
  60e514:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60e518:	e79c2002 	ldr	r2, [ip, r2]
  60e51c:	e3a04000 	mov	r4, #0	; 0x0
  60e520:	e5c04010 	strb	r4, [r0, #16]
  60e524:	e2821040 	add	r1, r2, #64	; 0x40
  60e528:	e580400c 	str	r4, [r0, #12]
  60e52c:	e2822008 	add	r2, r2, #8	; 0x8
  60e530:	e5801008 	str	r1, [r0, #8]
  60e534:	e5802000 	str	r2, [r0]
  60e538:	e8bd0010 	pop	{r4}
  60e53c:	e12fff1e 	bx	lr
  60e540:	00876f98 	.word	0x00876f98
  60e544:	000010fc 	.word	0x000010fc

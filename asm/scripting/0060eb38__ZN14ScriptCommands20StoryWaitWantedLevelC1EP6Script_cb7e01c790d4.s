/* _ZN14ScriptCommands20StoryWaitWantedLevelC1EP6Script
 * ScriptCommands::StoryWaitWantedLevel::StoryWaitWantedLevel(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23609
 * Address: 0x0060eb38  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23609
 * Status: analysis listing
 */

0060eb38 <_ZN14ScriptCommands20StoryWaitWantedLevelC1EP6Script>:
  60eb38:	e59fc038 	ldr	ip, [pc, #56]	; 60eb78 <_ZN14ScriptCommands20StoryWaitWantedLevelC1EP6Script+0x40>
  60eb3c:	e59f2038 	ldr	r2, [pc, #56]	; 60eb7c <_ZN14ScriptCommands20StoryWaitWantedLevelC1EP6Script+0x44>
  60eb40:	e08fc00c 	add	ip, pc, ip
  60eb44:	e5801004 	str	r1, [r0, #4]
  60eb48:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60eb4c:	e79c2002 	ldr	r2, [ip, r2]
  60eb50:	e3a04000 	mov	r4, #0	; 0x0
  60eb54:	e5804014 	str	r4, [r0, #20]
  60eb58:	e2821040 	add	r1, r2, #64	; 0x40
  60eb5c:	e580400c 	str	r4, [r0, #12]
  60eb60:	e2822008 	add	r2, r2, #8	; 0x8
  60eb64:	e5801008 	str	r1, [r0, #8]
  60eb68:	e5c04010 	strb	r4, [r0, #16]
  60eb6c:	e5802000 	str	r2, [r0]
  60eb70:	e8bd0010 	pop	{r4}
  60eb74:	e12fff1e 	bx	lr
  60eb78:	00876964 	.word	0x00876964
  60eb7c:	00001d20 	.word	0x00001d20

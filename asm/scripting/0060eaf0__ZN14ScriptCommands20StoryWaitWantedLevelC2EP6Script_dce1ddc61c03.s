/* _ZN14ScriptCommands20StoryWaitWantedLevelC2EP6Script
 * ScriptCommands::StoryWaitWantedLevel::StoryWaitWantedLevel(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30415
 * Address: 0x0060eaf0  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 30415
 * Status: analysis listing
 */

0060eaf0 <_ZN14ScriptCommands20StoryWaitWantedLevelC2EP6Script>:
  60eaf0:	e59fc038 	ldr	ip, [pc, #56]	; 60eb30 <_ZN14ScriptCommands20StoryWaitWantedLevelC2EP6Script+0x40>
  60eaf4:	e59f2038 	ldr	r2, [pc, #56]	; 60eb34 <_ZN14ScriptCommands20StoryWaitWantedLevelC2EP6Script+0x44>
  60eaf8:	e08fc00c 	add	ip, pc, ip
  60eafc:	e5801004 	str	r1, [r0, #4]
  60eb00:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60eb04:	e79c2002 	ldr	r2, [ip, r2]
  60eb08:	e3a04000 	mov	r4, #0	; 0x0
  60eb0c:	e5804014 	str	r4, [r0, #20]
  60eb10:	e2821040 	add	r1, r2, #64	; 0x40
  60eb14:	e580400c 	str	r4, [r0, #12]
  60eb18:	e2822008 	add	r2, r2, #8	; 0x8
  60eb1c:	e5801008 	str	r1, [r0, #8]
  60eb20:	e5c04010 	strb	r4, [r0, #16]
  60eb24:	e5802000 	str	r2, [r0]
  60eb28:	e8bd0010 	pop	{r4}
  60eb2c:	e12fff1e 	bx	lr
  60eb30:	008769ac 	.word	0x008769ac
  60eb34:	00001d20 	.word	0x00001d20

/* _ZN14ScriptCommands20StoryLockWantedLevelC1EP6Script
 * ScriptCommands::StoryLockWantedLevel::StoryLockWantedLevel(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33935
 * Address: 0x0060ecb4  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33935
 * Status: analysis listing
 */

0060ecb4 <_ZN14ScriptCommands20StoryLockWantedLevelC1EP6Script>:
  60ecb4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60ecb8:	e59f4038 	ldr	r4, [pc, #56]	; 60ecf8 <_ZN14ScriptCommands20StoryLockWantedLevelC1EP6Script+0x44>
  60ecbc:	e59fc038 	ldr	ip, [pc, #56]	; 60ecfc <_ZN14ScriptCommands20StoryLockWantedLevelC1EP6Script+0x48>
  60ecc0:	e3a02000 	mov	r2, #0	; 0x0
  60ecc4:	e08f4004 	add	r4, pc, r4
  60ecc8:	e5801004 	str	r1, [r0, #4]
  60eccc:	e5802018 	str	r2, [r0, #24]
  60ecd0:	e794c00c 	ldr	ip, [r4, ip]
  60ecd4:	e580200c 	str	r2, [r0, #12]
  60ecd8:	e28c1040 	add	r1, ip, #64	; 0x40
  60ecdc:	e5c02010 	strb	r2, [r0, #16]
  60ece0:	e28cc008 	add	ip, ip, #8	; 0x8
  60ece4:	e5801008 	str	r1, [r0, #8]
  60ece8:	e580c000 	str	ip, [r0]
  60ecec:	e5802014 	str	r2, [r0, #20]
  60ecf0:	e8bd0010 	pop	{r4}
  60ecf4:	e12fff1e 	bx	lr
  60ecf8:	008767e0 	.word	0x008767e0
  60ecfc:	00001f04 	.word	0x00001f04

/* _ZN14ScriptCommands20StoryLockWantedLevelC2EP6Script
 * ScriptCommands::StoryLockWantedLevel::StoryLockWantedLevel(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27256
 * Address: 0x0060ec68  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27256
 * Status: analysis listing
 */

0060ec68 <_ZN14ScriptCommands20StoryLockWantedLevelC2EP6Script>:
  60ec68:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60ec6c:	e59f4038 	ldr	r4, [pc, #56]	; 60ecac <_ZN14ScriptCommands20StoryLockWantedLevelC2EP6Script+0x44>
  60ec70:	e59fc038 	ldr	ip, [pc, #56]	; 60ecb0 <_ZN14ScriptCommands20StoryLockWantedLevelC2EP6Script+0x48>
  60ec74:	e3a02000 	mov	r2, #0	; 0x0
  60ec78:	e08f4004 	add	r4, pc, r4
  60ec7c:	e5801004 	str	r1, [r0, #4]
  60ec80:	e5802018 	str	r2, [r0, #24]
  60ec84:	e794c00c 	ldr	ip, [r4, ip]
  60ec88:	e580200c 	str	r2, [r0, #12]
  60ec8c:	e28c1040 	add	r1, ip, #64	; 0x40
  60ec90:	e5c02010 	strb	r2, [r0, #16]
  60ec94:	e28cc008 	add	ip, ip, #8	; 0x8
  60ec98:	e5801008 	str	r1, [r0, #8]
  60ec9c:	e580c000 	str	ip, [r0]
  60eca0:	e5802014 	str	r2, [r0, #20]
  60eca4:	e8bd0010 	pop	{r4}
  60eca8:	e12fff1e 	bx	lr
  60ecac:	0087682c 	.word	0x0087682c
  60ecb0:	00001f04 	.word	0x00001f04

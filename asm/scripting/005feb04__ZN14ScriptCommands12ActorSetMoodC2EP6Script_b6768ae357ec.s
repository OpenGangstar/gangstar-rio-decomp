/* _ZN14ScriptCommands12ActorSetMoodC2EP6Script
 * ScriptCommands::ActorSetMood::ActorSetMood(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24681
 * Address: 0x005feb04  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 24681
 * Status: analysis listing
 */

005feb04 <_ZN14ScriptCommands12ActorSetMoodC2EP6Script>:
  5feb04:	e59f2044 	ldr	r2, [pc, #68]	; 5feb50 <_ZN14ScriptCommands12ActorSetMoodC2EP6Script+0x4c>
  5feb08:	e92d0030 	push	{r4, r5}
  5feb0c:	e59fc040 	ldr	ip, [pc, #64]	; 5feb54 <_ZN14ScriptCommands12ActorSetMoodC2EP6Script+0x50>
  5feb10:	e59f4040 	ldr	r4, [pc, #64]	; 5feb58 <_ZN14ScriptCommands12ActorSetMoodC2EP6Script+0x54>
  5feb14:	e08f2002 	add	r2, pc, r2
  5feb18:	e3a05000 	mov	r5, #0	; 0x0
  5feb1c:	e5801004 	str	r1, [r0, #4]
  5feb20:	e792c00c 	ldr	ip, [r2, ip]
  5feb24:	e7924004 	ldr	r4, [r2, r4]
  5feb28:	e5805010 	str	r5, [r0, #16]
  5feb2c:	e28c2040 	add	r2, ip, #64	; 0x40
  5feb30:	e284400c 	add	r4, r4, #12	; 0xc
  5feb34:	e28cc008 	add	ip, ip, #8	; 0x8
  5feb38:	e5804014 	str	r4, [r0, #20]
  5feb3c:	e5802008 	str	r2, [r0, #8]
  5feb40:	e580c000 	str	ip, [r0]
  5feb44:	e580500c 	str	r5, [r0, #12]
  5feb48:	e8bd0030 	pop	{r4, r5}
  5feb4c:	e12fff1e 	bx	lr
  5feb50:	00886990 	.word	0x00886990
  5feb54:	00002bd0 	.word	0x00002bd0
  5feb58:	000041b8 	.word	0x000041b8

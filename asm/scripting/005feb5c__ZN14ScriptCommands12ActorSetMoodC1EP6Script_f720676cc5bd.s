/* _ZN14ScriptCommands12ActorSetMoodC1EP6Script
 * ScriptCommands::ActorSetMood::ActorSetMood(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36225
 * Address: 0x005feb5c  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 36225
 * Status: analysis listing
 */

005feb5c <_ZN14ScriptCommands12ActorSetMoodC1EP6Script>:
  5feb5c:	e59f2044 	ldr	r2, [pc, #68]	; 5feba8 <_ZN14ScriptCommands12ActorSetMoodC1EP6Script+0x4c>
  5feb60:	e92d0030 	push	{r4, r5}
  5feb64:	e59fc040 	ldr	ip, [pc, #64]	; 5febac <_ZN14ScriptCommands12ActorSetMoodC1EP6Script+0x50>
  5feb68:	e59f4040 	ldr	r4, [pc, #64]	; 5febb0 <_ZN14ScriptCommands12ActorSetMoodC1EP6Script+0x54>
  5feb6c:	e08f2002 	add	r2, pc, r2
  5feb70:	e3a05000 	mov	r5, #0	; 0x0
  5feb74:	e5801004 	str	r1, [r0, #4]
  5feb78:	e792c00c 	ldr	ip, [r2, ip]
  5feb7c:	e7924004 	ldr	r4, [r2, r4]
  5feb80:	e5805010 	str	r5, [r0, #16]
  5feb84:	e28c2040 	add	r2, ip, #64	; 0x40
  5feb88:	e284400c 	add	r4, r4, #12	; 0xc
  5feb8c:	e28cc008 	add	ip, ip, #8	; 0x8
  5feb90:	e5804014 	str	r4, [r0, #20]
  5feb94:	e5802008 	str	r2, [r0, #8]
  5feb98:	e580c000 	str	ip, [r0]
  5feb9c:	e580500c 	str	r5, [r0, #12]
  5feba0:	e8bd0030 	pop	{r4, r5}
  5feba4:	e12fff1e 	bx	lr
  5feba8:	00886938 	.word	0x00886938
  5febac:	00002bd0 	.word	0x00002bd0
  5febb0:	000041b8 	.word	0x000041b8

/* _ZN14ScriptCommands16ActorStartHurdleC2EP6Script
 * ScriptCommands::ActorStartHurdle::ActorStartHurdle(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6661
 * Address: 0x005fb46c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 6661
 * Status: analysis listing
 */

005fb46c <_ZN14ScriptCommands16ActorStartHurdleC2EP6Script>:
  5fb46c:	e59f2040 	ldr	r2, [pc, #64]	; 5fb4b4 <_ZN14ScriptCommands16ActorStartHurdleC2EP6Script+0x48>
  5fb470:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  5fb474:	e59fc03c 	ldr	ip, [pc, #60]	; 5fb4b8 <_ZN14ScriptCommands16ActorStartHurdleC2EP6Script+0x4c>
  5fb478:	e59f403c 	ldr	r4, [pc, #60]	; 5fb4bc <_ZN14ScriptCommands16ActorStartHurdleC2EP6Script+0x50>
  5fb47c:	e08f2002 	add	r2, pc, r2
  5fb480:	e5801004 	str	r1, [r0, #4]
  5fb484:	e792c00c 	ldr	ip, [r2, ip]
  5fb488:	e7924004 	ldr	r4, [r2, r4]
  5fb48c:	e3a02000 	mov	r2, #0	; 0x0
  5fb490:	e580200c 	str	r2, [r0, #12]
  5fb494:	e28c2040 	add	r2, ip, #64	; 0x40
  5fb498:	e284400c 	add	r4, r4, #12	; 0xc
  5fb49c:	e28cc008 	add	ip, ip, #8	; 0x8
  5fb4a0:	e5804010 	str	r4, [r0, #16]
  5fb4a4:	e5802008 	str	r2, [r0, #8]
  5fb4a8:	e580c000 	str	ip, [r0]
  5fb4ac:	e8bd0010 	pop	{r4}
  5fb4b0:	e12fff1e 	bx	lr
  5fb4b4:	0088a028 	.word	0x0088a028
  5fb4b8:	00004a44 	.word	0x00004a44
  5fb4bc:	000041b8 	.word	0x000041b8

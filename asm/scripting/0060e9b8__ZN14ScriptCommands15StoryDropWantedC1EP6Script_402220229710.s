/* _ZN14ScriptCommands15StoryDropWantedC1EP6Script
 * ScriptCommands::StoryDropWanted::StoryDropWanted(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36131
 * Address: 0x0060e9b8  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 36131
 * Status: analysis listing
 */

0060e9b8 <_ZN14ScriptCommands15StoryDropWantedC1EP6Script>:
  60e9b8:	e59fc034 	ldr	ip, [pc, #52]	; 60e9f4 <_ZN14ScriptCommands15StoryDropWantedC1EP6Script+0x3c>
  60e9bc:	e59f2034 	ldr	r2, [pc, #52]	; 60e9f8 <_ZN14ScriptCommands15StoryDropWantedC1EP6Script+0x40>
  60e9c0:	e08fc00c 	add	ip, pc, ip
  60e9c4:	e5801004 	str	r1, [r0, #4]
  60e9c8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60e9cc:	e79c2002 	ldr	r2, [ip, r2]
  60e9d0:	e3a04000 	mov	r4, #0	; 0x0
  60e9d4:	e5804010 	str	r4, [r0, #16]
  60e9d8:	e2821040 	add	r1, r2, #64	; 0x40
  60e9dc:	e580400c 	str	r4, [r0, #12]
  60e9e0:	e2822008 	add	r2, r2, #8	; 0x8
  60e9e4:	e5801008 	str	r1, [r0, #8]
  60e9e8:	e5802000 	str	r2, [r0]
  60e9ec:	e8bd0010 	pop	{r4}
  60e9f0:	e12fff1e 	bx	lr
  60e9f4:	00876ae4 	.word	0x00876ae4
  60e9f8:	000006d0 	.word	0x000006d0

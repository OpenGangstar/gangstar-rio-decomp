/* _ZN14ScriptCommands15StoryDropWantedC2EP6Script
 * ScriptCommands::StoryDropWanted::StoryDropWanted(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31053
 * Address: 0x0060e974  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 31053
 * Status: analysis listing
 */

0060e974 <_ZN14ScriptCommands15StoryDropWantedC2EP6Script>:
  60e974:	e59fc034 	ldr	ip, [pc, #52]	; 60e9b0 <_ZN14ScriptCommands15StoryDropWantedC2EP6Script+0x3c>
  60e978:	e59f2034 	ldr	r2, [pc, #52]	; 60e9b4 <_ZN14ScriptCommands15StoryDropWantedC2EP6Script+0x40>
  60e97c:	e08fc00c 	add	ip, pc, ip
  60e980:	e5801004 	str	r1, [r0, #4]
  60e984:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60e988:	e79c2002 	ldr	r2, [ip, r2]
  60e98c:	e3a04000 	mov	r4, #0	; 0x0
  60e990:	e5804010 	str	r4, [r0, #16]
  60e994:	e2821040 	add	r1, r2, #64	; 0x40
  60e998:	e580400c 	str	r4, [r0, #12]
  60e99c:	e2822008 	add	r2, r2, #8	; 0x8
  60e9a0:	e5801008 	str	r1, [r0, #8]
  60e9a4:	e5802000 	str	r2, [r0]
  60e9a8:	e8bd0010 	pop	{r4}
  60e9ac:	e12fff1e 	bx	lr
  60e9b0:	00876b28 	.word	0x00876b28
  60e9b4:	000006d0 	.word	0x000006d0

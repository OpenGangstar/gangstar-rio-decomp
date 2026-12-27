/* _ZN14ScriptCommands15StoryWaitScriptC2EP6Script
 * ScriptCommands::StoryWaitScript::StoryWaitScript(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12441
 * Address: 0x006119b4  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12441
 * Status: analysis listing
 */

006119b4 <_ZN14ScriptCommands15StoryWaitScriptC2EP6Script>:
  6119b4:	e59fc034 	ldr	ip, [pc, #52]	; 6119f0 <_ZN14ScriptCommands15StoryWaitScriptC2EP6Script+0x3c>
  6119b8:	e59f2034 	ldr	r2, [pc, #52]	; 6119f4 <_ZN14ScriptCommands15StoryWaitScriptC2EP6Script+0x40>
  6119bc:	e08fc00c 	add	ip, pc, ip
  6119c0:	e5801004 	str	r1, [r0, #4]
  6119c4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6119c8:	e79c2002 	ldr	r2, [ip, r2]
  6119cc:	e3a04000 	mov	r4, #0	; 0x0
  6119d0:	e5804010 	str	r4, [r0, #16]
  6119d4:	e2821040 	add	r1, r2, #64	; 0x40
  6119d8:	e580400c 	str	r4, [r0, #12]
  6119dc:	e2822008 	add	r2, r2, #8	; 0x8
  6119e0:	e5801008 	str	r1, [r0, #8]
  6119e4:	e5802000 	str	r2, [r0]
  6119e8:	e8bd0010 	pop	{r4}
  6119ec:	e12fff1e 	bx	lr
  6119f0:	00873ae8 	.word	0x00873ae8
  6119f4:	00000b18 	.word	0x00000b18

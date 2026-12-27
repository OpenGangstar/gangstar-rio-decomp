/* _ZN14ScriptCommands15StoryWaitScriptC1EP6Script
 * ScriptCommands::StoryWaitScript::StoryWaitScript(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4794
 * Address: 0x006119f8  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 4794
 * Status: analysis listing
 */

006119f8 <_ZN14ScriptCommands15StoryWaitScriptC1EP6Script>:
  6119f8:	e59fc034 	ldr	ip, [pc, #52]	; 611a34 <_ZN14ScriptCommands15StoryWaitScriptC1EP6Script+0x3c>
  6119fc:	e59f2034 	ldr	r2, [pc, #52]	; 611a38 <_ZN14ScriptCommands15StoryWaitScriptC1EP6Script+0x40>
  611a00:	e08fc00c 	add	ip, pc, ip
  611a04:	e5801004 	str	r1, [r0, #4]
  611a08:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  611a0c:	e79c2002 	ldr	r2, [ip, r2]
  611a10:	e3a04000 	mov	r4, #0	; 0x0
  611a14:	e5804010 	str	r4, [r0, #16]
  611a18:	e2821040 	add	r1, r2, #64	; 0x40
  611a1c:	e580400c 	str	r4, [r0, #12]
  611a20:	e2822008 	add	r2, r2, #8	; 0x8
  611a24:	e5801008 	str	r1, [r0, #8]
  611a28:	e5802000 	str	r2, [r0]
  611a2c:	e8bd0010 	pop	{r4}
  611a30:	e12fff1e 	bx	lr
  611a34:	00873aa4 	.word	0x00873aa4
  611a38:	00000b18 	.word	0x00000b18

/* _ZN14ScriptCommands14PlayerSetLevelC1EP6Script
 * ScriptCommands::PlayerSetLevel::PlayerSetLevel(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28295
 * Address: 0x0060c2ac  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28295
 * Status: analysis listing
 */

0060c2ac <_ZN14ScriptCommands14PlayerSetLevelC1EP6Script>:
  60c2ac:	e59fc034 	ldr	ip, [pc, #52]	; 60c2e8 <_ZN14ScriptCommands14PlayerSetLevelC1EP6Script+0x3c>
  60c2b0:	e59f2034 	ldr	r2, [pc, #52]	; 60c2ec <_ZN14ScriptCommands14PlayerSetLevelC1EP6Script+0x40>
  60c2b4:	e08fc00c 	add	ip, pc, ip
  60c2b8:	e5801004 	str	r1, [r0, #4]
  60c2bc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60c2c0:	e79c2002 	ldr	r2, [ip, r2]
  60c2c4:	e3a04000 	mov	r4, #0	; 0x0
  60c2c8:	e5804010 	str	r4, [r0, #16]
  60c2cc:	e2821040 	add	r1, r2, #64	; 0x40
  60c2d0:	e580400c 	str	r4, [r0, #12]
  60c2d4:	e2822008 	add	r2, r2, #8	; 0x8
  60c2d8:	e5801008 	str	r1, [r0, #8]
  60c2dc:	e5802000 	str	r2, [r0]
  60c2e0:	e8bd0010 	pop	{r4}
  60c2e4:	e12fff1e 	bx	lr
  60c2e8:	008791f0 	.word	0x008791f0
  60c2ec:	00004408 	.word	0x00004408

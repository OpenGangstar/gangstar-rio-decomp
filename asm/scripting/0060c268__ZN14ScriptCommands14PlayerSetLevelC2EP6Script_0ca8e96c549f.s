/* _ZN14ScriptCommands14PlayerSetLevelC2EP6Script
 * ScriptCommands::PlayerSetLevel::PlayerSetLevel(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18773
 * Address: 0x0060c268  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18773
 * Status: analysis listing
 */

0060c268 <_ZN14ScriptCommands14PlayerSetLevelC2EP6Script>:
  60c268:	e59fc034 	ldr	ip, [pc, #52]	; 60c2a4 <_ZN14ScriptCommands14PlayerSetLevelC2EP6Script+0x3c>
  60c26c:	e59f2034 	ldr	r2, [pc, #52]	; 60c2a8 <_ZN14ScriptCommands14PlayerSetLevelC2EP6Script+0x40>
  60c270:	e08fc00c 	add	ip, pc, ip
  60c274:	e5801004 	str	r1, [r0, #4]
  60c278:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60c27c:	e79c2002 	ldr	r2, [ip, r2]
  60c280:	e3a04000 	mov	r4, #0	; 0x0
  60c284:	e5804010 	str	r4, [r0, #16]
  60c288:	e2821040 	add	r1, r2, #64	; 0x40
  60c28c:	e580400c 	str	r4, [r0, #12]
  60c290:	e2822008 	add	r2, r2, #8	; 0x8
  60c294:	e5801008 	str	r1, [r0, #8]
  60c298:	e5802000 	str	r2, [r0]
  60c29c:	e8bd0010 	pop	{r4}
  60c2a0:	e12fff1e 	bx	lr
  60c2a4:	00879234 	.word	0x00879234
  60c2a8:	00004408 	.word	0x00004408

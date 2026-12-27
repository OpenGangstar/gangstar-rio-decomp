/* _ZN14ScriptCommands14StoryWaitLevelC2EP6Script
 * ScriptCommands::StoryWaitLevel::StoryWaitLevel(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24396
 * Address: 0x00611378  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 24396
 * Status: analysis listing
 */

00611378 <_ZN14ScriptCommands14StoryWaitLevelC2EP6Script>:
  611378:	e59fc034 	ldr	ip, [pc, #52]	; 6113b4 <_ZN14ScriptCommands14StoryWaitLevelC2EP6Script+0x3c>
  61137c:	e59f2034 	ldr	r2, [pc, #52]	; 6113b8 <_ZN14ScriptCommands14StoryWaitLevelC2EP6Script+0x40>
  611380:	e08fc00c 	add	ip, pc, ip
  611384:	e5801004 	str	r1, [r0, #4]
  611388:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  61138c:	e79c2002 	ldr	r2, [ip, r2]
  611390:	e3a04000 	mov	r4, #0	; 0x0
  611394:	e5804010 	str	r4, [r0, #16]
  611398:	e2821040 	add	r1, r2, #64	; 0x40
  61139c:	e580400c 	str	r4, [r0, #12]
  6113a0:	e2822008 	add	r2, r2, #8	; 0x8
  6113a4:	e5801008 	str	r1, [r0, #8]
  6113a8:	e5802000 	str	r2, [r0]
  6113ac:	e8bd0010 	pop	{r4}
  6113b0:	e12fff1e 	bx	lr
  6113b4:	00874124 	.word	0x00874124
  6113b8:	00004400 	.word	0x00004400

/* _ZN14ScriptCommands14StoryWaitLevelC1EP6Script
 * ScriptCommands::StoryWaitLevel::StoryWaitLevel(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3194
 * Address: 0x006113bc  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3194
 * Status: analysis listing
 */

006113bc <_ZN14ScriptCommands14StoryWaitLevelC1EP6Script>:
  6113bc:	e59fc034 	ldr	ip, [pc, #52]	; 6113f8 <_ZN14ScriptCommands14StoryWaitLevelC1EP6Script+0x3c>
  6113c0:	e59f2034 	ldr	r2, [pc, #52]	; 6113fc <_ZN14ScriptCommands14StoryWaitLevelC1EP6Script+0x40>
  6113c4:	e08fc00c 	add	ip, pc, ip
  6113c8:	e5801004 	str	r1, [r0, #4]
  6113cc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6113d0:	e79c2002 	ldr	r2, [ip, r2]
  6113d4:	e3a04000 	mov	r4, #0	; 0x0
  6113d8:	e5804010 	str	r4, [r0, #16]
  6113dc:	e2821040 	add	r1, r2, #64	; 0x40
  6113e0:	e580400c 	str	r4, [r0, #12]
  6113e4:	e2822008 	add	r2, r2, #8	; 0x8
  6113e8:	e5801008 	str	r1, [r0, #8]
  6113ec:	e5802000 	str	r2, [r0]
  6113f0:	e8bd0010 	pop	{r4}
  6113f4:	e12fff1e 	bx	lr
  6113f8:	008740e0 	.word	0x008740e0
  6113fc:	00004400 	.word	0x00004400

/* _ZN14ScriptCommands26StoryEnableWantedForActorsC1EP6Script
 * ScriptCommands::StoryEnableWantedForActors::StoryEnableWantedForActors(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23544
 * Address: 0x0060e548  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23544
 * Status: analysis listing
 */

0060e548 <_ZN14ScriptCommands26StoryEnableWantedForActorsC1EP6Script>:
  60e548:	e59fc034 	ldr	ip, [pc, #52]	; 60e584 <_ZN14ScriptCommands26StoryEnableWantedForActorsC1EP6Script+0x3c>
  60e54c:	e59f2034 	ldr	r2, [pc, #52]	; 60e588 <_ZN14ScriptCommands26StoryEnableWantedForActorsC1EP6Script+0x40>
  60e550:	e08fc00c 	add	ip, pc, ip
  60e554:	e5801004 	str	r1, [r0, #4]
  60e558:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60e55c:	e79c2002 	ldr	r2, [ip, r2]
  60e560:	e3a04000 	mov	r4, #0	; 0x0
  60e564:	e5c04010 	strb	r4, [r0, #16]
  60e568:	e2821040 	add	r1, r2, #64	; 0x40
  60e56c:	e580400c 	str	r4, [r0, #12]
  60e570:	e2822008 	add	r2, r2, #8	; 0x8
  60e574:	e5801008 	str	r1, [r0, #8]
  60e578:	e5802000 	str	r2, [r0]
  60e57c:	e8bd0010 	pop	{r4}
  60e580:	e12fff1e 	bx	lr
  60e584:	00876f54 	.word	0x00876f54
  60e588:	000010fc 	.word	0x000010fc

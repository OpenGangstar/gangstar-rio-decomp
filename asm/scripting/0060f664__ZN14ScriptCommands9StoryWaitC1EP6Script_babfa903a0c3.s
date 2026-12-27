/* _ZN14ScriptCommands9StoryWaitC1EP6Script
 * ScriptCommands::StoryWait::StoryWait(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1685
 * Address: 0x0060f664  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1685
 * Status: analysis listing
 */

0060f664 <_ZN14ScriptCommands9StoryWaitC1EP6Script>:
  60f664:	e59fc034 	ldr	ip, [pc, #52]	; 60f6a0 <_ZN14ScriptCommands9StoryWaitC1EP6Script+0x3c>
  60f668:	e59f2034 	ldr	r2, [pc, #52]	; 60f6a4 <_ZN14ScriptCommands9StoryWaitC1EP6Script+0x40>
  60f66c:	e08fc00c 	add	ip, pc, ip
  60f670:	e5801004 	str	r1, [r0, #4]
  60f674:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60f678:	e79c2002 	ldr	r2, [ip, r2]
  60f67c:	e3a04000 	mov	r4, #0	; 0x0
  60f680:	e5804010 	str	r4, [r0, #16]
  60f684:	e2821040 	add	r1, r2, #64	; 0x40
  60f688:	e580400c 	str	r4, [r0, #12]
  60f68c:	e2822008 	add	r2, r2, #8	; 0x8
  60f690:	e5801008 	str	r1, [r0, #8]
  60f694:	e5802000 	str	r2, [r0]
  60f698:	e8bd0010 	pop	{r4}
  60f69c:	e12fff1e 	bx	lr
  60f6a0:	00875e38 	.word	0x00875e38
  60f6a4:	00002658 	.word	0x00002658

/* _ZN14ScriptCommands9StoryWaitC2EP6Script
 * ScriptCommands::StoryWait::StoryWait(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18558
 * Address: 0x0060f620  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18558
 * Status: analysis listing
 */

0060f620 <_ZN14ScriptCommands9StoryWaitC2EP6Script>:
  60f620:	e59fc034 	ldr	ip, [pc, #52]	; 60f65c <_ZN14ScriptCommands9StoryWaitC2EP6Script+0x3c>
  60f624:	e59f2034 	ldr	r2, [pc, #52]	; 60f660 <_ZN14ScriptCommands9StoryWaitC2EP6Script+0x40>
  60f628:	e08fc00c 	add	ip, pc, ip
  60f62c:	e5801004 	str	r1, [r0, #4]
  60f630:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60f634:	e79c2002 	ldr	r2, [ip, r2]
  60f638:	e3a04000 	mov	r4, #0	; 0x0
  60f63c:	e5804010 	str	r4, [r0, #16]
  60f640:	e2821040 	add	r1, r2, #64	; 0x40
  60f644:	e580400c 	str	r4, [r0, #12]
  60f648:	e2822008 	add	r2, r2, #8	; 0x8
  60f64c:	e5801008 	str	r1, [r0, #8]
  60f650:	e5802000 	str	r2, [r0]
  60f654:	e8bd0010 	pop	{r4}
  60f658:	e12fff1e 	bx	lr
  60f65c:	00875e7c 	.word	0x00875e7c
  60f660:	00002658 	.word	0x00002658

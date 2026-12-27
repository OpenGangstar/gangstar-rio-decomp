/* _ZN14ScriptCommands14StorySetWantedC1EP6Script
 * ScriptCommands::StorySetWanted::StorySetWanted(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20903
 * Address: 0x0060e6e0  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 20903
 * Status: analysis listing
 */

0060e6e0 <_ZN14ScriptCommands14StorySetWantedC1EP6Script>:
  60e6e0:	e59fc034 	ldr	ip, [pc, #52]	; 60e71c <_ZN14ScriptCommands14StorySetWantedC1EP6Script+0x3c>
  60e6e4:	e59f2034 	ldr	r2, [pc, #52]	; 60e720 <_ZN14ScriptCommands14StorySetWantedC1EP6Script+0x40>
  60e6e8:	e08fc00c 	add	ip, pc, ip
  60e6ec:	e5801004 	str	r1, [r0, #4]
  60e6f0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60e6f4:	e79c2002 	ldr	r2, [ip, r2]
  60e6f8:	e3a04000 	mov	r4, #0	; 0x0
  60e6fc:	e5804010 	str	r4, [r0, #16]
  60e700:	e2821040 	add	r1, r2, #64	; 0x40
  60e704:	e580400c 	str	r4, [r0, #12]
  60e708:	e2822008 	add	r2, r2, #8	; 0x8
  60e70c:	e5801008 	str	r1, [r0, #8]
  60e710:	e5802000 	str	r2, [r0]
  60e714:	e8bd0010 	pop	{r4}
  60e718:	e12fff1e 	bx	lr
  60e71c:	00876dbc 	.word	0x00876dbc
  60e720:	00001bac 	.word	0x00001bac

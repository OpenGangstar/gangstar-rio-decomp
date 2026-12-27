/* _ZN14ScriptCommands14StorySetWantedC2EP6Script
 * ScriptCommands::StorySetWanted::StorySetWanted(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33027
 * Address: 0x0060e69c  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33027
 * Status: analysis listing
 */

0060e69c <_ZN14ScriptCommands14StorySetWantedC2EP6Script>:
  60e69c:	e59fc034 	ldr	ip, [pc, #52]	; 60e6d8 <_ZN14ScriptCommands14StorySetWantedC2EP6Script+0x3c>
  60e6a0:	e59f2034 	ldr	r2, [pc, #52]	; 60e6dc <_ZN14ScriptCommands14StorySetWantedC2EP6Script+0x40>
  60e6a4:	e08fc00c 	add	ip, pc, ip
  60e6a8:	e5801004 	str	r1, [r0, #4]
  60e6ac:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60e6b0:	e79c2002 	ldr	r2, [ip, r2]
  60e6b4:	e3a04000 	mov	r4, #0	; 0x0
  60e6b8:	e5804010 	str	r4, [r0, #16]
  60e6bc:	e2821040 	add	r1, r2, #64	; 0x40
  60e6c0:	e580400c 	str	r4, [r0, #12]
  60e6c4:	e2822008 	add	r2, r2, #8	; 0x8
  60e6c8:	e5801008 	str	r1, [r0, #8]
  60e6cc:	e5802000 	str	r2, [r0]
  60e6d0:	e8bd0010 	pop	{r4}
  60e6d4:	e12fff1e 	bx	lr
  60e6d8:	00876e00 	.word	0x00876e00
  60e6dc:	00001bac 	.word	0x00001bac

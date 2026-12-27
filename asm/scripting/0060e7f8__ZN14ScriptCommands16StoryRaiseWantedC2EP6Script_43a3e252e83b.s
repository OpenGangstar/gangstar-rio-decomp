/* _ZN14ScriptCommands16StoryRaiseWantedC2EP6Script
 * ScriptCommands::StoryRaiseWanted::StoryRaiseWanted(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 502
 * Address: 0x0060e7f8  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 502
 * Status: analysis listing
 */

0060e7f8 <_ZN14ScriptCommands16StoryRaiseWantedC2EP6Script>:
  60e7f8:	e59fc034 	ldr	ip, [pc, #52]	; 60e834 <_ZN14ScriptCommands16StoryRaiseWantedC2EP6Script+0x3c>
  60e7fc:	e59f2034 	ldr	r2, [pc, #52]	; 60e838 <_ZN14ScriptCommands16StoryRaiseWantedC2EP6Script+0x40>
  60e800:	e08fc00c 	add	ip, pc, ip
  60e804:	e5801004 	str	r1, [r0, #4]
  60e808:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60e80c:	e79c2002 	ldr	r2, [ip, r2]
  60e810:	e3a04000 	mov	r4, #0	; 0x0
  60e814:	e5804010 	str	r4, [r0, #16]
  60e818:	e2821040 	add	r1, r2, #64	; 0x40
  60e81c:	e580400c 	str	r4, [r0, #12]
  60e820:	e2822008 	add	r2, r2, #8	; 0x8
  60e824:	e5801008 	str	r1, [r0, #8]
  60e828:	e5802000 	str	r2, [r0]
  60e82c:	e8bd0010 	pop	{r4}
  60e830:	e12fff1e 	bx	lr
  60e834:	00876ca4 	.word	0x00876ca4
  60e838:	00001050 	.word	0x00001050

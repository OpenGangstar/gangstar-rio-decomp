/* _ZN14ScriptCommands11MissionStopC1EP6Script
 * ScriptCommands::MissionStop::MissionStop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11382
 * Address: 0x006071f4  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11382
 * Status: analysis listing
 */

006071f4 <_ZN14ScriptCommands11MissionStopC1EP6Script>:
  6071f4:	e59fc034 	ldr	ip, [pc, #52]	; 607230 <_ZN14ScriptCommands11MissionStopC1EP6Script+0x3c>
  6071f8:	e59f2034 	ldr	r2, [pc, #52]	; 607234 <_ZN14ScriptCommands11MissionStopC1EP6Script+0x40>
  6071fc:	e08fc00c 	add	ip, pc, ip
  607200:	e5801004 	str	r1, [r0, #4]
  607204:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  607208:	e79c2002 	ldr	r2, [ip, r2]
  60720c:	e3a04000 	mov	r4, #0	; 0x0
  607210:	e5c04010 	strb	r4, [r0, #16]
  607214:	e2821040 	add	r1, r2, #64	; 0x40
  607218:	e580400c 	str	r4, [r0, #12]
  60721c:	e2822008 	add	r2, r2, #8	; 0x8
  607220:	e5801008 	str	r1, [r0, #8]
  607224:	e5802000 	str	r2, [r0]
  607228:	e8bd0010 	pop	{r4}
  60722c:	e12fff1e 	bx	lr
  607230:	0087e2a8 	.word	0x0087e2a8
  607234:	00002780 	.word	0x00002780

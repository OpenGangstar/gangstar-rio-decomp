/* _ZN14ScriptCommands11MissionStopC2EP6Script
 * ScriptCommands::MissionStop::MissionStop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 449
 * Address: 0x006071b0  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 449
 * Status: analysis listing
 */

006071b0 <_ZN14ScriptCommands11MissionStopC2EP6Script>:
  6071b0:	e59fc034 	ldr	ip, [pc, #52]	; 6071ec <_ZN14ScriptCommands11MissionStopC2EP6Script+0x3c>
  6071b4:	e59f2034 	ldr	r2, [pc, #52]	; 6071f0 <_ZN14ScriptCommands11MissionStopC2EP6Script+0x40>
  6071b8:	e08fc00c 	add	ip, pc, ip
  6071bc:	e5801004 	str	r1, [r0, #4]
  6071c0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6071c4:	e79c2002 	ldr	r2, [ip, r2]
  6071c8:	e3a04000 	mov	r4, #0	; 0x0
  6071cc:	e5c04010 	strb	r4, [r0, #16]
  6071d0:	e2821040 	add	r1, r2, #64	; 0x40
  6071d4:	e580400c 	str	r4, [r0, #12]
  6071d8:	e2822008 	add	r2, r2, #8	; 0x8
  6071dc:	e5801008 	str	r1, [r0, #8]
  6071e0:	e5802000 	str	r2, [r0]
  6071e4:	e8bd0010 	pop	{r4}
  6071e8:	e12fff1e 	bx	lr
  6071ec:	0087e2ec 	.word	0x0087e2ec
  6071f0:	00002780 	.word	0x00002780

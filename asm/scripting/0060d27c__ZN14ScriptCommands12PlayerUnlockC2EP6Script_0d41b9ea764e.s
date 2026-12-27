/* _ZN14ScriptCommands12PlayerUnlockC2EP6Script
 * ScriptCommands::PlayerUnlock::PlayerUnlock(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21846
 * Address: 0x0060d27c  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21846
 * Status: analysis listing
 */

0060d27c <_ZN14ScriptCommands12PlayerUnlockC2EP6Script>:
  60d27c:	e59fc034 	ldr	ip, [pc, #52]	; 60d2b8 <_ZN14ScriptCommands12PlayerUnlockC2EP6Script+0x3c>
  60d280:	e59f2034 	ldr	r2, [pc, #52]	; 60d2bc <_ZN14ScriptCommands12PlayerUnlockC2EP6Script+0x40>
  60d284:	e08fc00c 	add	ip, pc, ip
  60d288:	e5801004 	str	r1, [r0, #4]
  60d28c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60d290:	e79c2002 	ldr	r2, [ip, r2]
  60d294:	e3a04000 	mov	r4, #0	; 0x0
  60d298:	e5804010 	str	r4, [r0, #16]
  60d29c:	e2821040 	add	r1, r2, #64	; 0x40
  60d2a0:	e580400c 	str	r4, [r0, #12]
  60d2a4:	e2822008 	add	r2, r2, #8	; 0x8
  60d2a8:	e5801008 	str	r1, [r0, #8]
  60d2ac:	e5802000 	str	r2, [r0]
  60d2b0:	e8bd0010 	pop	{r4}
  60d2b4:	e12fff1e 	bx	lr
  60d2b8:	00878220 	.word	0x00878220
  60d2bc:	00003e7c 	.word	0x00003e7c

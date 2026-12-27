/* _ZN14ScriptCommands10PlayerLockC2EP6Script
 * ScriptCommands::PlayerLock::PlayerLock(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26995
 * Address: 0x0060d178  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26995
 * Status: analysis listing
 */

0060d178 <_ZN14ScriptCommands10PlayerLockC2EP6Script>:
  60d178:	e59fc034 	ldr	ip, [pc, #52]	; 60d1b4 <_ZN14ScriptCommands10PlayerLockC2EP6Script+0x3c>
  60d17c:	e59f2034 	ldr	r2, [pc, #52]	; 60d1b8 <_ZN14ScriptCommands10PlayerLockC2EP6Script+0x40>
  60d180:	e08fc00c 	add	ip, pc, ip
  60d184:	e5801004 	str	r1, [r0, #4]
  60d188:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60d18c:	e79c2002 	ldr	r2, [ip, r2]
  60d190:	e3a04000 	mov	r4, #0	; 0x0
  60d194:	e5804010 	str	r4, [r0, #16]
  60d198:	e2821040 	add	r1, r2, #64	; 0x40
  60d19c:	e580400c 	str	r4, [r0, #12]
  60d1a0:	e2822008 	add	r2, r2, #8	; 0x8
  60d1a4:	e5801008 	str	r1, [r0, #8]
  60d1a8:	e5802000 	str	r2, [r0]
  60d1ac:	e8bd0010 	pop	{r4}
  60d1b0:	e12fff1e 	bx	lr
  60d1b4:	00878324 	.word	0x00878324
  60d1b8:	000047f8 	.word	0x000047f8

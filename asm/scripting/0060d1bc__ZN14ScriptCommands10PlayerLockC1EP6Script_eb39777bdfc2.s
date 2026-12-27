/* _ZN14ScriptCommands10PlayerLockC1EP6Script
 * ScriptCommands::PlayerLock::PlayerLock(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2786
 * Address: 0x0060d1bc  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2786
 * Status: analysis listing
 */

0060d1bc <_ZN14ScriptCommands10PlayerLockC1EP6Script>:
  60d1bc:	e59fc034 	ldr	ip, [pc, #52]	; 60d1f8 <_ZN14ScriptCommands10PlayerLockC1EP6Script+0x3c>
  60d1c0:	e59f2034 	ldr	r2, [pc, #52]	; 60d1fc <_ZN14ScriptCommands10PlayerLockC1EP6Script+0x40>
  60d1c4:	e08fc00c 	add	ip, pc, ip
  60d1c8:	e5801004 	str	r1, [r0, #4]
  60d1cc:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60d1d0:	e79c2002 	ldr	r2, [ip, r2]
  60d1d4:	e3a04000 	mov	r4, #0	; 0x0
  60d1d8:	e5804010 	str	r4, [r0, #16]
  60d1dc:	e2821040 	add	r1, r2, #64	; 0x40
  60d1e0:	e580400c 	str	r4, [r0, #12]
  60d1e4:	e2822008 	add	r2, r2, #8	; 0x8
  60d1e8:	e5801008 	str	r1, [r0, #8]
  60d1ec:	e5802000 	str	r2, [r0]
  60d1f0:	e8bd0010 	pop	{r4}
  60d1f4:	e12fff1e 	bx	lr
  60d1f8:	008782e0 	.word	0x008782e0
  60d1fc:	000047f8 	.word	0x000047f8

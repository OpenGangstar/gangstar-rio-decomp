/* _ZN14ScriptCommands12PlayerUnlockC1EP6Script
 * ScriptCommands::PlayerUnlock::PlayerUnlock(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20683
 * Address: 0x0060d2c0  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 20683
 * Status: analysis listing
 */

0060d2c0 <_ZN14ScriptCommands12PlayerUnlockC1EP6Script>:
  60d2c0:	e59fc034 	ldr	ip, [pc, #52]	; 60d2fc <_ZN14ScriptCommands12PlayerUnlockC1EP6Script+0x3c>
  60d2c4:	e59f2034 	ldr	r2, [pc, #52]	; 60d300 <_ZN14ScriptCommands12PlayerUnlockC1EP6Script+0x40>
  60d2c8:	e08fc00c 	add	ip, pc, ip
  60d2cc:	e5801004 	str	r1, [r0, #4]
  60d2d0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60d2d4:	e79c2002 	ldr	r2, [ip, r2]
  60d2d8:	e3a04000 	mov	r4, #0	; 0x0
  60d2dc:	e5804010 	str	r4, [r0, #16]
  60d2e0:	e2821040 	add	r1, r2, #64	; 0x40
  60d2e4:	e580400c 	str	r4, [r0, #12]
  60d2e8:	e2822008 	add	r2, r2, #8	; 0x8
  60d2ec:	e5801008 	str	r1, [r0, #8]
  60d2f0:	e5802000 	str	r2, [r0]
  60d2f4:	e8bd0010 	pop	{r4}
  60d2f8:	e12fff1e 	bx	lr
  60d2fc:	008781dc 	.word	0x008781dc
  60d300:	00003e7c 	.word	0x00003e7c

/* _ZN14ScriptCommands12ScriptUnlockC1EP6Script
 * ScriptCommands::ScriptUnlock::ScriptUnlock(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21151
 * Address: 0x0060e24c  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21151
 * Status: analysis listing
 */

0060e24c <_ZN14ScriptCommands12ScriptUnlockC1EP6Script>:
  60e24c:	e59fc034 	ldr	ip, [pc, #52]	; 60e288 <_ZN14ScriptCommands12ScriptUnlockC1EP6Script+0x3c>
  60e250:	e59f2034 	ldr	r2, [pc, #52]	; 60e28c <_ZN14ScriptCommands12ScriptUnlockC1EP6Script+0x40>
  60e254:	e08fc00c 	add	ip, pc, ip
  60e258:	e5801004 	str	r1, [r0, #4]
  60e25c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60e260:	e79c2002 	ldr	r2, [ip, r2]
  60e264:	e3a04000 	mov	r4, #0	; 0x0
  60e268:	e5804010 	str	r4, [r0, #16]
  60e26c:	e2821040 	add	r1, r2, #64	; 0x40
  60e270:	e580400c 	str	r4, [r0, #12]
  60e274:	e2822008 	add	r2, r2, #8	; 0x8
  60e278:	e5801008 	str	r1, [r0, #8]
  60e27c:	e5802000 	str	r2, [r0]
  60e280:	e8bd0010 	pop	{r4}
  60e284:	e12fff1e 	bx	lr
  60e288:	00877250 	.word	0x00877250
  60e28c:	000036b4 	.word	0x000036b4

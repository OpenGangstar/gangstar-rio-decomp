/* _ZN14ScriptCommands12ScriptUnlockC2EP6Script
 * ScriptCommands::ScriptUnlock::ScriptUnlock(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35552
 * Address: 0x0060e208  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35552
 * Status: analysis listing
 */

0060e208 <_ZN14ScriptCommands12ScriptUnlockC2EP6Script>:
  60e208:	e59fc034 	ldr	ip, [pc, #52]	; 60e244 <_ZN14ScriptCommands12ScriptUnlockC2EP6Script+0x3c>
  60e20c:	e59f2034 	ldr	r2, [pc, #52]	; 60e248 <_ZN14ScriptCommands12ScriptUnlockC2EP6Script+0x40>
  60e210:	e08fc00c 	add	ip, pc, ip
  60e214:	e5801004 	str	r1, [r0, #4]
  60e218:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60e21c:	e79c2002 	ldr	r2, [ip, r2]
  60e220:	e3a04000 	mov	r4, #0	; 0x0
  60e224:	e5804010 	str	r4, [r0, #16]
  60e228:	e2821040 	add	r1, r2, #64	; 0x40
  60e22c:	e580400c 	str	r4, [r0, #12]
  60e230:	e2822008 	add	r2, r2, #8	; 0x8
  60e234:	e5801008 	str	r1, [r0, #8]
  60e238:	e5802000 	str	r2, [r0]
  60e23c:	e8bd0010 	pop	{r4}
  60e240:	e12fff1e 	bx	lr
  60e244:	00877294 	.word	0x00877294
  60e248:	000036b4 	.word	0x000036b4

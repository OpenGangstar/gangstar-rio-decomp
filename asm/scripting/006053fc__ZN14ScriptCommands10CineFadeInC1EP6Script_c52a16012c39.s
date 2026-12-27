/* _ZN14ScriptCommands10CineFadeInC1EP6Script
 * ScriptCommands::CineFadeIn::CineFadeIn(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4106
 * Address: 0x006053fc  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 4106
 * Status: analysis listing
 */

006053fc <_ZN14ScriptCommands10CineFadeInC1EP6Script>:
  6053fc:	e59fc034 	ldr	ip, [pc, #52]	; 605438 <_ZN14ScriptCommands10CineFadeInC1EP6Script+0x3c>
  605400:	e59f2034 	ldr	r2, [pc, #52]	; 60543c <_ZN14ScriptCommands10CineFadeInC1EP6Script+0x40>
  605404:	e08fc00c 	add	ip, pc, ip
  605408:	e5801004 	str	r1, [r0, #4]
  60540c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  605410:	e79c2002 	ldr	r2, [ip, r2]
  605414:	e3a04000 	mov	r4, #0	; 0x0
  605418:	e5804010 	str	r4, [r0, #16]
  60541c:	e2821040 	add	r1, r2, #64	; 0x40
  605420:	e580400c 	str	r4, [r0, #12]
  605424:	e2822008 	add	r2, r2, #8	; 0x8
  605428:	e5801008 	str	r1, [r0, #8]
  60542c:	e5802000 	str	r2, [r0]
  605430:	e8bd0010 	pop	{r4}
  605434:	e12fff1e 	bx	lr
  605438:	008800a0 	.word	0x008800a0
  60543c:	00002e44 	.word	0x00002e44

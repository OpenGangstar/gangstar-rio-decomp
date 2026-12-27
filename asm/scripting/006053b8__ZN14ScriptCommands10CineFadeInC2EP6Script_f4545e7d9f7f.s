/* _ZN14ScriptCommands10CineFadeInC2EP6Script
 * ScriptCommands::CineFadeIn::CineFadeIn(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26898
 * Address: 0x006053b8  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26898
 * Status: analysis listing
 */

006053b8 <_ZN14ScriptCommands10CineFadeInC2EP6Script>:
  6053b8:	e59fc034 	ldr	ip, [pc, #52]	; 6053f4 <_ZN14ScriptCommands10CineFadeInC2EP6Script+0x3c>
  6053bc:	e59f2034 	ldr	r2, [pc, #52]	; 6053f8 <_ZN14ScriptCommands10CineFadeInC2EP6Script+0x40>
  6053c0:	e08fc00c 	add	ip, pc, ip
  6053c4:	e5801004 	str	r1, [r0, #4]
  6053c8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6053cc:	e79c2002 	ldr	r2, [ip, r2]
  6053d0:	e3a04000 	mov	r4, #0	; 0x0
  6053d4:	e5804010 	str	r4, [r0, #16]
  6053d8:	e2821040 	add	r1, r2, #64	; 0x40
  6053dc:	e580400c 	str	r4, [r0, #12]
  6053e0:	e2822008 	add	r2, r2, #8	; 0x8
  6053e4:	e5801008 	str	r1, [r0, #8]
  6053e8:	e5802000 	str	r2, [r0]
  6053ec:	e8bd0010 	pop	{r4}
  6053f0:	e12fff1e 	bx	lr
  6053f4:	008800e4 	.word	0x008800e4
  6053f8:	00002e44 	.word	0x00002e44

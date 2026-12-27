/* _ZN14ScriptCommands10CamDefaultC2EP6Script
 * ScriptCommands::CamDefault::CamDefault(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23549
 * Address: 0x00604114  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23549
 * Status: analysis listing
 */

00604114 <_ZN14ScriptCommands10CamDefaultC2EP6Script>:
  604114:	e59fc034 	ldr	ip, [pc, #52]	; 604150 <_ZN14ScriptCommands10CamDefaultC2EP6Script+0x3c>
  604118:	e59f2034 	ldr	r2, [pc, #52]	; 604154 <_ZN14ScriptCommands10CamDefaultC2EP6Script+0x40>
  60411c:	e08fc00c 	add	ip, pc, ip
  604120:	e5801004 	str	r1, [r0, #4]
  604124:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  604128:	e79c2002 	ldr	r2, [ip, r2]
  60412c:	e3a04000 	mov	r4, #0	; 0x0
  604130:	e5804010 	str	r4, [r0, #16]
  604134:	e2821040 	add	r1, r2, #64	; 0x40
  604138:	e580400c 	str	r4, [r0, #12]
  60413c:	e2822008 	add	r2, r2, #8	; 0x8
  604140:	e5801008 	str	r1, [r0, #8]
  604144:	e5802000 	str	r2, [r0]
  604148:	e8bd0010 	pop	{r4}
  60414c:	e12fff1e 	bx	lr
  604150:	00881388 	.word	0x00881388
  604154:	00002268 	.word	0x00002268

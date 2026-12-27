/* _ZN14ScriptCommands10CamDefaultC1EP6Script
 * ScriptCommands::CamDefault::CamDefault(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1585
 * Address: 0x00604158  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 1585
 * Status: analysis listing
 */

00604158 <_ZN14ScriptCommands10CamDefaultC1EP6Script>:
  604158:	e59fc034 	ldr	ip, [pc, #52]	; 604194 <_ZN14ScriptCommands10CamDefaultC1EP6Script+0x3c>
  60415c:	e59f2034 	ldr	r2, [pc, #52]	; 604198 <_ZN14ScriptCommands10CamDefaultC1EP6Script+0x40>
  604160:	e08fc00c 	add	ip, pc, ip
  604164:	e5801004 	str	r1, [r0, #4]
  604168:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60416c:	e79c2002 	ldr	r2, [ip, r2]
  604170:	e3a04000 	mov	r4, #0	; 0x0
  604174:	e5804010 	str	r4, [r0, #16]
  604178:	e2821040 	add	r1, r2, #64	; 0x40
  60417c:	e580400c 	str	r4, [r0, #12]
  604180:	e2822008 	add	r2, r2, #8	; 0x8
  604184:	e5801008 	str	r1, [r0, #8]
  604188:	e5802000 	str	r2, [r0]
  60418c:	e8bd0010 	pop	{r4}
  604190:	e12fff1e 	bx	lr
  604194:	00881344 	.word	0x00881344
  604198:	00002268 	.word	0x00002268

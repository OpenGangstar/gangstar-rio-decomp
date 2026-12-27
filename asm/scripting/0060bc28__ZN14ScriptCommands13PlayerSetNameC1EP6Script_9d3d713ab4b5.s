/* _ZN14ScriptCommands13PlayerSetNameC1EP6Script
 * ScriptCommands::PlayerSetName::PlayerSetName(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21441
 * Address: 0x0060bc28  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 21441
 * Status: analysis listing
 */

0060bc28 <_ZN14ScriptCommands13PlayerSetNameC1EP6Script>:
  60bc28:	e59fc034 	ldr	ip, [pc, #52]	; 60bc64 <_ZN14ScriptCommands13PlayerSetNameC1EP6Script+0x3c>
  60bc2c:	e59f2034 	ldr	r2, [pc, #52]	; 60bc68 <_ZN14ScriptCommands13PlayerSetNameC1EP6Script+0x40>
  60bc30:	e08fc00c 	add	ip, pc, ip
  60bc34:	e5801004 	str	r1, [r0, #4]
  60bc38:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60bc3c:	e79c2002 	ldr	r2, [ip, r2]
  60bc40:	e3a04000 	mov	r4, #0	; 0x0
  60bc44:	e5804010 	str	r4, [r0, #16]
  60bc48:	e2821040 	add	r1, r2, #64	; 0x40
  60bc4c:	e580400c 	str	r4, [r0, #12]
  60bc50:	e2822008 	add	r2, r2, #8	; 0x8
  60bc54:	e5801008 	str	r1, [r0, #8]
  60bc58:	e5802000 	str	r2, [r0]
  60bc5c:	e8bd0010 	pop	{r4}
  60bc60:	e12fff1e 	bx	lr
  60bc64:	00879874 	.word	0x00879874
  60bc68:	000011e0 	.word	0x000011e0

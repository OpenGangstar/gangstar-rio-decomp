/* _ZN14ScriptCommands13PlayerSetNameC2EP6Script
 * ScriptCommands::PlayerSetName::PlayerSetName(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34270
 * Address: 0x0060bbe4  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 34270
 * Status: analysis listing
 */

0060bbe4 <_ZN14ScriptCommands13PlayerSetNameC2EP6Script>:
  60bbe4:	e59fc034 	ldr	ip, [pc, #52]	; 60bc20 <_ZN14ScriptCommands13PlayerSetNameC2EP6Script+0x3c>
  60bbe8:	e59f2034 	ldr	r2, [pc, #52]	; 60bc24 <_ZN14ScriptCommands13PlayerSetNameC2EP6Script+0x40>
  60bbec:	e08fc00c 	add	ip, pc, ip
  60bbf0:	e5801004 	str	r1, [r0, #4]
  60bbf4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60bbf8:	e79c2002 	ldr	r2, [ip, r2]
  60bbfc:	e3a04000 	mov	r4, #0	; 0x0
  60bc00:	e5804010 	str	r4, [r0, #16]
  60bc04:	e2821040 	add	r1, r2, #64	; 0x40
  60bc08:	e580400c 	str	r4, [r0, #12]
  60bc0c:	e2822008 	add	r2, r2, #8	; 0x8
  60bc10:	e5801008 	str	r1, [r0, #8]
  60bc14:	e5802000 	str	r2, [r0]
  60bc18:	e8bd0010 	pop	{r4}
  60bc1c:	e12fff1e 	bx	lr
  60bc20:	008798b8 	.word	0x008798b8
  60bc24:	000011e0 	.word	0x000011e0

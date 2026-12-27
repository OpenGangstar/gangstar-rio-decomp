/* _ZN14ScriptCommands17SystemActivateHudC2EP6Script
 * ScriptCommands::SystemActivateHud::SystemActivateHud(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33579
 * Address: 0x00613cb8  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33579
 * Status: analysis listing
 */

00613cb8 <_ZN14ScriptCommands17SystemActivateHudC2EP6Script>:
  613cb8:	e59fc034 	ldr	ip, [pc, #52]	; 613cf4 <_ZN14ScriptCommands17SystemActivateHudC2EP6Script+0x3c>
  613cbc:	e59f2034 	ldr	r2, [pc, #52]	; 613cf8 <_ZN14ScriptCommands17SystemActivateHudC2EP6Script+0x40>
  613cc0:	e08fc00c 	add	ip, pc, ip
  613cc4:	e5801004 	str	r1, [r0, #4]
  613cc8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  613ccc:	e79c2002 	ldr	r2, [ip, r2]
  613cd0:	e3a04000 	mov	r4, #0	; 0x0
  613cd4:	e5c04010 	strb	r4, [r0, #16]
  613cd8:	e2821040 	add	r1, r2, #64	; 0x40
  613cdc:	e580400c 	str	r4, [r0, #12]
  613ce0:	e2822008 	add	r2, r2, #8	; 0x8
  613ce4:	e5801008 	str	r1, [r0, #8]
  613ce8:	e5802000 	str	r2, [r0]
  613cec:	e8bd0010 	pop	{r4}
  613cf0:	e12fff1e 	bx	lr
  613cf4:	008717e4 	.word	0x008717e4
  613cf8:	000047a4 	.word	0x000047a4

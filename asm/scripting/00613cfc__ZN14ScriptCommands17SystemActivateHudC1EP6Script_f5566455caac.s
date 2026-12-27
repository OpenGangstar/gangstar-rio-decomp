/* _ZN14ScriptCommands17SystemActivateHudC1EP6Script
 * ScriptCommands::SystemActivateHud::SystemActivateHud(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26738
 * Address: 0x00613cfc  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26738
 * Status: analysis listing
 */

00613cfc <_ZN14ScriptCommands17SystemActivateHudC1EP6Script>:
  613cfc:	e59fc034 	ldr	ip, [pc, #52]	; 613d38 <_ZN14ScriptCommands17SystemActivateHudC1EP6Script+0x3c>
  613d00:	e59f2034 	ldr	r2, [pc, #52]	; 613d3c <_ZN14ScriptCommands17SystemActivateHudC1EP6Script+0x40>
  613d04:	e08fc00c 	add	ip, pc, ip
  613d08:	e5801004 	str	r1, [r0, #4]
  613d0c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  613d10:	e79c2002 	ldr	r2, [ip, r2]
  613d14:	e3a04000 	mov	r4, #0	; 0x0
  613d18:	e5c04010 	strb	r4, [r0, #16]
  613d1c:	e2821040 	add	r1, r2, #64	; 0x40
  613d20:	e580400c 	str	r4, [r0, #12]
  613d24:	e2822008 	add	r2, r2, #8	; 0x8
  613d28:	e5801008 	str	r1, [r0, #8]
  613d2c:	e5802000 	str	r2, [r0]
  613d30:	e8bd0010 	pop	{r4}
  613d34:	e12fff1e 	bx	lr
  613d38:	008717a0 	.word	0x008717a0
  613d3c:	000047a4 	.word	0x000047a4

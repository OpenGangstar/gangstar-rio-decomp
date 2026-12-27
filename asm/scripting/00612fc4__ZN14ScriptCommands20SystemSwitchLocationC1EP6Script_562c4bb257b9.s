/* _ZN14ScriptCommands20SystemSwitchLocationC1EP6Script
 * ScriptCommands::SystemSwitchLocation::SystemSwitchLocation(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27311
 * Address: 0x00612fc4  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27311
 * Status: analysis listing
 */

00612fc4 <_ZN14ScriptCommands20SystemSwitchLocationC1EP6Script>:
  612fc4:	e59fc034 	ldr	ip, [pc, #52]	; 613000 <_ZN14ScriptCommands20SystemSwitchLocationC1EP6Script+0x3c>
  612fc8:	e59f2034 	ldr	r2, [pc, #52]	; 613004 <_ZN14ScriptCommands20SystemSwitchLocationC1EP6Script+0x40>
  612fcc:	e08fc00c 	add	ip, pc, ip
  612fd0:	e5801004 	str	r1, [r0, #4]
  612fd4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  612fd8:	e79c2002 	ldr	r2, [ip, r2]
  612fdc:	e3a04000 	mov	r4, #0	; 0x0
  612fe0:	e5804010 	str	r4, [r0, #16]
  612fe4:	e2821040 	add	r1, r2, #64	; 0x40
  612fe8:	e580400c 	str	r4, [r0, #12]
  612fec:	e2822008 	add	r2, r2, #8	; 0x8
  612ff0:	e5801008 	str	r1, [r0, #8]
  612ff4:	e5802000 	str	r2, [r0]
  612ff8:	e8bd0010 	pop	{r4}
  612ffc:	e12fff1e 	bx	lr
  613000:	008724d8 	.word	0x008724d8
  613004:	00000ac4 	.word	0x00000ac4

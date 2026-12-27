/* _ZN14ScriptCommands20SystemSwitchLocationC2EP6Script
 * ScriptCommands::SystemSwitchLocation::SystemSwitchLocation(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28600
 * Address: 0x00612f80  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28600
 * Status: analysis listing
 */

00612f80 <_ZN14ScriptCommands20SystemSwitchLocationC2EP6Script>:
  612f80:	e59fc034 	ldr	ip, [pc, #52]	; 612fbc <_ZN14ScriptCommands20SystemSwitchLocationC2EP6Script+0x3c>
  612f84:	e59f2034 	ldr	r2, [pc, #52]	; 612fc0 <_ZN14ScriptCommands20SystemSwitchLocationC2EP6Script+0x40>
  612f88:	e08fc00c 	add	ip, pc, ip
  612f8c:	e5801004 	str	r1, [r0, #4]
  612f90:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  612f94:	e79c2002 	ldr	r2, [ip, r2]
  612f98:	e3a04000 	mov	r4, #0	; 0x0
  612f9c:	e5804010 	str	r4, [r0, #16]
  612fa0:	e2821040 	add	r1, r2, #64	; 0x40
  612fa4:	e580400c 	str	r4, [r0, #12]
  612fa8:	e2822008 	add	r2, r2, #8	; 0x8
  612fac:	e5801008 	str	r1, [r0, #8]
  612fb0:	e5802000 	str	r2, [r0]
  612fb4:	e8bd0010 	pop	{r4}
  612fb8:	e12fff1e 	bx	lr
  612fbc:	0087251c 	.word	0x0087251c
  612fc0:	00000ac4 	.word	0x00000ac4

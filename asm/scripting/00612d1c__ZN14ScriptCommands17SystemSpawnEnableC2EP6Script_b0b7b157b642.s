/* _ZN14ScriptCommands17SystemSpawnEnableC2EP6Script
 * ScriptCommands::SystemSpawnEnable::SystemSpawnEnable(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7187
 * Address: 0x00612d1c  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 7187
 * Status: analysis listing
 */

00612d1c <_ZN14ScriptCommands17SystemSpawnEnableC2EP6Script>:
  612d1c:	e59fc034 	ldr	ip, [pc, #52]	; 612d58 <_ZN14ScriptCommands17SystemSpawnEnableC2EP6Script+0x3c>
  612d20:	e59f2034 	ldr	r2, [pc, #52]	; 612d5c <_ZN14ScriptCommands17SystemSpawnEnableC2EP6Script+0x40>
  612d24:	e08fc00c 	add	ip, pc, ip
  612d28:	e5801004 	str	r1, [r0, #4]
  612d2c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  612d30:	e79c2002 	ldr	r2, [ip, r2]
  612d34:	e3a04000 	mov	r4, #0	; 0x0
  612d38:	e5c04010 	strb	r4, [r0, #16]
  612d3c:	e2821040 	add	r1, r2, #64	; 0x40
  612d40:	e580400c 	str	r4, [r0, #12]
  612d44:	e2822008 	add	r2, r2, #8	; 0x8
  612d48:	e5801008 	str	r1, [r0, #8]
  612d4c:	e5802000 	str	r2, [r0]
  612d50:	e8bd0010 	pop	{r4}
  612d54:	e12fff1e 	bx	lr
  612d58:	00872780 	.word	0x00872780
  612d5c:	00003a0c 	.word	0x00003a0c

/* _ZN14ScriptCommands17SystemSpawnEnableC1EP6Script
 * ScriptCommands::SystemSpawnEnable::SystemSpawnEnable(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34321
 * Address: 0x00612d60  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 34321
 * Status: analysis listing
 */

00612d60 <_ZN14ScriptCommands17SystemSpawnEnableC1EP6Script>:
  612d60:	e59fc034 	ldr	ip, [pc, #52]	; 612d9c <_ZN14ScriptCommands17SystemSpawnEnableC1EP6Script+0x3c>
  612d64:	e59f2034 	ldr	r2, [pc, #52]	; 612da0 <_ZN14ScriptCommands17SystemSpawnEnableC1EP6Script+0x40>
  612d68:	e08fc00c 	add	ip, pc, ip
  612d6c:	e5801004 	str	r1, [r0, #4]
  612d70:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  612d74:	e79c2002 	ldr	r2, [ip, r2]
  612d78:	e3a04000 	mov	r4, #0	; 0x0
  612d7c:	e5c04010 	strb	r4, [r0, #16]
  612d80:	e2821040 	add	r1, r2, #64	; 0x40
  612d84:	e580400c 	str	r4, [r0, #12]
  612d88:	e2822008 	add	r2, r2, #8	; 0x8
  612d8c:	e5801008 	str	r1, [r0, #8]
  612d90:	e5802000 	str	r2, [r0]
  612d94:	e8bd0010 	pop	{r4}
  612d98:	e12fff1e 	bx	lr
  612d9c:	0087273c 	.word	0x0087273c
  612da0:	00003a0c 	.word	0x00003a0c

/* _ZN14ScriptCommands19SystemActivateSpawnC1EP6Script
 * ScriptCommands::SystemActivateSpawn::SystemActivateSpawn(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28376
 * Address: 0x00613720  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28376
 * Status: analysis listing
 */

00613720 <_ZN14ScriptCommands19SystemActivateSpawnC1EP6Script>:
  613720:	e59fc034 	ldr	ip, [pc, #52]	; 61375c <_ZN14ScriptCommands19SystemActivateSpawnC1EP6Script+0x3c>
  613724:	e59f2034 	ldr	r2, [pc, #52]	; 613760 <_ZN14ScriptCommands19SystemActivateSpawnC1EP6Script+0x40>
  613728:	e08fc00c 	add	ip, pc, ip
  61372c:	e5801004 	str	r1, [r0, #4]
  613730:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  613734:	e79c2002 	ldr	r2, [ip, r2]
  613738:	e3a04000 	mov	r4, #0	; 0x0
  61373c:	e5c04010 	strb	r4, [r0, #16]
  613740:	e2821040 	add	r1, r2, #64	; 0x40
  613744:	e580400c 	str	r4, [r0, #12]
  613748:	e2822008 	add	r2, r2, #8	; 0x8
  61374c:	e5801008 	str	r1, [r0, #8]
  613750:	e5802000 	str	r2, [r0]
  613754:	e8bd0010 	pop	{r4}
  613758:	e12fff1e 	bx	lr
  61375c:	00871d7c 	.word	0x00871d7c
  613760:	00001cd8 	.word	0x00001cd8

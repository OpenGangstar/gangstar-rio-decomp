/* _ZN14ScriptCommands19SystemActivateSpawnC2EP6Script
 * ScriptCommands::SystemActivateSpawn::SystemActivateSpawn(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24068
 * Address: 0x006136dc  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 24068
 * Status: analysis listing
 */

006136dc <_ZN14ScriptCommands19SystemActivateSpawnC2EP6Script>:
  6136dc:	e59fc034 	ldr	ip, [pc, #52]	; 613718 <_ZN14ScriptCommands19SystemActivateSpawnC2EP6Script+0x3c>
  6136e0:	e59f2034 	ldr	r2, [pc, #52]	; 61371c <_ZN14ScriptCommands19SystemActivateSpawnC2EP6Script+0x40>
  6136e4:	e08fc00c 	add	ip, pc, ip
  6136e8:	e5801004 	str	r1, [r0, #4]
  6136ec:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6136f0:	e79c2002 	ldr	r2, [ip, r2]
  6136f4:	e3a04000 	mov	r4, #0	; 0x0
  6136f8:	e5c04010 	strb	r4, [r0, #16]
  6136fc:	e2821040 	add	r1, r2, #64	; 0x40
  613700:	e580400c 	str	r4, [r0, #12]
  613704:	e2822008 	add	r2, r2, #8	; 0x8
  613708:	e5801008 	str	r1, [r0, #8]
  61370c:	e5802000 	str	r2, [r0]
  613710:	e8bd0010 	pop	{r4}
  613714:	e12fff1e 	bx	lr
  613718:	00871dc0 	.word	0x00871dc0
  61371c:	00001cd8 	.word	0x00001cd8

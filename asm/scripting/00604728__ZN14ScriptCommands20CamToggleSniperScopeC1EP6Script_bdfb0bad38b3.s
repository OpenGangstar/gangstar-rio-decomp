/* _ZN14ScriptCommands20CamToggleSniperScopeC1EP6Script
 * ScriptCommands::CamToggleSniperScope::CamToggleSniperScope(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22341
 * Address: 0x00604728  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 22341
 * Status: analysis listing
 */

00604728 <_ZN14ScriptCommands20CamToggleSniperScopeC1EP6Script>:
  604728:	e59fc034 	ldr	ip, [pc, #52]	; 604764 <_ZN14ScriptCommands20CamToggleSniperScopeC1EP6Script+0x3c>
  60472c:	e59f2034 	ldr	r2, [pc, #52]	; 604768 <_ZN14ScriptCommands20CamToggleSniperScopeC1EP6Script+0x40>
  604730:	e08fc00c 	add	ip, pc, ip
  604734:	e5801004 	str	r1, [r0, #4]
  604738:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60473c:	e79c2002 	ldr	r2, [ip, r2]
  604740:	e3a04000 	mov	r4, #0	; 0x0
  604744:	e5c04010 	strb	r4, [r0, #16]
  604748:	e2821040 	add	r1, r2, #64	; 0x40
  60474c:	e580400c 	str	r4, [r0, #12]
  604750:	e2822008 	add	r2, r2, #8	; 0x8
  604754:	e5801008 	str	r1, [r0, #8]
  604758:	e5802000 	str	r2, [r0]
  60475c:	e8bd0010 	pop	{r4}
  604760:	e12fff1e 	bx	lr
  604764:	00880d74 	.word	0x00880d74
  604768:	000017c4 	.word	0x000017c4

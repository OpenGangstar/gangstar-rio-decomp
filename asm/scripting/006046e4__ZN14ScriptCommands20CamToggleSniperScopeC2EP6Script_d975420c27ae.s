/* _ZN14ScriptCommands20CamToggleSniperScopeC2EP6Script
 * ScriptCommands::CamToggleSniperScope::CamToggleSniperScope(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16498
 * Address: 0x006046e4  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16498
 * Status: analysis listing
 */

006046e4 <_ZN14ScriptCommands20CamToggleSniperScopeC2EP6Script>:
  6046e4:	e59fc034 	ldr	ip, [pc, #52]	; 604720 <_ZN14ScriptCommands20CamToggleSniperScopeC2EP6Script+0x3c>
  6046e8:	e59f2034 	ldr	r2, [pc, #52]	; 604724 <_ZN14ScriptCommands20CamToggleSniperScopeC2EP6Script+0x40>
  6046ec:	e08fc00c 	add	ip, pc, ip
  6046f0:	e5801004 	str	r1, [r0, #4]
  6046f4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6046f8:	e79c2002 	ldr	r2, [ip, r2]
  6046fc:	e3a04000 	mov	r4, #0	; 0x0
  604700:	e5c04010 	strb	r4, [r0, #16]
  604704:	e2821040 	add	r1, r2, #64	; 0x40
  604708:	e580400c 	str	r4, [r0, #12]
  60470c:	e2822008 	add	r2, r2, #8	; 0x8
  604710:	e5801008 	str	r1, [r0, #8]
  604714:	e5802000 	str	r2, [r0]
  604718:	e8bd0010 	pop	{r4}
  60471c:	e12fff1e 	bx	lr
  604720:	00880db8 	.word	0x00880db8
  604724:	000017c4 	.word	0x000017c4

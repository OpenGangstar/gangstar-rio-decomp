/* _ZN14ScriptCommands12HudHighlightC1EP6Script
 * ScriptCommands::HudHighlight::HudHighlight(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14008
 * Address: 0x00606940  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 14008
 * Status: analysis listing
 */

00606940 <_ZN14ScriptCommands12HudHighlightC1EP6Script>:
  606940:	e59fc034 	ldr	ip, [pc, #52]	; 60697c <_ZN14ScriptCommands12HudHighlightC1EP6Script+0x3c>
  606944:	e59f2034 	ldr	r2, [pc, #52]	; 606980 <_ZN14ScriptCommands12HudHighlightC1EP6Script+0x40>
  606948:	e08fc00c 	add	ip, pc, ip
  60694c:	e5801004 	str	r1, [r0, #4]
  606950:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  606954:	e79c2002 	ldr	r2, [ip, r2]
  606958:	e3a04000 	mov	r4, #0	; 0x0
  60695c:	e5804010 	str	r4, [r0, #16]
  606960:	e2821040 	add	r1, r2, #64	; 0x40
  606964:	e580400c 	str	r4, [r0, #12]
  606968:	e2822008 	add	r2, r2, #8	; 0x8
  60696c:	e5801008 	str	r1, [r0, #8]
  606970:	e5802000 	str	r2, [r0]
  606974:	e8bd0010 	pop	{r4}
  606978:	e12fff1e 	bx	lr
  60697c:	0087eb5c 	.word	0x0087eb5c
  606980:	0000277c 	.word	0x0000277c

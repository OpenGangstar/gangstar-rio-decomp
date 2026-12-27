/* _ZN14ScriptCommands12HudHighlightC2EP6Script
 * ScriptCommands::HudHighlight::HudHighlight(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2324
 * Address: 0x006068fc  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2324
 * Status: analysis listing
 */

006068fc <_ZN14ScriptCommands12HudHighlightC2EP6Script>:
  6068fc:	e59fc034 	ldr	ip, [pc, #52]	; 606938 <_ZN14ScriptCommands12HudHighlightC2EP6Script+0x3c>
  606900:	e59f2034 	ldr	r2, [pc, #52]	; 60693c <_ZN14ScriptCommands12HudHighlightC2EP6Script+0x40>
  606904:	e08fc00c 	add	ip, pc, ip
  606908:	e5801004 	str	r1, [r0, #4]
  60690c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  606910:	e79c2002 	ldr	r2, [ip, r2]
  606914:	e3a04000 	mov	r4, #0	; 0x0
  606918:	e5804010 	str	r4, [r0, #16]
  60691c:	e2821040 	add	r1, r2, #64	; 0x40
  606920:	e580400c 	str	r4, [r0, #12]
  606924:	e2822008 	add	r2, r2, #8	; 0x8
  606928:	e5801008 	str	r1, [r0, #8]
  60692c:	e5802000 	str	r2, [r0]
  606930:	e8bd0010 	pop	{r4}
  606934:	e12fff1e 	bx	lr
  606938:	0087eba0 	.word	0x0087eba0
  60693c:	0000277c 	.word	0x0000277c

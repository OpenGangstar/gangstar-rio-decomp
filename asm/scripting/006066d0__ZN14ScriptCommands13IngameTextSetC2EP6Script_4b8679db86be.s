/* _ZN14ScriptCommands13IngameTextSetC2EP6Script
 * ScriptCommands::IngameTextSet::IngameTextSet(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8034
 * Address: 0x006066d0  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 8034
 * Status: analysis listing
 */

006066d0 <_ZN14ScriptCommands13IngameTextSetC2EP6Script>:
  6066d0:	e59fc034 	ldr	ip, [pc, #52]	; 60670c <_ZN14ScriptCommands13IngameTextSetC2EP6Script+0x3c>
  6066d4:	e59f2034 	ldr	r2, [pc, #52]	; 606710 <_ZN14ScriptCommands13IngameTextSetC2EP6Script+0x40>
  6066d8:	e08fc00c 	add	ip, pc, ip
  6066dc:	e5801004 	str	r1, [r0, #4]
  6066e0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6066e4:	e79c2002 	ldr	r2, [ip, r2]
  6066e8:	e3a04000 	mov	r4, #0	; 0x0
  6066ec:	e5804010 	str	r4, [r0, #16]
  6066f0:	e2821040 	add	r1, r2, #64	; 0x40
  6066f4:	e580400c 	str	r4, [r0, #12]
  6066f8:	e2822008 	add	r2, r2, #8	; 0x8
  6066fc:	e5801008 	str	r1, [r0, #8]
  606700:	e5802000 	str	r2, [r0]
  606704:	e8bd0010 	pop	{r4}
  606708:	e12fff1e 	bx	lr
  60670c:	0087edcc 	.word	0x0087edcc
  606710:	000034f4 	.word	0x000034f4

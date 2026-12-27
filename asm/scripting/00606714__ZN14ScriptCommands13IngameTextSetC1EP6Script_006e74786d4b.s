/* _ZN14ScriptCommands13IngameTextSetC1EP6Script
 * ScriptCommands::IngameTextSet::IngameTextSet(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16139
 * Address: 0x00606714  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16139
 * Status: analysis listing
 */

00606714 <_ZN14ScriptCommands13IngameTextSetC1EP6Script>:
  606714:	e59fc034 	ldr	ip, [pc, #52]	; 606750 <_ZN14ScriptCommands13IngameTextSetC1EP6Script+0x3c>
  606718:	e59f2034 	ldr	r2, [pc, #52]	; 606754 <_ZN14ScriptCommands13IngameTextSetC1EP6Script+0x40>
  60671c:	e08fc00c 	add	ip, pc, ip
  606720:	e5801004 	str	r1, [r0, #4]
  606724:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  606728:	e79c2002 	ldr	r2, [ip, r2]
  60672c:	e3a04000 	mov	r4, #0	; 0x0
  606730:	e5804010 	str	r4, [r0, #16]
  606734:	e2821040 	add	r1, r2, #64	; 0x40
  606738:	e580400c 	str	r4, [r0, #12]
  60673c:	e2822008 	add	r2, r2, #8	; 0x8
  606740:	e5801008 	str	r1, [r0, #8]
  606744:	e5802000 	str	r2, [r0]
  606748:	e8bd0010 	pop	{r4}
  60674c:	e12fff1e 	bx	lr
  606750:	0087ed88 	.word	0x0087ed88
  606754:	000034f4 	.word	0x000034f4

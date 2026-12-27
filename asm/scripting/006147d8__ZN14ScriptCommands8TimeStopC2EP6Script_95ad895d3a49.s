/* _ZN14ScriptCommands8TimeStopC2EP6Script
 * ScriptCommands::TimeStop::TimeStop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19257
 * Address: 0x006147d8  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 19257
 * Status: analysis listing
 */

006147d8 <_ZN14ScriptCommands8TimeStopC2EP6Script>:
  6147d8:	e59fc034 	ldr	ip, [pc, #52]	; 614814 <_ZN14ScriptCommands8TimeStopC2EP6Script+0x3c>
  6147dc:	e59f2034 	ldr	r2, [pc, #52]	; 614818 <_ZN14ScriptCommands8TimeStopC2EP6Script+0x40>
  6147e0:	e08fc00c 	add	ip, pc, ip
  6147e4:	e5801004 	str	r1, [r0, #4]
  6147e8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6147ec:	e79c2002 	ldr	r2, [ip, r2]
  6147f0:	e3a04000 	mov	r4, #0	; 0x0
  6147f4:	e5c04010 	strb	r4, [r0, #16]
  6147f8:	e2821040 	add	r1, r2, #64	; 0x40
  6147fc:	e580400c 	str	r4, [r0, #12]
  614800:	e2822008 	add	r2, r2, #8	; 0x8
  614804:	e5801008 	str	r1, [r0, #8]
  614808:	e5802000 	str	r2, [r0]
  61480c:	e8bd0010 	pop	{r4}
  614810:	e12fff1e 	bx	lr
  614814:	00870cc4 	.word	0x00870cc4
  614818:	000027fc 	.word	0x000027fc

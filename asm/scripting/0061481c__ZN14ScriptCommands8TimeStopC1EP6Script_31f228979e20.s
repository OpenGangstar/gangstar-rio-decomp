/* _ZN14ScriptCommands8TimeStopC1EP6Script
 * ScriptCommands::TimeStop::TimeStop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23891
 * Address: 0x0061481c  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23891
 * Status: analysis listing
 */

0061481c <_ZN14ScriptCommands8TimeStopC1EP6Script>:
  61481c:	e59fc034 	ldr	ip, [pc, #52]	; 614858 <_ZN14ScriptCommands8TimeStopC1EP6Script+0x3c>
  614820:	e59f2034 	ldr	r2, [pc, #52]	; 61485c <_ZN14ScriptCommands8TimeStopC1EP6Script+0x40>
  614824:	e08fc00c 	add	ip, pc, ip
  614828:	e5801004 	str	r1, [r0, #4]
  61482c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  614830:	e79c2002 	ldr	r2, [ip, r2]
  614834:	e3a04000 	mov	r4, #0	; 0x0
  614838:	e5c04010 	strb	r4, [r0, #16]
  61483c:	e2821040 	add	r1, r2, #64	; 0x40
  614840:	e580400c 	str	r4, [r0, #12]
  614844:	e2822008 	add	r2, r2, #8	; 0x8
  614848:	e5801008 	str	r1, [r0, #8]
  61484c:	e5802000 	str	r2, [r0]
  614850:	e8bd0010 	pop	{r4}
  614854:	e12fff1e 	bx	lr
  614858:	00870c80 	.word	0x00870c80
  61485c:	000027fc 	.word	0x000027fc

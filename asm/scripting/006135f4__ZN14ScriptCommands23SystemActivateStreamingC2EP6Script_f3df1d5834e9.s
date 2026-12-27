/* _ZN14ScriptCommands23SystemActivateStreamingC2EP6Script
 * ScriptCommands::SystemActivateStreaming::SystemActivateStreaming(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11361
 * Address: 0x006135f4  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11361
 * Status: analysis listing
 */

006135f4 <_ZN14ScriptCommands23SystemActivateStreamingC2EP6Script>:
  6135f4:	e59fc034 	ldr	ip, [pc, #52]	; 613630 <_ZN14ScriptCommands23SystemActivateStreamingC2EP6Script+0x3c>
  6135f8:	e59f2034 	ldr	r2, [pc, #52]	; 613634 <_ZN14ScriptCommands23SystemActivateStreamingC2EP6Script+0x40>
  6135fc:	e08fc00c 	add	ip, pc, ip
  613600:	e5801004 	str	r1, [r0, #4]
  613604:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  613608:	e79c2002 	ldr	r2, [ip, r2]
  61360c:	e3a04000 	mov	r4, #0	; 0x0
  613610:	e5c04010 	strb	r4, [r0, #16]
  613614:	e2821040 	add	r1, r2, #64	; 0x40
  613618:	e580400c 	str	r4, [r0, #12]
  61361c:	e2822008 	add	r2, r2, #8	; 0x8
  613620:	e5801008 	str	r1, [r0, #8]
  613624:	e5802000 	str	r2, [r0]
  613628:	e8bd0010 	pop	{r4}
  61362c:	e12fff1e 	bx	lr
  613630:	00871ea8 	.word	0x00871ea8
  613634:	000030e4 	.word	0x000030e4

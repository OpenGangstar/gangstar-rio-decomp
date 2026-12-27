/* _ZN14ScriptCommands23SystemActivateStreamingC1EP6Script
 * ScriptCommands::SystemActivateStreaming::SystemActivateStreaming(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27044
 * Address: 0x00613638  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27044
 * Status: analysis listing
 */

00613638 <_ZN14ScriptCommands23SystemActivateStreamingC1EP6Script>:
  613638:	e59fc034 	ldr	ip, [pc, #52]	; 613674 <_ZN14ScriptCommands23SystemActivateStreamingC1EP6Script+0x3c>
  61363c:	e59f2034 	ldr	r2, [pc, #52]	; 613678 <_ZN14ScriptCommands23SystemActivateStreamingC1EP6Script+0x40>
  613640:	e08fc00c 	add	ip, pc, ip
  613644:	e5801004 	str	r1, [r0, #4]
  613648:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  61364c:	e79c2002 	ldr	r2, [ip, r2]
  613650:	e3a04000 	mov	r4, #0	; 0x0
  613654:	e5c04010 	strb	r4, [r0, #16]
  613658:	e2821040 	add	r1, r2, #64	; 0x40
  61365c:	e580400c 	str	r4, [r0, #12]
  613660:	e2822008 	add	r2, r2, #8	; 0x8
  613664:	e5801008 	str	r1, [r0, #8]
  613668:	e5802000 	str	r2, [r0]
  61366c:	e8bd0010 	pop	{r4}
  613670:	e12fff1e 	bx	lr
  613674:	00871e64 	.word	0x00871e64
  613678:	000030e4 	.word	0x000030e4

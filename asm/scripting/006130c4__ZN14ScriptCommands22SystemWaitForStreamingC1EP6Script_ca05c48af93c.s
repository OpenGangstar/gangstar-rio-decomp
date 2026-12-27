/* _ZN14ScriptCommands22SystemWaitForStreamingC1EP6Script
 * ScriptCommands::SystemWaitForStreaming::SystemWaitForStreaming(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5433
 * Address: 0x006130c4  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 5433
 * Status: analysis listing
 */

006130c4 <_ZN14ScriptCommands22SystemWaitForStreamingC1EP6Script>:
  6130c4:	e59fc034 	ldr	ip, [pc, #52]	; 613100 <_ZN14ScriptCommands22SystemWaitForStreamingC1EP6Script+0x3c>
  6130c8:	e59f2034 	ldr	r2, [pc, #52]	; 613104 <_ZN14ScriptCommands22SystemWaitForStreamingC1EP6Script+0x40>
  6130cc:	e08fc00c 	add	ip, pc, ip
  6130d0:	e5801004 	str	r1, [r0, #4]
  6130d4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6130d8:	e79c2002 	ldr	r2, [ip, r2]
  6130dc:	e3a04000 	mov	r4, #0	; 0x0
  6130e0:	e5c04010 	strb	r4, [r0, #16]
  6130e4:	e2821040 	add	r1, r2, #64	; 0x40
  6130e8:	e580400c 	str	r4, [r0, #12]
  6130ec:	e2822008 	add	r2, r2, #8	; 0x8
  6130f0:	e5801008 	str	r1, [r0, #8]
  6130f4:	e5802000 	str	r2, [r0]
  6130f8:	e8bd0010 	pop	{r4}
  6130fc:	e12fff1e 	bx	lr
  613100:	008723d8 	.word	0x008723d8
  613104:	00001a9c 	.word	0x00001a9c

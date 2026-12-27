/* _ZN14ScriptCommands22SystemWaitForStreamingC2EP6Script
 * ScriptCommands::SystemWaitForStreaming::SystemWaitForStreaming(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28253
 * Address: 0x00613080  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 28253
 * Status: analysis listing
 */

00613080 <_ZN14ScriptCommands22SystemWaitForStreamingC2EP6Script>:
  613080:	e59fc034 	ldr	ip, [pc, #52]	; 6130bc <_ZN14ScriptCommands22SystemWaitForStreamingC2EP6Script+0x3c>
  613084:	e59f2034 	ldr	r2, [pc, #52]	; 6130c0 <_ZN14ScriptCommands22SystemWaitForStreamingC2EP6Script+0x40>
  613088:	e08fc00c 	add	ip, pc, ip
  61308c:	e5801004 	str	r1, [r0, #4]
  613090:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  613094:	e79c2002 	ldr	r2, [ip, r2]
  613098:	e3a04000 	mov	r4, #0	; 0x0
  61309c:	e5c04010 	strb	r4, [r0, #16]
  6130a0:	e2821040 	add	r1, r2, #64	; 0x40
  6130a4:	e580400c 	str	r4, [r0, #12]
  6130a8:	e2822008 	add	r2, r2, #8	; 0x8
  6130ac:	e5801008 	str	r1, [r0, #8]
  6130b0:	e5802000 	str	r2, [r0]
  6130b4:	e8bd0010 	pop	{r4}
  6130b8:	e12fff1e 	bx	lr
  6130bc:	0087241c 	.word	0x0087241c
  6130c0:	00001a9c 	.word	0x00001a9c

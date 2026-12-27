/* _ZN14ScriptCommands9CineStartC1EP6Script
 * ScriptCommands::CineStart::CineStart(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26812
 * Address: 0x00604928  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26812
 * Status: analysis listing
 */

00604928 <_ZN14ScriptCommands9CineStartC1EP6Script>:
  604928:	e59fc034 	ldr	ip, [pc, #52]	; 604964 <_ZN14ScriptCommands9CineStartC1EP6Script+0x3c>
  60492c:	e59f2034 	ldr	r2, [pc, #52]	; 604968 <_ZN14ScriptCommands9CineStartC1EP6Script+0x40>
  604930:	e08fc00c 	add	ip, pc, ip
  604934:	e5801004 	str	r1, [r0, #4]
  604938:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60493c:	e79c2002 	ldr	r2, [ip, r2]
  604940:	e3a04000 	mov	r4, #0	; 0x0
  604944:	e5c04010 	strb	r4, [r0, #16]
  604948:	e2821040 	add	r1, r2, #64	; 0x40
  60494c:	e580400c 	str	r4, [r0, #12]
  604950:	e2822008 	add	r2, r2, #8	; 0x8
  604954:	e5801008 	str	r1, [r0, #8]
  604958:	e5802000 	str	r2, [r0]
  60495c:	e8bd0010 	pop	{r4}
  604960:	e12fff1e 	bx	lr
  604964:	00880b74 	.word	0x00880b74
  604968:	00001188 	.word	0x00001188

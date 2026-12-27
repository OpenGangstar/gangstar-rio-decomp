/* _ZN14ScriptCommands9CineStartC2EP6Script
 * ScriptCommands::CineStart::CineStart(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23240
 * Address: 0x006048e4  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23240
 * Status: analysis listing
 */

006048e4 <_ZN14ScriptCommands9CineStartC2EP6Script>:
  6048e4:	e59fc034 	ldr	ip, [pc, #52]	; 604920 <_ZN14ScriptCommands9CineStartC2EP6Script+0x3c>
  6048e8:	e59f2034 	ldr	r2, [pc, #52]	; 604924 <_ZN14ScriptCommands9CineStartC2EP6Script+0x40>
  6048ec:	e08fc00c 	add	ip, pc, ip
  6048f0:	e5801004 	str	r1, [r0, #4]
  6048f4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  6048f8:	e79c2002 	ldr	r2, [ip, r2]
  6048fc:	e3a04000 	mov	r4, #0	; 0x0
  604900:	e5c04010 	strb	r4, [r0, #16]
  604904:	e2821040 	add	r1, r2, #64	; 0x40
  604908:	e580400c 	str	r4, [r0, #12]
  60490c:	e2822008 	add	r2, r2, #8	; 0x8
  604910:	e5801008 	str	r1, [r0, #8]
  604914:	e5802000 	str	r2, [r0]
  604918:	e8bd0010 	pop	{r4}
  60491c:	e12fff1e 	bx	lr
  604920:	00880bb8 	.word	0x00880bb8
  604924:	00001188 	.word	0x00001188

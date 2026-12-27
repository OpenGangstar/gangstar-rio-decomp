/* _ZN14ScriptCommands14ObjectToEscapeC2EP6Script
 * ScriptCommands::ObjectToEscape::ObjectToEscape(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18894
 * Address: 0x0060a774  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 18894
 * Status: analysis listing
 */

0060a774 <_ZN14ScriptCommands14ObjectToEscapeC2EP6Script>:
  60a774:	e59f2048 	ldr	r2, [pc, #72]	; 60a7c4 <_ZN14ScriptCommands14ObjectToEscapeC2EP6Script+0x50>
  60a778:	e92d0030 	push	{r4, r5}
  60a77c:	e59fc044 	ldr	ip, [pc, #68]	; 60a7c8 <_ZN14ScriptCommands14ObjectToEscapeC2EP6Script+0x54>
  60a780:	e59f5044 	ldr	r5, [pc, #68]	; 60a7cc <_ZN14ScriptCommands14ObjectToEscapeC2EP6Script+0x58>
  60a784:	e08f2002 	add	r2, pc, r2
  60a788:	e3a04000 	mov	r4, #0	; 0x0
  60a78c:	e5801004 	str	r1, [r0, #4]
  60a790:	e792c00c 	ldr	ip, [r2, ip]
  60a794:	e7925005 	ldr	r5, [r2, r5]
  60a798:	e5804014 	str	r4, [r0, #20]
  60a79c:	e28c2040 	add	r2, ip, #64	; 0x40
  60a7a0:	e285500c 	add	r5, r5, #12	; 0xc
  60a7a4:	e28cc008 	add	ip, ip, #8	; 0x8
  60a7a8:	e5805018 	str	r5, [r0, #24]
  60a7ac:	e5802008 	str	r2, [r0, #8]
  60a7b0:	e580c000 	str	ip, [r0]
  60a7b4:	e580400c 	str	r4, [r0, #12]
  60a7b8:	e5c04010 	strb	r4, [r0, #16]
  60a7bc:	e8bd0030 	pop	{r4, r5}
  60a7c0:	e12fff1e 	bx	lr
  60a7c4:	0087ad20 	.word	0x0087ad20
  60a7c8:	000021dc 	.word	0x000021dc
  60a7cc:	000041b8 	.word	0x000041b8

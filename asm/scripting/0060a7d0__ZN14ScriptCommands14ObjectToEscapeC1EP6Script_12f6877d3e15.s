/* _ZN14ScriptCommands14ObjectToEscapeC1EP6Script
 * ScriptCommands::ObjectToEscape::ObjectToEscape(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 684
 * Address: 0x0060a7d0  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 684
 * Status: analysis listing
 */

0060a7d0 <_ZN14ScriptCommands14ObjectToEscapeC1EP6Script>:
  60a7d0:	e59f2048 	ldr	r2, [pc, #72]	; 60a820 <_ZN14ScriptCommands14ObjectToEscapeC1EP6Script+0x50>
  60a7d4:	e92d0030 	push	{r4, r5}
  60a7d8:	e59fc044 	ldr	ip, [pc, #68]	; 60a824 <_ZN14ScriptCommands14ObjectToEscapeC1EP6Script+0x54>
  60a7dc:	e59f5044 	ldr	r5, [pc, #68]	; 60a828 <_ZN14ScriptCommands14ObjectToEscapeC1EP6Script+0x58>
  60a7e0:	e08f2002 	add	r2, pc, r2
  60a7e4:	e3a04000 	mov	r4, #0	; 0x0
  60a7e8:	e5801004 	str	r1, [r0, #4]
  60a7ec:	e792c00c 	ldr	ip, [r2, ip]
  60a7f0:	e7925005 	ldr	r5, [r2, r5]
  60a7f4:	e5804014 	str	r4, [r0, #20]
  60a7f8:	e28c2040 	add	r2, ip, #64	; 0x40
  60a7fc:	e285500c 	add	r5, r5, #12	; 0xc
  60a800:	e28cc008 	add	ip, ip, #8	; 0x8
  60a804:	e5805018 	str	r5, [r0, #24]
  60a808:	e5802008 	str	r2, [r0, #8]
  60a80c:	e580c000 	str	ip, [r0]
  60a810:	e580400c 	str	r4, [r0, #12]
  60a814:	e5c04010 	strb	r4, [r0, #16]
  60a818:	e8bd0030 	pop	{r4, r5}
  60a81c:	e12fff1e 	bx	lr
  60a820:	0087acc4 	.word	0x0087acc4
  60a824:	000021dc 	.word	0x000021dc
  60a828:	000041b8 	.word	0x000041b8

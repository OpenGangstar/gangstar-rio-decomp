/* _ZN14ScriptCommands15ObjectToProtectC1EP6Script
 * ScriptCommands::ObjectToProtect::ObjectToProtect(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7355
 * Address: 0x0060a998  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 7355
 * Status: analysis listing
 */

0060a998 <_ZN14ScriptCommands15ObjectToProtectC1EP6Script>:
  60a998:	e59f2048 	ldr	r2, [pc, #72]	; 60a9e8 <_ZN14ScriptCommands15ObjectToProtectC1EP6Script+0x50>
  60a99c:	e92d0030 	push	{r4, r5}
  60a9a0:	e59fc044 	ldr	ip, [pc, #68]	; 60a9ec <_ZN14ScriptCommands15ObjectToProtectC1EP6Script+0x54>
  60a9a4:	e59f5044 	ldr	r5, [pc, #68]	; 60a9f0 <_ZN14ScriptCommands15ObjectToProtectC1EP6Script+0x58>
  60a9a8:	e08f2002 	add	r2, pc, r2
  60a9ac:	e3a04000 	mov	r4, #0	; 0x0
  60a9b0:	e5801004 	str	r1, [r0, #4]
  60a9b4:	e792c00c 	ldr	ip, [r2, ip]
  60a9b8:	e7925005 	ldr	r5, [r2, r5]
  60a9bc:	e5c04014 	strb	r4, [r0, #20]
  60a9c0:	e28c2040 	add	r2, ip, #64	; 0x40
  60a9c4:	e285500c 	add	r5, r5, #12	; 0xc
  60a9c8:	e28cc008 	add	ip, ip, #8	; 0x8
  60a9cc:	e5805018 	str	r5, [r0, #24]
  60a9d0:	e5802008 	str	r2, [r0, #8]
  60a9d4:	e580c000 	str	ip, [r0]
  60a9d8:	e580400c 	str	r4, [r0, #12]
  60a9dc:	e5804010 	str	r4, [r0, #16]
  60a9e0:	e8bd0030 	pop	{r4, r5}
  60a9e4:	e12fff1e 	bx	lr
  60a9e8:	0087aafc 	.word	0x0087aafc
  60a9ec:	000020a4 	.word	0x000020a4
  60a9f0:	000041b8 	.word	0x000041b8

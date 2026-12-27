/* _ZN14ScriptCommands8CinePlayC1EP6Script
 * ScriptCommands::CinePlay::CinePlay(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31786
 * Address: 0x00604e4c  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 31786
 * Status: analysis listing
 */

00604e4c <_ZN14ScriptCommands8CinePlayC1EP6Script>:
  604e4c:	e59f2048 	ldr	r2, [pc, #72]	; 604e9c <_ZN14ScriptCommands8CinePlayC1EP6Script+0x50>
  604e50:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  604e54:	e59fc044 	ldr	ip, [pc, #68]	; 604ea0 <_ZN14ScriptCommands8CinePlayC1EP6Script+0x54>
  604e58:	e59f4044 	ldr	r4, [pc, #68]	; 604ea4 <_ZN14ScriptCommands8CinePlayC1EP6Script+0x58>
  604e5c:	e08f2002 	add	r2, pc, r2
  604e60:	e5801004 	str	r1, [r0, #4]
  604e64:	e792c00c 	ldr	ip, [r2, ip]
  604e68:	e7924004 	ldr	r4, [r2, r4]
  604e6c:	e3a02000 	mov	r2, #0	; 0x0
  604e70:	e580200c 	str	r2, [r0, #12]
  604e74:	e28c2040 	add	r2, ip, #64	; 0x40
  604e78:	e284400c 	add	r4, r4, #12	; 0xc
  604e7c:	e28cc008 	add	ip, ip, #8	; 0x8
  604e80:	e5804018 	str	r4, [r0, #24]
  604e84:	e5802008 	str	r2, [r0, #8]
  604e88:	e580c000 	str	ip, [r0]
  604e8c:	e5804010 	str	r4, [r0, #16]
  604e90:	e5804014 	str	r4, [r0, #20]
  604e94:	e8bd0010 	pop	{r4}
  604e98:	e12fff1e 	bx	lr
  604e9c:	00880648 	.word	0x00880648
  604ea0:	0000414c 	.word	0x0000414c
  604ea4:	000041b8 	.word	0x000041b8

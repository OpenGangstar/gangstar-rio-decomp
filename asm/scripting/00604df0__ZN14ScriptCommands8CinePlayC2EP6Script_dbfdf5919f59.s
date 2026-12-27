/* _ZN14ScriptCommands8CinePlayC2EP6Script
 * ScriptCommands::CinePlay::CinePlay(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6874
 * Address: 0x00604df0  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 6874
 * Status: analysis listing
 */

00604df0 <_ZN14ScriptCommands8CinePlayC2EP6Script>:
  604df0:	e59f2048 	ldr	r2, [pc, #72]	; 604e40 <_ZN14ScriptCommands8CinePlayC2EP6Script+0x50>
  604df4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  604df8:	e59fc044 	ldr	ip, [pc, #68]	; 604e44 <_ZN14ScriptCommands8CinePlayC2EP6Script+0x54>
  604dfc:	e59f4044 	ldr	r4, [pc, #68]	; 604e48 <_ZN14ScriptCommands8CinePlayC2EP6Script+0x58>
  604e00:	e08f2002 	add	r2, pc, r2
  604e04:	e5801004 	str	r1, [r0, #4]
  604e08:	e792c00c 	ldr	ip, [r2, ip]
  604e0c:	e7924004 	ldr	r4, [r2, r4]
  604e10:	e3a02000 	mov	r2, #0	; 0x0
  604e14:	e580200c 	str	r2, [r0, #12]
  604e18:	e28c2040 	add	r2, ip, #64	; 0x40
  604e1c:	e284400c 	add	r4, r4, #12	; 0xc
  604e20:	e28cc008 	add	ip, ip, #8	; 0x8
  604e24:	e5804018 	str	r4, [r0, #24]
  604e28:	e5802008 	str	r2, [r0, #8]
  604e2c:	e580c000 	str	ip, [r0]
  604e30:	e5804010 	str	r4, [r0, #16]
  604e34:	e5804014 	str	r4, [r0, #20]
  604e38:	e8bd0010 	pop	{r4}
  604e3c:	e12fff1e 	bx	lr
  604e40:	008806a4 	.word	0x008806a4
  604e44:	0000414c 	.word	0x0000414c
  604e48:	000041b8 	.word	0x000041b8

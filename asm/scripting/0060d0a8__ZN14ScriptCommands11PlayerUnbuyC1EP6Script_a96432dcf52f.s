/* _ZN14ScriptCommands11PlayerUnbuyC1EP6Script
 * ScriptCommands::PlayerUnbuy::PlayerUnbuy(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19694
 * Address: 0x0060d0a8  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 19694
 * Status: analysis listing
 */

0060d0a8 <_ZN14ScriptCommands11PlayerUnbuyC1EP6Script>:
  60d0a8:	e59fc034 	ldr	ip, [pc, #52]	; 60d0e4 <_ZN14ScriptCommands11PlayerUnbuyC1EP6Script+0x3c>
  60d0ac:	e59f2034 	ldr	r2, [pc, #52]	; 60d0e8 <_ZN14ScriptCommands11PlayerUnbuyC1EP6Script+0x40>
  60d0b0:	e08fc00c 	add	ip, pc, ip
  60d0b4:	e5801004 	str	r1, [r0, #4]
  60d0b8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60d0bc:	e79c2002 	ldr	r2, [ip, r2]
  60d0c0:	e3a04000 	mov	r4, #0	; 0x0
  60d0c4:	e5804010 	str	r4, [r0, #16]
  60d0c8:	e2821040 	add	r1, r2, #64	; 0x40
  60d0cc:	e580400c 	str	r4, [r0, #12]
  60d0d0:	e2822008 	add	r2, r2, #8	; 0x8
  60d0d4:	e5801008 	str	r1, [r0, #8]
  60d0d8:	e5802000 	str	r2, [r0]
  60d0dc:	e8bd0010 	pop	{r4}
  60d0e0:	e12fff1e 	bx	lr
  60d0e4:	008783f4 	.word	0x008783f4
  60d0e8:	00001a5c 	.word	0x00001a5c

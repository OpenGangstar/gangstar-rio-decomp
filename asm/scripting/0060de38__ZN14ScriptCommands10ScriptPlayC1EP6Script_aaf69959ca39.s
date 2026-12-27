/* _ZN14ScriptCommands10ScriptPlayC1EP6Script
 * ScriptCommands::ScriptPlay::ScriptPlay(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25942
 * Address: 0x0060de38  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 25942
 * Status: analysis listing
 */

0060de38 <_ZN14ScriptCommands10ScriptPlayC1EP6Script>:
  60de38:	e59fc034 	ldr	ip, [pc, #52]	; 60de74 <_ZN14ScriptCommands10ScriptPlayC1EP6Script+0x3c>
  60de3c:	e59f2034 	ldr	r2, [pc, #52]	; 60de78 <_ZN14ScriptCommands10ScriptPlayC1EP6Script+0x40>
  60de40:	e08fc00c 	add	ip, pc, ip
  60de44:	e5801004 	str	r1, [r0, #4]
  60de48:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60de4c:	e79c2002 	ldr	r2, [ip, r2]
  60de50:	e3a04000 	mov	r4, #0	; 0x0
  60de54:	e5804010 	str	r4, [r0, #16]
  60de58:	e2821040 	add	r1, r2, #64	; 0x40
  60de5c:	e580400c 	str	r4, [r0, #12]
  60de60:	e2822008 	add	r2, r2, #8	; 0x8
  60de64:	e5801008 	str	r1, [r0, #8]
  60de68:	e5802000 	str	r2, [r0]
  60de6c:	e8bd0010 	pop	{r4}
  60de70:	e12fff1e 	bx	lr
  60de74:	00877664 	.word	0x00877664
  60de78:	0000370c 	.word	0x0000370c

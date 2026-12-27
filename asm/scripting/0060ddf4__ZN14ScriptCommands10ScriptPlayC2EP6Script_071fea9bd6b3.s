/* _ZN14ScriptCommands10ScriptPlayC2EP6Script
 * ScriptCommands::ScriptPlay::ScriptPlay(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20622
 * Address: 0x0060ddf4  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 20622
 * Status: analysis listing
 */

0060ddf4 <_ZN14ScriptCommands10ScriptPlayC2EP6Script>:
  60ddf4:	e59fc034 	ldr	ip, [pc, #52]	; 60de30 <_ZN14ScriptCommands10ScriptPlayC2EP6Script+0x3c>
  60ddf8:	e59f2034 	ldr	r2, [pc, #52]	; 60de34 <_ZN14ScriptCommands10ScriptPlayC2EP6Script+0x40>
  60ddfc:	e08fc00c 	add	ip, pc, ip
  60de00:	e5801004 	str	r1, [r0, #4]
  60de04:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60de08:	e79c2002 	ldr	r2, [ip, r2]
  60de0c:	e3a04000 	mov	r4, #0	; 0x0
  60de10:	e5804010 	str	r4, [r0, #16]
  60de14:	e2821040 	add	r1, r2, #64	; 0x40
  60de18:	e580400c 	str	r4, [r0, #12]
  60de1c:	e2822008 	add	r2, r2, #8	; 0x8
  60de20:	e5801008 	str	r1, [r0, #8]
  60de24:	e5802000 	str	r2, [r0]
  60de28:	e8bd0010 	pop	{r4}
  60de2c:	e12fff1e 	bx	lr
  60de30:	008776a8 	.word	0x008776a8
  60de34:	0000370c 	.word	0x0000370c

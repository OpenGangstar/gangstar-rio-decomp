/* _ZN14ScriptCommands13PlayerUnequipC2EP6Script
 * ScriptCommands::PlayerUnequip::PlayerUnequip(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20653
 * Address: 0x0060cdc8  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 20653
 * Status: analysis listing
 */

0060cdc8 <_ZN14ScriptCommands13PlayerUnequipC2EP6Script>:
  60cdc8:	e59fc034 	ldr	ip, [pc, #52]	; 60ce04 <_ZN14ScriptCommands13PlayerUnequipC2EP6Script+0x3c>
  60cdcc:	e59f2034 	ldr	r2, [pc, #52]	; 60ce08 <_ZN14ScriptCommands13PlayerUnequipC2EP6Script+0x40>
  60cdd0:	e08fc00c 	add	ip, pc, ip
  60cdd4:	e5801004 	str	r1, [r0, #4]
  60cdd8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60cddc:	e79c2002 	ldr	r2, [ip, r2]
  60cde0:	e3a04000 	mov	r4, #0	; 0x0
  60cde4:	e5804010 	str	r4, [r0, #16]
  60cde8:	e2821040 	add	r1, r2, #64	; 0x40
  60cdec:	e580400c 	str	r4, [r0, #12]
  60cdf0:	e2822008 	add	r2, r2, #8	; 0x8
  60cdf4:	e5801008 	str	r1, [r0, #8]
  60cdf8:	e5802000 	str	r2, [r0]
  60cdfc:	e8bd0010 	pop	{r4}
  60ce00:	e12fff1e 	bx	lr
  60ce04:	008786d4 	.word	0x008786d4
  60ce08:	00004ad8 	.word	0x00004ad8

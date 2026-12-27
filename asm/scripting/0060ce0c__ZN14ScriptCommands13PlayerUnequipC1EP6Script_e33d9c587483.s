/* _ZN14ScriptCommands13PlayerUnequipC1EP6Script
 * ScriptCommands::PlayerUnequip::PlayerUnequip(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 218
 * Address: 0x0060ce0c  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 218
 * Status: analysis listing
 */

0060ce0c <_ZN14ScriptCommands13PlayerUnequipC1EP6Script>:
  60ce0c:	e59fc034 	ldr	ip, [pc, #52]	; 60ce48 <_ZN14ScriptCommands13PlayerUnequipC1EP6Script+0x3c>
  60ce10:	e59f2034 	ldr	r2, [pc, #52]	; 60ce4c <_ZN14ScriptCommands13PlayerUnequipC1EP6Script+0x40>
  60ce14:	e08fc00c 	add	ip, pc, ip
  60ce18:	e5801004 	str	r1, [r0, #4]
  60ce1c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60ce20:	e79c2002 	ldr	r2, [ip, r2]
  60ce24:	e3a04000 	mov	r4, #0	; 0x0
  60ce28:	e5804010 	str	r4, [r0, #16]
  60ce2c:	e2821040 	add	r1, r2, #64	; 0x40
  60ce30:	e580400c 	str	r4, [r0, #12]
  60ce34:	e2822008 	add	r2, r2, #8	; 0x8
  60ce38:	e5801008 	str	r1, [r0, #8]
  60ce3c:	e5802000 	str	r2, [r0]
  60ce40:	e8bd0010 	pop	{r4}
  60ce44:	e12fff1e 	bx	lr
  60ce48:	00878690 	.word	0x00878690
  60ce4c:	00004ad8 	.word	0x00004ad8

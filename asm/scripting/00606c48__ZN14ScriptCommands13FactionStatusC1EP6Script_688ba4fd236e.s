/* _ZN14ScriptCommands13FactionStatusC1EP6Script
 * ScriptCommands::FactionStatus::FactionStatus(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15117
 * Address: 0x00606c48  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 15117
 * Status: analysis listing
 */

00606c48 <_ZN14ScriptCommands13FactionStatusC1EP6Script>:
  606c48:	e59fc038 	ldr	ip, [pc, #56]	; 606c88 <_ZN14ScriptCommands13FactionStatusC1EP6Script+0x40>
  606c4c:	e59f2038 	ldr	r2, [pc, #56]	; 606c8c <_ZN14ScriptCommands13FactionStatusC1EP6Script+0x44>
  606c50:	e08fc00c 	add	ip, pc, ip
  606c54:	e5801004 	str	r1, [r0, #4]
  606c58:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  606c5c:	e79c2002 	ldr	r2, [ip, r2]
  606c60:	e3a04000 	mov	r4, #0	; 0x0
  606c64:	e5804014 	str	r4, [r0, #20]
  606c68:	e2821040 	add	r1, r2, #64	; 0x40
  606c6c:	e580400c 	str	r4, [r0, #12]
  606c70:	e2822008 	add	r2, r2, #8	; 0x8
  606c74:	e5801008 	str	r1, [r0, #8]
  606c78:	e5c04010 	strb	r4, [r0, #16]
  606c7c:	e5802000 	str	r2, [r0]
  606c80:	e8bd0010 	pop	{r4}
  606c84:	e12fff1e 	bx	lr
  606c88:	0087e854 	.word	0x0087e854
  606c8c:	00000b20 	.word	0x00000b20

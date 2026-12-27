/* _ZN14ScriptCommands13FactionStatusC2EP6Script
 * ScriptCommands::FactionStatus::FactionStatus(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31564
 * Address: 0x00606c00  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 31564
 * Status: analysis listing
 */

00606c00 <_ZN14ScriptCommands13FactionStatusC2EP6Script>:
  606c00:	e59fc038 	ldr	ip, [pc, #56]	; 606c40 <_ZN14ScriptCommands13FactionStatusC2EP6Script+0x40>
  606c04:	e59f2038 	ldr	r2, [pc, #56]	; 606c44 <_ZN14ScriptCommands13FactionStatusC2EP6Script+0x44>
  606c08:	e08fc00c 	add	ip, pc, ip
  606c0c:	e5801004 	str	r1, [r0, #4]
  606c10:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  606c14:	e79c2002 	ldr	r2, [ip, r2]
  606c18:	e3a04000 	mov	r4, #0	; 0x0
  606c1c:	e5804014 	str	r4, [r0, #20]
  606c20:	e2821040 	add	r1, r2, #64	; 0x40
  606c24:	e580400c 	str	r4, [r0, #12]
  606c28:	e2822008 	add	r2, r2, #8	; 0x8
  606c2c:	e5801008 	str	r1, [r0, #8]
  606c30:	e5c04010 	strb	r4, [r0, #16]
  606c34:	e5802000 	str	r2, [r0]
  606c38:	e8bd0010 	pop	{r4}
  606c3c:	e12fff1e 	bx	lr
  606c40:	0087e89c 	.word	0x0087e89c
  606c44:	00000b20 	.word	0x00000b20

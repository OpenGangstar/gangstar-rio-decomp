/* _ZN14ScriptCommands14PlayerGiveCashC1EP6Script
 * ScriptCommands::PlayerGiveCash::PlayerGiveCash(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17621
 * Address: 0x0060be18  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 17621
 * Status: analysis listing
 */

0060be18 <_ZN14ScriptCommands14PlayerGiveCashC1EP6Script>:
  60be18:	e59fc034 	ldr	ip, [pc, #52]	; 60be54 <_ZN14ScriptCommands14PlayerGiveCashC1EP6Script+0x3c>
  60be1c:	e59f2034 	ldr	r2, [pc, #52]	; 60be58 <_ZN14ScriptCommands14PlayerGiveCashC1EP6Script+0x40>
  60be20:	e08fc00c 	add	ip, pc, ip
  60be24:	e5801004 	str	r1, [r0, #4]
  60be28:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60be2c:	e79c2002 	ldr	r2, [ip, r2]
  60be30:	e3a04000 	mov	r4, #0	; 0x0
  60be34:	e5804010 	str	r4, [r0, #16]
  60be38:	e2821040 	add	r1, r2, #64	; 0x40
  60be3c:	e580400c 	str	r4, [r0, #12]
  60be40:	e2822008 	add	r2, r2, #8	; 0x8
  60be44:	e5801008 	str	r1, [r0, #8]
  60be48:	e5802000 	str	r2, [r0]
  60be4c:	e8bd0010 	pop	{r4}
  60be50:	e12fff1e 	bx	lr
  60be54:	00879684 	.word	0x00879684
  60be58:	00002e0c 	.word	0x00002e0c

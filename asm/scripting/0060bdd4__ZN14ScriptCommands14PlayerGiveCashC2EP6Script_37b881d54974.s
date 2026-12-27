/* _ZN14ScriptCommands14PlayerGiveCashC2EP6Script
 * ScriptCommands::PlayerGiveCash::PlayerGiveCash(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2662
 * Address: 0x0060bdd4  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2662
 * Status: analysis listing
 */

0060bdd4 <_ZN14ScriptCommands14PlayerGiveCashC2EP6Script>:
  60bdd4:	e59fc034 	ldr	ip, [pc, #52]	; 60be10 <_ZN14ScriptCommands14PlayerGiveCashC2EP6Script+0x3c>
  60bdd8:	e59f2034 	ldr	r2, [pc, #52]	; 60be14 <_ZN14ScriptCommands14PlayerGiveCashC2EP6Script+0x40>
  60bddc:	e08fc00c 	add	ip, pc, ip
  60bde0:	e5801004 	str	r1, [r0, #4]
  60bde4:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60bde8:	e79c2002 	ldr	r2, [ip, r2]
  60bdec:	e3a04000 	mov	r4, #0	; 0x0
  60bdf0:	e5804010 	str	r4, [r0, #16]
  60bdf4:	e2821040 	add	r1, r2, #64	; 0x40
  60bdf8:	e580400c 	str	r4, [r0, #12]
  60bdfc:	e2822008 	add	r2, r2, #8	; 0x8
  60be00:	e5801008 	str	r1, [r0, #8]
  60be04:	e5802000 	str	r2, [r0]
  60be08:	e8bd0010 	pop	{r4}
  60be0c:	e12fff1e 	bx	lr
  60be10:	008796c8 	.word	0x008796c8
  60be14:	00002e0c 	.word	0x00002e0c

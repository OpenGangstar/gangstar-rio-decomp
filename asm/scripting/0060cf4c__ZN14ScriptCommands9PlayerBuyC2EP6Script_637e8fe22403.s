/* _ZN14ScriptCommands9PlayerBuyC2EP6Script
 * ScriptCommands::PlayerBuy::PlayerBuy(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34226
 * Address: 0x0060cf4c  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 34226
 * Status: analysis listing
 */

0060cf4c <_ZN14ScriptCommands9PlayerBuyC2EP6Script>:
  60cf4c:	e59fc034 	ldr	ip, [pc, #52]	; 60cf88 <_ZN14ScriptCommands9PlayerBuyC2EP6Script+0x3c>
  60cf50:	e59f2034 	ldr	r2, [pc, #52]	; 60cf8c <_ZN14ScriptCommands9PlayerBuyC2EP6Script+0x40>
  60cf54:	e08fc00c 	add	ip, pc, ip
  60cf58:	e5801004 	str	r1, [r0, #4]
  60cf5c:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60cf60:	e79c2002 	ldr	r2, [ip, r2]
  60cf64:	e3a04000 	mov	r4, #0	; 0x0
  60cf68:	e5804010 	str	r4, [r0, #16]
  60cf6c:	e2821040 	add	r1, r2, #64	; 0x40
  60cf70:	e580400c 	str	r4, [r0, #12]
  60cf74:	e2822008 	add	r2, r2, #8	; 0x8
  60cf78:	e5801008 	str	r1, [r0, #8]
  60cf7c:	e5802000 	str	r2, [r0]
  60cf80:	e8bd0010 	pop	{r4}
  60cf84:	e12fff1e 	bx	lr
  60cf88:	00878550 	.word	0x00878550
  60cf8c:	00003f58 	.word	0x00003f58

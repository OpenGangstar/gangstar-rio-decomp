/* _ZN14ScriptCommands9PlayerBuyC1EP6Script
 * ScriptCommands::PlayerBuy::PlayerBuy(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25674
 * Address: 0x0060cf90  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 25674
 * Status: analysis listing
 */

0060cf90 <_ZN14ScriptCommands9PlayerBuyC1EP6Script>:
  60cf90:	e59fc034 	ldr	ip, [pc, #52]	; 60cfcc <_ZN14ScriptCommands9PlayerBuyC1EP6Script+0x3c>
  60cf94:	e59f2034 	ldr	r2, [pc, #52]	; 60cfd0 <_ZN14ScriptCommands9PlayerBuyC1EP6Script+0x40>
  60cf98:	e08fc00c 	add	ip, pc, ip
  60cf9c:	e5801004 	str	r1, [r0, #4]
  60cfa0:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  60cfa4:	e79c2002 	ldr	r2, [ip, r2]
  60cfa8:	e3a04000 	mov	r4, #0	; 0x0
  60cfac:	e5804010 	str	r4, [r0, #16]
  60cfb0:	e2821040 	add	r1, r2, #64	; 0x40
  60cfb4:	e580400c 	str	r4, [r0, #12]
  60cfb8:	e2822008 	add	r2, r2, #8	; 0x8
  60cfbc:	e5801008 	str	r1, [r0, #8]
  60cfc0:	e5802000 	str	r2, [r0]
  60cfc4:	e8bd0010 	pop	{r4}
  60cfc8:	e12fff1e 	bx	lr
  60cfcc:	0087850c 	.word	0x0087850c
  60cfd0:	00003f58 	.word	0x00003f58

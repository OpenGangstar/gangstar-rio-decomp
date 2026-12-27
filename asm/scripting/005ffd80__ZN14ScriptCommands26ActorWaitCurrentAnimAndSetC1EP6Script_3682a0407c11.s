/* _ZN14ScriptCommands26ActorWaitCurrentAnimAndSetC1EP6Script
 * ScriptCommands::ActorWaitCurrentAnimAndSet::ActorWaitCurrentAnimAndSet(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32899
 * Address: 0x005ffd80  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 32899
 * Status: analysis listing
 */

005ffd80 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSetC1EP6Script>:
  5ffd80:	e59f204c 	ldr	r2, [pc, #76]	; 5ffdd4 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSetC1EP6Script+0x54>
  5ffd84:	e3a0c000 	mov	ip, #0	; 0x0
  5ffd88:	e92d0030 	push	{r4, r5}
  5ffd8c:	e59f5044 	ldr	r5, [pc, #68]	; 5ffdd8 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSetC1EP6Script+0x58>
  5ffd90:	e59f4044 	ldr	r4, [pc, #68]	; 5ffddc <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSetC1EP6Script+0x5c>
  5ffd94:	e08f2002 	add	r2, pc, r2
  5ffd98:	e5801004 	str	r1, [r0, #4]
  5ffd9c:	e7925005 	ldr	r5, [r2, r5]
  5ffda0:	e7924004 	ldr	r4, [r2, r4]
  5ffda4:	e285500c 	add	r5, r5, #12	; 0xc
  5ffda8:	e580c01c 	str	ip, [r0, #28]
  5ffdac:	e2842040 	add	r2, r4, #64	; 0x40
  5ffdb0:	e5805018 	str	r5, [r0, #24]
  5ffdb4:	e2844008 	add	r4, r4, #8	; 0x8
  5ffdb8:	e5802008 	str	r2, [r0, #8]
  5ffdbc:	e5804000 	str	r4, [r0]
  5ffdc0:	e580c00c 	str	ip, [r0, #12]
  5ffdc4:	e580c010 	str	ip, [r0, #16]
  5ffdc8:	e5c0c014 	strb	ip, [r0, #20]
  5ffdcc:	e8bd0030 	pop	{r4, r5}
  5ffdd0:	e12fff1e 	bx	lr
  5ffdd4:	00885710 	.word	0x00885710
  5ffdd8:	000041b8 	.word	0x000041b8
  5ffddc:	0000395c 	.word	0x0000395c

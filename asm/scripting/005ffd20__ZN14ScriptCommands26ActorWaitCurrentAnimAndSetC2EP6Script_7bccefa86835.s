/* _ZN14ScriptCommands26ActorWaitCurrentAnimAndSetC2EP6Script
 * ScriptCommands::ActorWaitCurrentAnimAndSet::ActorWaitCurrentAnimAndSet(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24697
 * Address: 0x005ffd20  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 24697
 * Status: analysis listing
 */

005ffd20 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSetC2EP6Script>:
  5ffd20:	e59f204c 	ldr	r2, [pc, #76]	; 5ffd74 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSetC2EP6Script+0x54>
  5ffd24:	e3a0c000 	mov	ip, #0	; 0x0
  5ffd28:	e92d0030 	push	{r4, r5}
  5ffd2c:	e59f5044 	ldr	r5, [pc, #68]	; 5ffd78 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSetC2EP6Script+0x58>
  5ffd30:	e59f4044 	ldr	r4, [pc, #68]	; 5ffd7c <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSetC2EP6Script+0x5c>
  5ffd34:	e08f2002 	add	r2, pc, r2
  5ffd38:	e5801004 	str	r1, [r0, #4]
  5ffd3c:	e7925005 	ldr	r5, [r2, r5]
  5ffd40:	e7924004 	ldr	r4, [r2, r4]
  5ffd44:	e285500c 	add	r5, r5, #12	; 0xc
  5ffd48:	e580c01c 	str	ip, [r0, #28]
  5ffd4c:	e2842040 	add	r2, r4, #64	; 0x40
  5ffd50:	e5805018 	str	r5, [r0, #24]
  5ffd54:	e2844008 	add	r4, r4, #8	; 0x8
  5ffd58:	e5802008 	str	r2, [r0, #8]
  5ffd5c:	e5804000 	str	r4, [r0]
  5ffd60:	e580c00c 	str	ip, [r0, #12]
  5ffd64:	e580c010 	str	ip, [r0, #16]
  5ffd68:	e5c0c014 	strb	ip, [r0, #20]
  5ffd6c:	e8bd0030 	pop	{r4, r5}
  5ffd70:	e12fff1e 	bx	lr
  5ffd74:	00885770 	.word	0x00885770
  5ffd78:	000041b8 	.word	0x000041b8
  5ffd7c:	0000395c 	.word	0x0000395c

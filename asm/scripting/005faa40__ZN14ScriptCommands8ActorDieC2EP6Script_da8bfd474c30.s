/* _ZN14ScriptCommands8ActorDieC2EP6Script
 * ScriptCommands::ActorDie::ActorDie(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27847
 * Address: 0x005faa40  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 27847
 * Status: analysis listing
 */

005faa40 <_ZN14ScriptCommands8ActorDieC2EP6Script>:
  5faa40:	e59f2048 	ldr	r2, [pc, #72]	; 5faa90 <_ZN14ScriptCommands8ActorDieC2EP6Script+0x50>
  5faa44:	e92d0030 	push	{r4, r5}
  5faa48:	e59fc044 	ldr	ip, [pc, #68]	; 5faa94 <_ZN14ScriptCommands8ActorDieC2EP6Script+0x54>
  5faa4c:	e59f5044 	ldr	r5, [pc, #68]	; 5faa98 <_ZN14ScriptCommands8ActorDieC2EP6Script+0x58>
  5faa50:	e08f2002 	add	r2, pc, r2
  5faa54:	e3a04000 	mov	r4, #0	; 0x0
  5faa58:	e5801004 	str	r1, [r0, #4]
  5faa5c:	e792c00c 	ldr	ip, [r2, ip]
  5faa60:	e7925005 	ldr	r5, [r2, r5]
  5faa64:	e5c04011 	strb	r4, [r0, #17]
  5faa68:	e28c2040 	add	r2, ip, #64	; 0x40
  5faa6c:	e285500c 	add	r5, r5, #12	; 0xc
  5faa70:	e28cc008 	add	ip, ip, #8	; 0x8
  5faa74:	e5805014 	str	r5, [r0, #20]
  5faa78:	e5802008 	str	r2, [r0, #8]
  5faa7c:	e580c000 	str	ip, [r0]
  5faa80:	e580400c 	str	r4, [r0, #12]
  5faa84:	e5c04010 	strb	r4, [r0, #16]
  5faa88:	e8bd0030 	pop	{r4, r5}
  5faa8c:	e12fff1e 	bx	lr
  5faa90:	0088aa54 	.word	0x0088aa54
  5faa94:	00001ebc 	.word	0x00001ebc
  5faa98:	000041b8 	.word	0x000041b8
